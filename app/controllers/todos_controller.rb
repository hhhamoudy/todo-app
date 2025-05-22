class TodosController < ApplicationController
  before_action :set_todo, only: %i[ show edit update destroy ]
  before_action :track_page_visits
  before_action :set_last_visit

  def index
    session[:visit_count] ||= 0
    session[:visit_count] += 1
    @visit_count = session[:visit_count]
    @todos = Todo.all
  end

  def show
  end

  def new
    @todo = Todo.new
  end


  def edit
  end

  def create
    @todo = Todo.new(todo_params)

    respond_to do |format|
      if @todo.save
        format.html { redirect_to @todo, notice: "Todo was successfully created." }
        format.json { render :show, status: :created, location: @todo }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @todo.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @todo.update(todo_params)
        format.html { redirect_to @todo, notice: "Todo was successfully updated." }
        format.json { render :show, status: :ok, location: @todo }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @todo.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @todo.destroy!

    respond_to do |format|
      format.html { redirect_to todos_path, status: :see_other, notice: "Todo was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    
    def set_last_visit
      session[:last_visit] = Time.now
      @last_visit = session[:last_visit]
    end

    def set_todo
      @todo = Todo.find(params[:id])
    end

    def todo_params
      params.expect(todo: [ :title, :description, :status ])
    end

    def track_page_visits
      page_path = request.path
      session[:page_visits][page_path] ||= 0
      session[:page_visits][page_path] += 1

      # 5. Store the updated count for this page in a variable the view can see
      @current_page_visits = session[:page_visits][page_path]
    end
end
