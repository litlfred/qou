//! The mod-p and ℚ kernels against the Python reference engines at `q = 3/2`.
//!
//! The data files are written by
//! `computations/probes/tower_mod_p_gate/tower_mod_p_gate_probe.py`; the tests
//! and their pass rule were fixed in the PREREGISTRATION.md beside it.

use num_bigint::BigInt;
use num_rational::BigRational;
use num_traits::{One, Signed};
use qou_modular::{lift_vector, primes_31, Certainty};
use qou_tower::field::rational;
use qou_tower::{sweep_program, ColouredPaths, ExactField, PrimeField, Rationals, Step};

/// Lift the residues of one number, requiring stability under an extra prime.
fn lift(kernel: impl Fn(PrimeField, u32) -> Option<u32>) -> BigRational {
    let q = rational(3, 2);
    let l = lift_vector(
        |p| {
            let f = PrimeField(p);
            Some(vec![kernel(f, f.from_rational(&q)?)?])
        },
        &primes_31(64),
    );
    assert_eq!(l.certainty, Certainty::StableUnderExtraPrime);
    l.values.expect("a stable lift has values").remove(0)
}

/// `m · 2^e` from the text `"m e"`.
fn dyadic(s: &str) -> BigRational {
    let (m, e) = s.split_once(' ').expect("mantissa and exponent");
    let e: i32 = e.parse().expect("exponent");
    let two = BigRational::from_integer(BigInt::from(2));
    BigRational::from_integer(m.parse().expect("mantissa")) * two.pow(e)
}

#[test]
fn temperley_lieb_programs_match_the_exact_engine() {
    let rows: Vec<&str> = include_str!("data/temperley_lieb.txt").lines().collect();
    assert_eq!(rows.len(), 12);
    for row in rows {
        let [name, program, value] = row.split('|').collect::<Vec<_>>()[..] else {
            panic!("bad row: {row}")
        };
        let program: Vec<Step> =
            program.split(' ').map(|t| Step::parse(t).expect("a sweep step")).collect();
        let want: BigRational = value.parse().expect("a fraction");
        assert_eq!(sweep_program(&Rationals, &rational(3, 2), &program), Some(want.clone()), "{name} over Q");
        assert_eq!(lift(|f, q| sweep_program(&f, &q, &program)), want, "{name} lifted");
    }
}

#[test]
fn coloured_traces_lie_in_the_engine_balls() {
    let rows: Vec<&str> = include_str!("data/coloured.txt").lines().collect();
    assert_eq!(rows.len(), 36);
    let tolerance = BigRational::one() / rational(10, 1).pow(50);
    for row in rows {
        let [k, n, word, mid, rad] = row.split('|').collect::<Vec<_>>()[..] else {
            panic!("bad row: {row}")
        };
        let (k, n) = (k.parse().expect("colour"), n.parse().expect("strands"));
        let word: Vec<(usize, bool)> = word
            .split(' ')
            .map(|g| {
                let g: isize = g.parse().expect("generator");
                (g.unsigned_abs() - 1, g < 0)
            })
            .collect();
        let (mid, rad) = (dyadic(mid), dyadic(rad));
        assert!(rad <= mid.abs() * &tolerance, "{row}: the reference ball is too wide");

        let a = ColouredPaths::new(Rationals, k, n, &rational(3, 2)).expect("generic q");
        let exact = a.quantum_trace(&a.word(&word));
        assert!((&exact - &mid).abs() <= rad, "{row}: outside the reference ball");
        let lifted = lift(|f, q| {
            let a = ColouredPaths::new(f, k, n, &q)?;
            Some(a.quantum_trace(&a.word(&word)))
        });
        assert_eq!(lifted, exact, "{row}: lifted");
    }
}
