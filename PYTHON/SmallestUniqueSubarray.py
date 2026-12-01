#
# @version PYTHON 3
# @author MARIO SAM <eu@mariosam.com.br>
# @see I would love to work with you instead solving web code tests: hire me!
#
class SmallestUniqueSubarray:
    def smallestUniqueSubarray(self, nums: List[int]) -> int:
        n = len(nums)

        def check(l: int) -> bool:
            counts = {}
            unique = 0
            def add(h: int) -> None:
                nonlocal unique
                counts[h] = counts.get(h, 0) + 1
                if counts[h] == 1:
                    unique += 1
                elif counts[h] == 2:
                    unique -= 1
            base = 131
            mod = (1 << 31) - 1
            h = 0
            pow = 1
            for i in range(l):
                pow = pow * base % mod
                h = (h * base + nums[i]) % mod
            add(h)
            for i in range(l, n):
                h = (h * base - nums[i - l] * pow % mod + mod + nums[i]) % mod
                add(h)
            return unique > 0
        low, high = 1, n

        while low < high:
            mid = (low + high) // 2
            if check(mid):
                high = mid
            else:
                low = mid + 1
        return low
