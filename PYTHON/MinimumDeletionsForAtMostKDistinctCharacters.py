#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
#
class MinimumDeletionsForAtMostKDistinctCharacters:
    def minDeletion(self, s: str, k: int) -> int:
        cnt = [0] * 26

        for c in s:
            cnt[ord(c) - ord('a')] += 1
        cnt.sort()
        ans = 0

        for i in range(26 - k):
            ans += cnt[i]
        return ans
