require 'rails_helper'

RSpec.describe 'Authentication', type: :request do
  # Σενάριο: Login Χρήστη
  describe 'POST /auth/login' do
    # 1. Δημιουργούμε έναν χρήστη στη βάση για να υπάρχει
    let!(:user) { User.create(name: 'Test User', email: 'test@user.com', password: 'password', password_confirmation: 'password') }
    
    # 2. Τα σωστά στοιχεία για login
    let(:valid_credentials) do
      {
        email: 'test@user.com',
        password: 'password'
      }
    end

    # 3. Τα λάθος στοιχεία για login
    let(:invalid_credentials) do
      {
        email: 'test@user.com',
        password: 'wrong_password'
      }
    end

    # Περίπτωση Επιτυχίας
    context 'When request is valid' do
      before { post '/auth/login', params: valid_credentials }

      it 'returns an authentication token' do
        # Ελέγχουμε αν η απάντηση περιέχει το 'auth_token'
        expect(json['auth_token']).not_to be_nil
      end
    end

    # Περίπτωση Αποτυχίας
    context 'When request is invalid' do
      before { post '/auth/login', params: invalid_credentials }

      it 'returns a failure message' do
        # Ελέγχουμε αν πήραμε λάθος (Unauthorized)
        expect(response).to have_http_status(:unauthorized)
        expect(response.body).to match(/Invalid credentials/)
      end
    end
  end
end