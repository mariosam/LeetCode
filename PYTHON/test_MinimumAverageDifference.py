#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ python3 test_MinimumAverageDifference.py -v
#
import unittest
from MinimumAverageDifference import MinimumAverageDifference

class TestMinimumAverageDifference(unittest.TestCase):
    def setUp(self) -> None:
        self.solver = MinimumAverageDifference()

    def test_minimumAverageDifference(self) -> None:
        cases = [
            (3, [2,5,3,9,5,3]),
            (0, [0]),
        ]

        for want, nums in cases:
            with self.subTest(nums=nums):
                got = self.solver.minimumAverageDifference(nums)
                self.assertEqual( got, want, f"Waiting for this {want} but the return was this: {got}",)

if __name__ == "__main__":
    unittest.main()
