# β-stability line: isospin twist wired into the mass table

Owner, 2026-12-01 (~14:38Z, card answer relayed by the M_tower lead): *"Wire twist, regenerate (Rec.)"*. The ruling is recorded in `docs/coordination/owner-rulings.md`. It closes the precondition (a) of bean qou-cd2y.

> **Status flag (owner, 2026-12-01, #10765: *"Keep + flag (Rec.)"*):** the scored β line is **ruled, not derived**. Its isospin twist κT(T+1) is the ruled full twist; the derived braid twist is about 1/540 too small (addendum below). The witness carries the same flag (`status_flag`). The derivation of the symmetry energy is open (owner: *"need derivation"*).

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

## Addendum: the derived 1/A twist (diagnostic, unscored)

Owner, 2026-12-01 (~15:05Z, recorded in #10749): *"Test derived 1/A (Rec.)"*.

**What is derived.** `QOU/Nuclear/IsospinTwistWrithe.lean` (PR #9747, qou-o8lo) gives the braid-channel T(T+1) coefficient as κ·e/(N(N−1)), with N = 3A and e the writhe of the nucleus word. No constant is fitted, and the leading constant follows from the writhe:

| reading | e | coefficient | status | at A = 208 |
|---|---|---|---|---|
| γγ words (the corpus's own) | 0 | 0 | derived (`GammaGammaWordSelection.writhe_eq_zero`) | 0 |
| chain, every bridge letter +1 | A − 1 | κ(A−1)/(3A(3A−1)) ≈ κ/(9A) | magnitude derived; sign **assumed** (G5) | 4.2·10⁻⁴ MeV |
| bound, any bond signs | \|e\| ≤ A − 1 | ≤ 2κ/(9A) | derived (`abs_ttCoeff_le_of_chain`) | 8.3·10⁻⁴ MeV |
| full twist (wired, #10724) | N(N−1) | κ | ruled, not derived | 0.78 MeV |

**Result** (`computations/probes/beta-stability-line.witness.json`, `diagnostic_1overA_twist_UNSCORED`):

| reading | β⁻ side | β⁺/EC side | isobars with a line | valley Z* at A = 56 / 120 / 208 |
|---|---|---|---|---|
| γγ (0) | 0/1009 | 1231/1231 | 0 | none / none / none |
| chain | 0/1009 | 1231/1231 | 0 | none / none / none |
| bound | 0/1009 | 1231/1231 | 0 | none / none / none |
| full twist | 842/1009 | 662/1231 | 132 | 23 / 52 / 91 (observed 26 / 50 / 82) |

At the bound, the most favourable case, every step in the Fe, Sn and Pb chains reads β⁺:
- A = 56: Q runs from −7.9 to −9.7 MeV for Z = 23…28.
- A = 208: Q runs from −17.9 to −19.0 MeV for Z = 79…84.

The derived braid-channel 1/A term is about 1.9·10⁻³ (≈ 1/540) of a classical symmetry coefficient (≈ 4a_sym/A ≈ 93/A MeV per T², against ≤ 0.17/A). For **any** bond signs, it reproduces the Coulomb-only, one-sided line. It cannot supply the valley.

**Not changed.** The scored β line, the mass table and every existing witness field (the diff only adds fields). The symmetry energy has to come from elsewhere: the block multiplicity (−2T²/N, qou-o8lo; no energy map yet), another functional, or non-γγ words (qou-qve5).
