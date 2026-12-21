/**
 * @version GO 1.27.3
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
package GO

func longestSubarrayII(nums []int) int {
	n := len(nums)
	dp := make([][2]int, n)
	dp[0] = [2]int{1, 1}
	ans := 1

	for i := 1; i < n; i++ {
		if nums[i] >= nums[i-1] {
			dp[i][0] = dp[i-1][0] + 1
			dp[i][1] = dp[i-1][1] + 1
		} else {
			dp[i][0] = 1
		}

		if i >= 2 && nums[i] >= nums[i-2] {
			dp[i][1] = max(dp[i][1], dp[i-2][0]+2)
		} else {
			dp[i][1] = max(2, dp[i][1])
		}
		ans = max(ans, max(dp[i-1][0]+1, dp[i][1]))
	}
	return ans
}
