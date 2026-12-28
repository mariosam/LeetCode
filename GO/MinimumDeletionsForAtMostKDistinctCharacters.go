/**
 * @version GO 1.27.3
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
package GO

import "sort"

func minDeletion(s string, k int) int {
	cnt := make([]int, 26)

	for _, c := range s {
		cnt[c-'a']++
	}
	sort.Ints(cnt)
	ans := 0

	for i := 0; i+k < 26; i++ {
		ans += cnt[i]
	}
	return ans
}
