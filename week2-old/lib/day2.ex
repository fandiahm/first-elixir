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

  def start_link do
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
