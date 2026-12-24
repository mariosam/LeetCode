#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
# $ python3 test_MinimumDeletionsForAtMostKDistinctCharacters.py -v
#
import unittest
from MinimumDeletionsForAtMostKDistinctCharacters import MinimumDeletionsForAtMostKDistinctCharacters

class TestMinimumDeletionsForAtMostKDistinctCharacters(unittest.TestCase):
    def setUp(self) -> None:
        self.solver = MinimumDeletionsForAtMostKDistinctCharacters()

    def test_minDeletion(self) -> None:
        cases = [
            (1, "abc", 2),
            (0, "aabb", 2),
            (2, "yyyzz", 1),
        ]

        for want, s, k in cases:
            with self.subTest(s=s, k=k):
                got = self.solver.minDeletion(s, k)
                self.assertEqual( got, want, f"Waiting for this {want} but the return was this: {got}",)

if __name__ == "__main__":
    unittest.main()
