# What the quark hypercharge Y = 1/3 rests on (2026-12-05)

Owner card answer, 14:18Z: *"List all four inputs in one audit"*. No number, Lean statement or production row changes. Lean: [`QuarkHyperchargeFromDeterminant.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/QuarkHyperchargeFromDeterminant.lean), [`NeutralVLineSearch.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NeutralVLineSearch.lean), [`MatterHalfFromParity.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MatterHalfFromParity.lean). Literature read first (as cited in those files, not re-read here): Geng–Marshak 1989, Babu–Mohapatra 1989, Foot–Joshi–Lew–Volkas 1990 (charge quantisation with one neutral lepton); Baez–Huerta 2010; Furey 2016.

## The four inputs

| # | Input | Label | Evidence |
|---|---|---|---|
| 1 | Axioms Λ²V ≅ 𝟙, Λ³W ≅ 𝟙 trivialise Λ⁵(V ⊕ W*); an abelian charge commuting with SU(V) × SU(W) is constant on the lines of V (yV) and of W* (yW) and preserves it: 2yV + 3yW = 0 | Derived that this gives yL = −3·yQ | `yL_eq_neg_three_yQ` |
| 2 | Charge unit: T₃ = ±h with 2h = 1 (Q = T₃ + Y/2 in the card's units) | Input, now named inside N42's wording | `HyperchargeInputs.half` |
| 3 | Matter is one half of Λ(V ⊕ W*) | Half: Derived from fermion bilinears and no self-conjugate states. Which half: the charge sign, N37. The fermionic Fock space on V ⊕ W*: Open | `selfConjugateFree_blocks`, `odd_charges_eq_even_charges_neg` |
| 4 | N42: charge vanishes on one line of V | Named choice | `neutral_lepton_iff_six_yQ` |

Result: `6 yQ = ±1` is proved from 1, 2, 4 (`six_yQ_eq_pm`); N37 gives the sign (`quark_hypercharge_of_electron_negative`), so Y = 1/3 and the box coefficient 6Q̄ = 1. Conditional on class `HyperchargeInputs`, which has no instance.

## Equivalent forms of N42 (all Readings of one input, not independent support)

- one neutral lepton in the doublet (`neutral_lepton_iff_six_yQ`);
- 6 yQ = ±1, i.e. n = ±5 in the Witt-class normalisation; level-one ℤ/6 glue isotropic (`HyperchargeWittClass.glue_iff`);
- the always-neutral vacuum Λ⁰ (in the matter half, `vacuum_mem_even`) is the conjugate of a doublet member (`dirac_nu_iff_neutral_vLine`); equally the charged singlet Λ²V (`dirac_e_iff_neutral_vLine`).

## What does not force N42 (Negative, scope-(a))

Integrality of colour-singlet charges: at h = 1/2, yV = 3/2, yW = −1 the determinant is trivial, every colour-singlet wedge has integer charge and no line of V is neutral (`integral_singlets_without_neutral_line`). Furey's Q = N/3 makes the same choice.

## Downstream

Exposition: N37 and N42 rows; SM table pointer N8 → N42; neutron inner-box audit said "open", now Conditional. Compute: only the coefficient 6Q̄ of the axial log in `NeutronInnerRadiativeBox`; no row wired. Proofs: no change.

## Separate: Y(E)

Not this Y. [`2026-12-05-yE-dynamics-and-U1.md`](2026-12-05-yE-dynamics-and-U1.md): dynamics fixes shape only; the scale is U-1. A "one step = one unit" Reading was not raised.
