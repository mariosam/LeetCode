/**
 * @version GO 1.27.3
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
package GO

import "math"

func minimumAverageDifference(nums []int) int {
	n := len(nums)
	prefixSum := make([]int64, n+1)
	suffixSum := make([]int64, n+1)
	ans := -1
	minDiff := int64(math.MaxInt64)

	for i := 0; i < n; i++ {
		prefixSum[i+1] = prefixSum[i] + int64(nums[i])
	}

	for i := n - 1; i >= 0; i-- {
		suffixSum[i] = suffixSum[i+1] + int64(nums[i])
	}

	for i := 0; i < n; i++ {
		leftAverage := prefixSum[i+1] / int64(i+1)
		rightAverage := suffixSum[i+1]

		if i != n-1 {
			rightAverage /= int64(n - 1 - i)
		}
		currDifference := leftAverage - rightAverage

		if currDifference < 0 {
			currDifference = -currDifference
		}

		if currDifference < minDiff {
			minDiff = currDifference
			ans = i
		}
	}
	return ans
}
