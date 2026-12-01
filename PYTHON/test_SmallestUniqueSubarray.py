#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ python3 test_SmallestUniqueSubarray.py -v
#
import unittest
from SmallestUniqueSubarray import SmallestUniqueSubarray

class TestSmallestUniqueSubarray(unittest.TestCase):
    def setUp(self) -> None:
        self.solver = SmallestUniqueSubarray()

    def test_smallest_unique_subarray(self) -> None:
        cases = [
            (3, [3, 3, 3]),
            (1, [2, 1, 2, 3, 3]),
            (2, [1, 1, 2, 2, 1]),
        ]

        for want, nums in cases:
            with self.subTest(nums=nums):
                got = self.solver.smallestUniqueSubarray(nums)
                self.assertEqual( got, want, f"Waiting for this {want} but the return was this: {got}",)

if __name__ == "__main__":
    unittest.main()
