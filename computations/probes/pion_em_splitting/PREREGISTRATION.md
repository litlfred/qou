# Pre-registration: π± − π⁰ splitting from the typed crossing operator

Date 2026-12-01. Bean `qou-mkem` (EM addend of m_K/m_π), route (a) of the light-hadron error budget
(`docs/audits/2026-12-01-light-hadron-error-budget.md`). User go: "work it".

## Disclosure (read first)

The C-averaged closed form below (r = (h²/4)/(1 + h²/2)) was worked out by hand while the rule was
being designed, and its size was compared with the measured value (~0.0107 vs 0.0647) **before**
this file was written. The rules R1–R4 were not changed after that comparison, and each one is
forced by an existing corpus object (cited). That comparison is still a contamination. Treat this
as a *partially blind* pre-registration. The C-violation gate G1 and the m-vs-m² arm were not
evaluated before writing.

## Observable

r := 1 − m²(π⁰)/m²(π±). It is dimensionless and independent of the CAL-3 pin.
Comparison only: PDG 2024 m_π± = 139.57039, m_π⁰ = 134.9768 MeV → r_exp = 0.0647415…

## Rules (fixed)

- **R1 (crossing types).** `def:typed-crossing-operator`: u–u ↦ σ, d–d ↦ σ⁻¹, mixed ↦ ½(σ + σ⁻¹).
- **R2 (antiquarks).** An antiquark carries the opposite orientation of its quark (u positive, d negative,
  so ū negative, d̄ positive). The type follows the orientation pair: (+,+) ↦ σ, (−,−) ↦ σ⁻¹, mixed ↦ mean.
  So ud̄ = (+,+), dū = (−,−), uū = dd̄ = mixed.
- **R3 (word).** A meson is the two-crossing word on B₂, as for the corpus charged pion σ₀² (gg-hadron table
  row `meson_pion_charged`): π⁺ = X_{ud̄}², π⁻ = X_{dū}², π⁰ = (uū − dd̄)/√2 with flavour-orthogonal
  states, so its mass functional is the mean of the uū and dd̄ values (no cross term).
- **R4 (functional).** m² ∝ |tr_M(word)|, with tr_M the convention-D Markov trace on H₂ (tr 1 = 1,
  tr σ = z_D = q³/(q²+1)), the functional of the gg-hadron table. m² (not m) because the meson ratio in
  the corpus is a mass-squared ratio (`meson-qcg-fusion-identity-mass-reading`).
  Secondary, labelled: m ∝ |tr_M|.

## Gates

- **G1 (C symmetry).** tr_M(π⁺) = tr_M(π⁻). If G1 fails, the charged mass is ill-defined under R4. Report the
  failure. The labelled secondary uses the C-average ½(π⁺ + π⁻). Both the π⁺-only and the π⁻-only values
  are also reported. None of the three is chosen by its residual.
- **G2 (sign).** π± heavier than π⁰ (r > 0). A wrong sign is reported, not repaired.

## What counts as what

- Whatever r comes out is reported as is. No rescaling, no added factor, no second word.
- The EM addend of m_K/m_π is **not** touched here. Strange has no orientation type in R1, so the kaon
  analogue is undefined, and saying so is part of the result.
