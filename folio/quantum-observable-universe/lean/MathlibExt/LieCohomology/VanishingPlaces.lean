import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import MathlibExt.LieCohomology.EndTraceFrame
import MathlibExt.LieCohomology.TraceFrameVanishing

/-!
# Matsushima's vanishing theorem over the infinite places

Let `𝕜 i`, for `i` in a finite set, be fields equal to `ℝ` or `ℂ`, and `V i` a finite-dimensional
inner product space over `𝕜 i`. Let `A` be the algebra with involution `∏ End(V i)`, with its
self-adjoint elements `P` and its skew-adjoint elements `K`, and let `C` be the Casimir operator of
the form `∑ Re tr(x y)`. Let `W` be a real inner product space, not necessarily complete, on which the
Lie algebra `A` acts by skew operators.

`lie_eq_zero_of_casimir_places`: if `θ` is an alternating `K`-equivariant `n`-form on `P` with values
in `W`, `C θ = 0`, and for every `i`

* `4 n < dim V i + 2` if `𝕜 i` is real,
* `4 n < 2 dim V i` if `𝕜 i` is complex,

then `A` kills all values of `θ`. The Casimir operator may be computed in any dual families of `P` and
`K` (`IsCasimirFamily`).

The bounds come from `IsTraceFrame.lie_eq_zero_of_casimir`, with `d = 1`, `ε = 1` at a real place and
`d = 2`, `ε = 0` at a complex place (`exists_traceFrame`).

Reference: Y. Matsushima, *On Betti numbers of compact, locally symmetric Riemannian manifolds*,
Osaka Math. J. 14 (1962), 1–20.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset
open scoped InnerProductSpace

variable {ι : Type*} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)] {V : ι → Type*}
variable [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
variable [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)]
variable [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

omit [Fintype ι] in
/-- The trace frame at one place, and its constant. -/
theorem exists_traceFrame (i : ι) : ∃ (σ : Type) (_ : Fintype σ) (_ : DecidableEq σ) (i₀ : σ) (ε : ℝ)
    (m : σ × Fin (Module.finrank (𝕜 i) (V i)) × Fin (Module.finrank (𝕜 i) (V i)) →
      Module.End (𝕜 i) (V i)) (s : σ → Module.End (𝕜 i) (V i)),
    IsTraceFrame (reTrace (V i) (RCLike.reLm (K := 𝕜 i))) 1 m s i₀ ε ∧
      Fintype.card σ * (Module.finrank (𝕜 i) (V i) : ℝ) + 2 * ε =
        if Module.finrank ℝ (𝕜 i) = 1 then (Module.finrank (𝕜 i) (V i) : ℝ) + 2
        else 2 * Module.finrank (𝕜 i) (V i) := by
  let b := stdOrthonormalBasis (𝕜 i) (V i)
  have hstar : ∀ (X : Module.End (𝕜 i) (V i)) k l,
      b.toBasis.repr (star X (b.toBasis l)) k = star (b.toBasis.repr (X (b.toBasis k)) l) :=
    fun X k l => by
      rw [b.coe_toBasis, b.coe_toBasis_repr_apply, b.coe_toBasis_repr_apply, b.repr_apply_apply,
        b.repr_apply_apply, LinearMap.star_eq_adjoint, LinearMap.adjoint_inner_right]
      exact (inner_conj_symm _ _).symm
  have hinv : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
  rcases RCLike.I_eq_zero_or_im_I_eq_one (K := 𝕜 i) with h | hI
  · refine ⟨Unit, inferInstance, inferInstance, (), 1, _, _, isTraceFrame_end (s := fun _ => 1)
      b.toBasis hstar RCLike.conj_re (fun r => RCLike.conj_ofReal r) (fun z => ?_) rfl (fun _ => ?_)
      (fun t t' ht => absurd (Subsingleton.elim t t') ht) (fun _ => ?_), ?_⟩
    · rw [Fintype.sum_unique, star_one, mul_one, RCLike.reLm_coe, ← algebraMap_smul (𝕜 i),
        smul_eq_mul, mul_one]
      conv_rhs => rw [← RCLike.re_add_im z, h, mul_zero, add_zero]
    · rw [star_one, mul_one]
    · simp
    · rw [if_pos ((RCLike.realLinearIsometryEquiv h).toLinearEquiv.finrank_eq.trans
        (Module.finrank_self ℝ))]
      simp
  · have h : (RCLike.I : 𝕜 i) ≠ 0 := fun h => by simp [h] at hI
    refine ⟨Fin 2, inferInstance, inferInstance, 0, 0, _, _, isTraceFrame_end (s := ![1, RCLike.I])
      b.toBasis hstar RCLike.conj_re (fun r => RCLike.conj_ofReal r) (fun z => ?_) rfl (fun t => ?_)
      (fun t t' ht => ?_) (fun t => ?_), ?_⟩
    · have h1 : RCLike.re (z * star (RCLike.I : 𝕜 i)) = RCLike.im z := by
        rw [RCLike.star_def, RCLike.conj_I, mul_neg, map_neg, RCLike.mul_re, RCLike.I_re, hI]
        ring
      rw [Fin.sum_univ_two]
      change RCLike.re (z * star 1) • (1 : 𝕜 i) + RCLike.re (z * star RCLike.I) • RCLike.I = z
      rw [star_one, mul_one, h1, ← algebraMap_smul (𝕜 i) (RCLike.re z),
        ← algebraMap_smul (𝕜 i) (RCLike.im z), smul_eq_mul, smul_eq_mul, mul_one]
      exact RCLike.re_add_im z
    · have h1 := RCLike.I_mul_I_of_nonzero h
      fin_cases t <;> simp [h1]
    · have h1 := RCLike.I_mul_I_of_nonzero h
      fin_cases t <;> fin_cases t' <;> simp_all
    · have h1 := RCLike.I_mul_I_of_nonzero h
      rw [Fin.sum_univ_two, zero_smul]
      simp [h1]
    · rw [if_neg fun hd => by
        rw [(RCLike.complexLinearIsometryEquiv hI).toLinearEquiv.finrank_eq,
          Complex.finrank_real_complex] at hd
        omega]
      simp

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A]

