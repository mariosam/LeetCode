/**
 * @version RUST 1.95.0
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ rustc --test MinimumAverageDifference.rs -o /tmp/runner && /tmp/runner
 */
pub struct MinimumAverageDifference;

impl MinimumAverageDifference {
    pub fn minimum_average_difference(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut prefix_sum = vec![0i64; n + 1];
        let mut suffix_sum = vec![0i64; n + 1];
        let mut ans = -1;
        let mut min_diff = i64::MAX;

        for i in 0..n {
            prefix_sum[i + 1] = prefix_sum[i] + nums[i] as i64;
        }

        for i in (0..n).rev() {
            suffix_sum[i] = suffix_sum[i + 1] + nums[i] as i64;
        }

        for i in 0..n {
            let left_average = prefix_sum[i + 1] / (i + 1) as i64;
            let right_average = if i != n - 1 {
                suffix_sum[i + 1] / (n - 1 - i) as i64
            } else {
                0
            };

            let curr_difference = (left_average - right_average).abs();
            if curr_difference < min_diff {
                min_diff = curr_difference;
                ans = i as i32;
            }
        }
        ans
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_minimum_average_difference() {
        // Teste 1
        let want = 3;
        let got = MinimumAverageDifference::minimum_average_difference(vec![2,5,3,9,5,3]);
        assert_eq!(got, want);

        // Teste 2
        let want = 0;
        let got = MinimumAverageDifference::minimum_average_difference(vec![0]);
        assert_eq!(got, want);
    }
}
