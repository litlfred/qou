//! Dense permutahedron sweep for right multiplication in the type-$A$ Iwahori–Hecke algebra.
//!
//! The permutation basis $\\{T_p : p \in S_n\\}$ is the vertex set of the Cayley graph of $S_n$
//! for the adjacent transpositions (the 1-skeleton of the permutahedron). Right multiplication
//! by $\sigma_i$ acts edge-locally on the $i$-coloured edges, which form a perfect matching
//! $\\{p, p s_i\\}$ with $\ell(p) < \ell(p s_i)$:
//! $$T_p\\,\sigma_i = T_{p s_i}, \qquad T_{p s_i}\\,\sigma_i = h\\,T_{p s_i} + q_0\\,T_p .$$
//! So one generator is one sweep over $n!/2$ precomputed vertex pairs, in place, with no map
//! lookups and no allocation. The result is identical to
//! [`BokutShiaoHecke::word_to_perm_basis`](crate::hecke::BokutShiaoHecke::word_to_perm_basis);
//! it is faster once the support is a few per cent of $n!$ (measured 7–55× at $n = 6..9$ for
//! saturated supports, slower below about 2 %). [`DensePermutahedron::word_to_perm_basis_hybrid`]
//! starts sparse and switches to dense at a support threshold.

use std::collections::BTreeMap;

use crate::hecke::BokutShiaoHecke;
use crate::scalar::RingScalar;

/// Lehmer-code rank of a permutation of `0..n` (identity has rank 0).
pub fn lehmer_rank(p: &[u16]) -> usize {
    let n = p.len();
    let mut r = 0usize;
    for i in 0..n {
        let c = p[i + 1..].iter().filter(|&&x| x < p[i]).count();
        r = r * (n - i) + c;
    }
    r
}

/// Inverse of [`lehmer_rank`].
pub fn lehmer_unrank(mut r: usize, n: usize) -> Vec<u16> {
    let mut fact = vec![1usize; n + 1];
    for i in 1..=n {
        fact[i] = fact[i - 1] * i;
    }
    let mut avail: Vec<u16> = (0..n as u16).collect();
    let mut p = Vec::with_capacity(n);
    for i in 0..n {
        let f = fact[n - 1 - i];
        p.push(avail.remove(r / f));
        r %= f;
    }
    p
}

/// Precomputed edge matchings of the permutahedron of $S_n$, one per generator.
#[derive(Clone, Debug)]
pub struct DensePermutahedron {
    num_strands: usize,
    /// `edges[i]` lists `(rank(p), rank(p s_i))` for every `p` with `p[i] < p[i+1]`.
    edges: Vec<Vec<(u32, u32)>>,
}

impl DensePermutahedron {
    /// Build the tables for `num_strands = n` (memory `(n-1) * n!/2` pairs; intended for `n <= 11`).
    pub fn new(num_strands: usize) -> Self {
        let n = num_strands;
        assert!(
            (1..=12).contains(&n),
            "dense permutahedron supports 1..=12 strands"
        );
        let size: usize = (1..=n).product();
        let mut edges = vec![Vec::with_capacity(size / 2); n.saturating_sub(1)];
        for r in 0..size {
            let p = lehmer_unrank(r, n);
            for g in 0..n.saturating_sub(1) {
                if p[g] < p[g + 1] {
                    let mut q = p.clone();
                    q.swap(g, g + 1);
                    edges[g].push((r as u32, lehmer_rank(&q) as u32));
                }
            }
        }
        Self {
            num_strands: n,
            edges,
        }
    }

    /// $n!$.
    pub fn len(&self) -> usize {
        (1..=self.num_strands).product()
    }

    /// Always false for `n >= 1`.
    pub fn is_empty(&self) -> bool {
        false
    }

    /// In place: `x <- x * sigma_gen`, with `x` indexed by Lehmer rank.
    pub fn right_mul_gen<R: RingScalar>(&self, x: &mut [R], gen: usize, h: &R, q0: &R) {
        for &(a, b) in &self.edges[gen] {
            let (a, b) = (a as usize, b as usize);
            if x[a].is_zero() && x[b].is_zero() {
                continue;
            }
            let xb = x[b].clone();
            x[b] = x[a].add_val(&h.mul_val(&xb));
            x[a] = q0.mul_val(&xb);
        }
    }

    fn to_sparse<R: RingScalar>(&self, x: Vec<R>) -> BTreeMap<Vec<u16>, R> {
        x.into_iter()
            .enumerate()
            .filter(|(_, c)| !c.is_zero())
            .map(|(r, c)| (lehmer_unrank(r, self.num_strands), c))
            .collect()
    }

    /// Dense expansion of a word in the permutation basis.
    pub fn word_to_perm_basis<R: RingScalar>(
        &self,
        word: &[usize],
        h: &R,
        q0: &R,
    ) -> BTreeMap<Vec<u16>, R> {
        let mut x = vec![R::zero(); self.len()];
        x[0] = R::one();
        for &g in word {
            self.right_mul_gen(&mut x, g, h, q0);
        }
        self.to_sparse(x)
    }

    /// Sparse until the support reaches `n! / switch_divisor`, then dense.
    pub fn word_to_perm_basis_hybrid<R: RingScalar>(
        &self,
        engine: &BokutShiaoHecke<R>,
        word: &[usize],
        switch_divisor: usize,
    ) -> BTreeMap<Vec<u16>, R> {
        assert_eq!(engine.num_strands(), self.num_strands);
        let threshold = (self.len() / switch_divisor.max(1)).max(1);
        let mut k = 0;
        let mut sparse = engine.word_to_perm_basis(&[]);
        while k < word.len() {
            if sparse.len() >= threshold {
                let mut x = vec![R::zero(); self.len()];
                for (p, c) in sparse {
                    x[lehmer_rank(&p)] = c;
                }
                for &g in &word[k..] {
                    self.right_mul_gen(&mut x, g, engine.h(), engine.q0());
                }
                return self.to_sparse(x);
            }
            sparse = engine.right_mul_word(sparse, &word[k..k + 1]);
            k += 1;
        }
        sparse
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn rank_roundtrip() {
        for r in 0..120 {
            assert_eq!(lehmer_rank(&lehmer_unrank(r, 5)), r);
        }
        assert_eq!(lehmer_unrank(0, 4), vec![0, 1, 2, 3]);
    }

    #[test]
    fn dense_and_hybrid_match_sparse() {
        let mut s: u64 = 7;
        for n in 2..=6usize {
            let eng = BokutShiaoHecke::<i64>::with_quadratic(n, 3, 2);
            let d = DensePermutahedron::new(n);
            for _ in 0..20 {
                let len = (s % 30) as usize;
                let w: Vec<usize> = (0..len)
                    .map(|_| {
                        s ^= s << 13;
                        s ^= s >> 7;
                        s ^= s << 17;
                        (s % (n.max(2) as u64 - 1)) as usize
                    })
                    .filter(|&g| g + 1 < n)
                    .collect();
                let sparse = eng.word_to_perm_basis(&w);
                assert_eq!(d.word_to_perm_basis(&w, &3, &2), sparse);
                assert_eq!(d.word_to_perm_basis_hybrid(&eng, &w, 8), sparse);
            }
        }
    }
}
