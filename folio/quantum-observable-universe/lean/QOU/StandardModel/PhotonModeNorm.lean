/-
  The photon mode norm `1/(2ω)` is the vacuum variance of an oscillator, as a ring identity.

  Let `A` be a ring that is an algebra over a commutative ring `R`, and let `Q P : A` satisfy the
  canonical commutation relation `Q P − P Q = i • 1` with `i ∈ R`, `i² = −1`. For `ω ∈ R` put

    `a  := ω • Q + i • P`,   `a* := ω • Q − i • P`

  (the ladder operators multiplied by `√(2ω)`, so that no square root is needed). A *vacuum* is an
  `R`-linear functional `φ : A → R` with `φ 1 = 1` that kills `a` on the right and `a*` on the left:
  `φ (x a) = 0` and `φ (a* x) = 0` for every `x` (that is `a|0⟩ = 0` and `⟨0|a* = 0`). Then

    `4 ω² · φ (Q²) = 2 ω`                              (`four_omega_sq_vacuum_variance`)

  with no hypothesis on `ω`, and `2 ω · φ (Q²) = 1` as soon as `2ω` is a non-zero-divisor
  (`two_omega_vacuum_variance`). This is `⟨0|Q²|0⟩ = 1/(2ω)` in cleared form: the `1/2` of the Bethe
  prefactor `2α/(3π) = 4πα · 4π/(2π)³ · 1/2 · 2/3` (claim 3 of
  `computations/probes/lamb_photon_mode_lattice/FINDINGS.md`). The companions `4 φ(P²) = 2ω` and
  `4 φ(P² + ω²Q²) = 4ω` (zero-point energy `ω/2`) follow the same way, and
  `bethe_prefactor_assembly` multiplies the four factors.

  Why it holds: `a a* − a* a = 2ω` (`ladder_comm`), and `2ωQ = a + a*`, so
  `4ω² Q² = (a + 2a*) a + a* a* + 2ω`; the first two terms end in `a` or start with `a*`, so the
  vacuum sees only the constant `2ω`.

  Ring-first: no order, no square root, no division, no `q`, no matrix; the scalars act through the
  algebra structure only; measured values appear nowhere. Probe and preregistration:
  `computations/probes/photon_mode_norm/`.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import QOU.StandardModel.PhotonModeLatticeTrace

namespace QOU.StandardModel.PhotonModeNorm

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The scaled annihilator `a = ω Q + i P` (`√(2ω)` times the usual one). -/
def ann (ω i : R) (Q P : A) : A := ω • Q + i • P

/-- The scaled creator `a* = ω Q − i P`. -/
def cre (ω i : R) (Q P : A) : A := ω • Q - i • P

/-- A vacuum for `(ω, i, Q, P)`: an `R`-linear functional, normalised, killing `a` on the right and
`a*` on the left (`a|0⟩ = 0`, `⟨0|a* = 0`). -/
structure IsVacuum (ω i : R) (Q P : A) (φ : A → R) : Prop where
  add : ∀ x y, φ (x + y) = φ x + φ y
  smul : ∀ (r : R) x, φ (r • x) = r * φ x
  one : φ 1 = 1
  ann : ∀ x, φ (x * ann ω i Q P) = 0
  cre : ∀ x, φ (cre ω i Q P * x) = 0

/-- The ladder relation `a a* − a* a = 2ω`, from `[Q, P] = i` and `i² = −1`. -/
theorem ladder_comm (ω i : R) (Q P : A) (hi : i * i = -1) (hQP : Q * P - P * Q = i • (1 : A)) :
    ann ω i Q P * cre ω i Q P - cre ω i Q P * ann ω i Q P = (2 * ω) • (1 : A) := by
  unfold ann cre
  simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm]
  linear_combination (norm := module) (-2 * ω * i) • hQP - (2 * ω) • hi • (1 : A)

/-- `2ωQ = a + a*`. -/
lemma two_omega_Q (ω i : R) (Q P : A) : (2 * ω) • Q = ann ω i Q P + cre ω i Q P := by
  unfold ann cre; module

/-- `2iP = a − a*`. -/
lemma two_i_P (ω i : R) (Q P : A) : (2 * i) • P = ann ω i Q P - cre ω i Q P := by
  unfold ann cre; module

/-- `4ω² Q² = (a + 2a*) a + a* a* + 2ω`: every term but the constant ends in `a` or starts
with `a*`. -/
lemma four_omega_sq_Q_sq (ω i : R) (Q P : A) (hi : i * i = -1)
    (hQP : Q * P - P * Q = i • (1 : A)) :
    (4 * ω ^ 2) • (Q * Q) = (ann ω i Q P + (2 : R) • cre ω i Q P) * ann ω i Q P
      + cre ω i Q P * cre ω i Q P + (2 * ω) • (1 : A) := by
  unfold ann cre
  simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_add,
    smul_sub, smul_smul]
  linear_combination (norm := module) (-2 * ω * i) • hQP - (2 * ω) • hi • (1 : A)

