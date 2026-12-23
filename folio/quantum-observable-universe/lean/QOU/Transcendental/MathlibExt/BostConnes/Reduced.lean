import QOU.Transcendental.MathlibExt.BostConnes.Faithful
import QOU.Transcendental.MathlibExt.BostConnes.Weighted
import QOU.Transcendental.MathlibExt.BostConnes.Theorem5Final
import Mathlib.Analysis.CStarAlgebra.Hom

/-!
# The C*-algebra of Bost and Connes is the enveloping C*-algebra

Bost and Connes take the closure of the convolution operators on the `ℓ²` space of the cosets of `P_ℤ⁺` in `P_ℚ⁺`.
`bostConnes_reduced` says that this closure is the C*-algebra `CHecke`: the representation of `CHecke` that extends
the convolution representation is isometric, and its range is the closure of the span of the convolution operators.

The convolution operator of `T` has the matrix coefficients `⟨δ_{g·o}, π(T) δ_y⟩ = f_T(g⁻¹ y)`, where `o` is the base
point and `f_T(y) = √(wt y) · row T y` is the function of `T` on the cosets, normalised so that the involution is
`f*(g) = f(g⁻¹)`.

The proof is the faithfulness of the state `⟨δ_o, · δ_o⟩` (`eq_zero_of_state`), which has the value one at the unit and
zero at the other reduced monomials. Laca and Raeburn prove the result for semigroup crossed products.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping Env

/-- The function of `T` on the cosets. -/
noncomputable def convFun (T : HeckeQ) (y : CosetSpace) : ℂ := (√(wt y : ℝ) : ℝ) * (row T y : ℂ)

theorem act_smul_base (T : HeckeQ) (g : AffineQ) (y : CosetSpace) :
    act T (Finsupp.single (g • base) 1) y = row T (g⁻¹ • y) := by
  rw [← translate_single, act_translate]
  conv_lhs => rw [← smul_inv_smul g y]
  exact Finsupp.mapDomain_apply (MulAction.injective g) _ _

theorem wt_ratio (g : AffineQ) (y : CosetSpace) : (wt y : ℝ) / wt (g • base) = wt (g⁻¹ • y) := by
  have h1 : wt base = 1 := inv_one
  have h2 : wt y = (g.a : ℚ)⁻¹ * wt (g⁻¹ • y) := by
    rw [← isWeight.smul g, smul_inv_smul]
  have h3 : (g.a : ℚ)⁻¹ ≠ 0 := inv_ne_zero g.a.2.ne'
  rw [isWeight.smul g, h1, mul_one, ← Rat.cast_div, h2, mul_div_cancel_left₀ _ h3]

/-- **The convolution representation** of the Hecke algebra on `ℓ²` of the cosets. -/
theorem exists_convolution : ∃ π : HeckeQ →+* (L2 CosetSpace →L[ℂ] L2 CosetSpace), (∀ T, π (star T) = star (π T)) ∧
    ∀ T (g : AffineQ) y, π T (pt y) (g • base) = convFun T (g⁻¹ • y) := by
  refine (exists_rep_weighted (A := act) heckeBasis.isBdd (w := wt) (fun x => inv_pos.2 x.2.2) rfl (fun _ _ => rfl)
    (fun S T => LinearMap.ext fun u => act_mul S T u) fun T u v => adj_spec T.unop u v).imp fun π h => ⟨h.1, fun T g y => ?_⟩
  rw [h.2, act_smul_base, wt_ratio]; rfl

theorem convFun_redMon (i : RedIdx) :
    convFun (redMon muH eH i) base = if i.1.1.1 = i.1.1.2 ∧ i.2 = 0 then 1 else 0 := by
  have h1 : wt base = 1 := inv_one
  rw [convFun, h1, Rat.cast_one, Real.sqrt_one, Complex.ofReal_one, one_mul]
  by_cases hab : i.1.1.1 = i.1.1.2
  · have h2 : redMon muH eH i = eH i.2 := redMon_eq heckeBasis hab
    rw [h2, row_eH, Finsupp.single_apply]
    by_cases h0 : i.2 = 0
    · have h4 : ((i.2, 1) : CosetSpace) = base := Prod.ext h0 rfl
      rw [if_pos h4, if_pos ⟨hab, h0⟩, Rat.cast_one]
    · rw [if_neg fun h => h0 (congrArg Prod.fst h), if_neg fun h => h0 h.2, Rat.cast_zero]
  · rw [row_redMon_apply, if_neg, if_neg fun h => hab h.1, Rat.cast_zero]
    rintro ⟨-, h⟩
    refine hab ?_
    have h3 : posNat i.1.1.1 i.1.2.1 = posNat i.1.1.2 i.1.2.2.1 := (inv_mul_eq_one.1 h.symm).symm
    have h4 : ((i.1.1.1 : ℕ) : ℚ) = (i.1.1.2 : ℕ) := congrArg Subtype.val h3
    exact_mod_cast h4

section

variable {A B : Type*} [CStarAlgebra A] [CStarAlgebra B]

/-- An injective `*`-homomorphism maps the closure of a subspace onto the closure of the image. -/
theorem range_eq_closure {f : A →⋆ₐ[ℂ] B} (hf : Isometry f) {S : Set A} (hS : Dense (Submodule.span ℂ S : Set A)) :
    Set.range f = closure (Submodule.span ℂ (f '' S) : Set B) := by
  have h1 : (Submodule.span ℂ (f '' S) : Set B) = f '' (Submodule.span ℂ S : Set A) := by
    have h2 := Submodule.map_span f.toAlgHom.toLinearMap S
    exact (congrArg (fun M : Submodule ℂ B => (M : Set B)) h2).symm
  rw [h1, hf.isClosedEmbedding.isClosedMap.closure_image_eq_of_continuous hf.continuous, hS.closure_eq, Set.image_univ]

