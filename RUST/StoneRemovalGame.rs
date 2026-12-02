/**
 * @version RUST 1.95.0
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ rustc --test StoneRemovalGame.rs -o /tmp/runner && /tmp/runner
 */
pub struct StoneRemovalGame;

impl StoneRemovalGame {
    pub fn can_alice_win(n: i32) -> bool {
        let mut remaining = n;

        for stones in (0..=10).rev() {
            if stones > remaining {
                return stones % 2 == 1;
            }
            remaining -= stones;
        }
        unreachable!()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_can_alice_win() {
        // Teste 1
        let want = true;
        let got = StoneRemovalGame::can_alice_win(12);
        assert_eq!(got, want);

        // Teste 2
        let want = false;
        let got = StoneRemovalGame::can_alice_win(1);
        assert_eq!(got, want);
    }
}
