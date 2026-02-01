class ItemsController < ApplicationController
  before_action :set_todo
  before_action :set_todo_item, only: [:show, :update, :destroy]

  # GET /todos/:todo_id/items
  def index
    render json: @todo.items, status: :ok
  end

  # GET /todos/:todo_id/items/:id
  def show
    render json: @item, status: :ok
  end

  # POST /todos/:todo_id/items
  def create
    @item = @todo.items.create(item_params)
    if @item.valid?
      render json: @item, status: :created
    else
      render json: { message: @item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT /todos/:todo_id/items/:id
  def update
    if @item.update(item_params)
      head :no_content
    else
      render json: { message: @item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /todos/:todo_id/items/:id
  def destroy
    @item.destroy
    head :no_content
  end

  private

  def item_params
    params.permit(:name, :done)
  end

  def set_todo
    # ΔΙΟΡΘΩΣΗ: Πρέπει να ψάχνουμε ΜΕΣΩ του current_user
    @todo = current_user.todos.find(params[:todo_id])
  rescue ActiveRecord::RecordNotFound
    render json: { message: 'Todo not found' }, status: :not_found
  end

  def set_todo_item
    @item = @todo.items.find_by!(id: params[:id]) if @todo
  rescue ActiveRecord::RecordNotFound
    render json: { message: 'Item not found' }, status: :not_found
  end
end