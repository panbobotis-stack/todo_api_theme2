require 'rails_helper'

RSpec.describe 'Users API', type: :request do
  # Ορίζουμε τα δεδομένα που θα στείλουμε (valid attributes)
  let(:valid_attributes) do 
    { 
      name: 'Panagiotis', 
      email: 'panos@test.com', 
      password: 'password123',
      password_confirmation: 'password123'
    } 
  end

  describe 'POST /signup' do
    context 'when the request is valid' do
      before { post '/signup', params: valid_attributes }

      it 'creates a user' do
        # Περιμένουμε ο server να απαντήσει με κωδικό 201 (Created)
        expect(response).to have_http_status(201)
      end

      it 'returns a success message' do
        # Περιμένουμε να μας επιστρέψει μήνυμα επιτυχίας
        expect(response.body).to include('Account created successfully')
      end
    end

    context 'when the request is invalid' do
      before { post '/signup', params: { name: 'Foobar' } }

      it 'returns status code 422' do
        # Αν λείπουν στοιχεία (π.χ. email), περιμένουμε λάθος (422)
        expect(response).to have_http_status(422)
      end
    end
  end
end