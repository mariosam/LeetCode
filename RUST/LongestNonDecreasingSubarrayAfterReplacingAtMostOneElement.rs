/**
 * @version RUST 1.95.0
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ rustc --test LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.rs -o /tmp/runner && /tmp/runner
 */
pub struct LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement;

impl LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement {
    pub fn longest_subarray(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut dp = vec![[0; 2]; n];
        dp[0] = [1, 1];
        let mut ans = 1;

        for i in 1..n {
            if nums[i] >= nums[i - 1] {
                dp[i][0] = dp[i - 1][0] + 1;
                dp[i][1] = dp[i - 1][1] + 1;
            } else {
                dp[i][0] = 1;
            }

            if i >= 2 && nums[i] >= nums[i - 2] {
                dp[i][1] = dp[i][1].max(dp[i - 2][0] + 2);
            } else {
                dp[i][1] = dp[i][1].max(2);
            }
            ans = ans.max(dp[i - 1][0] + 1).max(dp[i][1]);
        }
        ans
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_longest_subarray() {
        // Teste 1
        let want = 4;
        let got = LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement::longest_subarray(vec![1,2,3,1,2]);
        assert_eq!(got, want);

        // Teste 2
        let want = 5;
        let got = LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement::longest_subarray(vec![2,2,2,2,2]);
        assert_eq!(got, want);
    }
}
