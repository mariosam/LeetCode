/**
 * @version GO 1.27.3
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ go test -timeout 999999s -run TestLongestNonDecreasingSubarrayAfterReplacingAtMostOneElement
 */
package GO

import (
	"reflect"
	"testing"
)

func TestLongestNonDecreasingSubarrayAfterReplacingAtMostOneElement(t *testing.T) {
	tables := []struct {
		want int
		word []int
	}{
		{4, []int{1, 2, 3, 1, 2}},
		{5, []int{2, 2, 2, 2, 2}},
	}

	for _, table := range tables {
		got := longestSubarrayII(table.word)

		if !reflect.DeepEqual(got, table.want) {
			t.Errorf("Waiting for this %d but the return was this: %d", table.want, got)
		}
	}
}
