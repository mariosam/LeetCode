# @version Elixir 1.20.3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!

defmodule LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement do
  @spec longest_subarray(nums :: [integer]) :: integer
  def longest_subarray(nums) do
    nums
    |> Enum.with_index()
    |> Enum.reduce({nil, 0, 0, 0, 0}, fn {num, i},
                                        {prev_num, prev_prev0, prev0, prev1, ans} ->
        if i == 0 do
        {num, 0, 1, 1, 1}
        else
        curr0 =
            if num >= prev_num do
            prev0 + 1
            else
            1
            end

        curr1 =
            if num >= prev_num do
            prev1 + 1
            else
            0
            end

        curr1 =
            if i >= 2 and num >= elem(prev_prev0, 0) do
            max(curr1, elem(prev_prev0, 1) + 2)
            else
            max(curr1, 2)
            end
        curr_ans = max(ans, max(prev0 + 1, curr1))
        {num, {prev_num, prev0}, curr0, curr1, curr_ans}
        end
    end)
    |> elem(4)
  end
end
