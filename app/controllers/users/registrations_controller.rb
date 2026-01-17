# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  include ResponseRenderer
  respond_to :json
  before_action :validate_action_params!, only: [:create, :update]

  # POST /resource
  # def create; end

  # PUT /resource
  # def update; end

  # DELETE /resource
  # def destroy; end

  protected

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render_success(
        message: I18n.t('devise.registrations.signed_up'),
        data: UserSerializer.new(resource).serializable_hash[:data][:attributes]
      )
    else
      render_unprocessable_entity(
        message: resource.errors.full_messages.join(', '),
      )
    end
  end

  private

  def validate_action_params!
    param!(:user, Hash, required: true, blank: false) do |user_param|
      user_param.param!(:email, String, required: true, blank: false)
      user_param.param!(:password, String, required: true, blank: false)
    end
  end

  def sign_up_params
    params.require(:user).permit(:email, :password)
  end

  def account_update_params
    params.require(:user).permit(:email, :password)
  end
end
