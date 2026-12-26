import QOU.Transcendental.HyperbolicVolume.Neumann.MaurerCartan

/-!
# The Chern–Simons density of two frame fields

Let `β` and `u` be maps to `SL(2, ℂ)`. The pullback of `h ∧ e ∧ f` by `β u⁻¹` is the pullback by `β` minus the pullback by `u`, up to the
exact form `½ d tr(β⁻¹dβ ∧ u⁻¹du)`. For two frame fields `s`, `s'` this is used with `u = s'⁻¹ s`, which is invariant under `Γ`.

Archimedean step: T3 density_mul_inv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The coefficient of `dxᵢ ∧ dxⱼ` in `tr(β⁻¹dβ ∧ u⁻¹du)`. -/
noncomputable def mixed (β u : (Fin 3 → ℝ) → SL2C) (i j : Fin 3) (p : Fin 3 → ℝ) : ℂ :=
  tr (logDeriv β p i) (logDeriv u p j) - tr (logDeriv β p j) (logDeriv u p i)

/-- **The density of `β u⁻¹`.** -/
theorem density_mul_inv {β u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p)
    (hu : ∀ i j, ContDiffAt ℝ 2 (fun q => u q i j) p) : 2 * density (fun q => β q * (u q)⁻¹) p = 2 * density β p - 2 * density u p +
      (fderiv ℝ (mixed β u 1 2) p (Pi.single 0 1) + fderiv ℝ (mixed β u 2 0) p (Pi.single 1 1) +
        fderiv ℝ (mixed β u 0 1) p (Pi.single 2 1)) := by
  have hdet : ∀ g : SL2C, g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := fun g => (Matrix.det_fin_two _).symm.trans g.2
  have ht : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ∀ k, β p 0 0 * partialDeriv β p k 1 1 +
      β p 1 1 * partialDeriv β p k 0 0 - β p 0 1 * partialDeriv β p k 1 0 - β p 1 0 * partialDeriv β p k 0 1 = 0 := fun {β} hβ k =>
    trace_logDeriv (fun a b => (hβ a b).differentiableAt (by norm_num)) k
  have b1 : ∀ a b, HasFDerivAt (fun q => β q a b) (fderiv ℝ (fun q => β q a b) p) p := fun a b =>
    ((hβ a b).differentiableAt (by norm_num)).hasFDerivAt
  have u1 : ∀ a b, HasFDerivAt (fun q => u q a b) (fderiv ℝ (fun q => u q a b) p) p := fun a b =>
    ((hu a b).differentiableAt (by norm_num)).hasFDerivAt
  have e0 : ∀ q a, (β q * (u q)⁻¹) a 0 = β q a 0 * u q 1 1 - β q a 1 * u q 1 0 := fun q a => by
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.SL2_inv_expl]; ring
  have e1 : ∀ q a, (β q * (u q)⁻¹) a 1 = β q a 1 * u q 0 0 - β q a 0 * u q 0 1 := fun q a => by
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.SL2_inv_expl]; ring
  have d : ∀ (a b c e a' b' c' : Fin 2) (k : Fin 3), fderiv ℝ (fun q => β q a b * u q c e - β q a a' * u q b' c') p (Pi.single k 1) =
      partialDeriv β p k a b * u p c e + β p a b * partialDeriv u p k c e -
        (partialDeriv β p k a a' * u p b' c' + β p a a' * partialDeriv u p k b' c') := fun a b c e a' b' c' k => by
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1))
      (((b1 a b).mul (u1 c e)).sub ((b1 a a').mul (u1 b' c'))).fderiv).trans ?_
    simp [partialDeriv]
    ring
  have hl : ∀ k, logDeriv (fun q => β q * (u q)⁻¹) p k =
      conj (u p 1 1) (-u p 0 1) (-u p 1 0) (u p 0 0) (logDeriv β p k - logDeriv u p k) := fun k => by
    rw [logDeriv_eq_left, logDeriv_eq_left, logDeriv_eq_left, ← left_mul_inv (hdet _) (ht hβ k) (hdet _) (ht hu k)]
    simp only [partialDeriv, e0, e1]
    have := d
    simp only [partialDeriv] at this
    simp only [this]
  have hd1 : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ∀ i m,
      HasFDerivAt (fun q => logDeriv β q i m) (fderiv ℝ (fun q => logDeriv β q i m) p) p := fun {β} hβ i m =>
    (differentiableAt_logDeriv hβ i m).hasFDerivAt
  have hm : ∀ i j k, fderiv ℝ (mixed β u i j) p (Pi.single k 1) = tr (dLogDeriv β p k i) (logDeriv u p j) +
      tr (logDeriv β p i) (dLogDeriv u p k j) - (tr (dLogDeriv β p k j) (logDeriv u p i) + tr (logDeriv β p j) (dLogDeriv u p k i)) :=
    fun i j k => by
    have t1 : ∀ i j, HasFDerivAt (fun q => tr (logDeriv β q i) (logDeriv u q j)) _ p := fun i j =>
      ((((hd1 hβ i 0).mul (hd1 hu j 0)).const_mul 2).add ((hd1 hβ i 1).mul (hd1 hu j 2))).add ((hd1 hβ i 2).mul (hd1 hu j 1))
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) ((t1 i j).sub (t1 j i)).fderiv).trans ?_
    simp [tr, dLogDeriv]
    ring
  have key := tri_add (A := fun i => logDeriv β p i) (B := fun i => -logDeriv u p i) (dA := dLogDeriv β p) (dB := fun k i => -dLogDeriv u p k i)
    (maurerCartan hβ) (fun k i => by
      rw [show -dLogDeriv u p k i - -dLogDeriv u p i k = -(dLogDeriv u p k i - dLogDeriv u p i k) by abel, maurerCartan hu k i]
      funext m
      fin_cases m <;> simp [br] <;> ring)
  rw [density_eq_tri, hl, hl, hl, tri_conj (by linear_combination hdet (u p)), density_eq_tri, density_eq_tri, hm, hm, hm]
  simp only [← sub_eq_add_neg] at key
  rw [key]
  simp only [tri, tr, Pi.neg_apply]
  ring

end QOU.HyperbolicVolume.Neumann
