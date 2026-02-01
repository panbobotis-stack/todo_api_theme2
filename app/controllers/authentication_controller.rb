class AuthenticationController < ApplicationController
  skip_before_action :authorize_request, only: [:login, :logout]

  def login
    auth_token =
      AuthenticateUser.new(auth_params[:email], auth_params[:password]).call
    json_response(auth_token: auth_token)
  end

  def logout
    json_response({ message: 'Logged out successfully' })
  end

  private

  def auth_params
    params.permit(:email, :password)
  end
end