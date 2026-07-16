class CatalogController < ApplicationController
  def index
    @makers = Maker.includes(:products).order(:name)
  end
end
