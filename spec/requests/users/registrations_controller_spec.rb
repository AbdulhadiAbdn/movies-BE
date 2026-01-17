# frozen_string_literal: true

require 'rails_helper'

RSpec.describe(Users::RegistrationsController, type: :request) do
  describe 'POST /sign_up' do
    context 'when user is not signed up' do
      it 'returns success' do
        post('/sign_up', params: { user: { email: 'user@example.com', password: 'password' } })
        expect(success_response).to(be_truthy)
        expect(message_response).to(eq(I18n.t('devise.registrations.signed_up')))
      end
    end

    context 'when user is signed up' do
      it 'returns success' do
        create(:user, email: 'user@example.com')
        post('/sign_up', params: { user: { email: 'user@example.com', password: 'password' } })
        expect(success_response).to(be_falsey)
        expect(error_response).to(eq('Email has already been taken'))
      end
    end
  end
end
