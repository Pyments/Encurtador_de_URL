class LinksController < ApplicationController
  before_action :authenticate_user!

  def index
    @links = current_user.links.order(created_at: :desc)
  end

  def new
    @link = Link.new
  end

  def create
    @link = current_user.links.build(link_params)

    if @link.save
      redirect_to links_path, notice: "Link criado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @link = current_user.links.find(params[:id])
    @link.destroy
    redirect_to links_path, notice: "Link excluído com sucesso!"
  end

  private

  def link_params
    params.require(:link).permit(:original_url)
  end
end
