# N46 fibre growth: derivation attempt and weaker premise (preregistration)

Date: 2026-12-13. Written and committed before any Lean for this attempt ran.
Thread: "Derive N46 fibre growth". Register row: N46 (`conj:fibre-polynomial-growth`).
Owner ruling 2026-12-06 (issue 12554): N46 stays a conjecture; no register wiring.

## Question

N46 says the fibre ranks `d_k = rank τ(V_k)` of the Temperley–Lieb simples
grow at most polynomially. It is equivalent to `n = rank τ(V) = 2`
(`polyBounded_iff_eq_two`, sorry-free). Since PR 14174 it also carries
`dim W = 3` given Hecke rank 3. Can N46 be derived, or replaced by a weaker
premise, ring-first and without C*-algebras?

## Literature read first

- Bichon, math/0111114 (2003): every non-degenerate bilinear form `E ∈ GL_n`,
  `n ≥ 2`, gives a Hopf algebra `B(E)` whose comodule category is monoidally
  equivalent to `Rep SL_q(2)`. So fibre functors of every rank `n ≥ 2` exist,
  and no argument from the categorical axioms alone can derive N46.
- Banica–Vergnioux, math/0611232, Prop. 2.1: polynomial growth of
  `b_k = Σ_{r ∈ B_k} dim(r)²` implies amenability. The proof is combinatorial:
  `m_{2k}(1) = Σ_r m_k(r)²` and Cauchy–Schwarz give
  `dim(u)^{2k} ≤ m_{2k}(1) · b_k`; only the last step (Kesten's criterion)
  is analytic.
- Kyed, 0704.1582, Thm 3.3 and abstract: a compact quantum group is
  co-amenable iff its corepresentation (fusion) ring is amenable with respect
  to the dimension function.
- Kesten / Hiai–Izumi: amenability of a fusion ring with dimension function
  `d` is the condition `limsup m_{2k}(1)^{1/2k} = d(u)`.

## Predictions (stated before running)

P1. No derivation from the axioms exists (Bichon). Expected: confirmed by
citation, not by new work.

P2. Weaker integer premise W1: `∃ k, d_k < 2^k` is equivalent to `n = 2`.
Expected to hold (for `n ≥ 3`, `2^k ≤ d_k` for every `k`; for `n = 2`,
`d_2 = 3 < 4`).

P3. Ring-first co-amenability (Kesten bound) K: there are `C, m` with
`n^{2k} ≤ C (k+1)^m · Cat_k` for all `k`, where `Cat_k = dim Hom(1, V^{⊗2k})`
is the Temperley–Lieb unit multiplicity. Expected: K ⇔ `n = 2`, using
`Cat_k ≤ 4^k` and `4^k ≤ (2k+1)(k+1) Cat_k`.

P4. The Banica–Vergnioux step holds over ℕ: for any finite fusion data
satisfying `Σ_r m_k(r) d_r = n^k` and `m_{2k}(1) = Σ_r m_k(r)²`,
`n^{2k} ≤ m_{2k}(1) · Σ_r d_r²`. Expected to hold by Cauchy–Schwarz.

P5. Consequence: N46 ⇒ K ⇒ W1 ⇔ `n = 2` ⇔ N46. The premises are equivalent
for this category but W1 and K are weaker *as statements*: W1 needs one
level, K needs only the singlet count. Expected: no premise below W1 that is
still equivalent and not a restatement.

Success criterion: P2–P4 in sorry-free Lean over ℕ/ℤ, axioms
`propext`, `Classical.choice`, `Quot.sound` only. Failure of any is reported
as a negative. No measured value enters any statement.

What would count as a derivation: a QOU axiom or proved block implying W1 or
K. If none is found, N46 stays a named choice and the register gets the
weaker equivalent forms only.
