# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!

defmodule MinimumAverageDifference do
  @spec minimum_average_difference(nums :: [integer]) :: integer
  def minimum_average_difference(nums) do
    n = length(nums)
    total = Enum.sum(nums)

    nums
    |> Enum.with_index()
    |> Enum.reduce({0, total, -1, :infinity}, fn {num, i},
                                                    {left_sum, right_sum, ans, min_diff} ->
        left_sum = left_sum + num
        right_sum = right_sum - num
        left_avg = div(left_sum, i + 1)

        right_avg =
        if i < n - 1 do
            div(right_sum, n - 1 - i)
        else
            0
        end
        curr_diff = abs(left_avg - right_avg)

        if curr_diff < min_diff do
        {left_sum, right_sum, i, curr_diff}
        else
        {left_sum, right_sum, ans, min_diff}
        end
    end)
    |> elem(2)
  end
end
