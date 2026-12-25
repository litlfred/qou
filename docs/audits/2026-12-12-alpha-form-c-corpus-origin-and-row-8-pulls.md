# Row 8 (measurement-limited): which part is model-limited, and does the corpus fix Form C's extra term? (2026-12-12)

**Scope (a), corpus-only audit plus arithmetic on recorded values. Nothing wired, no number changes, no new probe.** Literature first: held audits only (`2026-11-27-alpha-em-conditionals-content.md`, `2026-12-04-error-attribution.md`, `2026-12-05-alpha-lepton-honest-labels-in-main-volume.md`) and the conjecture `observations/alpha-em-two-loop-bloch-schwinger.md`.

## 1. Pulls per measurement (the table already exists; this adds the Form C column)
Source of the measurements: `computations/probes/error_attribution/error_attribution_probe.py` and `observations/fine-structure-data.md` (CODATA 2022, Cs Parker 2018, Rb Morel 2020, g-2 Fan 2023). Model values as recorded in ACCURACY.md: Form B 137.035999127, Form C 137.035999174. Pull = (model − measured)/σ_measured (model σ not included).
| measurement | alpha^-1 | Form B pull | Form C pull |
|---|---|---|---|
| CODATA 2022 | 137.035999177(21) | -2.38 | -0.14 |
| Cs Parker 2018 | 137.035999046(27) | +3.00 | +4.74 |
| Rb Morel 2020 | 137.035999206(11) | -7.18 | -2.91 |
| g-2 Fan 2023 | 137.035999166(15) | -2.60 | +0.53 |
The Rb and Cs determinations differ by 1.168 ppb; Form C minus Form B is 0.343 ppb, 29 % of that spread. No measurement can currently decide between B and C, and which of them has the smaller pull depends on which measurement is chosen (Form C is worse than Form B against Cs). For m_tau/m_e the same table is in `2026-12-04-error-attribution.md` (pulls +0.92σ CODATA 2022, +0.44σ PDG 2024; the edition spread is 38.9 ppm, 64 % of the residual). Nothing to add.

## 2. Does the corpus fix Form C's extra term without CODATA? No.
Corpus-only reading (no measured value enters):
* The conjecture states the extra term `c_2 α² = (q+q^-1) Δ_B3(q) α²/(64π²)` as a hypothesis: "the hypothesis added here is that the two-loop term is this Bloch defect with this tiling measure", resting on chosen data (index 9, prefactor q, zero mode 2/(3π), Habiro normalisation, the integer 12).
* The Lean class takes `delta_B3` as a free real with `0 ≤ δ` and is a one-parameter envelope: `AlphaEmTwoLoopBlochSchwingerClass q δ α ↔ δ = deltaReq q α`; every α with deltaReq ≥ 0 satisfies it (`AlphaEmFormCConditionalContent.lean`, `class_of_deltaReq_nonneg`). The Form C claim is the single equation `deltaB3 q = deltaReq q α`; "the corpus has none" derivation of the coefficient (audit 2026-11-27).
* `C1` (Δ = ζ(3) − Li3(q^-2)) is one of six pre-registered candidates and bean `qou-aemx` forbids choosing among them by residual; Δ_B3 at real q is a real trilogarithm value, not yet the regulator of a Bloch-group element, so "Bloch-B3" is a label (PR 9447).
Result: no corpus object determines the coefficient; its agreement with CODATA (-0.16σ) is therefore a comparison on a selected candidate, not evidence of derivation. Form B remains Conditional on its additive premise. The remaining row-8 content is measurement-limited; nothing here moves any number. No test run (any numeric test would be selection against a quantity inside the measurement spread).