end

theorem dense_span_ι {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] (hb : ∀ a : H, IsBdd a) :
    Dense (Submodule.span ℂ (Set.range (ι hb)) : Set (Env hb)) := by
  have h1 : (Submodule.span ℂ (Set.range (ι hb)) : Set (Env hb)) = Set.range (lin hb) := by
    rw [← Finsupp.range_linearCombination]; rfl
  rw [h1]
  exact denseRange_lin hb

section

variable {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}
  {hb : ∀ a : H, IsBdd a} {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]

theorem norm_vec_le {ω : K} (hω : ‖ω‖ = 1) (S : K →L[ℂ] K) : ‖vec ω S‖ ≤ 1 * ‖S‖ := by
  rw [vec_apply, one_mul]
  refine (norm_inner_le_norm _ _).trans ?_
  rw [hω, one_mul]
  exact (S.le_opNorm _).trans (by rw [hω, mul_one])

/-- A representation with a unit vector whose state is one at the unit and zero at the other reduced monomials is
injective. -/
theorem injective_of_state (B : HeckeBasis μ e) (h18 : BostConnesProp18 H μ e) {Λ : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K)}
    (hc : Continuous Λ) {ω : K} (hω : ‖ω‖ = 1)
    (h : ∀ i, inner ℂ ω (Λ (ι hb (redMon μ e i)) ω) = if i.1.1.1 = i.1.1.2 ∧ i.2 = 0 then 1 else 0) :
    Function.Injective Λ := by
  refine (injective_iff_map_eq_zero Λ).2 fun x hx => ?_
  let φ : Env hb →L[ℂ] ℂ := ((vec ω).mkContinuous 1 (norm_vec_le hω)).comp ⟨Λ.toAlgHom.toLinearMap, hc⟩
  have hφ : ∀ y, φ y = inner ℂ ω (Λ y ω) := fun y => rfl
  refine Exists.elim (exists_fockEnv B hb h18) fun π h1 =>
    Exists.elim h1 fun hc' hπ => eq_zero_of_state h18 hπ (φ := φ) h (x := x) ?_
  rw [hφ, map_mul, hx, mul_zero, ContinuousLinearMap.zero_apply, inner_zero_right]

/-- Such a representation of the Hecke algebra extends to an isometry of the C*-algebra onto the closure of the span. -/
theorem exists_isometry (B : HeckeBasis μ e) (h18 : BostConnesProp18 H μ e) {π : H →+* (K →L[ℂ] K)}
    (hπ : ∀ a, π (star a) = star (π a)) {ω : K} (hω : ‖ω‖ = 1)
    (h : ∀ i, inner ℂ ω (π (redMon μ e i) ω) = if i.1.1.1 = i.1.1.2 ∧ i.2 = 0 then 1 else 0) :
    ∃ Λ : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K), Isometry Λ ∧ (∀ a, Λ (ι hb a) = π a) ∧
      Set.range Λ = closure (Submodule.span ℂ (Set.range π) : Set (K →L[ℂ] K)) := by
  refine (exists_extension hb π hπ).imp fun Λ h1 => ?_
  have h3 : Isometry Λ := NonUnitalStarAlgHom.isometry Λ
    (injective_of_state B h18 h1.1 hω fun i => (congrArg (fun S : K →L[ℂ] K => inner ℂ ω (S ω)) (h1.2 _)).trans (h i))
  refine ⟨h3, h1.2, ?_⟩
  rw [range_eq_closure h3 (dense_span_ι hb), ← Set.range_comp]
  exact congrArg (fun f : H → K →L[ℂ] K => closure (Submodule.span ℂ (Set.range f) : Set (K →L[ℂ] K))) (funext h1.2)

end

theorem norm_pt {X : Type*} (x : X) : ‖pt x‖ = 1 := by
  rw [@norm_eq_sqrt_re_inner ℂ, inner_pt, pt_apply, if_pos rfl]; simp

/-- **The C*-algebra of Bost and Connes.** The Hecke algebra acts on `ℓ²` of the cosets by the convolution operators
`π T`, and the C*-algebra `CHecke` is isometrically isomorphic to the closure of their span. -/
theorem bostConnes_reduced : ∃ (π : HeckeQ →+* (L2 CosetSpace →L[ℂ] L2 CosetSpace))
    (Λ : CHecke →⋆ₐ[ℂ] (L2 CosetSpace →L[ℂ] L2 CosetSpace)),
    (∀ T, π (star T) = star (π T)) ∧ (∀ T (g : AffineQ) y, π T (pt y) (g • base) = convFun T (g⁻¹ • y)) ∧
    Isometry Λ ∧ (∀ T, Λ (ι heckeBasis.isBdd T) = π T) ∧
    Set.range Λ = closure (Submodule.span ℂ (Set.range π) : Set (L2 CosetSpace →L[ℂ] L2 CosetSpace)) := by
  refine exists_convolution.imp fun π h => ?_
  refine (exists_isometry heckeBasis bostConnesProp18_heckeQ h.1 (norm_pt base) fun i => ?_).imp fun Λ h1 =>
    ⟨h.1, h.2, h1⟩
  have h2 := h.2 (redMon muH eH i) 1 base
  rw [one_smul, inv_one, one_smul] at h2
  rw [inner_pt, h2, convFun_redMon]

end BostConnes
