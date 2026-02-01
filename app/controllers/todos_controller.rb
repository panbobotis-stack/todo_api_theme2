class TodosController < ApplicationController
  # Πριν από κάθε ενέργεια, βρες το συγκεκριμένο Todo (εκτός από τα index/create)
  before_action :set_todo, only: [:show, :update, :destroy]

  # GET /todos
  def index
    # Επιστρέφουμε ΜΟΝΟ τα todos του συνδεδεμένου χρήστη
    @todos = current_user.todos
    render json: @todos
  end

  # POST /todos
  def create
    # Δημιουργούμε todo συνδεδεμένο με τον χρήστη
    @todo = current_user.todos.create(todo_params)
    
    if @todo.valid?
      render json: @todo, status: :created
    else
      render json: @todo.errors, status: :unprocessable_entity
    end
  end

  # GET /todos/:id
  def show
    render json: @todo
  end

  # PUT /todos/:id
  def update
    if @todo.update(todo_params)
      head :no_content
    else
      render json: @todo.errors, status: :unprocessable_entity
    end
  end

  # DELETE /todos/:id
  def destroy
    @todo.destroy
    head :no_content
  end

  private

  def todo_params
    params.permit(:title)
  end

  def set_todo
    # Ψάχνουμε το Todo ΜΟΝΟ στα todos του χρήστη (για ασφάλεια)
    @todo = current_user.todos.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { message: 'Todo not found' }, status: :not_found
  end
end