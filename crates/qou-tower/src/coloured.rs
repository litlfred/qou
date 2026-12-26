//! The coloured tower: braid generators on the fusion paths of `V_k^{⊗n}`.
//!
//! A basis vector is a path `(k = j_1, j_2, …, j_n)` of doubled spins with
//! `j_{i+1} ∈ j_i ⊗ k`. The generator σ_0 is diagonal; σ_g for `g ≥ 1` changes only
//! the label `j_{g+1}`. The invariant computed is
//!
//! `QT_k(T) = Σ_J [J + 1] tr_{M_J} ρ(T)`,
//!
//! the one of `computations/mtower_fusion_engine.py`.
//!
//! ## Gauge
//!
//! The orthogonal recoupling matrix is `U[e, c] = ± x_e S(e, c) y_c`, with `S` the
//! Racah sum (rational in `q`) and all square roots in
//! `x_e² = [e+1] Δ²(a,k,e) Δ²(k,J,e)` and `y_c² = [c+1] Δ²(a,J,c) Δ²(k,k,c)`.
//! Scaling the path `(j_i)` by `∏ √[j_i + 1] · ∏ Δ(j_i, k, j_{i+1})` changes no trace
//! and turns the entry of σ_g into
//!
//! `Σ_c S(e′, c) y_c² λ_c S(e, c) x_e²`,
//!
//! which is rational in `q`. The channel labels `c` are even, so the eigenvalue
//! `λ_c = (−1)^{k − c/2} q^{c(c+2)/4}` is an integer power of `q` up to sign. A
//! fourth root of `q` is not needed.

use std::collections::HashMap;

use num_rational::BigRational;

use crate::action::GeneratorAction;
use crate::field::{ExactField, Rationals};

/// The letter `plus · σ_g + minus · σ_g⁻¹`.
#[derive(Clone, Debug)]
pub struct Letter<E> {
    /// The generator index `g`.
    pub generator: usize,
    /// Coefficient of `σ_g`.
    pub plus: E,
    /// Coefficient of `σ_g⁻¹`.
    pub minus: E,
}

/// One sparse row per basis vector.
type Rows<E> = Vec<Vec<(usize, E)>>;

/// The path basis of `V_k^{⊗n}`, with the action of σ_g and σ_g⁻¹ on it.
#[derive(Clone, Debug)]
pub struct ColouredPaths<F: ExactField> {
    field: F,
    strands: usize,
    paths: Vec<Vec<usize>>,
    /// `rows[2g][j]` is row `j` of ρ(σ_g), and `rows[2g + 1][j]` that of ρ(σ_g⁻¹).
    rows: Vec<Rows<F::Elem>>,
    /// `[m]` for `m ≥ 0`.
    qint: Vec<F::Elem>,
}

struct Racah<'a, F: ExactField> {
    f: &'a F,
    k: usize,
    qint: &'a [F::Elem],
    fact: Vec<F::Elem>,
    fact_inv: Vec<F::Elem>,
    /// `[λ_c, λ_c⁻¹]`, indexed by `c / 2`.
    eigen: Vec<[F::Elem; 2]>,
}

fn admissible(a: usize, b: usize, c: usize) -> bool {
    (a + b + c).is_multiple_of(2) && a.abs_diff(b) <= c && c <= a + b
}

