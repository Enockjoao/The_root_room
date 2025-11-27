class MysteriesController < ApplicationController
  before_action :set_mystery, only: %i[ show edit update destroy ]

  # GET /mysteries or /mysteries.json
  def index
    @mysteries = Mystery.all
  end

  # GET /mysteries/1 or /mysteries/1.json
  def show
  end

  # GET /mysteries/new
  def new
    @mystery = Mystery.new
  end

  # GET /mysteries/1/edit
  def edit
  end

  # POST /mysteries or /mysteries.json
  def create
    @mystery = Mystery.new(mystery_params)

    respond_to do |format|
      if @mystery.save
        format.html { redirect_to @mystery, notice: "Mystery was successfully created." }
        format.json { render :show, status: :created, location: @mystery }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @mystery.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /mysteries/1 or /mysteries/1.json
  def update
    respond_to do |format|
      if @mystery.update(mystery_params)
        format.html { redirect_to @mystery, notice: "Mystery was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @mystery }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @mystery.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /mysteries/1 or /mysteries/1.json
  def destroy
    @mystery.destroy!

    respond_to do |format|
      format.html { redirect_to mysteries_path, notice: "Mystery was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_mystery
      @mystery = Mystery.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def mystery_params
      params.expect(mystery: [ :title, :description, :difficulty_level, :book_id, :user_id ])
    end
end
