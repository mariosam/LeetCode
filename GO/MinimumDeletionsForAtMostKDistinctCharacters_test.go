/**
 * @version GO 1.27.3
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ go test -timeout 999999s -run TestMinimumDeletionsForAtMostKDistinctCharacters
 */
package GO

import (
	"reflect"
	"testing"
)

func TestMinimumDeletionsForAtMostKDistinctCharacters(t *testing.T) {
	tables := []struct {
		want int
		s    string
		k    int
	}{
		{1, "abc", 2},
		{0, "aabb", 2},
		{2, "yyyzz", 1},
	}

	for _, table := range tables {
		got := minDeletion(table.s, table.k)

		if !reflect.DeepEqual(got, table.want) {
			t.Errorf("Waiting for this %d but the return was this: %d", table.want, got)
		}
	}
}