impl<F: ExactField> Racah<'_, F> {
    /// `Δ²(a, b, c)`.
    fn delta_sq(&self, a: usize, b: usize, c: usize) -> F::Elem {
        let f = self.f;
        let t = f.mul(&self.fact[(a + b - c) / 2], &self.fact[(a + c - b) / 2]);
        f.mul(&f.mul(&t, &self.fact[(b + c - a) / 2]), &self.fact_inv[(a + b + c) / 2 + 1])
    }

    /// The Racah sum of `{a k e; k J c}` without its four `Δ` factors.
    fn sum(&self, a: usize, e: usize, top: usize, c: usize) -> F::Elem {
        let (f, k) = (self.f, self.k);
        let lower = [(a + k + e) / 2, (a + top + c) / 2, (2 * k + c) / 2, (k + top + e) / 2];
        let upper = [(a + 2 * k + top) / 2, (k + e + top + c) / 2, (e + a + c + k) / 2];
        let lo = *lower.iter().max().expect("four bounds");
        let hi = *upper.iter().min().expect("three bounds");
        let mut s = f.zero();
        for t in lo..=hi {
            let mut term = self.fact[t + 1].clone();
            for r in lower.iter().map(|l| t - l).chain(upper.iter().map(|u| u - t)) {
                term = f.mul(&term, &self.fact_inv[r]);
            }
            s = if t % 2 == 0 { f.add(&s, &term) } else { f.sub(&s, &term) };
        }
        s
    }

    /// The block of σ (`sign = 0`) or σ⁻¹ (`sign = 1`) between the labels `a` and
    /// `top`: `e ↦ [(e′, entry)]`, one row for each `e`.
    fn block(&self, a: usize, top: usize, sign: usize) -> HashMap<usize, Vec<(usize, F::Elem)>> {
        let (f, k) = (self.f, self.k);
        let es: Vec<usize> =
            (a.abs_diff(k)..=a + k).step_by(2).filter(|&e| admissible(e, k, top)).collect();
        let cs: Vec<usize> = (0..=2 * k).step_by(2).filter(|&c| admissible(a, c, top)).collect();
        let s: Vec<Vec<F::Elem>> =
            es.iter().map(|&e| cs.iter().map(|&c| self.sum(a, e, top, c)).collect()).collect();
        let mid: Vec<F::Elem> = cs
            .iter()
            .map(|&c| {
                let y = f.mul(&self.delta_sq(a, top, c), &self.delta_sq(k, k, c));
                f.mul(&f.mul(&self.qint[c + 1], &y), &self.eigen[c / 2][sign])
            })
            .collect();
        let x: Vec<F::Elem> = es
            .iter()
            .map(|&e| {
                let d = f.mul(&self.delta_sq(a, k, e), &self.delta_sq(k, top, e));
                f.mul(&self.qint[e + 1], &d)
            })
            .collect();
        let entry = |i: usize, i2: usize| {
            let dot = (0..cs.len()).fold(f.zero(), |acc, c| {
                f.add(&acc, &f.mul(&f.mul(&s[i][c], &mid[c]), &s[i2][c]))
            });
            f.mul(&dot, &x[i2])
        };
        es.iter()
            .enumerate()
            .map(|(i, &e)| (e, es.iter().enumerate().map(|(i2, &e2)| (e2, entry(i, i2))).collect()))
            .collect()
    }
}