/-- `4 P² = 2ω − (a − 2a*) a − a* a*`. -/
lemma four_P_sq (ω i : R) (Q P : A) (hi : i * i = -1) (hQP : Q * P - P * Q = i • (1 : A)) :
    (4 : R) • (P * P) = (2 * ω) • (1 : A) - (ann ω i Q P - (2 : R) • cre ω i Q P) * ann ω i Q P
      - cre ω i Q P * cre ω i Q P := by
  unfold ann cre
  simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_add,
    smul_sub, smul_smul]
  linear_combination (norm := module) (-2 * ω * i) • hQP - (2 * ω) • hi • (1 : A)
    + (4 : R) • hi • (P * P)

/-- **The vacuum variance, cleared:** `4ω² ⟨Q²⟩ = 2ω`, with no hypothesis on `ω`. -/
theorem four_omega_sq_vacuum_variance {ω i : R} {Q P : A} {φ : A → R}
    (hφ : IsVacuum ω i Q P φ) (hi : i * i = -1) (hQP : Q * P - P * Q = i • (1 : A)) :
    4 * ω ^ 2 * φ (Q * Q) = 2 * ω := by
  have h := congrArg φ (four_omega_sq_Q_sq ω i Q P hi hQP)
  rw [hφ.smul, hφ.add, hφ.add, hφ.ann, hφ.cre, hφ.smul, hφ.one] at h
  linear_combination h

/-- **`⟨0|Q²|0⟩ = 1/(2ω)`**, in cleared form, whenever `2ω` is a non-zero-divisor. -/
theorem two_omega_vacuum_variance {ω i : R} {Q P : A} {φ : A → R}
    (hφ : IsVacuum ω i Q P φ) (hi : i * i = -1) (hQP : Q * P - P * Q = i • (1 : A))
    (hreg : IsLeftRegular (2 * ω)) :
    2 * ω * φ (Q * Q) = 1 := by
  apply hreg
  simp only
  linear_combination four_omega_sq_vacuum_variance hφ hi hQP

/-- The momentum variance, cleared: `4 ⟨P²⟩ = 2ω`. -/
theorem four_vacuum_momentum_variance {ω i : R} {Q P : A} {φ : A → R}
    (hφ : IsVacuum ω i Q P φ) (hi : i * i = -1) (hQP : Q * P - P * Q = i • (1 : A)) :
    4 * φ (P * P) = 2 * ω := by
  have h := congrArg φ (four_P_sq ω i Q P hi hQP)
  rw [sub_eq_add_neg, sub_eq_add_neg, hφ.smul, hφ.add, hφ.add, hφ.smul, hφ.one,
    ← neg_mul, hφ.ann, ← neg_one_smul R (cre ω i Q P * _), hφ.smul, hφ.cre] at h
  linear_combination h

/-- The zero-point energy, cleared: `4 ⟨P² + ω²Q²⟩ = 4ω`, i.e. `⟨H⟩ = ω/2` for
`H = (P² + ω²Q²)/2`. -/
theorem four_vacuum_energy {ω i : R} {Q P : A} {φ : A → R}
    (hφ : IsVacuum ω i Q P φ) (hi : i * i = -1) (hQP : Q * P - P * Q = i • (1 : A)) :
    4 * φ (P * P + ω ^ 2 • (Q * Q)) = 4 * ω := by
  rw [hφ.add, hφ.smul]
  linear_combination four_vacuum_momentum_variance hφ hi hQP
    + four_omega_sq_vacuum_variance hφ hi hQP

/-- **Assembly of the Bethe prefactor.** With the charge `e² = 4πα`, the transverse trace
`3T = 2` (`PhotonModeLatticeTrace.three_avg_zz`, PR 14420), the mode norm `2ωN = 1`
(`two_omega_vacuum_variance`) and the 3D mode density `2π²ρ = ω²` (the shell measure
`4πω²/(2π)³`; its heat transform is `QOU.Transcendental.StandardModel.PhotonModeDensityHeat`), the
product `G₀ = e² T ρ N` satisfies `4πω (3π G₀ − 2αω) = 0`. Here `π` is any ring element: the
identity is algebraic. -/
theorem bethe_prefactor_assembly_cleared (α π ω e2 T N ρ : R)
    (he : e2 = 4 * π * α) (hT : 3 * T = 2) (hN : 2 * ω * N = 1) (hρ : 2 * π ^ 2 * ρ = ω ^ 2) :
    4 * π * ω * (3 * π * (e2 * T * ρ * N) - 2 * α * ω) = 0 := by
  subst he
  linear_combination (16 * π ^ 3 * α * ω * ρ * N) * hT + (16 * π * α * ω * N) * hρ
    + (8 * π * α * ω ^ 2) * hN

