defmodule Absinthe.Middleware.BatchOptsCollisionDstTest do
  use ExUnit.Case, async: true
  alias Absinthe.Middleware.Batch

  def load(_, ids), do: Map.new(ids, &{&1, "user_#{&1}"})

  test "fields sharing a batch_fun with different batch_opts each receive their own batch results" do
    exec = Batch.before_resolution(%{acc: %{}})
    key = {__MODULE__, :load}

    r1 = Batch.call(%Absinthe.Resolution{state: :unresolved, acc: exec.acc, middleware: []}, {key, 1, fn m -> {:ok, Map.get(m, 1)} end, [timeout: 1_000]})
    r2 = Batch.call(%Absinthe.Resolution{state: :unresolved, acc: r1.acc, middleware: []}, {key, 2, fn m -> {:ok, Map.get(m, 2)} end, [timeout: 5_000]})

    exec2 = Batch.after_resolution(%{acc: r2.acc})
    [{Batch, cfg1}] = r1.middleware
    [{Batch, cfg2}] = r2.middleware

    out1 = Batch.call(%{r1 | acc: exec2.acc, middleware: []}, cfg1)
    out2 = Batch.call(%{r2 | acc: exec2.acc, middleware: []}, cfg2)

    assert out1.value == "user_1"
    assert out2.value == "user_2"
  end
end
