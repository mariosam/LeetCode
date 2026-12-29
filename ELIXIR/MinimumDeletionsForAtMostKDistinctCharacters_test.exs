# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ mix test test/MinimumDeletionsForAtMostKDistinctCharacters_test.exs
# $ elixir MinimumDeletionsForAtMostKDistinctCharacters_test.exs

# 1. Inicializa o framework de testes no escopo global
ExUnit.start()

# 2. Carrega o arquivo da regra de negocio (assumindo que esta na mesma pasta)
Code.require_file("MinimumDeletionsForAtMostKDistinctCharacters.ex", __DIR__)

defmodule MinimumDeletionsForAtMostKDistinctCharactersTest do
  use ExUnit.Case, async: true

  alias MinimumDeletionsForAtMostKDistinctCharacters

  test "Minimum Deletions For At Most K Distinct Characters" do
    # Test 1
    want = 1
    got = MinimumDeletionsForAtMostKDistinctCharacters.min_deletion("abc", 2)

    IO.puts("\nTest 1: retornou #{got} == esperado: #{want}")
    assert got == want

    # Test 2
    want = 0
    got = MinimumDeletionsForAtMostKDistinctCharacters.min_deletion("aabb", 2)

    IO.puts("Test 2: retornou #{got} == esperado: #{want}")
    assert got == want

    # Test 3
    want = 2
    got = MinimumDeletionsForAtMostKDistinctCharacters.min_deletion("yyyzz", 1)

    IO.puts("Test 3: retornou #{got} == esperado: #{want}")
    assert got == want
  end
end
