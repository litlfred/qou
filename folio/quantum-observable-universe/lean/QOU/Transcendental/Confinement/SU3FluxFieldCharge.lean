import QOU.StandardModel.FluxFieldCharge
import QOU.Transcendental.Confinement.SU3OverlapSusceptibility

set_option autoImplicit false

/-!
# The integer lattice charge of `SU(3)` is not identically zero

There is an `SU(3)` lattice gauge field on the `2⁴` lattice with `overlapCharge` at most `-2`, for the
mass parameter `3 / 2` (`exists_overlapCharge_le`). Its links are `diag (z, z̄, 1)` in an orthonormal
basis of the colour space, with `z` a power of `i`, and the flux is constant: one unit through the
plane `(0, 1)` and one through `(2, 3)`.

Nothing is said here about other volumes, other mass parameters, or the measure of such fields.

Archimedean step: T3 `exists_overlapCharge_le`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Module QOU.StandardModel.TorusPlaquetteCharge QOU.StandardModel.FluxFieldCharge
open QOU.StandardModel.FluxFieldCertificate

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **Some `SU(3)` field on the `2⁴` lattice has charge at most `-2`.** -/
theorem exists_overlapCharge_le (h3 : finrank ℂ V = 3) :
    ∃ (b : OrthonormalBasis (Fin 3) ℂ V) (U : Link 2 → SU V),
      IsFluxField b (fun l => (op (U l) : V →ₗ[ℂ] V)) ∧ overlapCharge 2 (3 / 2) U ≤ -2 := by
  let b : OrthonormalBasis (Fin 3) ℂ V := (stdOrthonormalBasis ℂ V).reindex (finCongr h3)
  let D : (Fin 3 → ℂ) → V →L[ℂ] V := fun d =>
    LinearMap.toContinuousLinearMap (b.toBasis.constr ℂ fun k => d k • b k)
  have hD : ∀ d k, D d (b k) = d k • b k := fun d k => by
    have := b.toBasis.constr_basis ℂ (fun k => d k • b k) k
    rwa [OrthonormalBasis.coe_toBasis] at this
  have ext : ∀ A B : V →L[ℂ] V, (∀ k, A (b k) = B (b k)) → A = B := fun A B h =>
    ContinuousLinearMap.coe_injective (b.toBasis.ext fun k => by
      rw [OrthonormalBasis.coe_toBasis]; exact h k)
  have hadj : ∀ d, ContinuousLinearMap.adjoint (D d) = D fun k => (starRingEnd ℂ) (d k) :=
    fun d => ext _ _ fun k => InnerProductSpace.ext_inner_left_basis b.toBasis fun j => by
      rw [OrthonormalBasis.coe_toBasis, ContinuousLinearMap.adjoint_inner_right, hD, hD,
        inner_smul_left, inner_smul_right, orthonormal_iff_ite.1 b.orthonormal]
      split_ifs with h
      · rw [h]
      · simp
  have hmul : ∀ d d', (∀ k, d k * d' k = 1) → D d * D d' = 1 := fun d d' h => ext _ _ fun k => by
    rw [ContinuousLinearMap.mul_apply, hD, map_smul, hD, smul_smul, mul_comm, h, one_smul,
      ContinuousLinearMap.one_apply]
  have hdet : ∀ d, d 0 * d 1 * d 2 = 1 → (D d).det = 1 := fun d h => by
    have h1 := b.toBasis.det_comp (D d : V →ₗ[ℂ] V) b.toBasis
    have h2 : (D d : V →ₗ[ℂ] V) ∘ b.toBasis = fun k => d k • b.toBasis k := funext fun k => by
      rw [Function.comp_apply, OrthonormalBasis.coe_toBasis]; exact hD d k
    have hs : b.toBasis.det (fun k => d k • b.toBasis k) =
        (∏ k, d k) • b.toBasis.det b.toBasis :=
      b.toBasis.det.toMultilinearMap.map_smul_univ d b.toBasis
    rw [h2, hs, b.toBasis.det_self, Fin.prod_univ_three, h] at h1
    simpa using h1.symm
  have hz : ∀ (x : Fin 16) (μ : Fin 4),
      (∀ k : Fin 3, mul (conj (phase k x μ)) (phase k x μ) = (1, 0)) ∧
      mul (mul (phase 0 x μ) (phase 1 x μ)) (phase 2 x μ) = (1, 0) := by decide +kernel
  have hsite : Function.Surjective fun x : Fin 16 => site x := by decide +kernel
  have h1C : toC (1, 0) = 1 := by simp [toC]
  have hex : ∀ l : Link 2, ∃ W : SU V, ∃ x : Fin 16, site x = l.1 ∧
      ((W : unitary (V →L[ℂ] V)) : V →L[ℂ] V) = D fun k => toC (phase k x l.2) := fun l => by
    obtain ⟨x, hx⟩ := hsite l.1
    have h1 : ∀ k : Fin 3, (starRingEnd ℂ) (toC (phase k x l.2)) * toC (phase k x l.2) = 1 :=
      fun k => by rw [← toC_conj, ← toC_mul, (hz x l.2).1 k, h1C]
    refine ⟨⟨⟨D fun k => toC (phase k x l.2), unitary.mem_iff.2 ⟨?_, ?_⟩⟩, hdet _ ?_⟩, x, hx, rfl⟩
    · rw [ContinuousLinearMap.star_eq_adjoint, hadj]; exact hmul _ _ h1
    · rw [ContinuousLinearMap.star_eq_adjoint, hadj]
      exact hmul _ _ fun k => (mul_comm _ _).trans (h1 k)
    · have := congrArg toC (hz x l.2).2
      rwa [toC_mul, toC_mul, h1C] at this
  choose U X hX hU using hex
  have hXs : ∀ (x : Fin 16) (μ : Fin 4), X (site x, μ) = x := fun x μ =>
    Fin.ext (congrArg Fin.val ((site_inj _ _).1 (hX (site x, μ))))
  have hf : IsFluxField b fun l => (op (U l) : V →ₗ[ℂ] V) := by
    refine ⟨fun x μ k => ?_, fun x μ k => ?_⟩
    · have h := hU (site x, μ)
      rw [hXs] at h
      change op (U (site x, μ)) (b k) = _
      rw [op, h, hD]
    · have h := hU (site x, μ)
      rw [hXs] at h
      change ContinuousLinearMap.adjoint (op (U (site x, μ))) (b k) = _
      rw [op, h, hadj, hD]
  exact ⟨b, U, hf, charge_le hf⟩

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
