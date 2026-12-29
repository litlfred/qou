import QOU.Transcendental.MathlibExt.BostConnes.Enveloping
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Analysis.Normed.Operator.Completeness

/-!
# The enveloping C*-algebra

`Env hb` is the closure of the complex span of `H` in the bounded operators on the Hilbert space of all
states, for a rational `*`-algebra `H` in which every element is bounded (`hb`). It is a C*-algebra, the image
of `H` spans a dense subspace (`denseRange_lin`), every representation of `H` on a Hilbert space extends to
it in one way (`exists_extension`, `hom_ext`), and so does every state (`extState`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open scoped ComplexOrder ComplexConjugate
open UniformSpace (Completion)

theorem inner_self_nonneg'' {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] (x : K) :
    0 ≤ inner ℂ x x := by
  rw [inner_self_eq_norm_sq_to_K, ← RCLike.ofReal_pow]
  exact Complex.zero_le_real.2 (sq_nonneg ‖x‖)

/-- A linear map dominated by a linear map with dense range factors through it continuously. -/
theorem exists_factor {W E F : Type*} [AddCommGroup W] [Module ℂ W] [NormedAddCommGroup E]
    [NormedSpace ℂ E] [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F] (T : W →ₗ[ℂ] E)
    (S : W →ₗ[ℂ] F) (hT : DenseRange T) (C : ℝ) (h : ∀ w, ‖S w‖ ≤ C * ‖T w‖) :
    ∃ f : E →L[ℂ] F, ∀ w, f (T w) = S w := by
  have hker : LinearMap.ker T ≤ LinearMap.ker S := fun w hw => by
    rw [LinearMap.mem_ker] at hw ⊢
    have h1 := h w
    rw [hw, norm_zero, mul_zero] at h1
    exact norm_le_zero_iff.1 h1
  let g : LinearMap.range T →ₗ[ℂ] F := ((LinearMap.ker T).liftQ S hker).comp T.quotKerEquivRange.symm.toLinearMap
  have hg : ∀ w, g ⟨T w, w, rfl⟩ = S w := fun w => by
    have h1 : T.quotKerEquivRange.symm ⟨T w, w, rfl⟩ = (LinearMap.ker T).mkQ w := by
      rw [LinearEquiv.symm_apply_eq]; rfl
    show (LinearMap.ker T).liftQ S hker (T.quotKerEquivRange.symm ⟨T w, w, rfl⟩) = S w
    rw [h1]; rfl
  let g' : LinearMap.range T →L[ℂ] F := g.mkContinuous C (by
    rintro ⟨_, w, rfl⟩
    rw [hg]; exact h w)
  have hd : DenseRange (LinearMap.range T).subtypeL := by
    refine Dense.mono ?_ hT
    rintro _ ⟨w, rfl⟩
    exact ⟨⟨T w, w, rfl⟩, rfl⟩
  have hu : IsUniformInducing (LinearMap.range T).subtypeL := isUniformEmbedding_subtype_val.isUniformInducing
  refine ⟨g'.extend (LinearMap.range T).subtypeL, fun w => ?_⟩
  exact (ContinuousLinearMap.extend_eq (f := g') (h_dense := hd) (h_e := hu) ⟨T w, w, rfl⟩).trans (hg w)

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H]

open Enveloping

omit [Algebra ℚ H] in
/-- A continuous linear map that is multiplicative on the image of `H`, whose span is dense, is a
`*`-homomorphism. -/
theorem exists_starAlgHom {E F : Type*} [NormedRing E] [NormedAlgebra ℂ E] [StarRing E] [StarModule ℂ E]
    [ContinuousStar E] [NormedRing F] [NormedAlgebra ℂ F] [StarRing F] [StarModule ℂ F] [ContinuousStar F]
    (j : H →+* E) (hj : ∀ a, j (star a) = star (j a))
    (hd : DenseRange (Finsupp.linearCombination ℂ j)) (π : H →+* F) (hπ : ∀ a, π (star a) = star (π a))
    (f : E →L[ℂ] F) (h1 : ∀ a, f (j a) = π a) : ∃ g : E →⋆ₐ[ℂ] F, Continuous g ∧ ∀ x, g x = f x := by
  have hmul : ∀ x y, f (x * y) = f x * f y := fun x y => by
    refine hd.induction_on₂ (p := fun x y => f (x * y) = f x * f y)
      (isClosed_eq (by fun_prop) (by fun_prop)) (fun u v => ?_) x y
    beta_reduce
    induction u using Finsupp.induction_linear with
    | zero => rw [map_zero, zero_mul, map_zero, zero_mul]
    | add u u' hu hu' => rw [map_add, add_mul, map_add, hu, hu', map_add, add_mul]
    | single a c =>
      induction v using Finsupp.induction_linear with
      | zero => rw [map_zero, mul_zero, map_zero, mul_zero]
      | add v v' hv hv' => rw [map_add, mul_add, map_add, hv, hv', map_add, mul_add]
      | single b d =>
        rw [Finsupp.linearCombination_single, Finsupp.linearCombination_single, smul_mul_smul_comm,
          ← map_mul, map_smul, map_smul, map_smul, h1, h1, h1, map_mul, smul_mul_smul_comm]
  have hstar : ∀ x, f (star x) = star (f x) := fun x => by
    refine hd.induction_on (p := fun x => f (star x) = star (f x)) x
      (isClosed_eq (by fun_prop) (by fun_prop)) fun u => ?_
    beta_reduce
    induction u using Finsupp.induction_linear with
    | zero => rw [map_zero, star_zero, map_zero, star_zero]
    | add u u' hu hu' => rw [map_add, star_add, map_add, hu, hu', map_add, star_add]
    | single a c =>
      rw [Finsupp.linearCombination_single, star_smul, ← hj, map_smul, map_smul, h1, h1, hπ, star_smul]
  have hone : f 1 = 1 := by rw [← map_one j, h1, map_one]
  let g : E →⋆ₐ[ℂ] F :=
    { toFun := f
      map_one' := hone
      map_mul' := hmul
      map_zero' := map_zero f
      map_add' := map_add f
      commutes' := fun c => by
        rw [Algebra.algebraMap_eq_smul_one, map_smul, hone, Algebra.algebraMap_eq_smul_one]
      map_star' := hstar }
  exact ⟨g, f.continuous, fun _ => rfl⟩

/-- **The enveloping C*-algebra** of a rational `*`-algebra with bounded elements. -/
noncomputable def Env (hb : ∀ a : H, IsBdd a) : StarSubalgebra ℂ (Hil H →L[ℂ] Hil H) :=
  (StarAlgebra.adjoin ℂ (Set.range (rep hb))).topologicalClosure

namespace Env

variable (hb : ∀ a : H, IsBdd a)

instance : IsClosed (Env hb : Set (Hil H →L[ℂ] Hil H)) :=
  StarSubalgebra.isClosed_topologicalClosure _

noncomputable instance : CStarAlgebra (Env hb) := StarSubalgebra.cstarAlgebra (Env hb)

theorem rep_mem (a : H) : rep hb a ∈ Env hb :=
  StarSubalgebra.le_topologicalClosure _ (StarAlgebra.subset_adjoin ℂ _ ⟨a, rfl⟩)

/-- The map of `H` to its enveloping algebra. -/
noncomputable def ι : H →+* Env hb where
  toFun a := ⟨rep hb a, rep_mem hb a⟩
  map_one' := Subtype.ext (map_one (rep hb))
  map_mul' a b := Subtype.ext (map_mul (rep hb) a b)
  map_zero' := Subtype.ext (map_zero (rep hb))
  map_add' a b := Subtype.ext (map_add (rep hb) a b)

theorem coe_ι (a : H) : (ι hb a : Hil H →L[ℂ] Hil H) = rep hb a := rfl

theorem ι_star (a : H) : ι hb (star a) = star (ι hb a) := Subtype.ext (rep_star hb a)

/-- Formal complex combinations, evaluated in the enveloping algebra. -/
noncomputable def lin : (H →₀ ℂ) →ₗ[ℂ] Env hb := Finsupp.linearCombination ℂ (ι hb)

theorem lin_single (a : H) (c : ℂ) : lin hb (Finsupp.single a c) = c • ι hb a :=
  Finsupp.linearCombination_single _ _ _

/-- **The image of `H` spans a dense subspace.** -/
theorem denseRange_lin : DenseRange (lin hb) := by
  -- the span of the image is a `*`-subalgebra
  have h1 : (Submodule.span ℂ (Set.range (rep hb)) : Set (Hil H →L[ℂ] Hil H)) =
      StarAlgebra.adjoin ℂ (Set.range (rep hb)) := by
    have h2 := StarAlgebra.adjoin_eq_span (R := ℂ) (Set.range (rep hb))
    have h3 : star (Set.range (rep hb)) = Set.range (rep hb) := by
      ext x
      rw [Set.mem_star]
      constructor
      · rintro ⟨a, ha⟩; exact ⟨star a, by rw [rep_star, ha, star_star]⟩
      · rintro ⟨a, rfl⟩; exact ⟨star a, rep_star hb a⟩
    have h4 : (Submonoid.closure (Set.range (rep hb)) : Set (Hil H →L[ℂ] Hil H)) = Set.range (rep hb) := by
      refine Set.Subset.antisymm ?_ Submonoid.subset_closure
      have : Submonoid.closure (Set.range (rep hb)) ≤ (rep hb).rangeS.toSubmonoid :=
        Submonoid.closure_le.2 fun _ h => h
      exact this
    rw [h3, Set.union_self, h4] at h2
    rw [← h2]; rfl
  intro x
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.1 (show (x : Hil H →L[ℂ] Hil H) ∈
    closure (StarAlgebra.adjoin ℂ (Set.range (rep hb)) : Set _) from x.2) ε hε
  rw [← h1] at hy
  obtain ⟨w, hw⟩ := (Finsupp.mem_span_range_iff_exists_finsupp).1 hy
  refine ⟨lin hb w, ⟨w, rfl⟩, ?_⟩
  have h5 : ((lin hb w : Env hb) : Hil H →L[ℂ] Hil H) = y := by
    rw [← hw, lin, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.sum, AddSubmonoidClass.coe_finset_sum]
    rfl
  rw [Subtype.dist_eq, h5]
  exact hxy

/-- Maps on the enveloping algebra are determined by their values on `H`. -/
theorem ext_of_ι {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] {f g : Env hb →L[ℂ] F}
    (h : ∀ a, f (ι hb a) = g (ι hb a)) : f = g := by
  refine ContinuousLinearMap.ext fun x => ?_
  refine congrFun ((denseRange_lin hb).equalizer f.continuous g.continuous (funext fun w => ?_)) x
  show f (lin hb w) = g (lin hb w)
  induction w using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero]
  | add v w hv hw => rw [map_add, map_add, map_add, hv, hw]
  | single a c => rw [lin_single, map_smul, map_smul, h]

/-! ### States -/

/-- **Every state of `H` extends to the enveloping algebra**, as a vector state. -/
noncomputable def extState (φ : States H) : Env hb →L[ℂ] ℂ :=
  (innerSL ℂ (cyc φ : Hil H)).comp
    ((ContinuousLinearMap.apply ℂ (Hil H) (cyc φ : Hil H)).comp (Env hb).toSubmodule.subtypeL)

theorem extState_apply (φ : States H) (x : Env hb) : extState hb φ x =
    inner ℂ (cyc φ : Hil H) ((x : Hil H →L[ℂ] Hil H) (cyc φ : Hil H)) := rfl

theorem extState_ι (φ : States H) (a : H) : extState hb φ (ι hb a) = φ.1 a := inner_cyc hb φ a

theorem extState_nonneg (φ : States H) (x : Env hb) : 0 ≤ extState hb φ (star x * x) := by
  rw [extState_apply]
  show 0 ≤ inner ℂ (cyc φ : Hil H) ((star (x : Hil H →L[ℂ] Hil H)) ((x : Hil H →L[ℂ] Hil H) (cyc φ : Hil H)))
  rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right]
  exact inner_self_nonneg'' _

/-! ### Representations on Hilbert spaces -/

/-- The form of a state, computed in any algebra. -/
theorem _root_.BostConnes.Enveloping.form_eq {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]
    [StarModule ℂ A] (j : H →+* A) (hj : ∀ a, j (star a) = star (j a)) (f : A →ₗ[ℂ] ℂ) {φ : H →ₗ[ℚ] ℂ}
    (h : ∀ a, f (j a) = φ a) (u v : H →₀ ℂ) :
    f (star (Finsupp.linearCombination ℂ j u) * Finsupp.linearCombination ℂ j v) = MathlibExt.GNS.form φ u v := by
  induction u using Finsupp.induction_linear with
  | zero => rw [map_zero, star_zero, zero_mul, map_zero, MathlibExt.GNS.form_zero_left]
  | add u u' hu hu' => rw [map_add, star_add, add_mul, map_add, hu, hu', MathlibExt.GNS.form_add_left]
  | single x c =>
    rw [MathlibExt.GNS.form, Finsupp.sum_single_index (by rw [map_zero, zero_mul]), Finsupp.linearCombination_single]
    induction v using Finsupp.induction_linear with
    | zero => rw [map_zero, mul_zero, map_zero, map_zero, mul_zero]
    | add v v' hv hv' => rw [map_add, mul_add, map_add, hv, hv', map_add, mul_add]
    | single y d =>
      rw [Finsupp.linearCombination_single, star_smul, smul_mul_smul_comm, ← hj, ← map_mul, map_smul, h,
        MathlibExt.GNS.pair, Finsupp.linearCombination_single, smul_eq_mul, smul_eq_mul, mul_assoc]
      rfl

section Rep

variable {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
  (π : H →+* (K →L[ℂ] K)) (hπ : ∀ a, π (star a) = star (π a))

/-- The functional `a ↦ ⟨η, π(a) η⟩` on operators. -/
noncomputable def vec (η : K) : (K →L[ℂ] K) →ₗ[ℂ] ℂ :=
  ((innerSL ℂ η).comp (ContinuousLinearMap.apply ℂ K η)).toLinearMap

omit [CompleteSpace K] in
theorem vec_apply (η : K) (S : K →L[ℂ] K) : vec η S = inner ℂ η (S η) := rfl

theorem vec_star_mul (η : K) (S T : K →L[ℂ] K) : vec η (star S * T) = inner ℂ (S η) (T η) := by
  rw [vec_apply, ContinuousLinearMap.mul_apply, ContinuousLinearMap.star_eq_adjoint,
    ContinuousLinearMap.adjoint_inner_right]

/-- The vector state of a unit vector. -/
noncomputable def vecState (η : K) : H →ₗ[ℚ] ℂ :=
  let f : H →+ ℂ := (vec η).toAddMonoidHom.comp π.toAddMonoidHom
  { f with map_smul' := fun q a => map_rat_smul f q a }

omit [StarRing H] [CompleteSpace K] in
theorem vecState_apply (η : K) (a : H) : vecState π η a = vec η (π a) := rfl

include hπ in
theorem isStateOn_vecState {η : K} (hη : ‖η‖ = 1) : IsStateOn (vecState π η) where
  one := by
    rw [vecState_apply, map_one, vec_apply, ContinuousLinearMap.one_apply, inner_self_eq_norm_sq_to_K, hη]
    norm_num
  nonneg n c x := by
    have h1 : ∑ i, ∑ j, conj (c i) * c j * vecState π η (star (x i) * x j) =
        inner ℂ (∑ i, c i • π (x i) η) (∑ i, c i • π (x i) η) := by
      rw [sum_inner]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [inner_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [vecState_apply, map_mul, hπ, vec_star_mul, inner_smul_left, inner_smul_right, mul_assoc]
    rw [h1]
    exact inner_self_nonneg'' _

include hb in
theorem norm_cyc (φ : States H) : ‖(cyc φ : Hil H)‖ = 1 := by
  have h1 := inner_cyc hb φ 1
  rw [map_one, ContinuousLinearMap.one_apply, φ.2.one] at h1
  have h2 := norm_sq_eq_re_inner (𝕜 := ℂ) (cyc φ : Hil H)
  rw [h1, RCLike.one_re] at h2
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h2

include hπ in
theorem norm_lin_le (w : H →₀ ℂ) : ‖Finsupp.linearCombination ℂ π w‖ ≤ 1 * ‖lin hb w‖ := by
  rw [one_mul]
  refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun ξ => ?_
  rcases eq_or_ne ξ 0 with rfl | hξ
  · rw [map_zero, norm_zero]; exact (mul_zero _).ge
  have hξ' : ‖ξ‖ ≠ 0 := norm_ne_zero_iff.2 hξ
  set η : K := ((‖ξ‖⁻¹ : ℝ) : ℂ) • ξ with hη
  have hη1 : ‖η‖ = 1 := by
    rw [hη, norm_smul, Complex.norm_real, norm_inv, norm_norm, inv_mul_cancel₀ hξ']
  let φ : States H := ⟨vecState π η, isStateOn_vecState π hπ hη1⟩
  have h1 : vec η (star (Finsupp.linearCombination ℂ π w) * Finsupp.linearCombination ℂ π w) = MathlibExt.GNS.form φ.1 w w :=
    form_eq π hπ (vec η) (fun a => rfl) w w
  have h2 : vec (cyc φ : Hil H) (star (lin hb w : Hil H →L[ℂ] Hil H) * (lin hb w : Hil H →L[ℂ] Hil H)) =
      MathlibExt.GNS.form φ.1 w w :=
    form_eq (ι hb) (ι_star hb) (extState hb φ).toLinearMap (extState_ι hb φ) w w
  rw [vec_star_mul] at h1 h2
  have h3 : ‖Finsupp.linearCombination ℂ π w η‖ ^ 2 =
      ‖(lin hb w : Hil H →L[ℂ] Hil H) (cyc φ : Hil H)‖ ^ 2 := by
    rw [norm_sq_eq_re_inner (𝕜 := ℂ), norm_sq_eq_re_inner (𝕜 := ℂ), h1, h2]
  have h4 : ‖Finsupp.linearCombination ℂ π w η‖ ≤ ‖lin hb w‖ := by
    rw [(sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h3]
    refine ((lin hb w : Hil H →L[ℂ] Hil H).le_opNorm _).trans ?_
    rw [norm_cyc hb, mul_one]; rfl
  have h5 : ξ = ((‖ξ‖ : ℝ) : ℂ) • η := by
    rw [hη, smul_smul, ← Complex.ofReal_mul, mul_inv_cancel₀ hξ', Complex.ofReal_one, one_smul]
  calc ‖Finsupp.linearCombination ℂ π w ξ‖ = ‖ξ‖ * ‖Finsupp.linearCombination ℂ π w η‖ := by
        conv_lhs => rw [h5]
        rw [map_smul, norm_smul, Complex.norm_real, norm_norm]
    _ ≤ ‖lin hb w‖ * ‖ξ‖ := by
        rw [mul_comm]; exact mul_le_mul_of_nonneg_right h4 (norm_nonneg _)

include hπ in
/-- **Every representation of `H` on a Hilbert space extends to the enveloping algebra.** -/
theorem exists_extension : ∃ f : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K), Continuous f ∧ ∀ a, f (ι hb a) = π a := by
  obtain ⟨f, hf⟩ := exists_factor (lin hb) (Finsupp.linearCombination ℂ π) (denseRange_lin hb) 1
    (norm_lin_le hb π hπ)
  have h1 : ∀ a, f (ι hb a) = π a := fun a => by
    have := hf (Finsupp.single a 1)
    rwa [lin_single, one_smul, Finsupp.linearCombination_single, one_smul] at this
  obtain ⟨g, hgc, hg⟩ := exists_starAlgHom (ι hb) (ι_star hb) (denseRange_lin hb) π hπ f h1
  exact ⟨g, hgc, fun a => (hg _).trans (h1 a)⟩

end Rep

end Env

end BostConnes
