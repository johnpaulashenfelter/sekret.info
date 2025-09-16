class SeekritsController < ApplicationController
  before_action :require_authentication
  before_action :set_seekrit, only: %i[ show edit update destroy ]

  # GET /seekrits or /seekrits.json
  def index
    @seekrits = Seekrit.all
  end

  # GET /seekrits/1 or /seekrits/1.json
  def show
  end

  # GET /seekrits/new
  def new
    @seekrit = Seekrit.new
  end

  # GET /seekrits/1/edit
  def edit
  end

  # POST /seekrits or /seekrits.json
  def create
    @seekrit = Seekrit.new(seekrit_params)

    respond_to do |format|
      if @seekrit.save
        format.html { redirect_to @seekrit, notice: "Seekrit was successfully created." }
        format.json { render :show, status: :created, location: @seekrit }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @seekrit.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /seekrits/1 or /seekrits/1.json
  def update
    respond_to do |format|
      if @seekrit.update(seekrit_params)
        format.html { redirect_to @seekrit, notice: "Seekrit was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @seekrit }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @seekrit.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /seekrits/1 or /seekrits/1.json
  def destroy
    @seekrit.destroy!

    respond_to do |format|
      format.html { redirect_to seekrits_path, notice: "Seekrit was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_seekrit
      @seekrit = Current.user.seekrits.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def seekrit_params
      params.expect(seekrit: [ :title, :content ])
    end
end
