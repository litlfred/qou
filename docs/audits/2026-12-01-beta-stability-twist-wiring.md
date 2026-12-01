# β-stability line: isospin twist wired into the mass table

Owner, 2026-12-01 (~14:38Z, card answer relayed by the M_tower lead): *"Wire twist, regenerate (Rec.)"*. The ruling is recorded in `docs/coordination/owner-rulings.md`. It closes the precondition (a) of bean qou-cd2y.

## Change

`computations/mass_table_comprehensive.py` adds three **unscored** columns:
- `B_twist_MeV` = −κT(T+1), with κ = 2α ln q, α = m_e·8·G (G is Catalan's constant; m_e is CAL-1) and T = |N−Z|/2 (PRs #9685 / #9706);
- `B_ruled_em_twist_MeV` = B_ruled_em + B_twist;
- `m_ruled_em_twist_MeV`.

Every existing column is byte-identical, `m_ruled_em_MeV` included, so the cross-checks in `composite_beta_writhe_coulomb_accuracy_probe` and `ring_mass_alpha_beta_probe` are unchanged.

The β-stability probe now reads `m_ruled_em_twist_MeV` first. The ring probe's EM-only reproduction check is keyed to the EM column (it stays twist-free), not to the presence of `B_twist_MeV`; its data are unchanged.

## Result (`computations/probes/beta-stability-line.witness.json`, now q0-stamped)

| | β⁻ side | β⁺/EC side | total |
|---|---|---|---|
| committed before (nothing wired) | 1009/1009 | 0/1231 | 1009/2240 |
| Coulomb only (not committed) | 0/1009 | 1231/1231 | 1231/2240 |
| **ruled + Coulomb + twist** | **842/1009** | **662/1231** | **1504/2240** |

The result is two-sided for the first time: 132 isobars have one crossing in both model and AME, and the mean |Z*_model − Z*_exp| is 2.46.

Named chains, where model Z* is the first Z whose β⁻ Q is negative:

| A | model Z* | stable Z | offset |
|---|---|---|---|
| 16 | 7 | 8 (O) | −1 |
| 40 | 17 | 20 (Ca) | −3 |
| 56 | 23 | 26 (Fe) | −3 |
| 90 | 38 | 40 (Zr) | −2 |
| 120 | 52 | 50 (Sn) | +2 |
| 160 | 70 | 66 (Dy) | +4 |
| 208 | 91 | 82 (Pb) | +9 |

The valley sits too neutron-rich below A ≈ 100 and too proton-rich above it. This is the expected signature of a symmetry term that grows as T² **without the 1/A** of the classical (N−Z)²/A. At ²⁰⁸Pb, B_twist = −395 MeV, while the classical symmetry energy is ≈ 214 MeV.

## Caveats (for the owner)

- qou-o8lo (PR #9747, Lean `IsospinTwistWrithe`, `GammaGammaWordSelection.writhe_eq_zero`) proves two things: the braid-channel T(T+1) coefficient is writhe/(N(N−1)), which scales as Θ(1/A) on chain words; and it is exactly 0 on γγ-selected words. The wired term is the full-twist κT(T+1) **as ruled**, not that derivation. The A-scaling miss above is what qou-o8lo predicts.
- E_EM stays conditional on the CAL-3 r_rms length (PR #9691).
- The mass-table environment block no longer lists `pyhecke_native`: `scripts/build-pyhecke-native.sh` fails on current main with a pyo3 API mismatch (`allow_threads` not found). Every pre-existing column is byte-identical with and without it.

## Flag for its owner (no edit made)

The `binding_depth_stratified_*` producer asserts ²H B = 2.22456607 MeV at tolerance 1e-10, but the AME registry gives 2.2245662 (Δ ≈ 1.3e-7). The assertion will fail on its next re-run. The owning bean is **qou-09lg**: status todo, unclaimed, and the same producer family as its float-binding gap.
