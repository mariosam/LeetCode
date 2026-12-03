#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
#
class StoneRemovalGame:
    def canAliceWin(self, n: int) -> bool:
        for stones in range(10, -1, -1):

            if stones > n:
                return stones % 2 == 1
            n -= stones
        raise ValueError()
