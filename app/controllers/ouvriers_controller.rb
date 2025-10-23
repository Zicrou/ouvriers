class OuvriersController < ApplicationController
  before_action :set_ouvrier, only: %i[ show edit update destroy ]

  # GET /ouvriers or /ouvriers.json
  def index
    @page_title = "CiiLaaBokK"
    @liste_des_ouvriers = "Liste des ouvriers"
    @departements = Departement.all
    @regions = Region.all
    @metiers = Metier.all
    @domaines = Domaine.all
    @ouvriers = Ouvrier.order(created_at: :desc)
  end


  def filtered
    if params[:regionId].present?
      departements = Region.find(params[:regionId]).departements
      render json: departements
    elsif params[:domaineId].present?
      metiers = Domaine.find(params[:domaineId]).metiers
      render json: metiers
    else
      render json: []
    end
    # @region = params[:regionId]
    # @domaine = params[:domaineId]
    # if !@region.nil?
    #   @departements = Departement.where(region_id:@region)
    #   puts "region= "+ @region
    #   respond_to do |format|
    #     format.json { render json: @departements }
    #   end

    # elsif !@domaine.nil?
    #   @metiers = Metier.where(domaine_id:@domaine)
    #   puts "domaine= "+ @domaine
    #   respond_to do |format|
    #     format.json { render json: @metiers }
    #   end
    # end
    #render :index
    
  end

  def recherche
    @domaine = recherche_params.fetch(:domaine_id)
    @region = recherche_params.fetch(:region_id)
    @departement = recherche_params.fetch(:departement_id)
    #puts @departement
    @metier = recherche_params.fetch(:metier_id)
    if @domaine.empty? and @region.empty? and @departement.empty? and @metier.empty?
      @ouvriers = Ouvrier.all

    elsif !@domaine.empty? and @region.empty? and @departement.empty? and @metier.empty?
      @ouvriers = Ouvrier.filtrer_by_domaine(@domaine)

    elsif !@metier.empty? and @domaine.empty? and @region.empty? and @departement.empty?
      @ouvriers = Ouvrier.filtrer_by_metier(@metier)

    elsif !@region.empty? and @metier.empty? and @domaine.empty? and @departement.empty?
      @ouvriers = Ouvrier.filtrer_by_region(@region)

    elsif !@departement.empty? and @metier.empty? and @domaine.empty? and @region.empty?
      @ouvriers = Ouvrier.filtrer_by_departement(@departement)

    elsif @departement.empty? and !@metier.empty? and !@domaine.empty? and @region.empty?
      @ouvriers = Ouvrier.domaine_metier(@domaine, @metier)

    elsif !@region.empty? and !@departement.empty? and @metier.empty? and @domaine.empty?
      @ouvriers = Ouvrier.region_departement(@region, @departement)

    elsif @departement.empty? and @metier.empty? and !@domaine.empty? and !@region.empty?
      @ouvriers = Ouvrier.region_domaine(@region, @domaine)

    elsif @departement.empty? and !@metier.empty? and @domaine.empty? and !@region.empty?
      @ouvriers = Ouvrier.region_metier(@region, @metier)

    elsif !@departement.empty? and @metier.empty? and !@domaine.empty? and @region.empty?
      @ouvriers = Ouvrier.departement_domaine(@departement, @domaine)
    
    elsif !@departement.empty? and !@metier.empty? and @domaine.empty? and @region.empty?
      @ouvriers = Ouvrier.departement_metier(@departement, @metier)

    elsif !@departement.empty? and @metier.empty? and !@domaine.empty? and !@region.empty?
      @ouvriers = Ouvrier.region_departement_domaine(@region, @departement, @domaine)

    elsif !@departement.empty? and !@metier.empty? and @domaine.empty? and !@region.empty?
      @ouvriers = Ouvrier.region_departement_metier(@region, @departement, @metier)

    elsif !@departement.empty? and !@metier.empty? and @domaine.empty? and !@region.empty?
      @ouvriers = Ouvrier.departement_domaine_metier(@departement, @domaine, @metier)

    elsif !@departement.empty? and !@metier.empty? and !@domaine.empty? and !@region.empty?
      @ouvriers = Ouvrier.region_departement_domaine_metier(@region, @departement, @domaine, @metier)
    end
    @departements = Departement.all
    @metiers = Metier.all
    @domaine = ""
    @region = ""
    @departement = ""
    @metier = ""
    render :index
  end

  # GET /ouvriers/1 or /ouvriers/1.json
  def show
  end

  # GET /ouvriers/new
  def new
    @ouvrier = Ouvrier.new
    @departements = Departement.all
    @metiers = Metier.all
    @domaines = Domaine.all

    # if logged_in?(:respons_zone)
    #   @regions = Region.by_respons_zone(current_user.region_id)
    # else
      @regions = Region.all
    # end
  end

  # GET /ouvriers/1/edit
  def edit
    @departements = Departement.all
    @metiers = Metier.all
    @regions = Region.all
    @domaines = Domaine.all
  end

  # POST /ouvriers or /ouvriers.json
  def create
    @ouvrier = Ouvrier.new(ouvrier_params)
    @ouvrier.user_id = User::first.id #current_user.id

    
    respond_to do |format|
      if @ouvrier.save
        format.html { redirect_to @ouvrier, notice: "Ouvrier was successfully created." }
        format.json { render :show, status: :created, location: @ouvrier }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @ouvrier.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /ouvriers/1 or /ouvriers/1.json
  def update
    @ouvrier.user_id = User::first.id
    if @ouvrier.update(ouvrier_params)
      redirect_to @ouvrier, notice: 'Ouvrier was successfully updated.'
    else
      render :edit
    end
    # respond_to do |format|
    #   if @ouvrier.update(ouvrier_params)
    #     format.html { redirect_to @ouvrier, notice: "Ouvrier was successfully updated.", status: :see_other }
    #     format.json { render :show, status: :ok, location: @ouvrier }
    #   else
    #     format.html { render :edit, status: :unprocessable_entity }
    #     format.json { render json: @ouvrier.errors, status: :unprocessable_entity }
    #   end
    # end
  end

  # DELETE /ouvriers/1 or /ouvriers/1.json
  def destroy
    @ouvrier.destroy
    redirect_to ouvriers_url, notice: 'Ouvrier was successfully destroyed.'
    # @ouvrier.destroy!

    # respond_to do |format|
    #   format.html { redirect_to ouvriers_path, notice: "Ouvrier was successfully destroyed.", status: :see_other }
    #   format.json { head :no_content }
    # end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_ouvrier
      @ouvrier = Ouvrier.find(params.expect(:id))
    end

    def recherche_params
      params.require(:ouvrier).permit(:domaine_id, :region_id, :departement_id, :metier_id)
    end

    # Only allow a list of trusted parameters through.
    def ouvrier_params
      params.fetch(:ouvrier).permit(:nom, :prenom, :telephone, :telephone2, :adresse, :metier_id, :domaine_id, :region_id, :departement_id, :photocni, :photo, :numerocni, :user_id)
    end
end
