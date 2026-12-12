/**
 * @version JAVASCRIPT ECMAScript 6
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */

/**
 * @param {number[]} nums
 * @return {number}
 */
function minimumAverageDifference( nums ) {
    const n = nums.length;
    const prefixSum = new Array(n + 1).fill(0);
    const suffixSum = new Array(n + 1).fill(0);
    let ans = -1;
    let minDiff = Infinity;

    for (let i = 0; i < n; i++) {
        prefixSum[i + 1] = prefixSum[i] + nums[i];
    }

    for (let i = n - 1; i >= 0; i--) {
        suffixSum[i] = suffixSum[i + 1] + nums[i];
    }

    for (let i = 0; i < n; i++) {
        const leftAverage = Math.floor(prefixSum[i + 1] / (i + 1));
        let rightAverage = suffixSum[i + 1];

        if (i !== n - 1) {
            rightAverage = Math.floor(rightAverage / (n - 1 - i));
        }
        const currDifference = Math.abs(leftAverage - rightAverage);

        if (currDifference < minDiff) {
            minDiff = currDifference;
            ans = i;
        }
    }
    return ans;
}
export { minimumAverageDifference }
