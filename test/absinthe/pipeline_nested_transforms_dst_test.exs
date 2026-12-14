defmodule Absinthe.PipelineNestedTransformsDstTest do
  use ExUnit.Case, async: true
  alias Absinthe.Pipeline

  test "without/2, replace/3, and reject/2 handle nested pipelines consistently with run/2" do
    nested = [[A, B], [C, D]]

    assert Pipeline.without(nested, B) == [A, C, D]
    assert Pipeline.replace(nested, B, X) == [A, X, C, D]
    assert Pipeline.reject(nested, ~r/B/) == [A, C, D]
  end
end
