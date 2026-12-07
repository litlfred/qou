# Preregistration: E₀ from conservation at the β vertex (pass 9C)

Written 2026-12-07, before any computation for this pass. Inputs allowed: q (symbolic; q₀ only
for comparison numbers), m_e (CAL-1 unit). **No measured value and no Q_β value enters the
derivation.** Measured values and the posited E₀ appear only as comparison. Exact arithmetic
(sympy over ℚ(q); mpmath at 60 dps only for transcendental comparison numbers).

Target (posited, `DecayEnergyScale`, `qbeta_e0.tower_summed`):
E₀ = m_e · 1/(q(q−1)) · 1/(1−ℏ²), ℏ = 1 − q⁻¹. Pieces: (A) 1/(q(q−1)) = q⁻¹ℏ/P (proved,
`NeutronPressureUnit`), (B) the tower factor 1/(1−ℏ²), (C) the unit m_e.
(The 2026-12-04 U-1 ruling made m_e/f the canonical unit; this pass tests the order-zero form
named in the task, and reports how U-1 changes any conclusion.)

Corpus grep done before writing: no prior use of "over-rotation"; V's eigenphase
θ = 2π/3 + 0.025423 at q₀ is recorded (audit 2026-11-20 §17, all-k selection); the word
correction tr_W(V³) = 3 − h⁴[3] is proved (`FlavourSplitWordShare`); the tower is ℏ² per level
from the Frobenius pairing given the ℏ-jet coordinate (`TowerFactorStructure`); E₀/m_e is the
σ⁻¹ resolvent Σ_{k≥2} q⁻ᵏ (audit 2026-12-04 e0-scale, a Reading).

## Direction (i): over-rotation of V = σ₀σ₁⁻¹ in the 2-dim Hecke rep

Setup: σ² = hσ + 1, h = q − q⁻¹, eigenvalues q, −q⁻¹; explicit 2×2 matrices satisfying the
braid relation. 2cos θ = tr V. δ = 3θ − 2π.

- I1. Predict tr V = −1 − h², det V = 1. (Exact check.)
- I2. Predict the algebraic over-rotation 4 sin²(δ/2) = 2 − tr V³ is an exact polynomial in h,
  and equals the corpus word correction h⁴[3] (so the over-rotation is already in Q_β as the
  −0.194 % word term, not as the scale).
- I3. Predict δ is NOT a rational function of q (it is a logarithm of an algebraic function), so
  no identity δ·m_e·R(q) = E₀ with R from the fixed list below can hold; only leading orders can
  be compared. Order of vanishing at q = 1: predict ord(δ) = 2, ord(E₀/m_e) = −1.
- I4. Fixed candidate list (no others will be scored): m_e·δ, m_e·δ/P, m_e/δ, m_e·ℏ/δ,
  m_e·4sin²(δ/2)/P, m_e/(4 sin²(δ/2)). Predict: none equals E₀ or E₀_tower identically; report
  ratio to E₀_tower at q₀ (comparison only). A candidate counts as reproducing E₀ only if the
  identity is exact in q.

## Direction (ii): conservation, 3 strands × per-strand pressure excess P/2 × Dirac unit

- C1. Candidates E = 3·(P/2)·m_e·w with w ∈ {q⁻², 2q⁻¹ℏ, ℏ², 1}, and the full loop excess
  m_e·w·(([2]/2)³ − 1). Predict: every candidate vanishes at q = 1 (ord ≥ 2) while E₀ has a
  simple pole, so none reproduces m_e·q⁻¹ℏ/P. The pressure enters E₀ in the denominator.
- C2. Report the exact unit U that would be needed: U = E₀/(3P/2). Predict it has a pole of
  order 3 at q = 1, so it is not a Dirac weight (all Dirac weights are polynomials in q⁻¹).

## Direction (iii): the tower factor as repeated V-cycles with ratio ℏ²

- T1. Predict V acts as 1 on both 1-dim reps of H₃ and has |eigenvalues| = 1 on the 2-dim rep
  (for 0 ≤ h² ≤ 1), so V^n has spectral radius 1 in every irrep: V-cycles alone give no
  geometric ratio, and in particular not ℏ².
- T2. Predict the exact identity 1 − ℏ² = q⁻² + 2q⁻¹ℏ (the 𝒟² down weights X² + mixed), so the
  tower factor is the mean number of steps of a renewal chain that stays up with the Y² weight ℏ²
  and comes down with X² + mixed, with finite truncations exact:
  (q⁻² + 2q⁻¹ℏ)·Σ_{n<N} ℏ^{2n} = 1 − ℏ^{2N}. This derives the form of the series GIVEN that each
  cycle carries the 𝒟² weights; whether a V-cycle is a 𝒟² step is not derived by it.

## Verdict rule

A piece is "derived" only if an exact identity in q produces it from corpus objects with no
fitted constant and no measured or Q_β input. Near numerical agreement is reported as
comparison and does not count. Lean-prove every exact identity that holds (generic CommRing,
q·qi = 1).
