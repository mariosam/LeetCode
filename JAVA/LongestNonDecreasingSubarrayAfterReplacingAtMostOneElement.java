/**
 * @version JAVA
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
package JAVA;

public class LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement {

    public static void main(String[] args) {
        System.out.printf("Resultado: %d\n", longestSubarray( new int[]{0,1,2} ));
    }

    public static int longestSubarray(int[] nums) {
        int n = nums.length;
        int[][] dp = new int[n][2];
        dp[0][0] = 1;
        dp[0][1] = 1;
        int ans = 1;

        for (int i = 1; i < n; i++) {
            if (nums[i] >= nums[i - 1]) {
                dp[i][0] = dp[i - 1][0] + 1;
                dp[i][1] = dp[i - 1][1] + 1;
            } else {
                dp[i][0] = 1;
            }

            if (i >= 2 && nums[i] >= nums[i - 2]) {
                dp[i][1] = Math.max(dp[i][1], dp[i - 2][0] + 2);
            } else {
                dp[i][1] = Math.max(2, dp[i][1]);
            }
            ans = Math.max(ans, dp[i - 1][0] + 1);
            ans = Math.max(ans, dp[i][1]);
        }
        return ans;
    }

}
