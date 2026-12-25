/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# One branching step of the Jucys–Murphy spectrum, by intertwiners

The block units of `CableIntertwinerUnits` need the Jucys–Murphy idempotents `π_T` with
content eigenvalues. This file proves, ring-first and without matrices, the local facts
from which that spectrum is built one strand at a time (the Okounkov–Vershik recursion,
in its Hecke form).

Setting: `s² = (q − q⁻¹) s + 1`, `L' = s L s`, `L L' = L' L`, and a corner `f` (commuting
with `s`, hence with `Φ = s(L − L') + (q − q⁻¹) L'`) on which `Q(L) = 0`.

* `phi_sq_factor`: `Φ² = −(L − q² L')(L − q⁻² L')`.
* `spectrum_bound`: `Q(L') (L − q² L')(L − q⁻² L') = 0` on `f`. So every eigenvalue of
  `L_{n+1}` on a block of `L_n` is a root of `Q` or `q^{±2}` times the eigenvalue there:
  the addable contents of the smaller shape, or the content of the last box `± 1`.
* `eq_zero_of_diag`: the root `L' = L` drops (simple spectrum of `L` on `f`).
* `s_mul_of_row`, `s_mul_of_col`: on `(α, q^{±2} α)`, if the swapped value is not in the
  spectrum, `s` acts by `q` or `−q⁻¹`.
* `eq_zero_of_row_col`: with the braid relation, `s₁ ε = q ε` and `s₂ ε = −q⁻¹ ε` give
  `ε = 0` when `q + q⁻¹` is a unit: content pattern `(c, c+1, c)` is empty.
* Tools: `aeval_mul_of_eigen`, `intertwine_aeval`, `sub_mul_eq_zero_of_sq` (a simple root
  of `Q` is a semisimple eigenvalue), `eq_zero_of_eigen_not_root`.

Units are given as `x * y = 1`; no division, no matrices.

-- Ref: [okounkov-vershik1996] A. Okounkov, A. Vershik, Selecta Math. 2 (1996) 581–605.
-- Ref: [ram2003] A. Ram, J. Algebra 260 (2003) 367–415.
-/
import QOU.MassTheory.MTower.CableIntertwinerUnits
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Tactic.Module

namespace QOU.MassTheory.MTower.CableJMSpectrumStep
open Polynomial QOU.MassTheory.MTower.CableIntertwinerUnits

variable {R : Type*} [CommRing R] {B : Type*} [Ring B] [Algebra R B]

/-- Evaluation on an eigenvector. -/
theorem aeval_mul_of_eigen {L w : B} {β : R} (hw : L * w = β • w) (P : R[X]) :
    aeval L P * w = P.eval β • w := by
  induction P using Polynomial.induction_on' with
  | add p r hp hr => simp [add_mul, hp, hr, add_smul]
  | monomial n a =>
    have : ∀ n : ℕ, L ^ n * w = β ^ n • w := by
      intro n; induction n with
      | zero => simp
      | succ n ih => rw [pow_succ, mul_assoc, hw, mul_smul_comm, ih, smul_smul, pow_succ, mul_comm]
    rw [aeval_monomial, mul_assoc, this, mul_smul_comm, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, smul_smul, eval_monomial, mul_comm]


/-- An intertwining relation `X a = b X` passes to polynomials. -/
theorem intertwine_aeval {X a b : B} (h : X * a = b * X) (P : R[X]) :
    X * aeval a P = aeval b P * X := by
  have hp : ∀ n : ℕ, X * a ^ n = b ^ n * X := by
    intro n; induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ← mul_assoc, ih, mul_assoc, h, ← mul_assoc, ← pow_succ]
  induction P using Polynomial.induction_on' with
  | add p r hp' hr => simp [mul_add, add_mul, hp', hr]
  | monomial n c =>
    simp only [aeval_monomial, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
      mul_smul_comm, hp]

