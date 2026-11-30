# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!

defmodule SmallestUniqueSubarray do
  @spec smallest_unique_subarray(nums :: [integer]) :: integer
    def smallest_unique_subarray(nums) do
    nums = List.to_tuple(nums)
    n = tuple_size(nums)

    check = fn l ->
        base = 131
        mod = 2_147_483_647

        {h, pow} =
        Enum.reduce(0..(l - 1), {0, 1}, fn i, {hash, power} ->
            {
            rem(hash * base + elem(nums, i), mod),
            rem(power * base, mod)
            }
        end)

        counts = %{h => 1}

        {_hash, _counts, unique} =
        if l < n do
            Enum.reduce(l..(n - 1), {h, counts, 1}, fn i, {prev_hash, counts, unique} ->
            hash =
                rem(
                prev_hash * base -
                    rem(elem(nums, i - l) * pow, mod) +
                    mod + elem(nums, i),
                mod
                )

            count = Map.get(counts, hash, 0) + 1
            counts = Map.put(counts, hash, count)

            unique =
                cond do
                count == 1 -> unique + 1
                count == 2 -> unique - 1
                true -> unique
                end

            {hash, counts, unique}
            end)
        else
            {h, counts, 1}
        end

        unique > 0
    end

    binary_search(1, n, check)
    end

    defp binary_search(low, high, _check) when low >= high, do: low

    defp binary_search(low, high, check) do
    mid = div(low + high, 2)

    if check.(mid) do
        binary_search(low, mid, check)
    else
        binary_search(mid + 1, high, check)
    end
    end
end
