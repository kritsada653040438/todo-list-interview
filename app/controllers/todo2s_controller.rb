class Todo2sController < ApplicationController
  before_action :set_todo2, only: %i[ show edit update destroy ]

  # GET /todo2s or /todo2s.json
  def index
    @todo2s = Todo2.all
    @todo2s_first_of_five = Todo2.all.limit(5).order(created_at: :desc)
  end

  # GET /todo2s/1 or /todo2s/1.json
  def show
  end

  # GET /todo2s/new
  def new
    @todo2 = Todo2.new
  end

  # GET /todo2s/1/edit
  def edit
  end

  # POST /todo2s or /todo2s.json
  def create
    @todo2 = Todo2.new(todo2_params)

    respond_to do |format|
      if @todo2.save
        format.html { redirect_to @todo2, notice: "Todo2 was successfully created." }
        format.json { render :show, status: :created, location: @todo2 }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @todo2.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /todo2s/1 or /todo2s/1.json
  def update
    respond_to do |format|
      if @todo2.update(todo2_params)
        format.html { redirect_to @todo2, notice: "Todo2 was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @todo2 }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @todo2.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /todo2s/1 or /todo2s/1.json
  def destroy
    @todo2.destroy!

    respond_to do |format|
      format.html { redirect_to todo2s_path, notice: "Todo2 was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_todo2
      @todo2 = Todo2.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def todo2_params
      params.expect(todo2: [ :todo, :explan, :pass ])
    end
end