impl<F: ExactField> ColouredPaths<F> {
    /// Colour `k`, `n ≥ 1` strands, at the value `q` of the field.
    ///
    /// `None` when `q`, `q − q⁻¹` or a quantum integer that occurs is not
    /// invertible; over 𝔽_p that marks a bad sample.
    pub fn new(field: F, k: usize, n: usize, q: &F::Elem) -> Option<Self> {
        assert!(n >= 1, "at least one strand");
        let f = &field;
        let qi = f.inv(q)?;
        let h_inv = f.inv(&f.sub(q, &qi))?;
        // Labels are at most nk, so the Racah sum needs at most [nk + 1]! and the
        // `Δ²` factors at most [nk + 2k/2 + 1]!.
        let top = n * k + k + 2;
        let (mut p, mut m) = (f.one(), f.one());
        let mut qint = Vec::with_capacity(top + 1);
        for _ in 0..=top {
            qint.push(f.mul(&f.sub(&p, &m), &h_inv));
            p = f.mul(&p, q);
            m = f.mul(&m, &qi);
        }
        let mut fact = vec![f.one()];
        for i in 1..=top {
            fact.push(f.mul(&fact[i - 1], &qint[i]));
        }
        let fact_inv = fact.iter().map(|x| f.inv(x)).collect::<Option<Vec<_>>>()?;
        let eigen = (0..=k)
            .map(|c| {
                let pair = [f.pow(q, c * (c + 1)), f.pow(&qi, c * (c + 1))];
                if (k - c).is_multiple_of(2) { pair } else { pair.map(|v| f.neg(&v)) }
            })
            .collect::<Vec<_>>();

        let mut paths = vec![vec![k]];
        for _ in 1..n {
            paths = paths
                .iter()
                .flat_map(|p| {
                    let last = p[p.len() - 1];
                    (last.abs_diff(k)..=last + k).step_by(2).map(move |j| {
                        let mut next = p.clone();
                        next.push(j);
                        next
                    })
                })
                .collect();
        }
        let index: HashMap<&[usize], usize> =
            paths.iter().enumerate().map(|(i, p)| (p.as_slice(), i)).collect();

        let racah = Racah { f, k, qint: &qint, fact, fact_inv, eigen };
        let mut rows = Vec::with_capacity(2 * (n - 1));
        for g in 0..n - 1 {
            for sign in 0..2 {
                let mut blocks = HashMap::new();
                let table = paths
                    .iter()
                    .enumerate()
                    .map(|(i, p)| {
                        if g == 0 {
                            return vec![(i, racah.eigen[p[1] / 2][sign].clone())];
                        }
                        let (a, e, top) = (p[g - 1], p[g], p[g + 1]);
                        let block = blocks.entry((a, top)).or_insert_with(|| racah.block(a, top, sign));
                        let mut to = p.clone();
                        block[&e]
                            .iter()
                            .filter(|(_, v)| !f.is_zero(v))
                            .map(|(e2, v)| {
                                to[g] = *e2;
                                (index[to.as_slice()], v.clone())
                            })
                            .collect()
                    })
                    .collect();
                rows.push(table);
            }
        }
        Some(Self { field, strands: n, paths, rows, qint })
    }

    /// The paths, in the order of the basis.
    pub fn paths(&self) -> &[Vec<usize>] {
        &self.paths
    }

    /// The word σ_{g_1}^{±1} σ_{g_2}^{±1} ⋯, from pairs (generator, inverse?).
    pub fn word(&self, letters: &[(usize, bool)]) -> Vec<Letter<F::Elem>> {
        let (one, zero) = (self.field.one(), self.field.zero());
        letters
            .iter()
            .map(|&(generator, inverse)| {
                let (plus, minus) = if inverse { (&zero, &one) } else { (&one, &zero) };
                Letter { generator, plus: plus.clone(), minus: minus.clone() }
            })
            .collect()
    }

    /// `Σ_J [J + 1] tr_{M_J}` of the product of the letters, left to right.
    ///
    /// # Panics
    /// If a letter names a generator that does not exist on this many strands.
    pub fn quantum_trace(&self, letters: &[Letter<F::Elem>]) -> F::Elem {
        let f = &self.field;
        let mut total = f.zero();
        for (j, path) in self.paths.iter().enumerate() {
            let mut v = HashMap::from([(j, f.one())]);
            for l in letters {
                assert!(l.generator + 1 < self.strands, "generator {} does not exist", l.generator);
                let mut w: HashMap<usize, F::Elem> = HashMap::new();
                for (sign, scale) in [&l.plus, &l.minus].into_iter().enumerate() {
                    if f.is_zero(scale) {
                        continue;
                    }
                    let rows = &self.rows[2 * l.generator + sign];
                    for (i, c) in &v {
                        let c = f.mul(c, scale);
                        for (r, m) in &rows[*i] {
                            let slot = w.entry(*r).or_insert_with(|| f.zero());
                            *slot = f.add(slot, &f.mul(&c, m));
                        }
                    }
                }
                v = w;
            }
            if let Some(c) = v.get(&j) {
                total = f.add(&total, &f.mul(&self.qint[path[self.strands - 1] + 1], c));
            }
        }
        total
    }
}

