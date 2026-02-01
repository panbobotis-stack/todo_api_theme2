class AuthenticateUser
  def initialize(email, password)
    @email = email
    @password = password
  end

  # Αν τα στοιχεία είναι σωστά, επιστρέφει το Token
  def call
    JsonWebToken.encode(user_id: user.id) if user
  end

  private

  attr_reader :email, :password

  def user
    user = User.find_by(email: email)
    return user if user && user.authenticate(password)

    # Αν είναι λάθος, πετάει Error
    raise(ExceptionHandler::AuthenticationError, 'Invalid credentials')
  end
end