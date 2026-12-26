# Changelog

## 4.0.1 (2026-12-26)
### Changed
- Modernized the plugin settings page UI with full-width (`100%`) responsive card sections (`General`, `Issue View`, `Templates`, `My Page`).
- Replaced legacy checkboxes with CSS toggle switches and fixed Redmine `#settings.tabular` label/padding conflicts.
- Styled the daily routine reset mode selector and added a monospace Cron command card with a one-click Copy button.
- Expanded GitHub Actions CI workflow (`.github/workflows/ci.yml`) to run plugin tests on Redmine `6.0-stable` across Ruby `3.3` and `4.0` with `sqlite3`, `postgresql`, and `mysql2` (including MySQL root auth fallback and Bundler 4 `bundle config set without`).
- Updated `test/functional/redmine_issue_checklist/settings_controller_test.rb` for Redmine 5/6 compatibility (`tests SettingsController`, `params:` syntax) and added assertions for the new settings UI.

## 4.0.0 (2026-12-26)
- Initial 4.0.0 release (template categories and templates exposed over REST API, Ruby 3.3+ badge, GitHub Actions CI).