/// Generator `2g` is σ_g and generator `2g + 1` is σ_g⁻¹.
impl GeneratorAction<BigRational> for ColouredPaths<Rationals> {
    fn dim(&self) -> usize {
        self.paths.len()
    }

    fn num_generators(&self) -> usize {
        self.rows.len()
    }

    fn column(&self, g: usize, j: usize) -> Vec<(usize, BigRational)> {
        self.rows[g][j].clone()
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::action::sweep;
    use crate::field::{rational, PrimeField};
    use crate::sparse::SparseVec;
    use qou_modular::{lift_laurent, primes_31, Certainty};

    fn at(k: usize, n: usize) -> ColouredPaths<Rationals> {
        ColouredPaths::new(Rationals, k, n, &rational(3, 2)).unwrap()
    }

    /// Two words in σ_g (index `2g`) and σ_g⁻¹ (index `2g + 1`) act the same way.
    fn same(a: &ColouredPaths<Rationals>, x: &[usize], y: &[usize]) {
        for j in 0..a.dim() {
            let v = SparseVec::basis(j);
            assert_eq!(sweep(a, x, &v), sweep(a, y, &v), "{x:?} against {y:?} on path {j}");
        }
    }

    #[test]
    fn braid_group_relations() {
        for k in 1..=3 {
            let a = at(k, 4);
            for g in 0..3 {
                same(&a, &[2 * g, 2 * g + 1], &[]);
                same(&a, &[2 * g + 1, 2 * g], &[]);
            }
            for g in 0..2 {
                same(&a, &[2 * g, 2 * g + 2, 2 * g], &[2 * g + 2, 2 * g, 2 * g + 2]);
            }
            same(&a, &[0, 4], &[4, 0]);
        }
    }

    /// The framing factor of a positive curl is `q^{k(k+2)}` in this normalisation.
    #[test]
    fn curl_is_a_power_of_q() {
        for k in 1..=4 {
            let q = rational(3, 2);
            let a = at(k, 2);
            let unknot = at(k, 1).quantum_trace(&[]);
            let curl = a.quantum_trace(&a.word(&[(0, false)]));
            assert_eq!(curl, unknot * Rationals.pow(&q, k * (k + 2)));
        }
    }

    /// The trace of a word is a Laurent polynomial with integer coefficients, read
    /// off from residues at integer sample points.
    #[test]
    fn laurent_lift_of_a_coloured_trace() {
        const WORD: [(usize, bool); 4] = [(0, false), (1, true), (0, false), (1, true)];
        let (k, n) = (2usize, 3usize);
        // Every eigenvalue lies in q^{±k(k+1)} and [J + 1] in q^{±nk}, but the
        // recoupling has denominators, so allow twice the letters' range.
        let bound = (2 * WORD.len() * k * (k + 1) + n * k) as i32;
        let l = lift_laurent(
            |p, x| {
                let a = ColouredPaths::new(PrimeField(p), k, n, &x)?;
                Some(vec![a.quantum_trace(&a.word(&WORD))])
            },
            -bound,
            bound,
            &primes_31(4),
        )
        .unwrap();
        assert_eq!(l.certainty, Certainty::StableUnderExtraPrime);
        let coeffs = l.coeffs.unwrap().remove(0);
        assert!(coeffs.iter().all(BigRational::is_integer));
        let q = rational(3, 2);
        let qi = q.recip();
        let value = coeffs.iter().zip(-bound..).fold(rational(0, 1), |acc, (c, e)| {
            let base = if e < 0 { &qi } else { &q };
            acc + c * Rationals.pow(base, e.unsigned_abs() as usize)
        });
        let a = at(k, n);
        assert_eq!(value, a.quantum_trace(&a.word(&WORD)));
    }
}