/-- `3π G₀ = 2αω`, i.e. `G₀ = (2α/(3π)) ω`, when `4πω` is a non-zero-divisor. -/
theorem bethe_prefactor_assembly (α π ω e2 T N ρ : R)
    (he : e2 = 4 * π * α) (hT : 3 * T = 2) (hN : 2 * ω * N = 1) (hρ : 2 * π ^ 2 * ρ = ω ^ 2)
    (hreg : IsLeftRegular (4 * π * ω)) :
    3 * π * (e2 * T * ρ * N) = 2 * α * ω := by
  have h := bethe_prefactor_assembly_cleared α π ω e2 T N ρ he hT hN hρ
  apply hreg
  simp only
  linear_combination h

/-- **The prefactor on a cubic mode shell.** Let `avg` be an additive, `R`-homogeneous average
over the modes `S` of a cubic shell, `J` the mode weight and `p i` the diagonal of a rank-two
polarisation sum, with `avg (J · p i)` the same on every axis (the hypotheses of
`PhotonModeLatticeTrace.three_avg_zz`). Put `Z = avg (J · p 2)` (the density the `z`-dipole sees)
and suppose the scalar density `avg J` satisfies `2π² avg J = ω²`. With `e² = 4πα` and the mode
norm `2ωN = 1`, the cleared prefactor identity `4πω (3π e² Z N − 2αω) = 0` holds: the `2/3` is no
longer a hypothesis but the trace theorem. -/
theorem bethe_prefactor_of_cubic_shell {S : Type*} (α π ω e2 N : R) (avg : (S → R) → R)
    (hadd : ∀ f g, avg (f + g) = avg f + avg g)
    (hscal : ∀ (c : R) f, avg (fun s => c * f s) = c * avg f)
    (J : S → R) (p : Fin 3 → S → R)
    (htr : ∀ s, p 0 s + p 1 s + p 2 s = 2)
    (hsym : ∀ i j : Fin 3, avg (fun s => J s * p i s) = avg (fun s => J s * p j s))
    (he : e2 = 4 * π * α) (hN : 2 * ω * N = 1) (hρ : 2 * π ^ 2 * avg J = ω ^ 2) :
    4 * π * ω * (3 * π * (e2 * avg (fun s => J s * p 2 s) * N) - 2 * α * ω) = 0 := by
  have hZ := QOU.StandardModel.PhotonModeLatticeTrace.three_avg_zz avg hadd hscal J p htr hsym
  subst he
  linear_combination (16 * π ^ 3 * α * ω * N) * hZ + (16 * π * α * ω * N) * hρ
    + (8 * π * α * ω ^ 2) * hN

/-- **The mode norm `1/(2ω)` is a vacuum variance**, every item of `prop:photon-mode-norm`, over any
commutative ring: (1) the ladder commutator, (2) the second moments in a vacuum, (3) the assembly of
Bethe's prefactor. -/
theorem photon_mode_norm {ω i : R} {Q P : A} (hi : i * i = -1) (hQP : Q * P - P * Q = i • (1 : A)) :
    ann ω i Q P * cre ω i Q P - cre ω i Q P * ann ω i Q P = (2 * ω) • (1 : A) ∧
    (∀ φ : A → R, IsVacuum ω i Q P φ →
      4 * ω ^ 2 * φ (Q * Q) = 2 * ω ∧ 4 * φ (P * P) = 2 * ω ∧
      4 * φ (P * P + ω ^ 2 • (Q * Q)) = 4 * ω ∧
      (IsLeftRegular (2 * ω) → 2 * ω * φ (Q * Q) = 1)) ∧
    ∀ α π e2 T N ρ : R, e2 = 4 * π * α → 3 * T = 2 → 2 * ω * N = 1 → 2 * π ^ 2 * ρ = ω ^ 2 →
      4 * π * ω * (3 * π * (e2 * T * ρ * N) - 2 * α * ω) = 0 ∧
      (IsLeftRegular (4 * π * ω) → 3 * π * (e2 * T * ρ * N) = 2 * α * ω) :=
  ⟨ladder_comm ω i Q P hi hQP, fun _ hφ => ⟨four_omega_sq_vacuum_variance hφ hi hQP,
    four_vacuum_momentum_variance hφ hi hQP, four_vacuum_energy hφ hi hQP,
    two_omega_vacuum_variance hφ hi hQP⟩, fun α π e2 T N ρ he hT hN hρ =>
    ⟨bethe_prefactor_assembly_cleared α π ω e2 T N ρ he hT hN hρ,
      bethe_prefactor_assembly α π ω e2 T N ρ he hT hN hρ⟩⟩

end QOU.StandardModel.PhotonModeNorm
