# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!

defmodule StoneRemovalGame do
  @spec can_alice_win(n :: integer) :: boolean
  def can_alice_win(n) do
    Enum.reduce_while(10..0//-1, n, fn stones, remaining ->

    if stones > remaining do
      {:halt, rem(stones, 2) == 1}
    else
      {:cont, remaining - stones}
    end
  end)
  end
end
