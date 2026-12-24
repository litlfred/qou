//! Temperley–Lieb sweeps in which strands open and close along the way.
//!
//! A strand is opened when the word first uses it and closed, by the
//! trace-preserving conditional expectation, after its last use. The cost is
//! then set by the width of the sweep, not by the number of strands. The steps
//! and their conventions are those of
//! `computations/probes/light_nuclei_a2_a3/hecke_tl.py`: σ ↦ q − e, a closed
//! loop is worth δ = q + q⁻¹, and the trace of the identity is 1.
//!
//! lean-ref: qou:QOU.MathlibExt.TemperleyLieb.TemperleyLiebAlgebra computes
//!
//! defined-in: rem:glossary-temperley-lieb-algebra

use gs_basis::temperley_lieb::PlanarMatching;

use crate::field::ExactField;
use crate::temperley_lieb::CatalanRank;

/// One step of a sweep.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Step {
    /// Add a strand on the right.
    Open,
    /// Close the rightmost strand.
    CloseRight,
    /// Close the leftmost strand.
    CloseLeft,
    /// `σ_i`.
    Pos(usize),
    /// `σ_i⁻¹`.
    Neg(usize),
    /// `σ_i − h/2`, the average of `σ_i` and `σ_i⁻¹`.
    Avg(usize),
}

impl Step {
    /// Parse one token: `o`, `c`, `l`, `S3`, `I3` or `A3`.
    pub fn parse(token: &str) -> Option<Self> {
        match token {
            "o" => return Some(Self::Open),
            "c" => return Some(Self::CloseRight),
            "l" => return Some(Self::CloseLeft),
            _ => {}
        }
        let i = token.get(1..)?.parse().ok()?;
        match token.as_bytes()[0] {
            b'S' => Some(Self::Pos(i)),
            b'I' => Some(Self::Neg(i)),
            b'A' => Some(Self::Avg(i)),
            _ => None,
        }
    }
}

fn partners(d: &PlanarMatching) -> Vec<usize> {
    (0..2 * d.num_strands()).map(|p| d.partner_of(p)).collect()
}

fn matching(p: Vec<usize>) -> PlanarMatching {
    PlanarMatching::from_partners(p.into_iter().map(|x| x as u16).collect())
        .expect("sweep steps keep a matching planar")
}

/// Join the chords ending at `a` and `b`; true if they were one chord (a loop).
fn join(l: &mut [usize], a: usize, b: usize) -> bool {
    if l[a] == b {
        return true;
    }
    let (u, v) = (l[a], l[b]);
    l[u] = v;
    l[v] = u;
    false
}

/// `d ⊗ 1`.
fn open(d: &PlanarMatching) -> PlanarMatching {
    let m = d.num_strands();
    let shift = |p: usize| if p < m { p } else { p + 1 };
    let l = partners(d);
    let mut out: Vec<usize> = l[..m].iter().map(|&p| shift(p)).collect();
    out.push(2 * m + 1);
    out.extend(l[m..].iter().map(|&p| shift(p)));
    out.push(m);
    matching(out)
}

/// Closure of the edge strand `k`, and whether it was a loop.
fn close(d: &PlanarMatching, k: usize) -> (PlanarMatching, bool) {
    let m = d.num_strands();
    let mut l = partners(d);
    let made_loop = join(&mut l, k, m + k);
    let place = |p: usize| p - usize::from(p > k) - usize::from(p > m + k);
    let out = (0..2 * m).filter(|&p| p != k && p != m + k).map(|p| place(l[p])).collect();
    (matching(out), made_loop)
}

/// `d · e_i`, and whether a loop closed.
fn cup_cap(d: &PlanarMatching, i: usize) -> (PlanarMatching, bool) {
    let (a, b) = (d.num_strands() + i, d.num_strands() + i + 1);
    let mut l = partners(d);
    let made_loop = join(&mut l, a, b);
    l[a] = b;
    l[b] = a;
    (matching(l), made_loop)
}

