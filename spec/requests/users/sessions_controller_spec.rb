# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Users::SessionsController', type: :request do
  describe 'POST /login' do
    let(:user) { create(:user) }

    context 'when user exists' do
      it 'returns success' do
        post '/login', params: { user: { email: user.email, password: 'password' } }
        expect(response).to have_http_status(:ok)
      end
    end

    context 'when user does not exist' do
      it 'returns not found' do
        post '/login', params: { user: { email: 'nonexistent@example.com', password: 'password' } }
        expect(success_response).to(be_falsey)
        expect(error_response).to(eq('Not Found'))
      end
    end

    context 'when password is incorrect' do
      it 'returns not found' do
        post('/login', params: { user: { email: user.email, password: 'password1234' } })
        expect(success_response).to(be_falsey)
        expect(error_response).to(eq('Invalid Email or password.'))
      end
    end
  end
end
