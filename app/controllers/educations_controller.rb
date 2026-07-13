class EducationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_education, only: %i[ show edit update destroy ]

  # GET /educations or /educations.json
  def index
    @profile = find_profile
    @educations = Education.all
    render Views::Educations::Index.new(profile: @profile, educations: @educations)
  end

  # GET /educations/1 or /educations/1.json
  def show
    @profile = find_profile
    render Views::Educations::Show.new(profile: @profile, education: @education)
  end

  # GET /educations/new
  def new
    @profile = find_profile
    @education = @profile.educations.new
    render Views::Educations::New.new(profile: @profile, education: @education)
  end

  # GET /educations/1/edit
  def edit
    @profile = find_profile
    render Views::Educations::Edit.new(profile: @profile, education: @education)
  end

  # POST /educations or /educations.json
  def create
    @profile = find_profile
    @education = @profile.educations.new(education_params)

    respond_to do |format|
      if @education.save
        format.html { redirect_to profile_educations_path(@profile), notice: "Education was successfully created." }
        format.json { render :show, status: :created, location: profile_educations_path(@profile) }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @education.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /educations/1 or /educations/1.json
  def update
    @profile = find_profile

    respond_to do |format|
      if @education.update(education_params)
        format.html { redirect_to profile_educations_path(@profile), notice: "Education was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: profile_educations_path(@profile) }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @education.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /educations/1 or /educations/1.json
  def destroy
    @education.destroy!

    respond_to do |format|
      format.html { redirect_to profile_educations_path(@profile), notice: "Education was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    def find_profile
      @profile = Profile.find_by_slug!(params[:profile_id])
    end

    # Use callbacks to share common setup or constraints between actions.
    def set_education
      @education = Education.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def education_params
      params.require(:education).permit(:school, :started_year, :ended_year, :area_of_study, :description)
    end
end
