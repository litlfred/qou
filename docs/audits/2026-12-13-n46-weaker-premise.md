# N46 fibre growth: no derivation, two weaker equivalent premises

Date: 2026-12-13. Preregistration:
[`2026-12-13-n46-weaker-premise-preregistration.md`](2026-12-13-n46-weaker-premise-preregistration.md)
(committed before any Lean ran). Lean:
`QOU/BraidsAndKnots/FibreGrowthWeakPremises.lean`.

## Outcome

N46 is **not derived**, and cannot be from the categorical axioms alone:
Bichon (math/0111114) gives fibre functors of every rank `n ≥ 2` on the same
Temperley–Lieb category, and only `n = 2` has polynomial growth. What this
work adds is two premises that are weaker *as statements* than polynomial
growth and are each proved equivalent to it on the Temperley–Lieb rank
sequence. N46 stays a named choice (owner ruling 2026-12-06, issue 12554).

| Prediction | Result |
|---|---|
| P1 no derivation from the axioms | confirmed by citation (Bichon) |
| P2 single level `∃ k, d_k < 2^k` ⇔ `n = 2` | proved: `exists_lt_two_pow_iff_eq_two`, `exists_lt_two_pow_iff_polyBounded` |
| P3 Kesten bound ⇔ `n = 2` | proved: `kestenBound_iff_eq_two`, `kestenBound_iff_polyBounded` |
| P4 Banica–Vergnioux inequality over ℕ | proved: `TensorPowerData.pow_two_mul_le`, `kesten_of_ballPoly`, `le_two_of_ballPoly` |
| P5 no equivalent premise below W1 that is not a restatement | not refuted; nothing weaker found |

## The premises

Write `d_k = rank τ(V_k)` and `n = d_1`, with `d_{k+2} = n d_{k+1} − d_k`.

1. **Single level (W1).** Some simple object `V_k` has fibre rank below
   `2^k`. For `n ≥ 3` every `d_k ≥ 2^k`; for `n = 2`, `d_2 = 3 < 4`. So one
   level replaces the infinite family of bounds in N46. Concretely W1 at
   `k = 2` reads `rank τ(V_2) ≤ 3`.
2. **Kesten bound (K), ring-first co-amenability.** With
   `Cat_k = dim Hom(𝟙, V^{⊗2k})` (the Catalan number, the dimension of the
   Temperley–Lieb invariants), there are `C, m` with
   `n^{2k} ≤ C (k+1)^m Cat_k`: the invariant part of `τ(V)^{⊗2k}` is not
   exponentially small in the whole. This is the integer form of Kesten's
   criterion for the fusion ring with dimension function the fibre rank;
   by Kyed (0704.1582, Thm 3.3) that is co-amenability. The proof uses only
   `Cat_k ≤ 4^k` and `4^k ≤ 2(k+1)² Cat_k`, so no analysis and no
   C*-algebra enter.
3. **Banica–Vergnioux step.** For any fusion data of a self-dual object,
   `n^{2k} ≤ m_{2k}(1) · Σ_{r∈B_k} dim(r)²` by Cauchy–Schwarz
   (math/0611232, Prop. 2.1). So polynomial growth of the truncated coend
   implies K, and with `m_{2k}(1) = Cat_k` gives `n ≤ 2`. This step is
   stated for general fusion data and applies to the colour object too,
   once its unit multiplicities are supplied.

Chain: N46 ⇒ K (Banica–Vergnioux) ⇒ `n = 2` ⇒ W1 ⇒ `n = 2` ⇒ N46.

## Scope and what is not claimed

- `Cat_k = dim Hom(𝟙, V^{⊗2k})` is a standard fact about the
  Temperley–Lieb category, taken as an input (field `unitMult`, hypothesis
  `hcat`), as the rank recurrence is in `FibreRankGrowth`.
- The step from a fibre functor to an integer rank is the free-module rank
  over a nonzero commutative ring; not formalised, as before.
- No measured value enters. No content block or register row is changed by
  this PR; the register wording is offered to the N-table thread.
- Colour (PR 14174): the single-level form extends to `Sym^k W` only after
  its Koszul recurrence gives a doubling bound for `dim W ≥ 4`; not done here.
  The Kesten form for `W` needs the unit multiplicities in `W^{⊗3k}`
  (three-row standard tableaux); not done here.

## Verification

`lean -DautoImplicit=false -s 65536` on the file: exit 0, no `sorry`.
`#print axioms` on `exists_lt_two_pow_iff_polyBounded`,
`kestenBound_iff_polyBounded`, `TensorPowerData.le_two_of_ballPoly`:
`propext`, `Classical.choice`, `Quot.sound`. Over ℕ and ℤ only.
