/**
 * @version JAVASCRIPT ECMAScript 6
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */

/**
 * @param {number} n
 * @return {boolean}
 */
function canAliceWin(n) {
    for (let stones = 10; stones >= 0; --stones) {
        if (stones > n) {
            return stones % 2 === 1;
        }
        n -= stones;
    }
    throw new Error();
}
export { canAliceWin }
