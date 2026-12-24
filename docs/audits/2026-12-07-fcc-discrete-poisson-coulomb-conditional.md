# PR #10883 reworked: the FCC discrete Poisson Coulomb is a Conditional row, not a Derived one

**Date:** 2026-12-07 · **PR:** #10883 · **Owner card:** 2026-12-07 00:15Z, option "Rework it as Conditional" · **Lean:** [`QOU/Nuclear/FccDiscretePoissonCoulomb.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/FccDiscretePoissonCoulomb.lean) · **Conjecture:** [`conj:fcc-discrete-poisson-coulomb`](../../folio/quantum-observable-universe/observations/fcc-discrete-poisson-coulomb.md)

## What the PR said and what it held

The title promised a Derived `FccDiscretePoissonCoulomb` (CAL-3), a Joyce–Mano recurrence and a Coulomb promotion in ACCURACY.md. The branch held only three bibliography entries (Inoue 1974, Mano 1974, Joyce 1998). The value itself was already on main as a side number in the tritium row: `ΔE_C(³He − ³H) = α · m_π · (2π/3) · (W − 1) = 0.735207 MeV`, with `W = 9 Γ(1/3)⁶ / (2^{14/3} π⁴)` the FCC lattice Green function at the origin (Watson 1939), in `computations/qbeta/qbeta_nine_strand_stinespring_volume_probe.py`.

## Why it is Conditional

Two statements make up the value, and only one of them is a theorem.

1. **Lattice facts (classical).** The random-walk normalised FCC Green function obeys `G(0) − G(1,1,0) = 1` (discrete Poisson equation plus octahedral symmetry) and `G(0) = W`. These are carried by the existing class `FccLatticeGreen` and the proved identity `watson_cserti_harmonic_nn_identity`.
2. **The physical reading (conjecture).** The ³He–³H Coulomb difference is one rigid nearest-neighbour proton pair on a grid of step `λ̄_π`, with no smearing and no charge-symmetry breaking. Nothing in the corpus derives the step `λ̄_π` for this grid, and the literature puts charge-symmetry breaking at about a tenth of the split (Nolen–Schiffer 1969; Okamoto). So the row can only be Conditional (owner ruling 2026-12-03: compute improvements are wired as Conditional rows behind a compiled Lean class, never Derived).

## What landed

* Lean class `FccDiscretePoissonCoulombClass` (extends `FccLatticeGreen`, **no instance**), theorem `e3he_eq_scale_mul_origin_sub_one` (`e = s (G(0) − 1)`), theorem `watson_blob_vs_poisson` (the Watson-blob row and this row are one lattice fact at two lengths: `3 s e_W = s_W q⁻² e_P`), and a rational consistency model. No measured number appears in any proof.
* Conjecture block `conj:fcc-discrete-poisson-coulomb`.
* ACCURACY.md row: **0.7352 MeV vs AME2020 0.7638 MeV, −3.74 %**, Conditional; agreement discrepant. The Watson–FCC blob row (−0.78 %) is unchanged and remains the closer reading; the two differ only in the length.
* The bibliography entries from the original branch.

## Literature

Watson, Quart. J. Math. 10 (1939) 266 (origin value). Inoue, J. Math. Phys. 15 (1974) 704 and Mano, J. Math. Phys. 15 (1974) 2175 (FCC Green function at general lattice points by recurrence). Joyce, J. Phys. A 31 (1998) 5105 (cubic modular transformation; exact forms). Cserti, Am. J. Phys. 68 (2000) 896 (resistor reading). Nolen–Schiffer, Ann. Rev. Nucl. Sci. 19 (1969) 471 (charge-symmetry breaking in mirror splits).

## Not done, and the lead it leaves

The Joyce–Mano recurrence (every `G(l,m,n)` as a rational combination of a few basic values) is not formalised. It is what a lattice site sum for A ≥ 5 would need if the Green function kernel replaced `1/r`; PR #12247 showed that kernel moves heavy mirror pairs by only one to two points, so it is not the lever for the Coulomb shape.

Scope (a): the conjecture is stated and its lattice part proved; whether a three-nucleon Coulomb energy is a single grid pair is open.
