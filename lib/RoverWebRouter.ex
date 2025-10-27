defmodule Rover.Web.Router do
  use Plug.Router
  use Plug.ErrorHandler
  require Logger

  plug(Plug.Parsers, parsers: [:json], json_decoder: Poison)
  plug(:match)
  plug(:dispatch)

  get "/ping" do
    send_resp(conn, 200, Poison.encode!(%{message: "pong"}))
  end

  post "/rover" do
    %{"name" => name, "x" => x, "y" => y, "d" => d} = conn.body_params
    direction = String.to_atom(d)

    case RoverSupervisor.create_rover(name, x, y, direction) do
      {:ok, _} ->
        send_resp(conn, 201, Poison.encode!(%{message: "created rover #{name}"}))

      {:error, {:already_started, _}} ->
        send_resp(conn, 400, Poison.encode!(%{message: "rover already exist"}))
    end
  end

  post "/command" do
    %{"name" => name, "command" => command} = conn.body_params
    Rover.send_command(name, String.to_atom(command))

    send_resp(conn, 204, "")
  end

  match(_) do
    send_resp(conn, 404, "")
  end

  defp handle_errors(conn, %{kind: kind, reason: reason, stack: stack}) do
    Logger.error("#{kind}: #{inspect(reason)}")
    Logger.error(Exception.format_stacktrace(stack))

    send_resp(
      conn,
      conn.status,
      Poison.encode!(%{
        error: "Something went wrong"
      })
    )
  end
end
