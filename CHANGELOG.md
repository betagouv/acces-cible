# Changelog

## [3.3.1](https://github.com/betagouv/acces-cible/compare/v3.3.0...v3.3.1) (2026-12-29)


### Bug Fixes

* show 106 RGAA criteria instead of 105 ([#866](https://github.com/betagouv/acces-cible/issues/866)) ([1dfee2f](https://github.com/betagouv/acces-cible/commit/1dfee2f838881be09245659aaa1a95ebfa1c74bb))

## [3.3.0](https://github.com/betagouv/acces-cible/compare/v3.2.0...v3.3.0) (2026-12-21)


### Features

* Add advanced filters for audits ([#831](https://github.com/betagouv/acces-cible/issues/831)) ([2b2e464](https://github.com/betagouv/acces-cible/commit/2b2e464208283d37fbb0992e072ff2adcb55bb91))
* Flag declaration infos found outside their expected sections ([#838](https://github.com/betagouv/acces-cible/issues/838)) ([aae3f68](https://github.com/betagouv/acces-cible/commit/aae3f683772b27a1310f0c5905c17537fe688c9e))
* Share audits with team and public links ([#842](https://github.com/betagouv/acces-cible/issues/842)) ([5285040](https://github.com/betagouv/acces-cible/commit/52850403cca2de47f365032df03c28b92bd61752))


### Bug Fixes

* audit sorting ([#857](https://github.com/betagouv/acces-cible/issues/857)) ([7c373b3](https://github.com/betagouv/acces-cible/commit/7c373b3cd9ecdbc0a149c0338fb53894cef1cdc1))
* Find plan and schema links ([8573d3b](https://github.com/betagouv/acces-cible/commit/8573d3bad291abbf0923f6d0feef68941a4b88c4))
* Find plan and schema links - various fixes ([#848](https://github.com/betagouv/acces-cible/issues/848)) ([8573d3b](https://github.com/betagouv/acces-cible/commit/8573d3bad291abbf0923f6d0feef68941a4b88c4))
* Race condition on check completion ([#847](https://github.com/betagouv/acces-cible/issues/847)) ([d56497d](https://github.com/betagouv/acces-cible/commit/d56497d50f47b42c4eb758d148b46b5236a0e44a))
* Sort "-" last for stars, schema and plan ([#859](https://github.com/betagouv/acces-cible/issues/859)) ([3b038b0](https://github.com/betagouv/acces-cible/commit/3b038b0630743ac06e0486810935620aa43c807c))
* Sort invalid schemas and plans before missing ones ([#853](https://github.com/betagouv/acces-cible/issues/853)) ([3bf4822](https://github.com/betagouv/acces-cible/commit/3bf4822c2f69cfb5f3262291d313c7f047eb9f06))
* Stop crawling external pages and blocked domains ([#843](https://github.com/betagouv/acces-cible/issues/843)) ([a06253b](https://github.com/betagouv/acces-cible/commit/a06253b64f7b76d1f6d4864a891368c76f0a7615))


### Miscellaneous

* store the http status code and the net error ([#833](https://github.com/betagouv/acces-cible/issues/833)) ([2df873e](https://github.com/betagouv/acces-cible/commit/2df873e28bb5e0783499d9e5fa4f71c9efa925a6))

## [3.2.0](https://github.com/betagouv/acces-cible/compare/v3.1.0...v3.2.0) (2026-11-24)


### Features

* Add schema and plan years to audit CSV export ([#828](https://github.com/betagouv/acces-cible/issues/828)) ([846b36e](https://github.com/betagouv/acces-cible/commit/846b36e2f16799d40d1e5ec53f95b8e8e3019dfd))
* find accessibility declaration if mentionned in the text of the page ([#805](https://github.com/betagouv/acces-cible/issues/805)) ([ebb3d38](https://github.com/betagouv/acces-cible/commit/ebb3d388091cf4d37f5a99719a4dce5a8f4fbf9a))
* support hash-routed SPA links ([#807](https://github.com/betagouv/acces-cible/issues/807)) ([79ec7d5](https://github.com/betagouv/acces-cible/commit/79ec7d554e508b77d146292035ab56b118204862))
* support hash-routed SPA links (https://developer.mozilla.org/en-US/docs/Glossary/Hash_routing) ([79ec7d5](https://github.com/betagouv/acces-cible/commit/79ec7d554e508b77d146292035ab56b118204862))


### Bug Fixes

* rename declaration_text_present? to declaration_in_text? ([#821](https://github.com/betagouv/acces-cible/issues/821)) ([aff1509](https://github.com/betagouv/acces-cible/commit/aff15090ad3065f4725d9b617544ab03a0c64c73))
* use backendNodeId in deep_root_html ([#822](https://github.com/betagouv/acces-cible/issues/822)) ([18f2a85](https://github.com/betagouv/acces-cible/commit/18f2a85a84ca19116e34f91d5f0521560f41bf62))


### Miscellaneous

* Pin hashie gem ([#832](https://github.com/betagouv/acces-cible/issues/832)) ([fc9ceab](https://github.com/betagouv/acces-cible/commit/fc9ceab646760d4c196fdf5769c3cdc2c0f0baef))
* Upgrade ruby to 4.0.10 && bump all gems ([#826](https://github.com/betagouv/acces-cible/issues/826)) ([1d731b9](https://github.com/betagouv/acces-cible/commit/1d731b9aa3dc785d29dddcca02d0011c8f3b1563))

## [3.1.0](https://github.com/betagouv/acces-cible/compare/v3.0.0...v3.1.0) (2026-10-28)


### Features

* accessibility mention regex more flexible ([#790](https://github.com/betagouv/acces-cible/issues/790)) ([f909dc5](https://github.com/betagouv/acces-cible/commit/f909dc526f0d9eee0f29854cd017e119612b666e))
* Add "latest audit per site" filter ([#777](https://github.com/betagouv/acces-cible/issues/777)) ([8263859](https://github.com/betagouv/acces-cible/commit/8263859efc91e05c51f167aaeac976f7fd1f8e28))
* Add and display audit update date in audit views ([#799](https://github.com/betagouv/acces-cible/issues/799)) ([6009ddb](https://github.com/betagouv/acces-cible/commit/6009ddb86b4d87f09571c3f8da4fd42f7d882fe8))
* Add details for invalid plans and schemas dates ([#800](https://github.com/betagouv/acces-cible/issues/800)) ([ebe9efb](https://github.com/betagouv/acces-cible/commit/ebe9efbaec4cfa091d04ddc6e8e6252c7f4e672b))
* add progress of audit batch ([#739](https://github.com/betagouv/acces-cible/issues/739)) ([42d39ff](https://github.com/betagouv/acces-cible/commit/42d39ff0378a27aa039d35cbb6e90d2bb48be024))
* add www to normalized_url ([#795](https://github.com/betagouv/acces-cible/issues/795)) ([95b390b](https://github.com/betagouv/acces-cible/commit/95b390bbaed015651406dd88281713c47b1a4ee4))
* Extract shadowroot content from body ([#785](https://github.com/betagouv/acces-cible/issues/785)) ([2393573](https://github.com/betagouv/acces-cible/commit/23935731b4bc135a1cc8499fb0716a6f340b954a))
* redirection callout design change ([#762](https://github.com/betagouv/acces-cible/issues/762)) ([85b75cb](https://github.com/betagouv/acces-cible/commit/85b75cb0e2ea0735f4622b21c712ae1fd307f53a))
* Revamp CSV export structure ([#796](https://github.com/betagouv/acces-cible/issues/796)) ([89a5f4a](https://github.com/betagouv/acces-cible/commit/89a5f4a65fe249ab8ffa83c14119b668e3e4f246))
* warn when duplicate urls are ignored ([#801](https://github.com/betagouv/acces-cible/issues/801)) ([bf7cd01](https://github.com/betagouv/acces-cible/commit/bf7cd016d271dcd731c0d211cac68d22f1850a65))


### Bug Fixes

* Adjust schema plan and law date analysis ([#759](https://github.com/betagouv/acces-cible/issues/759)) ([eaf7c4e](https://github.com/betagouv/acces-cible/commit/eaf7c4ec8c556edb6dbf713d1c43f97361cf0911))
* improve accessibility declaration regex ([#774](https://github.com/betagouv/acces-cible/issues/774)) ([48df2e0](https://github.com/betagouv/acces-cible/commit/48df2e0fd08ef9c6f822378480c8a0f8ac58beaa))
* Improve compliance rate detection ([#751](https://github.com/betagouv/acces-cible/issues/751)) ([d4cd37c](https://github.com/betagouv/acces-cible/commit/d4cd37c7500faba2a361cc82b4baa62788f19212))
* look for compliance rate in the whole page as fallback ([#789](https://github.com/betagouv/acces-cible/issues/789)) ([cc47a4c](https://github.com/betagouv/acces-cible/commit/cc47a4c62e6b5a1291629d23ca453aec935b4b9a))
* Update translations ([#769](https://github.com/betagouv/acces-cible/issues/769)) ([1f81891](https://github.com/betagouv/acces-cible/commit/1f81891cc4db27a3e26a9412cdd0578d1630708a))
* Upgrade sentry gems and configure structured logging ([#754](https://github.com/betagouv/acces-cible/issues/754)) ([ffaefb8](https://github.com/betagouv/acces-cible/commit/ffaefb8be30d2fbffc270936a72056ff0d2c6353))


### Refactoring

* derive user and team from audit batch in AuditBatchCreationService ([#748](https://github.com/betagouv/acces-cible/issues/748)) ([8d7eac7](https://github.com/betagouv/acces-cible/commit/8d7eac7b2a24826ba4b0eef1374e369ce7de3e9a))


### Miscellaneous

* on staging, change proconnect credentials to production environment and prevent search engine indexing ([#771](https://github.com/betagouv/acces-cible/issues/771)) ([7724447](https://github.com/betagouv/acces-cible/commit/7724447cf63dec3bae046d39f8606dba55fa40c5))
* Regenerate schema files with Rails 8.1.4 ([#752](https://github.com/betagouv/acces-cible/issues/752)) ([73fc88e](https://github.com/betagouv/acces-cible/commit/73fc88e6ff817daa06abe86ab3490271eb279b4d))
* Replace `INVISIBLE_ELEMENTS` by `NON_CONTENT_ELEMENTS` ([#744](https://github.com/betagouv/acces-cible/issues/744)) ([eb6f92b](https://github.com/betagouv/acces-cible/commit/eb6f92b3532cc88d8875730553c95b3d929679d9))
* staging restrictions ([#763](https://github.com/betagouv/acces-cible/issues/763)) ([f2f3de0](https://github.com/betagouv/acces-cible/commit/f2f3de09b98160f6cf951cec603fa673065039be))
* unblock css + googleapi that can block loading of some SPA ([#794](https://github.com/betagouv/acces-cible/issues/794)) ([cffbccd](https://github.com/betagouv/acces-cible/commit/cffbccd7b104112b6562b53be0950301957811b1))
* Update translations to rename "date de l'audit" to "date de la déclaration" ([1f81891](https://github.com/betagouv/acces-cible/commit/1f81891cc4db27a3e26a9412cdd0578d1630708a))
* upgrade ruby version to 4.0.7 ([#791](https://github.com/betagouv/acces-cible/issues/791)) ([4ba8fa6](https://github.com/betagouv/acces-cible/commit/4ba8fa68bd367c305a8ec0f606259b0c1b040959))
* Upgrade sentry gems and configure structured logging ([ffaefb8](https://github.com/betagouv/acces-cible/commit/ffaefb8be30d2fbffc270936a72056ff0d2c6353))

## [3.0.0](https://github.com/betagouv/acces-cible/compare/v2.0.0...v3.0.0) (2026-09-28)


### ⚠ BREAKING CHANGES

* Add new audits index to replace sites index ([#704](https://github.com/betagouv/acces-cible/issues/704))
* Add new site view ([#690](https://github.com/betagouv/acces-cible/issues/690))
* Add new audit result view ([#689](https://github.com/betagouv/acces-cible/issues/689))

### Features

* Add ability to skip accessibility checks on homepage ([#727](https://github.com/betagouv/acces-cible/issues/727)) ([7ccd7a8](https://github.com/betagouv/acces-cible/commit/7ccd7a8317c2f087606efae247ab3135a73943e4))
* add clickable bordered card ([#737](https://github.com/betagouv/acces-cible/issues/737)) ([bc8992c](https://github.com/betagouv/acces-cible/commit/bc8992c57bdc62e6d4b92989ca77788bf754b3be))
* add displayed columns modal to audits index ([#723](https://github.com/betagouv/acces-cible/issues/723)) ([555acdd](https://github.com/betagouv/acces-cible/commit/555acddb472781c21fb01cd299ee80ed5bd82e57))
* Add new audit result view ([#689](https://github.com/betagouv/acces-cible/issues/689)) ([b51e819](https://github.com/betagouv/acces-cible/commit/b51e819deea130d3a3f5922b4f724305b0702128))
* Add new audits index to replace sites index ([#704](https://github.com/betagouv/acces-cible/issues/704)) ([160fed5](https://github.com/betagouv/acces-cible/commit/160fed52f843cae01ec47e8ddbc660629c5a84fc))
* add new home page ([#706](https://github.com/betagouv/acces-cible/issues/706)) ([9530bde](https://github.com/betagouv/acces-cible/commit/9530bde1a057ba3bc4432d51cfe3fbcefcc26c5e))
* Add new site view ([#690](https://github.com/betagouv/acces-cible/issues/690)) ([5b1bce1](https://github.com/betagouv/acces-cible/commit/5b1bce131957dc82cba01f2678244700e7c3cd94))
* Audit batch tracking page ([#728](https://github.com/betagouv/acces-cible/issues/728)) ([81eaa5d](https://github.com/betagouv/acces-cible/commit/81eaa5da299f9b3fb0c3973da70584f87656dd7e))
* centralize audit column definitions and add columns to csv ([#724](https://github.com/betagouv/acces-cible/issues/724)) ([1101747](https://github.com/betagouv/acces-cible/commit/11017477a0721bb50ccaec4078adb760bd4cfd1a))
* Declaration heading view ([#708](https://github.com/betagouv/acces-cible/issues/708)) ([01fb8c8](https://github.com/betagouv/acces-cible/commit/01fb8c86c2f616a3212069edf3c8105805c5452b))
* Handle unreachable audit case ([#694](https://github.com/betagouv/acces-cible/issues/694)) ([ef1379a](https://github.com/betagouv/acces-cible/commit/ef1379a413c587f05851990c2b6bc2ef9754fdaa))
* launch audits through audit batch funnel (manual + csv) ([#717](https://github.com/betagouv/acces-cible/issues/717)) ([3b157cb](https://github.com/betagouv/acces-cible/commit/3b157cb4cb5a78071e0bee37bc33e6565ca6321e))
* Redesign homepage for public and authenticated users ([#729](https://github.com/betagouv/acces-cible/issues/729)) ([cbd53fa](https://github.com/betagouv/acces-cible/commit/cbd53fac96602a4f8d1ce0b62d353ecded5eb95c))
* redirect to root after logout ([#733](https://github.com/betagouv/acces-cible/issues/733)) ([694f4c2](https://github.com/betagouv/acces-cible/commit/694f4c22870530915aeb783c6d144fa0972dea1f))


### Bug Fixes

* Adjust homepage ([#734](https://github.com/betagouv/acces-cible/issues/734)) ([39ef694](https://github.com/betagouv/acces-cible/commit/39ef694d0c664341652c4c32b4503905f0e72d9b))
* Limit ActionController::Live to CSV export ([#715](https://github.com/betagouv/acces-cible/issues/715)) ([54a687b](https://github.com/betagouv/acces-cible/commit/54a687b23d255e8807e9cce15737ac86c331ba80))
* remove counter of audit batch progress because of race condition ([#738](https://github.com/betagouv/acces-cible/issues/738)) ([ea17285](https://github.com/betagouv/acces-cible/commit/ea172853ac640482e00d136786a5d5276e2b9b35))
* use broadcast_update_to instead of refresh on audit_batch#show ([#735](https://github.com/betagouv/acces-cible/issues/735)) ([9b08c8d](https://github.com/betagouv/acces-cible/commit/9b08c8dde6dbf86e520cc7abb2170591dca4f6d2))

## [2.0.0](https://github.com/betagouv/acces-cible/compare/v1.2.0...v2.0.0) (2026-08-18)


### ⚠ BREAKING CHANGES

* Add new attributes to checks and audits and backfill ([#672](https://github.com/betagouv/acces-cible/issues/672))

### Features

* Add a maximum session lifetime and shorten the idle timeout ([#674](https://github.com/betagouv/acces-cible/issues/674)) ([052830a](https://github.com/betagouv/acces-cible/commit/052830a8d980b8669c34255009d45e32433dfca8))
* add AuditBatch and rename batch processing services and jobs ([#679](https://github.com/betagouv/acces-cible/issues/679)) ([955852f](https://github.com/betagouv/acces-cible/commit/955852faa7a6290b1364c7e150268644cb1a3333))
* Add new attributes to checks and audits and backfill ([#672](https://github.com/betagouv/acces-cible/issues/672)) ([3aac1bc](https://github.com/betagouv/acces-cible/commit/3aac1bcc173a4a535d609823059fd4e64fac21e6))
* Change header and footer links ([#680](https://github.com/betagouv/acces-cible/issues/680)) ([8ad7a1b](https://github.com/betagouv/acces-cible/commit/8ad7a1bf17da9bd0da83961c3571a039efd7e562))
* Introduce `PageSnapshot` model and refactor page management ([#669](https://github.com/betagouv/acces-cible/issues/669)) ([b7eea5d](https://github.com/betagouv/acces-cible/commit/b7eea5dd3dd08314fff15bc7a44332ca971c68ad))


### Bug Fixes

* app not logging out from ProConnect ([#667](https://github.com/betagouv/acces-cible/issues/667)) ([e269e74](https://github.com/betagouv/acces-cible/commit/e269e74f48fa46f35ec653aa4181d8389fe0cbbe))
* Page snapshots backfill ([#675](https://github.com/betagouv/acces-cible/issues/675)) ([a5528e3](https://github.com/betagouv/acces-cible/commit/a5528e3cc51d10b89d64de855cb8a119ed9ee77b))


### Miscellaneous

* Move backfill of page snapshots to a one-off job ([#676](https://github.com/betagouv/acces-cible/issues/676)) ([ee8afbe](https://github.com/betagouv/acces-cible/commit/ee8afbed0ed74eaa1e76972339d28ec4ff12c2df))

## [1.2.0](https://github.com/betagouv/acces-cible/compare/v1.1.1...v1.2.0) (2026-07-30)


### Features

* Add `Privileged` concern to `Team` and `User` models ([#639](https://github.com/betagouv/acces-cible/issues/639)) ([5dfeb47](https://github.com/betagouv/acces-cible/commit/5dfeb476c96ac7fbd685eb637697e05ef00e3ab8))
* Add `rack-attack` for request throttling and abuse prevention ([#659](https://github.com/betagouv/acces-cible/issues/659)) ([b626910](https://github.com/betagouv/acces-cible/commit/b626910be2dc4255fafe204449026d17f9976ceb))
* Prevent site and tag editing from interface ([#643](https://github.com/betagouv/acces-cible/issues/643)) ([6ece5f0](https://github.com/betagouv/acces-cible/commit/6ece5f0b10223371af5c24a55ce7ec28d51eb877))
* Prevent site, audit and tag deletion from interface ([#637](https://github.com/betagouv/acces-cible/issues/637)) ([a5dd166](https://github.com/betagouv/acces-cible/commit/a5dd1667107f4542f9844ed8228849b39e80ab61))
* Remove `name` column from `sites` ([#641](https://github.com/betagouv/acces-cible/issues/641)) ([0b0bf74](https://github.com/betagouv/acces-cible/commit/0b0bf74b206bdb253746c873c27a73344273f9a7))
* Use ProConnect organization label for teams ([#668](https://github.com/betagouv/acces-cible/issues/668)) ([f54a52e](https://github.com/betagouv/acces-cible/commit/f54a52e7bbac7e3f93180e7b9ae0f5c2aa37b36a))


### Bug Fixes

* content type nil error ([#614](https://github.com/betagouv/acces-cible/issues/614)) ([f0586eb](https://github.com/betagouv/acces-cible/commit/f0586eb82717ae4a238aabe36c7b4377f38105c5))
* Link parsing, remove `LinkList` and refactor related code ([#636](https://github.com/betagouv/acces-cible/issues/636)) ([ab45952](https://github.com/betagouv/acces-cible/commit/ab45952e8d0ff8b097afe8398fba90a409193416))
* Network idling and timeout too long ([#627](https://github.com/betagouv/acces-cible/issues/627)) ([0074c45](https://github.com/betagouv/acces-cible/commit/0074c45d07e7db98032eda878af6531475ced11f))
* user name is now displayed on /user ([#646](https://github.com/betagouv/acces-cible/issues/646)) ([5d758c8](https://github.com/betagouv/acces-cible/commit/5d758c86060bc146e774317276593f646bafb26a))

## [1.1.1](https://github.com/betagouv/acces-cible/compare/v1.1.0...v1.1.1) (2026-07-08)


### Documentation

* Clean up README ([#625](https://github.com/betagouv/acces-cible/issues/625)) ([e688747](https://github.com/betagouv/acces-cible/commit/e6887479fb18dc4a5ecc6849ede721ecbba09934))

## [1.1.0](https://github.com/betagouv/acces-cible/compare/v1.0.0...v1.1.0) (2026-07-08)


### Features

* Add custom `User-Agent` header ([#601](https://github.com/betagouv/acces-cible/issues/601)) ([41ba748](https://github.com/betagouv/acces-cible/commit/41ba748a4ab2f1c77c1a1a3743785dfd0588b6eb))
* Enhance accessibility page detection ([#610](https://github.com/betagouv/acces-cible/issues/610)) ([cc7c88e](https://github.com/betagouv/acces-cible/commit/cc7c88e85fae1d671bfd261a4f129f3350b8585d))
* Link audits to users ([8af3c52](https://github.com/betagouv/acces-cible/commit/8af3c521254d0309c045f906a439aad44dbbb947))


### Bug Fixes

* Don't load HTML snapshots ([#593](https://github.com/betagouv/acces-cible/issues/593)) ([1ea5f80](https://github.com/betagouv/acces-cible/commit/1ea5f80be5f3397d50560947f389f279df4f5be1))
* Ensure user belongs to team in `ProcessBatchSitesCreationJob` ([31b25cc](https://github.com/betagouv/acces-cible/commit/31b25cc1a2bb02c963cd3321927a041018e31252))
* local test failure `run_axe_on_homepage_spec` ([#609](https://github.com/betagouv/acces-cible/issues/609)) ([7cb2215](https://github.com/betagouv/acces-cible/commit/7cb2215d4518ea3284a5721e39af86c3f3e3c893))
* Remove active record logs on Sentry ([#621](https://github.com/betagouv/acces-cible/issues/621)) ([2f9901e](https://github.com/betagouv/acces-cible/commit/2f9901e1110091cfcd2fdb3340c32516919feb3f))


### Documentation

* Update headings help page ([#602](https://github.com/betagouv/acces-cible/issues/602)) ([480a81c](https://github.com/betagouv/acces-cible/commit/480a81ccc838b87dc03e47945b2ac5750703a4f9))


### Miscellaneous

* add jemalloc buildpack ([#591](https://github.com/betagouv/acces-cible/issues/591)) ([3f55bab](https://github.com/betagouv/acces-cible/commit/3f55bab9854aee60d5ba46d2cf45a5fae55f83ef))
* Add missing audits controller request test ([81346d3](https://github.com/betagouv/acces-cible/commit/81346d3e24edfe40163cb0827c61bb58bd8fd76d))
* add obfuscated accessible email ([2024d66](https://github.com/betagouv/acces-cible/commit/2024d66e1e2ae1d39413ff90041759b54348a30a))
* Add release-please configuration and workflow ([#623](https://github.com/betagouv/acces-cible/issues/623)) ([9d392f2](https://github.com/betagouv/acces-cible/commit/9d392f2b2136fa32d79454956666538dec58971b))
* Bloquer plus d'extension de fichiers et de domaines de tracking ([#598](https://github.com/betagouv/acces-cible/issues/598)) ([8bbca89](https://github.com/betagouv/acces-cible/commit/8bbca8967a4ed7b897544fc0c97da887a6f3313c))
* Changer l'adresse mail de contact d'AC ([#618](https://github.com/betagouv/acces-cible/issues/618)) ([2024d66](https://github.com/betagouv/acces-cible/commit/2024d66e1e2ae1d39413ff90041759b54348a30a))
* isolate page in new_context that will be cleaned by ferrum ([#592](https://github.com/betagouv/acces-cible/issues/592)) ([9458967](https://github.com/betagouv/acces-cible/commit/9458967def9f10dfc095eaec72c49a178e050c47))
* Remove `current` column from `audits` table ([#580](https://github.com/betagouv/acces-cible/issues/580)) ([d225366](https://github.com/betagouv/acces-cible/commit/d225366c06bc03420ceb18dbe56c08e96dc3e559))
* Remove `url` column from `audits` table ([#582](https://github.com/betagouv/acces-cible/issues/582)) ([437de8a](https://github.com/betagouv/acces-cible/commit/437de8a76c7029a3d68af95fe5b686199bf983a4))
* Remove `url` from `audits` table ([437de8a](https://github.com/betagouv/acces-cible/commit/437de8a76c7029a3d68af95fe5b686199bf983a4))
* Remove inactive scopes and associated recurring jobs ([f953e8c](https://github.com/betagouv/acces-cible/commit/f953e8c17e7ddd0032a1d824a3ed7fae7ee913a8))
