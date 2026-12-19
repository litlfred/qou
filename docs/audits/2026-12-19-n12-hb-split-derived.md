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
