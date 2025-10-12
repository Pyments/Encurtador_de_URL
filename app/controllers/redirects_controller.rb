class RedirectsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def show
    @link = Link.find_by!(short_code: params[:short_code])
    @link.increment!(:clicks)
    redirect_to @link.original_url, allow_other_host: true
  end
end