/-- **A unit root drops.** If `Q(L) w = 0`, `α` is a simple root of `Q` (the cofactor is a
unit at `α`) and `(L − α)² w = 0`, then `(L − α) w = 0`. -/
theorem sub_mul_eq_zero_of_sq {L w : B} {α u : R} {Q : R[X]} (hQ : aeval L Q * w = 0)
    (hroot : Q.IsRoot α) (hu : (Q /ₘ (X - C α)).eval α * u = 1)
    (hsq : (L - α • 1) * ((L - α • 1) * w) = 0) : (L - α • 1) * w = 0 := by
  set Q1 := Q /ₘ (X - C α)
  have hQ1 : (X - C α) * Q1 = Q := (mul_divByMonic_eq_iff_isRoot).2 hroot
  have hR : (X - C α) * ((Q1 - C (Q1.eval α)) /ₘ (X - C α)) = Q1 - C (Q1.eval α) :=
    (mul_divByMonic_eq_iff_isRoot).2 (by simp [IsRoot])
  set R1 := (Q1 - C (Q1.eval α)) /ₘ (X - C α)
  have hXL : aeval L (X - C α) = L - α • 1 := by
    simp [Algebra.algebraMap_eq_smul_one]
  -- `Q1(L) (L − α) w = Q(L) w = 0`
  have h1 : aeval L Q1 * ((L - α • 1) * w) = 0 := by
    rw [← mul_assoc, ← hXL, ← map_mul, mul_comm, hQ1, hQ]
  -- `Q1(L) = Q1(α) + (L − α) R1(L)`
  have h2 : aeval L Q1 = Q1.eval α • 1 + (L - α • 1) * aeval L R1 := by
    have := congrArg (aeval L) hR
    rw [map_mul, hXL, map_sub, aeval_C, Algebra.algebraMap_eq_smul_one] at this
    rw [this]; abel
  have hcomm : aeval L R1 * (L - α • 1) = (L - α • 1) * aeval L R1 := by
    rw [← hXL, ← map_mul, ← map_mul, mul_comm]
  have key : (L - α • 1) * aeval L R1 * ((L - α • 1) * w) = 0 := by
    rw [← hcomm, mul_assoc, hsq, mul_zero]
  have h3 : Q1.eval α • ((L - α • 1) * w) = 0 := by
    have := h1
    rw [h2, add_mul, smul_mul_assoc, one_mul, key, add_zero] at this
    exact this
  calc (L - α • 1) * w = (u * Q1.eval α) • ((L - α • 1) * w) := by rw [mul_comm, hu, one_smul]
    _ = 0 := by rw [mul_smul, h3, smul_zero]

/-- **No other root survives.** If `Q(L) w = 0`, `L w = β w` and `Q(β)` is a unit, `w = 0`. -/
theorem eq_zero_of_eigen_not_root {L w : B} {β u : R} {Q : R[X]} (hQ : aeval L Q * w = 0)
    (hw : L * w = β • w) (hu : Q.eval β * u = 1) : w = 0 := by
  rw [aeval_mul_of_eigen hw] at hQ
  calc w = (u * Q.eval β) • w := by rw [mul_comm, hu, one_smul]
    _ = 0 := by rw [mul_smul, hQ, smul_zero]

section Local

variable {q qi : R} (hq : q * qi = 1) {s L L' : B}
variable (hquad : s * s = (q - qi) • s + 1) (hL' : L' = s * L * s) (hc : L * L' = L' * L)
include hq hquad hL' hc

/-- `Φ² = −(L − q² L')(L − q⁻² L')`. -/
theorem phi_sq_factor :
    phi (q - qi) s L L' * phi (q - qi) s L L'
      = -((L - q ^ 2 • L') * (L - qi ^ 2 • L')) := by
  rw [phi_sq (rel_left _ _ _ _ hquad hL') (rel_right _ _ _ _ hquad hL') hc hquad]
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, hc]
  match_scalars <;> first | ring1 | linear_combination (-2 : R) * hq | linear_combination (2 : R) * hq | linear_combination hq2

