#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
#
class MinimumAverageDifference:
    def minimumAverageDifference(self, nums: list[int]) -> int:
        n = len(nums)
        prefix_sum = [0] * (n + 1)
        suffix_sum = [0] * (n + 1)
        ans = -1
        min_diff = float('inf')

        for i in range(n):
            prefix_sum[i + 1] = prefix_sum[i] + nums[i]

        for i in range(n - 1, -1, -1):
            suffix_sum[i] = suffix_sum[i + 1] + nums[i]

        for i in range(n):
            left_average = prefix_sum[i + 1] // (i + 1)
            right_average = suffix_sum[i + 1]

            if i != n - 1:
                right_average //= (n - 1 - i)
            curr_difference = abs(left_average - right_average)

            if curr_difference < min_diff:
                min_diff = curr_difference
                ans = i
        return ans
