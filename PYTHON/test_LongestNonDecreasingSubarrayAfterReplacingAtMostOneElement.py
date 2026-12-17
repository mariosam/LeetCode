#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ python3 test_LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.py -v
#
import unittest
from LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement import LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement

class TestLongestNonDecreasingSubarrayAfterReplacingAtMostOneElement(unittest.TestCase):
    def setUp(self) -> None:
        self.solver = LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement()

    def test_smallest_unique_subarray(self) -> None:
        cases = [
            (4, [1,2,3,1,2]),
            (5, [2,2,2,2,2]),
        ]

        for want, nums in cases:
            with self.subTest(nums=nums):
                got = self.solver.longestSubarray(nums)
                self.assertEqual( got, want, f"Waiting for this {want} but the return was this: {got}",)

if __name__ == "__main__":
    unittest.main()
