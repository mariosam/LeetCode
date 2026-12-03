#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ python3 test_StoneRemovalGame.py -v
#
import unittest
from StoneRemovalGame import StoneRemovalGame

class TestStoneRemovalGame(unittest.TestCase):
    def setUp(self) -> None:
        self.solver = StoneRemovalGame()

    def test_canAliceWin(self) -> None:
        cases = [
            (True, 12),
            (False, 1),
        ]

        for want, nums in cases:
            with self.subTest(nums=nums):
                got = self.solver.canAliceWin(nums)
                self.assertEqual( got, want, f"Waiting for this {want} but the return was this: {got}",)

if __name__ == "__main__":
    unittest.main()
