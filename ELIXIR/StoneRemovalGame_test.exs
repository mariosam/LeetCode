# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ mix test test/StoneRemovalGame_test.exs
# $ elixir StoneRemovalGame_test.exs

# 1. Inicializa o framework de testes no escopo global
ExUnit.start()

# 2. Carrega o arquivo da regra de negocio (assumindo que esta na mesma pasta)
Code.require_file("StoneRemovalGame.ex", __DIR__)

defmodule StoneRemovalGameTest do
  use ExUnit.Case, async: true

  alias StoneRemovalGame

  test "testing sum game" do
    # Test 1
    want = true
    got = StoneRemovalGame.can_alice_win( 12 )

    IO.puts("\nTest 1: retornou #{got} == esperado: #{want}")
    assert got == want

    # Test 2
    want = false
    got = StoneRemovalGame.can_alice_win( 1 )

    IO.puts("Test 2: retornou #{got} == esperado: #{want}")
    assert got == want
  end
end
