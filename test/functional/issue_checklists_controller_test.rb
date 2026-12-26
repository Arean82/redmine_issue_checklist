require File.expand_path('../../test_helper', __FILE__)

class IssueChecklistsControllerTest < ActionController::TestCase
  fixtures :projects,
           :users,
           :roles,
           :members,
           :member_roles,
           :issues,
           :issue_statuses,
           :versions,
           :trackers,
           :projects_trackers,
           :issue_categories,
           :enumerations,
           :time_entries,
           :enabled_modules

  def setup
    @request.session[:user_id] = 1 # Admin
    @issue = Issue.find(1)
    @item = @issue.checklist.create!(subject: 'Existing item', is_done: false)
  end

  def test_toggle_done
    post :done, params: { checklist_item_id: @item.id }, xhr: true
    assert_response :success
    assert_equal true, @item.reload.is_done
  end

  def test_quick_add
    post :quick_add, params: { issue_id: @issue.id, subject: 'New Quick Task', is_section: '0' }
    assert_redirected_to issue_path(@issue)
    assert_equal 'New Quick Task', @issue.checklist.last.subject
  end

  def test_batch_import
    Setting.rest_api_enabled = '1'
    items = [
      { subject: 'Task A', is_section: '0', is_done: '0' },
      { subject: 'Section B', is_section: '1', is_done: '0' }
    ]
    post :batch_import, params: { issue_id: @issue.id, mode: 'append', items: items, key: User.find(1).api_key }, format: :json
    assert_response :success
    assert_includes @issue.checklist.reload.map(&:subject), 'Task A'
    assert_includes @issue.checklist.map(&:subject), 'Section B'
  end

  def test_log_time_for_checklist_item
    activity = TimeEntryActivity.shared.active.first
    assert_difference 'TimeEntry.count', 1 do
      post :log_time, params: {
        issue_id: @issue.id,
        checklist_item_id: @item.id,
        hours: '2.5',
        activity_id: activity.id,
        comments: 'Worked on checklist task'
      }
    end
    assert_redirected_to issue_path(@issue)
    entry = TimeEntry.last
    assert_equal 2.5, entry.hours
    assert_equal @issue, entry.issue
    assert_equal 'Worked on checklist task', entry.comments
  end

  def test_export_markdown
    get :export, params: { issue_id: @issue.id }
    assert_response :success
    assert_equal 'text/markdown', @response.media_type
  end

  def test_api_index
    Setting.rest_api_enabled = '1'
    get :index, params: { issue_id: @issue.id, key: User.find(1).api_key }, format: :json
    assert_response :success
    json = JSON.parse(@response.body)
    assert json['checklists'].is_a?(Array)
    assert_equal @issue.checklist.count, json['checklists'].size
  end
end
