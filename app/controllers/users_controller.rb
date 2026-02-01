class UsersController < ApplicationController
  skip_before_action :authorize_request, only: :create
  # POST /signup
  def create
    # Δημιουργούμε τον χρήστη με τα στοιχεία που έστειλε
    user = User.create(user_params)
    
    if user.valid?
      # Αν όλα πήγαν καλά -> 201 Created
      render json: { message: 'Account created successfully' }, status: :created
    else
      # Αν υπάρχει λάθος (π.χ. λείπει email) -> 422 Unprocessable Entity
      render json: { message: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    # Επιτρέπουμε μόνο όνομα, email, κωδικό
    params.permit(:name, :email, :password, :password_confirmation)
  end
end