# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ mix test test/SmallestUniqueSubarray_test.exs
# $ elixir SmallestUniqueSubarray_test.exs

# 1. Inicializa o framework de testes no escopo global
ExUnit.start()

# 2. Carrega o arquivo da regra de negocio (assumindo que esta na mesma pasta)
Code.require_file("SmallestUniqueSubarray.ex", __DIR__)

defmodule SmallestUniqueSubarrayTest do
  use ExUnit.Case, async: true

  alias SmallestUniqueSubarray

  test "longest subsequence with non-zero bitwise XOR" do
    # Test 1
    want = 3
    got = SmallestUniqueSubarray.smallest_unique_subarray([3, 3, 3])

    IO.puts("\nTest 1: retornou #{got} == esperado: #{want}")
    assert got == want

    # Test 2
    want = 1
    got = SmallestUniqueSubarray.smallest_unique_subarray([2, 1, 2, 3, 3])

    IO.puts("Test 2: retornou #{got} == esperado: #{want}")
    assert got == want

    # Test 3
    want = 2
    got = SmallestUniqueSubarray.smallest_unique_subarray([1, 1, 2, 2, 1])

    IO.puts("Test 2: retornou #{got} == esperado: #{want}")
    assert got == want
  end
end
