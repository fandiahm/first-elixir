# Exercise 1 — Basic spawn
# Spawn a process that prints "Hello from Fandi's process!" and verify you get a PID back.

pid = spawn(fn -> IO.puts("Hello from Fandi's process!") end)
IO.inspect(pid)

# Exercise 2 — Send to self
# Send yourself three messages: {:msg, "one"}, {:msg, "two"}, {:msg, "three"}. Use receive to print each one. You'll need three separate receive blocks (or a loop).

send(self(), {:msg, "one"})
send(self(), {:msg, "two"})
send(self(), {:msg, "three"})

receive do
  {:msg, "one"} -> IO.puts("Got message: one")
end

receive do
  {:msg, "two"} -> IO.puts("Got message: two")
end

receive do
  {:msg, "three"} -> IO.puts("Got message: three")
end

# Exercise 3 — Echo server
# Build a module Echo with a start/0 function that spawns a listener process. The listener should:

# On {:echo, msg} — print "Echo: #{msg}" and keep listening
# On :stop — print "Echo stopped." and exit

defmodule Echo do
  def start do
    spawn(fn -> listen() end)
  end

  defp listen do
    receive do
      {:echo, from, msg} ->
        IO.puts("Echo: #{msg}")
        send(from, {:reply, msg})
        listen()
      :stop ->
        IO.puts("Echo stopped.")
    end
  end
end

pid2 = Echo.start()
send(pid2, {:echo, "hello"})
send(pid2, {:echo, "Elixir"})
send(pid2, :stop)

pid3 = Echo.start()

send(pid3, {:echo, self(), "hello"})
receive do
  {:reply, msg} -> IO.puts("Got back: #{msg}")
end

send(pid3, {:echo, self(), "Elixir"})
receive do
  {:reply, msg} -> IO.puts("Got back: #{msg}")
end

send(pid3, :stop)
