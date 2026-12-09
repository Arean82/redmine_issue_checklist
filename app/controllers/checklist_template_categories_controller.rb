class ChecklistTemplateCategoriesController < ApplicationController
  accept_api_auth :index, :create, :update, :destroy
  layout 'admin'
  menu_item :checklist_templates

  before_action :require_admin
  before_action :find_category, only: [:edit, :update, :destroy]

  def index
    @categories = ChecklistTemplateCategory.order(:position)

    respond_to do |format|
      format.html
      format.json { render json: @categories.map { |category| category_json(category) } }
    end
  end

  def new
    @category = ChecklistTemplateCategory.new
  end

  def create
    @category = ChecklistTemplateCategory.new(category_params)
    if @category.save
      flash[:notice] = l(:notice_successful_create)
      respond_to do |format|
        format.html { redirect_to checklist_template_categories_path }
        format.json { render json: category_json(@category), status: :created }
      end
    else
      respond_to do |format|
        format.html { render :new }
        format.json { render json: { errors: @category.errors.full_messages }, status: :unprocessable_entity }
      end
    end
  end

  def edit
  end

  def update
    if @category.update(category_params)
      flash[:notice] = l(:notice_successful_update)
      respond_to do |format|
        format.html { redirect_to checklist_template_categories_path }
        format.json { render json: category_json(@category) }
      end
    else
      respond_to do |format|
        format.html { render :edit }
        format.json { render json: { errors: @category.errors.full_messages }, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @category.destroy
    flash[:notice] = l(:notice_successful_delete)
    respond_to do |format|
      format.html { redirect_to checklist_template_categories_path }
      format.json { head :no_content }
    end
  end

  def category_json(category)
    {
      id: category.id,
      name: category.name,
      position: category.position
    }
  end

  private

  def find_category
    @category = ChecklistTemplateCategory.find(params[:id])
  end

  def category_params
    params.require(:checklist_template_category).permit(:name, :position)
  end
end
