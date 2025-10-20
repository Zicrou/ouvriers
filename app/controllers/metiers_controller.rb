class MetiersController < ApplicationController
  before_action :set_metier, only: %i[ show edit update destroy ]

  # GET /metiers or /metiers.json
  def index
    @metiers = Metier.all
  end

  # GET /metiers/1 or /metiers/1.json
  def show
  end

  # GET /metiers/new
  def new
    @metier = Metier.new
  end

  # GET /metiers/1/edit
  def edit
  end

  # POST /metiers or /metiers.json
  def create
    @metier = Metier.new(metier_params)

    respond_to do |format|
      if @metier.save
        format.html { redirect_to @metier, notice: "Metier was successfully created." }
        format.json { render :show, status: :created, location: @metier }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @metier.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /metiers/1 or /metiers/1.json
  def update
    respond_to do |format|
      if @metier.update(metier_params)
        format.html { redirect_to @metier, notice: "Metier was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @metier }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @metier.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /metiers/1 or /metiers/1.json
  def destroy
    @metier.destroy!

    respond_to do |format|
      format.html { redirect_to metiers_path, notice: "Metier was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_metier
      @metier = Metier.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def metier_params
      params.fetch(:metier, {})
    end
end
