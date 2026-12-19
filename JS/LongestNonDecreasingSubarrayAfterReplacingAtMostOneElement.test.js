/**
 * @version JAVASCRIPT ECMAScript 6 
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ node NomeDaClasse.test
 */
import TEST from 'tape'
import { longestSubarray } from './LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.js'

TEST('Starting LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement test...', (t) => {
    //Test 1
    let want = 4
    let got = longestSubarray( [1,2,3,1,2] )
    t.assert( want === got, "Expect: "+want)
    //Test 2
    want = 5
    got = longestSubarray( [2,2,2,2,2] )
    t.assert( want === got, "Expect: "+want)

    t.end()
})
 
