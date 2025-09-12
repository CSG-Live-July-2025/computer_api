class ComputersController < ApplicationController
  def index
    computers = Computer.all

    render json: computers
  end

  def show
    computer = Computer.find(params[:id])

    render json: computer
  end

  def create
    computer = Computer.create(
      size: params[:size],
      brand: params[:brand],
      model: params[:model]
    )

    render json: computer
  end

  def update
    computer = Computer.find(params[:id])

    computer.update(
      size: params[:size] || computer.size,
      brand: params[:brand] || computer.brand,
      model: params[:model] || computer.model
    )

    render json: computer
  end

  def destroy
    computer = Computer.find(params[:id])

    computer.destroy

    render json: { message: "Computer deleted... " }
  end  
end
