# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
  include ResponseRendererex
  respond_to :json
  before_action :validate_create_params!, only: [:create]

  # POST /resource/sign_in
  def create
    user = User.find_by(email: sign_in_params[:email])
    if user.present?
      super
    else
      render_not_found
    end
  end

  # DELETE /resource/sign_out
  # def destroy; end

  protected

  def respond_with(resource, _opts = {})
    render_success(
      message: I18n.t('devise.sessions.signed_in'),
      data: UserSerializer.new(resource).serializable_hash[:data][:attributes]
    )
  end

  private

  def sign_in_params
    params.require(:user).permit(:email, :password)
  end

  def validate_create_params!
    param!(:user, Hash, required: true, blank: false) do |user_param|
      user_param.param!(:email, String, required: true, blank: false)
      user_param.param!(:password, String, required: true, blank: false)
    end
  end
end
