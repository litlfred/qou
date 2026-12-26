# Preregistration: can another trace, state or transfer resolvent replace the −12? (2026-12-26, bean qou-694w)

Written and committed before the probe script existed. Scope (a) for the numbers. Nothing is wired; q₀, the
pin, the defaults and the content blocks do not change.

## The class

The proton law in use is `m_p/m_e = 2 v F(q)/ħ² − 12`, with `v = Vol(4₁)`, `ħ = 1 − q⁻¹`,
`F = s·tr_M(V³)`, `s = [3]_q!/q³`, `V = σ₀σ₁⁻¹`. A replacement without a constant is a formula
`2 v G(q)/ħ²`. The factor 2, the volume and the pole are kept, because each has its own derivation or
reading on main. What varies is how the Hecke algebra H₃(q) is read:

- **Readings of the word**, `ρ` = normalised state, given by its weights on the blocks (3), (2,1), (1³):
  `tr_2` (the U_q(sl₂) quantum trace on V⊗³, i.e. the production Markov trace), `tr_3` (the U_q(sl₃) quantum
  trace on V⊗³), `can` (the symmetrising Frobenius trace), `reg` (the regular trace over 6), `cl_2`, `cl_3`
  (the ordinary traces on (C²)⊗³ and (C³)⊗³).
- **Readings of the handle**: outside the word, `G = s·ρ(V³)`; or inside it, `G = ρ(C·V³)`, with
  `C = Σ_w T_w T_{w⁻¹}` the Frobenius handle element, which acts on each block by its Schur element.
- **Transfer resolvents.** The pole is `1/ħ² = Σ_n (n+1)pⁿ`, `p = q⁻¹`. If each step also carries the
  holonomy `M`, it becomes `ρ((1 − pM)⁻²)`: `res_V3` has `M = V³`, `res_V` has `M = V`. Both with
  `ρ = tr_2` and `G/ħ²` replaced by `s·ρ((1 − pM)⁻²)`.

That is 6 × 2 + 2 = **14 candidates**, one of which (`tr_2`, handle outside) is the production law with its
constant removed. No candidate has a free parameter.

## Known before this file (not predictions)

- The production bulk term without the constant misses by about +6535 ppm (audit 2026-12-25). The canonical
  trace with the handle outside was scored there too (+6059 ppm).
- By hand, before writing this: with the handle outside, every state gives `ρ(V³) ≥ 1 − h⁴[3]_q/2`, and
  that is too large to absorb the 12. So the six outside candidates are expected to fail. A hand estimate
  also has `res_V3` lowering the value by much more than is needed.
- The six inside candidates and `res_V` were not estimated.

## Test

`q` is the pin from the fine-structure constant, `q_alpha` of
`computations/standard_model/topdown-symbolic-proton-mass-ratio.witness.json`. It has no proton input.
CODATA 2022: `m_p/m_e = 1836.152673426(32)`. Arithmetic is exact over Q at the printed digits of `q_alpha`,
with a rational enclosure of `v`.

**Pass:** relative miss at most 1 ppm. **Look-elsewhere:** 14 trials. A pass would be reported as a
candidate, not as a derivation, and nothing would be selected by its miss. The misses are printed for all
14, in the order above.
