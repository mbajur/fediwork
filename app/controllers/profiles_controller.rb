class ProfilesController < ApplicationController
  before_action :authenticate_user!, except: [ :show ]
  before_action :set_profile, only: %i[ show edit update destroy ]

  # GET /profiles or /profiles.json
  def index
    @profiles = current_user.profiles.all
    render Views::Profiles::Index.new(profiles: @profiles)
  end

  # GET /profiles/1 or /profiles/1.json
  def show
    render Views::Profiles::Show.new(profile: @profile)
  end

  # GET /profiles/new
  def new
    @profile = Profile.new
    render Views::Profiles::New.new(profile: @profile)
  end

  # GET /profiles/1/edit
  def edit
    @profile = current_user.profiles.find_by_slug!(params[:id])
    render Views::Profiles::EditBasic.new(profile: @profile)
  end

  def edit_header
    @profile = current_user.profiles.find_by_slug!(params[:id])
    render Views::Profiles::EditHeader.new(profile: @profile)
  end

  # POST /profiles or /profiles.json
  def create
    @profile = Profile.new(profile_params)
    @profile.user = current_user

    respond_to do |format|
      if @profile.save
        format.html { redirect_to @profile, notice: "Profile was successfully created." }
        format.json { render :show, status: :created, location: @profile }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @profile.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /profiles/1 or /profiles/1.json
  def update
    @profile = current_user.profiles.find_by_slug!(params[:id])

    resolved_ids = Array((profile_params[:skill_ids] || "").split(",")).compact_blank.map do |id|
      Skill.find_by(id: id)&.id || Skill.find_or_create_by!(name: id).id
    end

    respond_to do |format|
      if @profile.update(profile_params.merge(skill_ids: resolved_ids))
        format.html { redirect_to @profile, notice: "Profile was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @profile }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @profile.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /profiles/1 or /profiles/1.json
  def destroy
    @profile = current_user.profiles.find_by_slug!(params[:id])
    @profile.destroy!

    respond_to do |format|
      format.html { redirect_to profiles_path, notice: "Profile was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_profile
      @profile = Profile.find_by_slug!(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def profile_params
      params.expect(profile: [ :displayname, :location, :timezone, :name, :slug, :description, :photo, :skill_ids ])
    end
end
