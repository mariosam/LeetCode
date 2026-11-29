/**
 * @version GO 1.27.3
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
package GO

func smallestUniqueSubarray(nums []int) int {
	n := len(nums)
	check := func(l int) bool {
		counts := make(map[int]int, n-l+1)
		unique := 0
		add := func(h int) {
			counts[h]++
			if counts[h] == 1 {
				unique++
			} else if counts[h] == 2 {
				unique--
			}
		}
		const base, mod = 131, 1<<31 - 1
		h, pow := 0, 1
		for i := range l {
			pow = pow * base % mod
			h = (h*base + nums[i]) % mod
		}
		add(h)
		for i := l; i < n; i++ {
			h = (h*base - (nums[i-l])*pow%mod + mod + nums[i]) % mod
			add(h)
		}
		return unique > 0
	}
	low, high := 1, n
	for low < high {
		mid := (low + high) / 2
		if check(mid) {
			high = mid
		} else {
			low = mid + 1
		}
	}
	return low
}
