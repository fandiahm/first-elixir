# A simple in-memory task manager
# Support these operations:

# TaskManager.new()
# => []  — empty task list

# TaskManager.add(tasks, "Buy groceries")
# => [%{id: 1, title: "Buy groceries", status: :pending}]

# TaskManager.complete(tasks, 1)
# => [%{id: 1, title: "Buy groceries", status: :done}]

# TaskManager.list_pending(tasks)
# => [%{id: 1, ...}]  — only pending tasks

# TaskManager.summary(tasks)
# => %{total: 3, pending: 2, done: 1}

defmodule TaskManager do
  def new do
    []
  end

  def add(tasks, title) do
    id = length(tasks) + 1
    task = %{id: id, title: title, status: :pending}
    tasks ++ [task]
  end

  def complete(tasks, id) do
    Enum.map(tasks, fn task ->
      if task.id == id do
        %{task | status: :done}
      else
        task
      end
    end)
  end

  def list_pending(tasks) do
    Enum.filter(tasks, fn task -> task.status == :pending end)
  end

  def summary(tasks) do
    total = length(tasks)
    pending = Enum.count(tasks, fn task -> task.status == :pending end)
    done = Enum.count(tasks, fn task -> task.status == :done end)

    %{total: total, pending: pending, done: done}
  end

  def summary(tasks) do
    total = length(tasks)
    pending = Enum.count(tasks, fn task -> task.status == :pending end)
    done = Enum.count(tasks, fn task -> task.status == :done end)

    %{total: total, pending: pending, done: done}
  end
end
