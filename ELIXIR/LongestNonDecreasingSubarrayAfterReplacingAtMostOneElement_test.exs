# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ elixir LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement_test.exs

# 1. Inicializa o framework de testes no escopo global
ExUnit.start()

# 2. Carrega o arquivo da regra de negocio (assumindo que esta na mesma pasta)
Code.require_file("LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.ex", __DIR__)

defmodule LongestNonDecreasingSubarrayAfterReplacingAtMostOneElementTest do
  use ExUnit.Case, async: true

  alias LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement

  test "Longest Non Decreasing Subarray After Replacing At Most One Element" do
    # Test 1
    want = 4
    got = LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.longest_subarray([1,2,3,1,2])

    IO.puts("\nTest 1: retornou #{got} == esperado: #{want}")
    assert got == want

    # Test 2
    want = 5
    got = LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.longest_subarray([2,2,2,2,2])

    IO.puts("Test 2: retornou #{got} == esperado: #{want}")
    assert got == want
  end
end
