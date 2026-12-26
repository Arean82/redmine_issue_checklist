require File.expand_path('../../../test_helper', __FILE__)

class RedmineIssueChecklist::SettingsControllerTest < ActionController::TestCase
  tests SettingsController
  fixtures :users

  def test_plugin_settings
    User.current = User.find(1)
    @request.session[:user_id] = 1 # admin
    Setting.plugin_redmine_issue_checklist = ''
    get :plugin, params: { id: 'redmine_issue_checklist' }
    assert_response :success
    assert_select '.checklist-settings-wrapper'
    assert_select '.checklist-settings-card', minimum: 4
    assert_select '.checklist-switch input[type="checkbox"][name="settings[sync_sub_issue_status]"]'
    assert_select 'select[name="settings[daily_routine_reset_mode]"]'
    assert_select '#checklist-cron-cmd'
  end

end

