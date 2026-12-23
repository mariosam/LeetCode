/**
 * @version RUST 1.95.0
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ rustc --test MinimumDeletionsForAtMostKDistinctCharacters.rs -o /tmp/runner && /tmp/runner
 */
pub struct MinimumDeletionsForAtMostKDistinctCharacters;

impl MinimumDeletionsForAtMostKDistinctCharacters {
    pub fn min_deletion(s: String, k: i32) -> i32 {
        let mut cnt = [0; 26];

        for c in s.bytes() {
            cnt[(c - b'a') as usize] += 1;
        }
        cnt.sort_unstable();
        let mut ans = 0;

        for i in 0..(26 - k as usize) {
            ans += cnt[i];
        }
        ans
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_minimum_deletions_for_at_most_k_distinct_characters() {
        // Teste 1
        let want = 1;
        let got = MinimumDeletionsForAtMostKDistinctCharacters::min_deletion("abc".into(), 2);
        assert_eq!(got, want);

        // Teste 2
        let want = 0;
        let got = MinimumDeletionsForAtMostKDistinctCharacters::min_deletion("aabb".into(), 2);
        assert_eq!(got, want);

        // Teste 3
        let want = 2;
        let got = MinimumDeletionsForAtMostKDistinctCharacters::min_deletion("yyyzz".into(), 1);
        assert_eq!(got, want);
    }
}
