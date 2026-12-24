# C9-Λ round 12: read the anchor with the release's own functional (preregistration)

Date 2026-12-05. The owner asked to continue (09:09Z, relayed: *"continue work from before
you stalled"*), under the standing instruction to keep deriving gaps. Readings only. Issue #10846.
Pushed before computing.

## 1. Literature first

- **One functional, two uses.** In a KMS / Gibbs reading, energy differences between states
  are read by a single modular Hamiltonian (Bratteli–Robinson II §5.3). Rounds 8 to 11 read the
  release with one functional (R1 or R2) and the electron anchor with another (a sector trace,
  a dimension, an entropy). The consistent choice, using the same functional for both, has not
  been tried. Corpus check: no earlier C9-Λ doc reads the anchor with the release functional.
- **Charge step.** The release is a one-unit charge step: K-weight u = 1 → u = 2 on three
  strands (`release_decomposition`). The electron anchor read the same way is the same one-unit
  step on the electron's own space, `V^{⊗3}`.
- **Round 8 fact.** The electron word σ₁σ₂σ₁ has the same trace c in every weight sector
  (u = 0..3).

## 2. Derivation and predictions (fixed now)

- **R1 with the same functional.** The release is Λ·2 ln q per unit step, independent of the
  word. The anchor is also Λ·2 ln q. So m_e = Λ·2 ln q, hence Λ = m_e/(2 ln q) and
  **Q_β = m_e exactly** (−34.68 %). Predicted algebraically before running.
- **R2 with the same functional.** The anchor is Λ·ln(t_u/t_{u+1}) on the electron's space.
  Because t_u = c for all u, this is 0, so there is **no finite Λ**: the anchor is degenerate.
  Also checked with dimension-normalised sectors (C(3,1) = C(3,2), and the same for the
  q-binomials), which are still 0.
- **P0:** no cell within 10 %. There are 2 cells plus the degenerate checks.
