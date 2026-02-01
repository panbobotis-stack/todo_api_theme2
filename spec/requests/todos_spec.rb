require 'rails_helper'

RSpec.describe 'Todos API', type: :request do
  # 1. Φτιάχνουμε έναν χρήστη και μερικά Todos για δοκιμή
  let!(:user) { User.create(name: 'Panos', email: 'panos@test.com', password: 'pass', password_confirmation: 'pass') }
  let!(:todos) { FactoryBot.create_list(:todo, 10, created_by: user.id) }
  let(:todo_id) { todos.first.id }

  # 2. Φτιάχνουμε το Token και τα Headers (για να περνάμε ως logged-in χρήστης)
  let(:token) { JsonWebToken.encode(user_id: user.id) }
  let(:headers) { { 'Authorization' => token } }

  # Test Suite για GET /todos
  describe 'GET /todos' do
    before { get '/todos', headers: headers }

    it 'returns todos' do
      expect(json).not_to be_empty
      expect(json.size).to eq(10)
    end

    it 'returns status code 200' do
      expect(response).to have_http_status(200)
    end
  end

  # Test Suite για POST /todos
  describe 'POST /todos' do
    let(:valid_attributes) { { title: 'Learn Vue.js', created_by: user.id } }

    context 'when the request is valid' do
      before { post '/todos', params: valid_attributes, headers: headers }

      it 'creates a todo' do
        expect(json['title']).to eq('Learn Vue.js')
      end

      it 'returns status code 201' do
        expect(response).to have_http_status(201)
      end
    end

    context 'when the request is invalid' do
      before { post '/todos', params: { title: nil }, headers: headers }

      it 'returns status code 422' do
        expect(response).to have_http_status(422)
      end
    end
  end

  # Test Suite για PUT /todos/:id
  describe 'PUT /todos/:id' do
    let(:valid_attributes) { { title: 'Shopping' } }

    context 'when the record exists' do
      before { put "/todos/#{todo_id}", params: valid_attributes, headers: headers }

      it 'updates the record' do
        expect(response.body).to be_empty
      end

      it 'returns status code 204' do
        expect(response).to have_http_status(204)
      end
    end
  end

  # Test Suite για DELETE /todos/:id
  describe 'DELETE /todos/:id' do
    before { delete "/todos/#{todo_id}", headers: headers }

    it 'returns status code 204' do
      expect(response).to have_http_status(204)
    end
  end
end