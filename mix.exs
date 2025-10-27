defmodule Rovex.MixProject do
  use Mix.Project

  def project do
    [
      app: :rovex,
      version: "0.1.0",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      mod: {Rover.Application, []},
      extra_applications: [:logger, :eex, :wx, :observer, :runtime_tools]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:poison, "~> 6.0"},
      {:plug, "~> 1.18"},
      {:plug_cowboy, "~> 2.0"}
    ]
  end
end
