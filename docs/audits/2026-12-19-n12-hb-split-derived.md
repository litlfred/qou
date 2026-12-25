# N12: the H-even / B-odd bar split is derived (2026-12-19)

Owner tap 00:35Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVZ1fxPSD4kDtbbeKZFt6BD).

## Argument (Lean `MathlibExt/BarParityCoupling.lean`)

Premises, all already in the register or proved:
1. The CP image of a matter word `w` is `bar w` (N32: mirror word; Route A: dual weights).
2. The observed antiparticle quantity is the deck of the computed one (N32: read at `q⁻¹`).
3. Couplings are read through a trace with `τ(bar y) = barL(τ y)`. On generators this is the Markov
   parameter moving to its `q⁻¹` value under the mirror (`DeckInvolution.jones_param_deck`,
   `slN_param_deck`, `product_param_deck`).

Result: if `bar x = ε x` then `observedCP x w = ε · coupling x w` (`observed_cp_even`,
`observed_cp_odd`). A coupling equal on particle and antiparticle (mass, CPT) excludes `ε = −1`
(`not_odd_of_cpt_equal`); a sign-flipping coupling (hypercharge, Route A) excludes `ε = +1`
(`not_even_of_cp_flip`); both when the coupling is not 2-torsion.

So the Higgs (mass coupling) sits in the bar-even half `A₊` and B (hypercharge coupling) in the
bar-odd half `A₋` of `T(2,8)`.

## Still chosen

The Plancherel-ordering reading that puts W, Z, H on the genera, and the `T(3,5)` force-table
reading. Count unchanged (14).

## Addendum: H/Z ordering collapsed into the quartic premise (tap 00:44Z)

Decision cmsg_01CLiYvjTLE97k3bqmy2GDQMMK29W3csW6igaggHFPcAS9, option "Collapse into the λ premise".

`MathlibExt/HiggsZOrdering.lean` (std axioms only):

- `four_mul_sub`: from `m_H² = 2λv²` and `4m_Z² = (g² + g′²)v²`, `4(m_H² − m_Z²) = v²(8λ − (g² + g′²))` over any commutative ring.
- `quartic_premise`: with `6m_H = [3]v` (thm:higgs-plancherel-and-spectral-quartic, item 4), `36(m_H² − m_Z²) = v²([3]² − 9(g² + g′²))`.
- `lt_iff`: over a strictly ordered commutative ring, with nonnegative masses and `v ≠ 0`, `m_Z < m_H ↔ g² + g′² < 8λ`.

N12 no longer carries a separate Plancherel-ordering reading for H versus Z. The comparison is an inequality between the existing quartic premise and the gauge couplings; this PR does not evaluate it (no values enter the proof).
