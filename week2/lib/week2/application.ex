defmodule Week2.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Week2.Repo,
      {Counter, 0},   # Starts a worker by calling: Week2.Worker.start_link(arg)
      Stack,          # {Week2.Worker, arg}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Week2.Supervisor]
    Supervisor.start_link(children, opts)
  end
end

defmodule Counter do
  use GenServer

  # --- Client API (public, called from outside) ---

  def start_link(initial) do
    GenServer.start_link(__MODULE__, initial, name: __MODULE__)
  end

  def increment do
    GenServer.cast(__MODULE__, :increment)
  end

  def value do
    GenServer.call(__MODULE__, :value)
  end

  # --- Server callbacks (private, called by the GenServer runtime) ---

  @impl true
  def init(initial) do
    {:ok, initial}  # initial state
  end

  @impl true
  def handle_cast(:increment, state) do
    {:noreply, state + 1}
  end

  @impl true
  def handle_call(:value, _from, state) do
    {:reply, state, state}  # {reply_value, new_state}
  end
end

defmodule Stack do
  use GenServer

  # --- Client API (public, called from outside) ---

  def start_link(_opts) do   # accepts the arg, ignores it
    GenServer.start_link(__MODULE__, [], name: __MODULE__)
  end

  def push(item) do
    GenServer.cast(__MODULE__, {:push, item})
  end

  def pop do
    GenServer.call(__MODULE__, :pop)
  end

  def peek do
    GenServer.call(__MODULE__, :peek)
  end

  # --- Server callbacks (private, called by the GenServer runtime) ---

  @impl true
  def init(initial) do
    {:ok, initial}  # initial state
  end

  @impl true
  def handle_cast({:push, item}, state) do
    {:noreply, [item | state]}
  end

  @impl true
  def handle_call(:pop, _from, [top | rest]) do
    {:reply, top, rest}
  end

  @impl true
  def handle_call(:pop, _from, []) do
    {:reply, {:error, :empty}, []}
  end

  @impl true
  def handle_call(:peek, _from, [top | _] = state) do
    {:reply, top, state}
  end

  @impl true
  def handle_call(:peek, _from, []) do
    {:reply, {:error, :empty}, []}
  end
end
