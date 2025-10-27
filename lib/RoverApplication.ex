defmodule Rover.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Registry, keys: :unique, name: Rover.Registry},
      {Plug.Cowboy, scheme: :http, plug: Rover.Web.Router, options: [port: 3000]},
      RoverSupervisor,
      {WorldMap, []}
    ]

    opts = [strategy: :one_for_one, name: Rover.RootSupervisor]
    Supervisor.start_link(children, opts)
  end
end
