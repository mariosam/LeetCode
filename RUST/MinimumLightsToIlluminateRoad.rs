/**
 * @version RUST 1.95.0
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ rustc --test MinimumLightsToIlluminateRoad.rs -o /tmp/runner && /tmp/runner
 */
pub struct MinimumLightsToIlluminateRoad;

impl MinimumLightsToIlluminateRoad {
    pub fn min_lights(lights: Vec<i32>) -> i32 {
        let n = lights.len();
        let mut d = vec![0; n];

        for (i, &v) in lights.iter().enumerate() {
            if v > 0 {
                let l = (i as i32 - v).max(0) as usize;
                let r = (n as i32 - 1).min(i as i32 + v) as usize;
                d[l] += 1;
                if r + 1 < n {
                    d[r + 1] -= 1;
                }
            }
        }
        let mut s = 0;
        let mut cnt = 0;
        let mut ans = 0;

        for x in d {
            s += x;
            if s == 0 {
                cnt += 1;
            } else {
                ans += (cnt + 2) / 3;
                cnt = 0;
            }
        }
        ans += (cnt + 2) / 3;
        ans
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_min_lights() {
        // Teste 1
        let want = 2;
        let got = MinimumLightsToIlluminateRoad::min_lights(vec![0, 0, 0, 0]);
        assert_eq!(got, want);

        // Teste 2
        let want = 1;
        let got = MinimumLightsToIlluminateRoad::min_lights(vec![0, 0, 0, 2, 0]);
        assert_eq!(got, want);
    }
}
