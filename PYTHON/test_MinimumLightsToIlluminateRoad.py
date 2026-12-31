#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ python3 test_MinimumLightsToIlluminateRoad.py -v
#
import unittest
from MinimumLightsToIlluminateRoad import MinimumLightsToIlluminateRoad

class TestMinimumLightsToIlluminateRoad(unittest.TestCase):
    def setUp(self) -> None:
        self.solver = MinimumLightsToIlluminateRoad()

    def test_minimum_lights(self) -> None:
        cases = [
            (2, [0, 0, 0, 0]),
            (1, [0, 0, 0, 2, 0]),
        ]

        for want, nums in cases:
            with self.subTest(nums=nums):
                got = self.solver.minLights(nums)
                self.assertEqual( got, want, f"Waiting for this {want} but the return was this: {got}",)

if __name__ == "__main__":
    unittest.main()