/-- **Spectrum bound for the next Jucys–Murphy element.** On a corner `f` where `Q(L) = 0`,
`L' = s L s` satisfies `Q(L') (L − q² L')(L − q⁻² L') = 0`: its eigenvalues are roots of `Q`
or `q^{±2}` times an eigenvalue of `L`. -/
theorem spectrum_bound {f : B} (hf : f * phi (q - qi) s L L' = phi (q - qi) s L L' * f)
    {Q : R[X]} (hQ : aeval L Q * f = 0) :
    aeval L' Q * ((L - q ^ 2 • L') * (L - qi ^ 2 • L')) * f = 0 := by
  set Φ := phi (q - qi) s L L'
  have hi : Φ * aeval L Q = aeval L' Q * Φ :=
    intertwine_aeval (phi_mul_L (rel_left _ _ _ _ hquad hL') (rel_right _ _ _ _ hquad hL') hc) Q
  have hsq := phi_sq_factor hq hquad hL' hc
  calc aeval L' Q * ((L - q ^ 2 • L') * (L - qi ^ 2 • L')) * f
      = -(aeval L' Q * Φ * Φ * f) := by
        rw [mul_assoc (aeval L' Q) Φ Φ, hsq]; noncomm_ring
    _ = -(Φ * aeval L Q * Φ * f) := by rw [hi]
    _ = -(Φ * aeval L Q * (f * Φ)) := by rw [hf]; simp only [mul_assoc]
    _ = -(Φ * (aeval L Q * f) * Φ) := by simp only [mul_assoc]
    _ = 0 := by rw [hQ, mul_zero, zero_mul, neg_zero]

omit hq hc in
/-- **The diagonal eigenvalue drops.** On a corner `f` where `L` has simple spectrum `Q`,
a vector with `L ε = L' ε = α ε` is zero (`α` and `q − q⁻¹` units). -/
theorem eq_zero_of_diag {f ε : B} (hsf : s * f = f * s) (hfε : f * ε = ε) {Q : R[X]}
    (hQ : aeval L Q * f = 0) {α u ai hi : R} (hroot : Q.IsRoot α)
    (hu : (Q /ₘ (X - C α)).eval α * u = 1) (hα : L * ε = α • ε) (hα' : L' * ε = α • ε)
    (hai : α * ai = 1) (hhi : (q - qi) * hi = 1) : ε = 0 := by
  set w := s * ε
  have hfw : f * w = w := by simp only [w]; rw [← mul_assoc, ← hsf, mul_assoc, hfε]
  have hQw : aeval L Q * w = 0 := by rw [← hfw, ← mul_assoc, hQ, zero_mul]
  have hr := rel_right _ _ _ _ hquad hL'
  have hLw : (L - α • 1) * w = -((q - qi) * α) • ε := by
    have h1 : s * (L' * ε) = L * w + ((q - qi) * α) • ε := by
      rw [← mul_assoc, hr, add_mul, smul_mul_assoc, hα', mul_assoc, smul_smul]
    rw [hα', mul_smul_comm] at h1
    rw [sub_mul, smul_mul_assoc, one_mul, h1, neg_smul]
    abel
  have hsq : (L - α • 1) * ((L - α • 1) * w) = 0 := by
    rw [hLw, mul_smul_comm,
      show (L - α • 1) * ε = 0 by rw [sub_mul, hα, smul_mul_assoc, one_mul, sub_self], smul_zero]
  have h0 := sub_mul_eq_zero_of_sq hQw hroot hu hsq
  rw [hLw] at h0
  calc ε = (-(ai * hi)) • (-((q - qi) * α) • ε) := by
        rw [smul_smul]
        have : -(ai * hi) * -((q - qi) * α) = (α * ai) * ((q - qi) * hi) := by ring
        rw [this, hai, hhi, one_mul, one_smul]
    _ = 0 := by rw [h0, smul_zero]

omit hq hquad hL' hc in
/-- `Φ` on a vector with eigenvalues `(α, β)`. -/
theorem phi_mul_eigen {ε : B} {α β : R} (hα : L * ε = α • ε) (hβ : L' * ε = β • ε) :
    phi (q - qi) s L L' * ε = (α - β) • (s * ε) + ((q - qi) * β) • ε := by
  unfold phi
  rw [add_mul, mul_assoc, sub_mul, hα, hβ, ← sub_smul, mul_smul_comm, smul_mul_assoc, hβ,
    smul_smul]

omit hquad hL' hc in
/-- **Row relation from a vanishing intertwiner.** If `Φ ε = 0` and `ε` has eigenvalues
`(α, q² α)` with `α (1 − q²)` a unit, then `s ε = q ε`. -/
theorem s_mul_of_phi_row {ε : B} {α v : R} (hα : L * ε = α • ε) (hβ : L' * ε = (q ^ 2 * α) • ε)
    (hv : (α * (1 - q ^ 2)) * v = 1) (h0 : phi (q - qi) s L L' * ε = 0) : s * ε = q • ε := by
  rw [phi_mul_eigen hα hβ] at h0
  have hq3 : (q - qi) * (q ^ 2 * α) = (α * (1 - q ^ 2)) * (-q) := by
    linear_combination (-(q * α)) * hq
  have hα2 : α - q ^ 2 * α = α * (1 - q ^ 2) := by ring
  rw [hq3, hα2] at h0
  have h1 : (α * (1 - q ^ 2)) • (s * ε - q • ε) = 0 := by
    calc _ = (α * (1 - q ^ 2)) • (s * ε) + ((α * (1 - q ^ 2)) * (-q)) • ε := by module
      _ = 0 := h0
  have h2 := congrArg (fun x => v • x) h1
  simp only [smul_smul, smul_zero, mul_comm v, hv, one_smul] at h2
  exact sub_eq_zero.1 h2

omit hquad hL' hc in
/-- **Column relation from a vanishing intertwiner.** If `Φ ε = 0` and `ε` has eigenvalues
`(α, q⁻² α)` with `α (1 − q⁻²)` a unit, then `s ε = −q⁻¹ ε`. -/
theorem s_mul_of_phi_col {ε : B} {α v : R} (hα : L * ε = α • ε)
    (hβ : L' * ε = (qi ^ 2 * α) • ε) (hv : (α * (1 - qi ^ 2)) * v = 1)
    (h0 : phi (q - qi) s L L' * ε = 0) : s * ε = (-qi) • ε := by
  rw [phi_mul_eigen hα hβ] at h0
  have hq3 : (q - qi) * (qi ^ 2 * α) = (α * (1 - qi ^ 2)) * qi := by
    linear_combination (qi * α) * hq
  have hα2 : α - qi ^ 2 * α = α * (1 - qi ^ 2) := by ring
  rw [hq3, hα2] at h0
  have h1 : (α * (1 - qi ^ 2)) • (s * ε - (-qi) • ε) = 0 := by
    calc _ = (α * (1 - qi ^ 2)) • (s * ε) + ((α * (1 - qi ^ 2)) * qi) • ε := by module
      _ = 0 := h0
  have h2 := congrArg (fun x => v • x) h1
  simp only [smul_smul, smul_zero, mul_comm v, hv, one_smul] at h2
  exact sub_eq_zero.1 h2

/-- **Row step.** If the swapped eigenvalue `q² α` is not in the spectrum `Q` of `L` on the
corner `f`, a vector with eigenvalues `(α, q² α)` satisfies `s ε = q ε`. -/
theorem s_mul_of_row {f ε : B} (hf : f * phi (q - qi) s L L' = phi (q - qi) s L L' * f)
    (hfε : f * ε = ε) {Q : R[X]} (hQ : aeval L Q * f = 0) {α u v : R}
    (hα : L * ε = α • ε) (hβ : L' * ε = (q ^ 2 * α) • ε)
    (hu : Q.eval (q ^ 2 * α) * u = 1) (hv : (α * (1 - q ^ 2)) * v = 1) :
    s * ε = q • ε := by
  set Φ := phi (q - qi) s L L'
  have heig := (phi_eigen (rel_left _ _ _ _ hquad hL') (rel_right _ _ _ _ hquad hL') hc hα hβ).1
  have hΦf : Φ * ε = f * (Φ * ε) := by
    conv_lhs => rw [← hfε]
    rw [← mul_assoc, ← hf, mul_assoc]
  have hQΦ : aeval L Q * (Φ * ε) = 0 := by rw [hΦf, ← mul_assoc, hQ, zero_mul]
  exact s_mul_of_phi_row hq hα hβ hv (eq_zero_of_eigen_not_root hQΦ heig hu)

/-- **Column step.** If `q⁻² α` is not in the spectrum `Q` of `L` on the corner `f`, a vector
with eigenvalues `(α, q⁻² α)` satisfies `s ε = −q⁻¹ ε`. -/
theorem s_mul_of_col {f ε : B} (hf : f * phi (q - qi) s L L' = phi (q - qi) s L L' * f)
    (hfε : f * ε = ε) {Q : R[X]} (hQ : aeval L Q * f = 0) {α u v : R}
    (hα : L * ε = α • ε) (hβ : L' * ε = (qi ^ 2 * α) • ε)
    (hu : Q.eval (qi ^ 2 * α) * u = 1) (hv : (α * (1 - qi ^ 2)) * v = 1) :
    s * ε = (-qi) • ε := by
  set Φ := phi (q - qi) s L L'
  have heig := (phi_eigen (rel_left _ _ _ _ hquad hL') (rel_right _ _ _ _ hquad hL') hc hα hβ).1
  have hΦf : Φ * ε = f * (Φ * ε) := by
    conv_lhs => rw [← hfε]
    rw [← mul_assoc, ← hf, mul_assoc]
  have hQΦ : aeval L Q * (Φ * ε) = 0 := by rw [hΦf, ← mul_assoc, hQ, zero_mul]
  exact s_mul_of_phi_col hq hα hβ hv (eq_zero_of_eigen_not_root hQΦ heig hu)

end Local


/-- **No row-then-column on three strands.** With the braid relation, `s₁ ε = q ε` and
`s₂ ε = −q⁻¹ ε` force `(q + q⁻¹) ε = 0`: the content pattern `(c, c+1, c)` is empty. -/
theorem eq_zero_of_row_col {q qi : R} (hq : q * qi = 1) {s₁ s₂ ε : B}
    (hbr : s₁ * s₂ * s₁ = s₂ * s₁ * s₂) (h1 : s₁ * ε = q • ε) (h2 : s₂ * ε = (-qi) • ε)
    {w : R} (hw : (q + qi) * w = 1) : ε = 0 := by
  have hl : s₁ * s₂ * s₁ * ε = (-q) • ε := by
    rw [mul_assoc, h1, mul_smul_comm, mul_assoc, h2, mul_smul_comm, h1, smul_smul, smul_smul]
    congr 1; linear_combination (-q) * hq
  have hr : s₂ * s₁ * s₂ * ε = qi • ε := by
    rw [mul_assoc, h2, mul_smul_comm, mul_assoc, h1, mul_smul_comm, h2, smul_smul, smul_smul]
    congr 1; linear_combination qi * hq
  have h3 : (q + qi) • ε = 0 := by
    have := hl.symm.trans ((congrArg (· * ε) hbr).trans hr)
    rw [add_smul, ← sub_eq_zero.2 this.symm]; module
  calc ε = (w * (q + qi)) • ε := by rw [mul_comm, hw, one_smul]
    _ = 0 := by rw [mul_smul, h3, smul_zero]

end QOU.MassTheory.MTower.CableJMSpectrumStep