/-- The sum of the real parts of the traces over the places. -/
noncomputable def placesTraceForm (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i)) : A →ₗ[ℝ] ℝ :=
  (∑ i, reTrace (V i) (RCLike.reLm (K := 𝕜 i)) ∘ₗ LinearMap.proj i) ∘ₗ
    { toFun := e, map_add' := map_add e, map_smul' := map_smul e }

theorem placesTraceForm_apply (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i)) (x : A) :
    placesTraceForm e x = ∑ i, RCLike.re (LinearMap.trace (𝕜 i) (V i) (e x i)) := by
  rw [placesTraceForm, LinearMap.comp_apply, LinearMap.sum_apply]
  rfl

variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W] [LieRingModule A W]
variable [LieModule ℝ A W]

/-- **Matsushima's vanishing theorem**, for `∏ End(V i)` over real and complex places. -/
theorem lie_eq_zero_of_casimir_places (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))
    {K : LieSubalgebra ℝ A} {P : Submodule ℝ A} (hK : ∀ x, x ∈ K ↔ star x = -x)
    (hP : ∀ x, x ∈ P ↔ star x = x) (hskew : ∀ (x : A) (u w : W), ⟪⁅x, u⁆, w⟫_ℝ = -⟪u, ⁅x, w⁆⟫_ℝ)
    {α β : Type*} [Fintype α] [Fintype β] {y : α → A} {p : β → A}
    (hyp : IsCasimirFamily (traceForm (placesTraceForm e)) K P y p) {n : ℕ}
    {θ : P [⋀^Fin n]→ₗ[ℝ] W} (hθ : IsEquivariant K θ)
    (hn : ∀ i, 4 * n < if Module.finrank ℝ (𝕜 i) = 1 then Module.finrank (𝕜 i) (V i) + 2
      else 2 * Module.finrank (𝕜 i) (V i))
    (hcas : ∀ v, casimir W (R := ℝ) y p (θ v) = 0) (x : A) (v : Fin n → P) : ⁅x, θ v⁆ = 0 := by
  have : DecidableEq ι := (Fintype.equivFin ι).decidableEq
  have hinv : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
  choose σ hσ hσ' i₀ ε m s hF hc using exists_traceFrame (𝕜 := 𝕜) (V := V)
  have hF' := fun i => ((IsTraceFrame.single (R := ℝ) (fun j => (hF j).trace_mul_comm)
    (fun j => (hF j).trace_star) (hF i)).of_equiv e (τ' := placesTraceForm e) fun _ => rfl)
  refine IsTraceFrame.lie_eq_zero_of_casimir (g := bilinFormOfRealInner) hF' (fun i j hij => ?_) ?_
    (fun r x => ?_) hK hP (fun x u w => ?_) (fun w => real_inner_self_nonneg)
    (fun w hw => inner_self_eq_zero.mp hw) hyp hθ (fun i => ?_) hcas x v
  · rw [← map_mul]
    refine (congrArg e.symm (funext fun k => ?_)).trans (map_zero e.symm)
    rcases eq_or_ne k i with rfl | hk
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hij, mul_zero, Pi.zero_apply]
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hk, zero_mul, Pi.zero_apply]
  · exact ((map_sum e.symm _ _).symm.trans (congrArg e.symm (univ_sum_single 1))).trans (map_one e.symm)
  · refine EquivLike.injective e ?_
    rw [map_star e, map_smul e, map_smul e, map_star e]
    refine funext fun i => ?_
    change star (r • e x i) = r • star (e x i)
    have h1 : ∀ X : Module.End (𝕜 i) (V i), r • X = (r : 𝕜 i) • X := fun X =>
      LinearMap.ext fun w => (algebraMap_smul (𝕜 i) r (X w)).symm
    rw [h1, h1, star_smul]
    exact congrArg (· • _) (RCLike.conj_ofReal r)
  · exact hskew x u w
  · have h1 : placesTraceForm e (e.symm (Pi.single i 1)) = Module.finrank (𝕜 i) (V i) := by
      rw [placesTraceForm_apply, sum_eq_single i (fun j _ hj => ?_) fun h => absurd (mem_univ i) h]
      · rw [e.apply_symm_apply, Pi.single_eq_same, LinearMap.trace_one, RCLike.natCast_re]
      · rw [e.apply_symm_apply, Pi.single_eq_of_ne hj, map_zero, map_zero]
    rw [h1, hc]
    have h2 := hn i
    split_ifs at h2 ⊢
    · exact_mod_cast h2
    · exact_mod_cast h2

end LieCohomology
