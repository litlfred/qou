# C9-Λ round 8: an anchor for Λ under R2 (preregistration)

Date 2026-12-03. Owner standing instruction (22:54Z): *"keep trying to derive and
close compute / error gaps"*. Round 7 showed the one consistent functional (R2)
gives release `Λ·ln(t_L/t_Ω)`, so Q_β needs `Λ/m_e = 0.97199`. Readings only;
nothing wired. Issue #10846.

## 1. Literature first

- **KMS** (Bratteli–Robinson II §5.3): β is a parameter of the state. A scale
  relative to m_e needs an anchor `m_e = −Λ·L(Z_X)` (round 2, `anchor_release_ratio`).
- **Quantum trace as Markov trace** (Turaev, *Quantum invariants* I.1; Kassel XIV;
  Jones 1987 §5): the normalised quantum trace `Tr(K·x)/Tr(K)` on `V^{⊗n}` is a
  Markov trace. Restricting to one weight space is the charge-resolved functional
  of R2 (round 6).
- **Consistency principle (round 7, K2):** the anchor must be read by the same
  functional as the release. Under R1 that was the Markov state τ_e (ruled unit).
  Under R2 the anchor must be the electron word read **charge-resolved**.

## 2. Candidates (fixed before computing)

The electron word `e = σ₁σ₂σ₁` on three strands, Jimbo R-matrix (round 6 convention).

- **A1(u).** Sector-normalised: `Z = t_u(e)/t_u(1)` for u = 1 (= u = 2 by the
  up/down symmetry), where `t_u(1) = C(3,u)` is the sector dimension.
- **A2.** K-weighted, normalised: `Z = Σ_u q^{2u−3} t_u(e) / Σ_u q^{2u−3} C(3,u)`
  (the normalised quantum trace; expected to be a Markov state at some z).
- **A3.** K-weighted sector u = 1: `Z = q^{−1} t_1(e)/(q^{−1}·3)`; this equals A1(1)
  (a common weight cancels), recorded as a check.

Principled: A1(1) and A2. Prediction **P1**: neither lands within 10 %.

**Disclosure (reading only).** While drafting I computed that the neutral lepton
sector trace `t_Ω = 0.372890` as an anchor gives `Λ/m_e = −1/ln t_Ω = 1.01371`,
which is +4.29 % on Q_β. It is not the electron, and it is the same trace that
enters the release, so the release would cancel itself into a ratio of logs. It
is scored and labelled post hoc.
