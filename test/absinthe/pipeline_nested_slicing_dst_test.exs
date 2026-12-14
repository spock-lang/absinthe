defmodule Absinthe.PipelineNestedSlicingDstTest do
  use ExUnit.Case, async: true
  alias Absinthe.Pipeline

  test "before/2, upto/2, insert_before/3, and insert_after/3 handle nested pipelines accurately" do
    nested = [[A, B], [C, D]]

    assert_raise RuntimeError, ~r/Could not find phase/, fn ->
      Pipeline.before(nested, :missing)
    end

    assert Pipeline.upto(nested, C) == [A, B, C]
    assert Pipeline.insert_before(nested, C, X) == [A, B, X, C, D]
    assert Pipeline.insert_after(nested, B, X) == [A, B, X, C, D]
  end
end
