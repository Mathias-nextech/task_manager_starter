class ProjectsController < ApplicationController
  # TODO EXO-03 : Ce controleur est accessible sans etre connecte. Corrige ce probleme.
  before_action :set_project, only: [:show, :edit, :update, :destroy]

  def index
    # TODO EXO-03 : Tous les projets sont visibles par tout le monde. Un utilisateur ne devrait voir que les siens.
    @projects = Project.all
  end

  def show; end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)
    if @project.save
      redirect_to @project, notice: "Projet cree avec succes."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @project.update(project_params)
      redirect_to @project, notice: "Projet mis a jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project.destroy
    redirect_to projects_path, notice: "Projet supprime."
  end

  private

  def set_project
    # TODO EXO-03 : Cette methode a un probleme de securite. Un utilisateur peut acceder aux projets des autres. Utilise un scope via current_user pour corriger.
    @project = Project.find(params[:id])
  end

  def project_params
    params.require(:project).permit(:name, :description)
  end
end
