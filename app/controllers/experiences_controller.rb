class ExperiencesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_experience, only: %i[ show edit update destroy ]

  # GET /experiences or /experiences.json
  def index
    @profile = find_profile
    @experiences = @profile.experiences.all
    render Views::Experiences::Index.new(profile: @profile, experiences: @experiences)
  end

  # GET /experiences/1 or /experiences/1.json
  # def show
  # end

  # GET /experiences/new
  def new
    @profile = find_profile
    @experience = @profile.experiences.new
    render Views::Experiences::New.new(experience: @experience)
  end

  # GET /experiences/1/edit
  def edit
    @profile = find_profile
    render Views::Experiences::Edit.new(experience: @experience)
  end

  # POST /experiences or /experiences.json
  def create
    @profile = find_profile
    @experience = @profile.experiences.new(experience_params)

    respond_to do |format|
      if @experience.save
        format.html { redirect_to profile_experiences_path(@profile), notice: "Experience was successfully created." }
        format.json { render :show, status: :created, location: profile_experiences_path(@profile) }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @experience.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /experiences/1 or /experiences/1.json
  def update
    @profile = find_profile

    respond_to do |format|
      if @experience.update(experience_params)
        format.html { redirect_to profile_experiences_path(@profile), notice: "Experience was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: profile_experiences_path(@profile) }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @experience.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /experiences/1 or /experiences/1.json
  def destroy
    @profile = find_profile
    @experience.destroy!

    respond_to do |format|
      format.html { redirect_to profile_experiences_path(@profile), notice: "Experience was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_experience
      @experience = Experience.find(params.expect(:id))
    end

    def find_profile
      Profile.find_by_slug!(params[:profile_id])
    end

    # Only allow a list of trusted parameters through.
    def experience_params
      params.expect(experience: [ :title, :employment_type, :organisation, :current, :started_month, :started_year, :location, :location_type, :description ])
    end
end
