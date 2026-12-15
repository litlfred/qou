import QOU.Core.ProjectorOrbitAlgebra
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Projection

/-!
# The two-dimensional Hermitian fibre (archimedean step)

Archimedean step: T3 fibreRealisation

The operators on a two-dimensional complex inner product space `V` (the fibre `τ(V)` with
its positive involutive structure), with the adjoint, the trace, the determinant and the
orthogonal projection `ρ₀` onto the line through `e₀`, form a
`QOU.ProjectorOrbitAlgebra.Fibre`. The input that is not algebra is the spectral theorem
over `ℂ` (orthonormal eigenbases of self-adjoint operators) and the modulus of the
determinant of a unitary. Every theorem about the fibre is then the ring-first one in
`QOU.Core.ProjectorOrbitAlgebra`, applied to `fibreRealisation`.
-/

set_option autoImplicit false

namespace QOU.ProjectorOrbitFibre

open LinearMap

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

/-- The orthogonal projection onto the line through `v`: `x ↦ ⟪v, x⟫ v`. -/
noncomputable def proj (v : V) : V →ₗ[ℂ] V := (innerₛₗ ℂ v).smulRight v

/-- **The archimedean step.** `End V`, for `V` a two-dimensional complex inner product space
with an orthonormal basis `e`, is a two-dimensional Hermitian fibre. -/
noncomputable def fibreRealisation (hV : Module.finrank ℂ V = 2)
    (e : OrthonormalBasis (Fin 2) ℂ V) :
    QOU.ProjectorOrbitAlgebra.Fibre ℂ (V →ₗ[ℂ] V) := by
  -- the rank-one projections
  have proj_apply : ∀ v x : V, proj v x = inner ℂ v x • v := fun _ _ => rfl
  have star_proj : ∀ v : V, star (proj v) = proj v := by
    intro v
    rw [LinearMap.star_eq_adjoint]; symm
    rw [LinearMap.eq_adjoint_iff]
    intro x y
    simp only [proj_apply, inner_smul_left, inner_smul_right, inner_conj_symm]
    ring
  have proj_idem : ∀ v : V, ‖v‖ = 1 → proj v * proj v = proj v := by
    intro v hv; ext x
    simp only [Module.End.mul_apply, proj_apply, inner_smul_right,
      inner_self_eq_norm_sq_to_K, hv]
    simp
  have trace_proj : ∀ v : V, ‖v‖ = 1 → trace ℂ V (proj v) = 1 := by
    intro v hv
    have hv0 : v ≠ 0 := by rintro rfl; simp at hv
    have hp : LinearMap.IsProj (ℂ ∙ v) (proj v) := by
      refine ⟨fun x => ?_, fun x hx => ?_⟩
      · rw [proj_apply]; exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self v)
      · obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hx
        rw [proj_apply, inner_smul_right, inner_self_eq_norm_sq_to_K, hv]; simp
    rw [hp.trace, finrank_span_singleton hv0]; simp
  -- unitaries preserve inner products
  have unitary_inner : ∀ U ∈ unitary (V →ₗ[ℂ] V), ∀ x y : V,
      inner ℂ (U x) (U y) = inner ℂ x y := by
    intro U hU x y
    have h1 : star U * U = 1 := unitary.star_mul_self_of_mem hU
    have : inner ℂ (U x) (U y) = inner ℂ x ((star U * U) y) := by
      rw [Module.End.mul_apply, LinearMap.star_eq_adjoint, LinearMap.adjoint_inner_right]
    rw [this, h1]; rfl
  -- an isometric automorphism is unitary, with adjoint its inverse
  have isometry_unitary : ∀ f : V ≃ₗᵢ[ℂ] V,
      (f.toLinearEquiv.toLinearMap : V →ₗ[ℂ] V) ∈ unitary (V →ₗ[ℂ] V) ∧
        star (f.toLinearEquiv.toLinearMap : V →ₗ[ℂ] V) = f.symm.toLinearEquiv.toLinearMap := by
    intro f
    have hs : star (f.toLinearEquiv.toLinearMap : V →ₗ[ℂ] V)
        = f.symm.toLinearEquiv.toLinearMap := by
      rw [LinearMap.star_eq_adjoint]; symm
      rw [LinearMap.eq_adjoint_iff]
      intro x y
      simpa using (LinearIsometryEquiv.inner_map_eq_flip f.symm x y)
    refine ⟨?_, hs⟩
    rw [unitary.mem_iff, hs]
    constructor <;> ext x <;> simp
  have e_norm : ∀ i, ‖e i‖ = 1 := fun i => e.orthonormal.1 i
  have inner_e01 : inner ℂ (e 0) (e 1) = 0 := e.orthonormal.2 (by decide)
  have inner_e00 : inner ℂ (e 0) (e 0) = 1 := by
    rw [inner_self_eq_norm_sq_to_K, e_norm]; simp
  have rho0_e0 : proj (e 0) (e 0) = e 0 := by rw [proj_apply, inner_e00, one_smul]
  have rho0_e1 : proj (e 0) (e 1) = 0 := by rw [proj_apply, inner_e01, zero_smul]
  have det_self : e.toBasis.det e = 1 := by
    simpa [OrthonormalBasis.coe_toBasis] using e.toBasis.det_self
  exact
  { tr := trace ℂ V
    tr_add := fun a b => map_add _ a b
    tr_smul := fun k a => by rw [map_smul, smul_eq_mul]
    tr_one := by rw [trace_one, hV]; norm_num
    tr_comm := fun a b => LinearMap.trace_mul_comm ℂ a b
    two_cancel := fun a h => by
      rcases smul_eq_zero.1 h with h | h
      · norm_num at h
      · exact h
    two_cancelK := fun k h => by
      rcases mul_eq_zero.1 h with h | h
      · norm_num at h
      · exact h
    det := LinearMap.det
    proper := fun x h => by
      ext v
      have : inner ℂ (x v) (x v) = 0 := by
        have : inner ℂ (x v) (x v) = inner ℂ v ((star x * x) v) := by
          rw [Module.End.mul_apply, LinearMap.star_eq_adjoint, LinearMap.adjoint_inner_right]
        rw [this, h]; simp
      simpa using this
    rho0 := proj (e 0)
    rho0_idem := proj_idem _ (e_norm 0)
    rho0_sa := star_proj _
    rho0_tr := trace_proj _ (e_norm 0)
    det_phase := fun c => by
      set D : V →ₗ[ℂ] V := proj (e 0) + c • (1 - proj (e 0))
      have h1 := Module.Basis.det_comp e.toBasis D e
      rw [det_self, mul_one] at h1
      have h2 : (D ∘ e) = Function.update (⇑e) 1 (c • e 1) := by
        funext i; fin_cases i
        · simp [D, rho0_e0]
        · simp [D, rho0_e1]
      rw [← h1, h2, AlternatingMap.map_update_smul, Function.update_eq_self]
      simpa [OrthonormalBasis.coe_toBasis] using congrArg (c • ·) det_self
    det_unitary := fun U hU => by
      have h1 : star U * U = 1 := unitary.star_mul_self_of_mem hU
      have h2 : U * star U = 1 := unitary.mul_star_self_of_mem hU
      let fi : V →ₗᵢ[ℂ] V := U.isometryOfInner (unitary_inner U hU)
      have hsurj : Function.Surjective fi := fun y =>
        ⟨star U y, by show U (star U y) = y; rw [← Module.End.mul_apply, h2]; rfl⟩
      let f : V ≃ₗᵢ[ℂ] V := LinearIsometryEquiv.ofSurjective fi hsurj
      set b := e.map f
      have hb : (U ∘ e) = ⇑b := by funext i; simp [b, f, fi]
      have hd := Module.Basis.det_comp e.toBasis U e
      rw [det_self, mul_one, hb] at hd
      have hn : ‖LinearMap.det U‖ = 1 := by
        rw [← hd]; exact OrthonormalBasis.det_to_matrix_orthonormalBasis e b
      rw [Complex.star_def, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hn]
      simp
    spectral_proj := fun ρ hi hh ht => by
      have hsym : ρ.IsSymmetric := (LinearMap.isSymmetric_iff_isSelfAdjoint ρ).2 hh
      set bb := hsym.eigenvectorBasis hV
      set lam := hsym.eigenvalues hV
      have hbb : ∀ i, ρ (bb i) = ((lam i : ℝ) : ℂ) • bb i := hsym.apply_eigenvectorBasis hV
      have hne : ∀ i, bb i ≠ 0 := fun i => (bb.orthonormal.ne_zero i)
      have h01 : ∀ i, (lam i : ℂ) = 0 ∨ (lam i : ℂ) = 1 := by
        intro i
        have e' := congrArg (fun f : V →ₗ[ℂ] V => f (bb i)) hi
        simp only [Module.End.mul_apply, hbb, map_smul, smul_smul] at e'
        have : ((lam i : ℂ) * lam i - lam i) • bb i = 0 := by rw [sub_smul, e', sub_self]
        rcases smul_eq_zero.1 this with h | h
        · have : (lam i : ℂ) * (lam i - 1) = 0 := by linear_combination h
          rcases mul_eq_zero.1 this with h' | h'
          · exact Or.inl h'
          · exact Or.inr (by linear_combination h')
        · exact absurd h (hne i)
      have hext : ∀ f g : V →ₗ[ℂ] V, (∀ i, f (bb i) = g (bb i)) → f = g := fun f g h =>
        bb.toBasis.ext (fun i => by simpa using h i)
      -- an orthonormal basis `b` with `ρ b₀ = b₀`, `ρ b₁ = 0`
      obtain ⟨b, hb0, hb1⟩ : ∃ b : OrthonormalBasis (Fin 2) ℂ V,
          ρ (b 0) = b 0 ∧ ρ (b 1) = 0 := by
        rcases h01 0 with h0 | h0 <;> rcases h01 1 with h1 | h1
        · exfalso
          have : ρ = 0 := hext _ _ (fun i => by fin_cases i <;> simp [hbb, h0, h1])
          rw [this, map_zero] at ht; exact zero_ne_one ht
        · refine ⟨bb.reindex (Equiv.swap 0 1), ?_, ?_⟩ <;>
            simp [OrthonormalBasis.reindex_apply, hbb, h0, h1, Equiv.swap_apply_left,
              Equiv.swap_apply_right]
        · exact ⟨bb, by simp [hbb, h0], by simp [hbb, h1]⟩
        · exfalso
          have : ρ = 1 := hext _ _ (fun i => by fin_cases i <;> simp [hbb, h0, h1])
          rw [this, trace_one, hV] at ht; norm_num at ht
      set f : V ≃ₗᵢ[ℂ] V := e.repr.trans b.repr.symm
      have hf : ∀ i, f (e i) = b i := fun i => by simp [f]
      have hfs : ∀ i, f.symm (b i) = e i := fun i => by rw [← hf i, f.symm_apply_apply]
      obtain ⟨hU, hsU⟩ := isometry_unitary f
      refine ⟨_, hU, ?_⟩
      rw [hsU]
      apply b.toBasis.ext; intro i
      simp only [OrthonormalBasis.coe_toBasis, Module.End.mul_apply]
      show f (proj (e 0) (f.symm (b i))) = ρ (b i)
      rw [hfs]
      fin_cases i
      · simp [rho0_e0, hf, hb0]
      · simp [rho0_e1, hb1]
    spectral_traceless := fun X hh ht => by
      have hsym : X.IsSymmetric := (LinearMap.isSymmetric_iff_isSelfAdjoint X).2 hh
      set b := hsym.eigenvectorBasis hV
      set lam := hsym.eigenvalues hV
      have hb : ∀ i, X (b i) = ((lam i : ℝ) : ℂ) • b i := hsym.apply_eigenvectorBasis hV
      have hn : ∀ i, ‖b i‖ = 1 := fun i => b.orthonormal.1 i
      have hin : inner ℂ (b 0) (b 1) = 0 := b.orthonormal.2 (by decide)
      have hii : inner ℂ (b 0) (b 0) = 1 := by rw [inner_self_eq_norm_sq_to_K, hn]; simp
      set Q := proj (b 0)
      have hQ0 : Q (b 0) = b 0 := by rw [proj_apply, hii, one_smul]
      have hQ1 : Q (b 1) = 0 := by rw [proj_apply, hin, zero_smul]
      have hext : ∀ f g : V →ₗ[ℂ] V, f (b 0) = g (b 0) → f (b 1) = g (b 1) → f = g := by
        intro f g h0 h1
        apply b.toBasis.ext; intro i
        simp only [OrthonormalBasis.coe_toBasis]
        fin_cases i
        · exact h0
        · exact h1
      have hX : X = ((lam 0 : ℝ) : ℂ) • Q + ((lam 1 : ℝ) : ℂ) • (1 - Q) := by
        apply hext
        · simp [hb, hQ0]
        · simp [hb, hQ1]
      have htr : ((lam 0 : ℝ) : ℂ) + ((lam 1 : ℝ) : ℂ) = 0 := by
        have hq := trace_proj (b 0) (hn 0)
        rw [hX, map_add, map_smul, map_smul, map_sub, trace_one, hV, hq] at ht
        simp only [smul_eq_mul, mul_one] at ht
        linear_combination ht
      refine ⟨(lam 0 : ℂ), Q, proj_idem _ (hn 0), ?_⟩
      rw [hX]
      have h1 : ((lam 1 : ℝ) : ℂ) = -((lam 0 : ℝ) : ℂ) := by linear_combination htr
      rw [h1]; module }

end QOU.ProjectorOrbitFibre
