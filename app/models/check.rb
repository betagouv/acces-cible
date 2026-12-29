class Check < ApplicationRecord
  has_many :check_transitions, autosave: false, dependent: :delete_all

  include Statesman::Adapters::ActiveRecordQueries[
            transition_class: CheckTransition,
            initial_state: :pending
          ]

  def state_machine
    @state_machine ||= CheckStateMachine.new(
      self,
      transition_class: CheckTransition,
      association_name: :check_transitions,
      initial_transition: false
    )
  end

  delegate :current_state,
           :transition_to,
           :transition_to!,
           :in_state?,
           :can_transition_to?,
           :last_transition,
           to: :state_machine

  # defines single word predicates for each state
  CheckStateMachine.states.each do |state|
    define_method "#{state}?" do
      in_state?(state)
    end
  end

  TYPES = [
    :reachable,
    :auditable,
    :language_indication,
    :accessibility_mention,
    :find_accessibility_page,
    :analyze_accessibility_page,
    :analyze_schema,
    :analyze_plan,
    :accessibility_page_heading,
    :run_axe_on_homepage,
  ].freeze

  def done?
    in_state?(:completed, :failed, :errored)
  end

  # used to signal a check's `run` method has failed
  class RuntimeError < StandardError; end

  PRIORITY = 100 # Override in subclasses if necessary, lower numbers run first
  REQUIREMENTS = [:reachable, :auditable]

  belongs_to :audit
  has_one :site, through: :audit

  delegate :human_type, to: :class

  after_initialize :set_priority

  scope :prioritized, -> { order(:priority) }
  scope :remaining, -> { in_state(:pending, :blocked) }
  scope :failed, -> { in_state(:failed) }
  scope :done, -> { in_state(:completed, :failed, :errored) }

  class << self
    def human_type
      I18n.t("checks.#{model_name.element}.type")
    end

    def table_header
      I18n.t("checks.#{model_name.element}.table_header", default: human_type)
    end

    def types
      @types ||= TYPES.index_with { |type| "Checks::#{type.to_s.classify}".constantize }.sort_by { |_name, klass| klass.priority }.to_h
    end

    def names
      types.keys
    end

    def classes
      types.values
    end

    def priority
      self::PRIORITY
    end
  end

  def human_status
    t("check.status.#{state_machine.current_state}")
  end

  def to_partial_path
    model_name.i18n_key.to_s
  end

  def requirements
    self.class::REQUIREMENTS
  end

  # Returns subclass constant value, defaults to parent class
  def tooltip?
    true
  end

  def skip?
    false
  end

  def run!
    self.data = analyze!

    save!
  rescue StandardError => exception
    raise Check::RuntimeError
  end

  def all_requirements_met?
    requirements.all? { |requirement| audit.check_completed?(requirement) }
  end

  def depends_on?(requirement)
    requirements.include?(requirement)
  end

  def to_requirement
    type
      .demodulize
      .underscore
      .to_sym
  end

  def error
    error_type, message, backtrace = last_transition.metadata.slice("json_class", "m", "b").values
    app_path = Rails.root.to_s
    backtrace = backtrace&.collect { it.sub(app_path, "") }
    { error_type:, message:, backtrace: }
  end

  def finalize!
    update!(conform: compute_conform, found: compute_found)
  end

  private

  def accessibility_page
    @accessibility_page ||= audit.page_for(:accessibility)
  end

  def home_page
    @home_page ||= audit.page_for(:home)
  end

  def analyze!
    raise NotImplementedError.new("#{model_name} needs to implement the `#{__method__}` private method")
  end

  def compute_found
    raise NotImplementedError.new("#{model_name} needs to implement the `#{__method__}` private method")
  end

  def compute_conform
    raise NotImplementedError.new("#{model_name} needs to implement the `#{__method__}` private method")
  end

  def set_priority
    self.priority = self.class.priority
  end
end
