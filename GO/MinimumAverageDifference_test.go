/**
 * @version GO 1.27.3
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ go test -timeout 999999s -run TestMinimumAverageDifference
 */
package GO

import (
	"reflect"
	"testing"
)

func TestMinimumAverageDifference(t *testing.T) {
	tables := []struct {
		want int
		nums []int
	}{
		{3, []int{2, 5, 3, 9, 5, 3}},
		{0, []int{0}},
	}

	for _, table := range tables {
		got := minimumAverageDifference(table.nums)

		if !reflect.DeepEqual(got, table.want) {
			t.Errorf("Waiting for this %d but the return was this: %d", table.want, got)
		}
	}
}
