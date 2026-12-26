/**
 * @version JAVASCRIPT ECMAScript 6
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */

/**
 * @param {string} s
 * @param {number} k
 * @return {number}
 */
function minDeletion(s, k) {
    const cnt = new Array(26).fill(0);

    for (const c of s) {
        cnt[c.charCodeAt(0) - 97]++;
    }
    cnt.sort((a, b) => a - b);
    let ans = 0;

    for (let i = 0; i + k < 26; i++) {
        ans += cnt[i];
    }
    return ans;
}
export { minDeletion }