/// The normalised trace of a program at `q`, over `field`.
///
/// `None` if `q`, `q + q⁻¹` or `2` is not invertible in the field.
///
/// # Panics
/// If a step names a strand that is not open.
pub fn sweep_program<F: ExactField>(field: &F, q: &F::Elem, program: &[Step]) -> Option<F::Elem> {
    let qi = field.inv(q)?;
    let delta = field.add(q, &qi);
    let delta_inv = field.inv(&delta)?;
    let half = field.inv(&field.add(&field.one(), &field.one()))?;
    let avg = field.mul(&delta, &half);
    let (minus_one, minus_delta) = (field.neg(&field.one()), field.neg(&delta));

    let mut m = 0usize;
    let mut rank = CatalanRank::new(0);
    let mut x = vec![field.one()];
    for step in program {
        let width = match step {
            Step::Open => m + 1,
            Step::CloseRight | Step::CloseLeft => m.checked_sub(1).expect("no strand to close"),
            Step::Pos(i) | Step::Neg(i) | Step::Avg(i) => {
                assert!(i + 1 < m, "letter {i} on {m} strands");
                m
            }
        };
        let next = if width == m { rank.clone() } else { CatalanRank::new(width) };
        let mut y = vec![field.zero(); next.count()];
        for (j, c) in x.iter().enumerate() {
            if field.is_zero(c) {
                continue;
            }
            let d = rank.unrank(j);
            let mut put = |e: &PlanarMatching, v: F::Elem| {
                let r = next.rank(e);
                y[r] = field.add(&y[r], &v);
            };
            match step {
                Step::Open => put(&open(&d), c.clone()),
                Step::CloseRight | Step::CloseLeft => {
                    let k = if *step == Step::CloseRight { m - 1 } else { 0 };
                    let (e, made_loop) = close(&d, k);
                    put(&e, if made_loop { c.clone() } else { field.mul(c, &delta_inv) });
                }
                Step::Pos(i) | Step::Neg(i) | Step::Avg(i) => {
                    let a = match step {
                        Step::Pos(_) => q,
                        Step::Neg(_) => &qi,
                        _ => &avg,
                    };
                    put(&d, field.mul(a, c));
                    let (e, made_loop) = cup_cap(&d, *i);
                    put(&e, field.mul(c, if made_loop { &minus_delta } else { &minus_one }));
                }
            }
        }
        (m, rank, x) = (width, next, y);
    }
    // Full closure, divided by the closure δ^m of the identity.
    let mut total = field.zero();
    for (j, c) in x.iter().enumerate() {
        if !field.is_zero(c) {
            let missing = m - rank.unrank(j).closure_loops();
            total = field.add(&total, &field.mul(c, &field.pow(&delta_inv, missing)));
        }
    }
    Some(total)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::field::{rational, Rationals};

    fn at(program: &str) -> num_rational::BigRational {
        let p: Vec<Step> = program.split_whitespace().map(|t| Step::parse(t).unwrap()).collect();
        sweep_program(&Rationals, &rational(3, 2), &p).unwrap()
    }

    #[test]
    fn markov_parameter_is_q_squared_over_two() {
        // tr σ = q²/(q + q⁻¹) = q³/(q² + 1).
        assert_eq!(at("o o S0"), rational(27, 26));
        assert_eq!(at("o o S0 c"), rational(27, 26));
        assert_eq!(at("o o S0 l"), rational(27, 26));
        assert_eq!(at("o o S0 I0"), rational(1, 1));
    }

    #[test]
    fn average_letter_is_the_average() {
        let two = rational(2, 1);
        assert_eq!(at("o o o S1 A0 S1") * two, at("o o o S1 S0 S1") + at("o o o S1 I0 S1"));
    }

    #[test]
    fn closing_early_keeps_the_trace() {
        assert_eq!(at("o o o S0 I1 S0 I1 S0 S0"), at("o o o S0 I1 S0 I1 S0 S0 l c"));
        assert_eq!(at("o o S0 S0 o S1 l A0"), at("o o o S0 S0 S1 A1"));
    }

    #[test]
    fn tokens_that_are_not_steps_are_rejected() {
        for t in ["", "S", "X1", "Sx"] {
            assert_eq!(Step::parse(t), None, "{t:?}");
        }
    }
}
