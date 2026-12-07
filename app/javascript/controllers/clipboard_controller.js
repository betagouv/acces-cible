import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["status"]
  static values = { failure: String }

  async copy({ params: { text, success } }) {
    try {
      await navigator.clipboard.writeText(text)
      this.statusTarget.textContent = success
    } catch {
      this.statusTarget.textContent = this.failureValue
    }
  }
}
