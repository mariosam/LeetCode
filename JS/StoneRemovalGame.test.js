/**
 * @version JAVASCRIPT ECMAScript 6 
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ node NomeDaClasse.test
 */
import TEST from 'tape'
import { canAliceWin } from './StoneRemovalGame.js'

TEST('Starting StoneRemovalGame test...', (t) => {
    //Test 1
    let want = true
    let got = canAliceWin(12)
    t.assert( want.toString === got.toString, "Expect: "+want)
    //Test 2
    want = false
    got = canAliceWin(1)
    t.assert( want.toString === got.toString, "Expect: "+want)

    t.end()
})
 
