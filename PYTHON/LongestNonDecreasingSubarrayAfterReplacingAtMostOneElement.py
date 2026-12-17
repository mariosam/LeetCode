#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
#
class LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement:
    def longestSubarray(self, nums: List[int]) -> int:
        n = len(nums)
        dp = [[0, 0] for _ in range(n)]
        dp[0] = [1, 1]
        ans = 1

        for i in range(1, n):
            if nums[i] >= nums[i - 1]:
                dp[i][0] = dp[i - 1][0] + 1
                dp[i][1] = dp[i - 1][1] + 1
            else:
                dp[i][0] = 1

            if i >= 2 and nums[i] >= nums[i - 2]:
                dp[i][1] = max(dp[i][1], dp[i - 2][0] + 2)
            else:
                dp[i][1] = max(2, dp[i][1])
            ans = max(ans, dp[i - 1][0] + 1, dp[i][1])

        return ans
