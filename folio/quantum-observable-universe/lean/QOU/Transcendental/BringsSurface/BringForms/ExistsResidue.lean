/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringResidueForm.PowerSums
import QOU.BringsSurface.ReyesCaroccaWeierstrass
import QOU.Transcendental.BringsSurface.BringForms.ResidueOfLift

set_option autoImplicit false

/-!
# The residue at a point of Bring's curve

At each point of Bring's curve the homogeneous coordinates and their derivative have a residue, and it is not zero.

**Why.** Differentiate the three equations. The residue exists because three coordinates are different. It is not zero because the
curve is immersed, so that some minor is not zero.

Archimedean step: T3 `exists_residue`
-/

open Filter Topology MathlibExt.BringResidueForm MvPolynomial

open QOU.BringsSurface.ReyesCaroccaWeierstrass

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem exists_residue {F : X → X → Fin 5 → ℂ} (hF : IsEmbedding F) (hB : ∀ x, ∀ P ∈ bringEqs, eval (F x x) P = 0) (p : X) :
    ∃ r : ℂ, r ≠ 0 ∧ IsResidue (F p p) (tangent F p) r := by
  obtain ⟨i, j, hj, hij⟩ := hF.immersion p
  have hs : ∀ x, ∑ i, F x x i = 0 ∧ ∑ i, F x x i ^ 2 = 0 ∧ ∑ i, F x x i ^ 3 = 0 := fun x => by
    refine ⟨?_, ?_, ?_⟩
    · simpa using hB x (∑ i, MvPolynomial.X i) (.inl rfl)
    · simpa using hB x (∑ i, MvPolynomial.X i ^ 2) (.inr (.inl rfl))
    · simpa using hB x (∑ i, MvPolynomial.X i ^ 3) (.inr (.inr rfl))
  obtain ⟨s1, s2, s3⟩ := hs p
  set u := chartAt ℂ p p
  have hd : ∀ i, HasDerivAt (coordFun p fun x => F p x i) (tangent F p i) u := fun i =>
    (hF.holo p i).differentiableAt.hasDerivAt
  have hu : ∀ i, coordFun p (fun x => F p x i) u = F p p i := fun i =>
    congrArg (fun x => F p x i) ((chartAt ℂ p).left_inv (mem_chart_source ℂ p))
  -- a power sum is zero near the point, so its derivative is zero
  have hk : ∀ k : ℕ, (∀ x, ∑ i, F x x i ^ k = 0) → ∑ i, (k : ℂ) * F p p i ^ (k - 1) * tangent F p i = 0 := fun k h => by
    have h1 : HasDerivAt (fun z => ∑ i, coordFun p (fun x => F p x i) z ^ k) (∑ i, (k : ℂ) * F p p i ^ (k - 1) * tangent F p i) u := by
      refine HasDerivAt.fun_sum fun i _ => ?_
      have := (hd i).fun_pow k
      rwa [hu] at this
    have h2 : (fun z => ∑ i, coordFun p (fun x => F p x i) z ^ k) =ᶠ[𝓝 u] fun _ => 0 := by
      have h3 := ((chartAt ℂ p).continuousAt_symm ((chartAt ℂ p).map_source (mem_chart_source ℂ p))).tendsto
      rw [(chartAt ℂ p).left_inv (mem_chart_source ℂ p)] at h3
      filter_upwards [h3.eventually (hF.scale p)] with z hz
      obtain ⟨c, -, hc⟩ := hz
      show ∑ i, F p ((chartAt ℂ p).symm z) i ^ k = 0
      rw [hc]
      simp only [Pi.smul_apply, smul_eq_mul, mul_pow]
      rw [← Finset.mul_sum, h, mul_zero]
    exact h1.unique ((hasDerivAt_const u (0 : ℂ)).congr_of_eventuallyEq h2)
  have hv : Orth (F p p) (F p p) :=
    ⟨s1, by simpa only [pow_two] using s2, by simpa only [pow_succ, pow_zero, one_mul] using s3⟩
  have hw : Orth (F p p) (tangent F p) := by
    refine ⟨?_, ?_, ?_⟩
    · simpa using hk 1 fun x => by simpa using (hs x).1
    · have := hk 2 fun x => (hs x).2.1
      simp only [Nat.cast_ofNat, Nat.add_one_sub_one, pow_one, mul_assoc, ← Finset.mul_sum] at this
      exact (mul_eq_zero.1 this).resolve_left two_ne_zero
    · have := hk 3 fun x => (hs x).2.2
      simp only [Nat.cast_ofNat, Nat.add_one_sub_one, mul_assoc, ← Finset.mul_sum] at this
      exact (mul_eq_zero.1 this).resolve_left three_ne_zero
  obtain ⟨π, hπ⟩ := exists_van_ne_zero (fun e => hj (congrFun e j)) s1 s2
  obtain ⟨r, hr⟩ := exists_isResidue hv hw (isUnit_iff_ne_zero.2 hπ)
  refine ⟨r, fun h0 => hij ?_, hr⟩
  have hne : i ≠ j := fun e => hij (by rw [e]; ring)
  obtain ⟨σ, h1, h2⟩ := (by decide +kernel : ∀ i j : Fin 5, i ≠ j → ∃ σ : Equiv.Perm (Fin 5), σ 0 = i ∧ σ 1 = j) i j hne
  have h3 := hr σ
  rw [h0, mul_zero, mul_zero] at h3
  unfold minor at h3
  simp only [Function.comp_apply, h1, h2] at h3
  show tangent F p i * F p p j - F p p i * tangent F p j = 0
  linear_combination -h3

end RiemannSurfaceField
