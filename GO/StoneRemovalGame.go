/**
 * @version GO 1.27.3
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
package GO

func canAliceWin(n int) bool {
	for stones := 10; stones >= 0; stones-- {
		if stones > n {
			return stones%2 == 1
		}
		n -= stones
	}
	panic("unreachable")
}
