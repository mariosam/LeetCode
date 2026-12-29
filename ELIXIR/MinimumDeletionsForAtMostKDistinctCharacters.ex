# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!

defmodule MinimumDeletionsForAtMostKDistinctCharacters do
  @spec min_deletion(s :: String.t, k :: integer) :: integer
  def min_deletion(s, k) do
    cnt =
        s
        |> String.to_charlist()
        |> Enum.reduce(List.duplicate(0, 26), fn c, acc ->
        List.update_at(acc, c - ?a, &(&1 + 1))
        end)
        |> Enum.sort()
    cnt
    |> Enum.take(26 - k)
    |> Enum.sum()
  end
end
