import MathlibExt.SlTwoTripleDimensionSix
import MathlibExt.ThreeSymmetricDerivation
import MathlibExt.ThreeSymmetricCircle
import Mathlib.Algebra.Lie.BaseChange

/-!
# Isotropy zero without compactness

Let `V` be a real Lie algebra of dimension 6 with a nearly Kähler structure that is not Kähler: a
positive form `g`, a complex structure and the Levi-Civita connection of `g`. Then `V` is
`𝔰𝔬(3) ⊕ 𝔰𝔬(3)`, with the standard structure (`nearlyKahler_standard_of_lie`).

No hypothesis says that the group is compact. In the literature compactness comes from the theorem
of Myers, since a nearly Kähler manifold of dimension 6 is an Einstein manifold of positive
curvature. Here it comes from the Lie algebra:

* the metric is Einstein, so there is no closed one-form, and `V` is spanned by its brackets
  (`span_brackets_eq_top`);
* every derivation of the complexification has trace zero (`trace_derivation_of_perfect`);
* so the complexification is `𝔰𝔬(3, ℂ) ⊕ 𝔰𝔬(3, ℂ)` (`exists_equiv_of_trace_derivation`);
* the metric then gives a positive invariant form on `V` (`exists_invariant_form`), and
  `standard_of_form` applies.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module So3
open scoped TensorProduct

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section Ring

variable {R M : Type*} [CommRing R] [LieRing M] [LieAlgebra R M]

/-- The first Bianchi identity of a torsion-free connection on a Lie algebra. -/
theorem bianchi_of_lie {Λ : M →ₗ[R] Module.End R M} (ht : ∀ x y, Λ x y - Λ y x = ⁅x, y⁆)
    (x y z : M) : curvature Λ 0 x y z + curvature Λ 0 y z x + curvature Λ 0 z x y = 0 := by
  simp only [curvature_apply, LinearMap.zero_apply, sub_zero, ht]
  have a := ht x ⁅y, z⁆
  have b := ht y ⁅z, x⁆
  have c := ht z ⁅x, y⁆
  have a' := congrArg (Λ x) (ht y z)
  have b' := congrArg (Λ y) (ht z x)
  have c' := congrArg (Λ z) (ht x y)
  rw [map_sub] at a' b' c'
  have j := lie_jacobi x y z
  linear_combination (norm := abel) a' + b' + c' + a + b + c + j

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M} {Λ : M →ₗ[R] Module.End R M}

/-- The tensor `(∇_x J) y`. -/
def nablaJ (Λ : M →ₗ[R] Module.End R M) (J : Module.End R M) : M →ₗ[R] M →ₗ[R] M :=
  Λ.compl₂ J - Λ.compr₂ J

/-- The formula of `nablaJ`. -/
theorem nablaJ_apply (x y : M) : nablaJ Λ J x y = Λ x (J y) - J (Λ x y) := rfl

/-- **Every derivation of a nearly Kähler Lie algebra of dimension 6 has trace zero**, if the Lie
algebra is spanned by its brackets. -/
theorem trace_derivation_of_perfect (h : IsAdapted g J (nablaJ Λ J) μ b)
    (hμ : ∀ r : R, r * μ = 0 → r = 0) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    (hsymm : ∀ x y, g x y = g y x) (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
    (ht : ∀ x y, Λ x y - Λ y x = ⁅x, y⁆) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, nablaJ Λ J x y = -nablaJ Λ J y x)
    (hL : Submodule.span R {z : M | ∃ x y : M, ⁅x, y⁆ = z} = ⊤) (δ : Module.End R M)
    (hδ : ∀ x y, δ ⁅x, y⁆ = ⁅δ x, y⁆ + ⁅x, δ y⁆) : LinearMap.trace R M δ = 0 := by
  have := Module.Finite.of_basis b
  have := Module.Free.of_basis b
  -- the algebra is unimodular
  have tr : ∀ v : M, LinearMap.trace R M (LieAlgebra.ad R M v) = 0 := fun v => by
    have : v ∈ Submodule.span R {z : M | ∃ x y : M, ⁅x, y⁆ = z} := by rw [hL]; trivial
    induction this using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨x, y, rfl⟩ := hx
      rw [LieHom.map_lie, Ring.lie_def, map_sub, LinearMap.trace_mul_comm, sub_self]
    | zero => rw [map_zero, map_zero]
    | add x y _ _ hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | smul c x _ hx => rw [map_smul, map_smul, hx, smul_zero]
  have hu : ∑ s, Λ (b s) (b s) = 0 := h.bijective.1 (by
    rw [map_zero]
    refine LinearMap.ext fun v => ?_
    have t1 := h.trace_skew h2 hsymm (hΛ v)
    have t2 := tr v
    rw [h.trace_eq] at t1 t2
    have e : ∀ s, g (Λ (b s) (b s)) v =
        g (b s) (LieAlgebra.ad R M v (b s)) - g (b s) (Λ v (b s)) := fun s => by
      rw [LieAlgebra.ad_apply, ← ht, map_sub, hΛ]; ring
    rw [map_sum, LinearMap.sum_apply, LinearMap.zero_apply, Finset.sum_congr rfl fun s _ => e s,
      Finset.sum_sub_distrib, t1, t2, sub_zero])
  exact trace_derivation h hμ h2 h3 hsymm hΛ hJ hgJ (fun _ _ => rfl) hP (bianchi_of_lie ht) hu δ
    fun x y => by rw [ht, ht, ht, hδ]

end Ring

section Real

variable {V : Type*} [LieRing V] [LieAlgebra ℝ V]

/-- A nearly Kähler Lie algebra of dimension 6 that is not Kähler is spanned by its brackets. -/
theorem span_brackets_eq_top {g : LinearMap.BilinForm ℝ V} {J : Module.End ℝ V} {μ : ℝ}
    {b : Basis (Fin 3 ⊕ Fin 3) ℝ V} {Λ : V →ₗ[ℝ] Module.End ℝ V}
    (h : IsAdapted g J (nablaJ Λ J) μ b) (hμ : 0 < μ) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (hsymm : ∀ x y, g x y = g y x) (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
    (ht : ∀ x y, Λ x y - Λ y x = ⁅x, y⁆) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, nablaJ Λ J x y = -nablaJ Λ J y x) :
    Submodule.span ℝ {z : V | ∃ x y : V, ⁅x, y⁆ = z} = ⊤ := by
  by_contra hne
  obtain ⟨f, hf, hf'⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hne)
  obtain ⟨v, rfl⟩ := h.bijective.2 f
  have hv : ∀ x y, g v ⁅x, y⁆ = 0 := fun x y => hf' (Submodule.subset_span ⟨x, y, rfl⟩)
  have nn : ∀ x, 0 ≤ g x x := fun x => by
    by_cases h : x = 0
    · rw [h, map_zero]
    · exact (hpos x h).le
  suffices v = 0 from hf (by rw [this, map_zero])
  refine closed_oneForm_eq_zero (D := 0) h (fun r hr => (mul_eq_zero.1 hr).resolve_right hμ.ne')
      (IsUnit.mk0 2 two_ne_zero) (IsUnit.mk0 3 three_ne_zero) hsymm hΛ (bianchi_of_lie ht)
      (fun _ _ => by simp) (fun _ _ _ _ => by simp) hJ hgJ (fun _ _ _ => by simp) (fun _ _ => rfl)
      hP (fun _ _ _ _ => by simp) (v := v) (fun _ _ => rfl) ?_ ?_
  · intro x y
    have := hv x y
    rw [← ht, map_sub] at this
    rw [hΛ, hΛ]
    linear_combination -this
  · intro A w hA hw
    by_contra hw0
    have p : 0 < 5 * μ ^ 2 * g w w := by have := hpos w hw0; positivity
    have q : 0 ≤ LinearMap.trace ℝ V (A * A) := by
      rw [h.trace_eq]
      refine Finset.sum_nonneg fun s _ => ?_
      rw [Module.End.mul_apply, hsymm, hA]
      exact nn _
    linarith

/-- **Homogeneous nearly Kähler structures with isotropy zero, without compactness.** Let `V` be a
real Lie algebra of dimension 6 with a nearly Kähler structure that is not Kähler. Then `V` is
`𝔰𝔬(3) ⊕ 𝔰𝔬(3)`, and the structure is the standard one up to a factor of the metric. -/
theorem nearlyKahler_standard_of_lie (h6 : finrank ℝ V = 6) {g : LinearMap.BilinForm ℝ V}
    {K : V →ₗ[ℝ] V} {Λ : V →ₗ[ℝ] V →ₗ[ℝ] V} (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (hsymm : ∀ X Y, g X Y = g Y X) (hskew : ∀ X Y, g (K X) Y = -g X (K Y))
    (hK : ∀ X, K (K X) = -((3 : ℝ) • X)) (hΛ : IsLeviCivita g (lieBilin V) Λ)
    (hnk : ∀ X, Λ X (K X) = K (Λ X X)) (hP0 : ¬ ∀ X Y, Λ X (K Y) = K (Λ X Y)) :
    ∃ φ : V ≃ₗ[ℝ] So3 ℝ × So3 ℝ, (∀ X Y, φ ⁅X, Y⁆ = prodLie ℝ (φ X) (φ Y)) ∧
      (∀ X, φ (K X) = ((φ X).1 - (2 : ℝ) • (φ X).2, (2 : ℝ) • (φ X).1 - (φ X).2)) ∧
      ∃ m : ℝ, m ≠ 0 ∧ ∀ X Y, g X Y = m * (2 * dot ℝ (φ X).1 (φ Y).1 - dot ℝ (φ X).1 (φ Y).2 -
        dot ℝ (φ X).2 (φ Y).1 + 2 * dot ℝ (φ X).2 (φ Y).2) := by
  have hfin : FiniteDimensional ℝ V := FiniteDimensional.of_finrank_pos (by omega)
  have hnt : Nontrivial V := nontrivial_of_finrank_pos (R := ℝ) (by omega)
  obtain ⟨c, hc⟩ : ∃ c : ℝ, 1 / 3 = c * c := Real.isSquare_iff.2 (by norm_num)
  have c0 : c ≠ 0 := fun k => by rw [k] at hc; norm_num at hc
  -- the complex structure
  let J : Module.End ℝ V := c • K
  have eJ : ∀ x, J x = c • K x := fun _ => rfl
  have hJ : ∀ x, J (J x) = -x := fun x => by
    rw [eJ, eJ, map_smul, hK, smul_smul, ← hc]; module
  have hgJ : ∀ x y, g (J x) y = -g x (J y) := fun x y => by
    rw [eJ, eJ, map_smul, LinearMap.smul_apply, map_smul, hskew, smul_neg]
  have hΛ' : ∀ x y z, g (Λ x y) z = -g y (Λ x z) := fun x y z => eq_neg_of_add_eq_zero_left
    (hΛ.metric x y z)
  have ht : ∀ x y, Λ x y - Λ y x = ⁅x, y⁆ := hΛ.torsionFree
  have hP : ∀ x y, nablaJ (R := ℝ) (M := V) Λ J x y = -nablaJ (R := ℝ) (M := V) Λ J y x := by
    have s : ∀ x, nablaJ (R := ℝ) (M := V) Λ J x x = 0 := fun x => by
      rw [nablaJ_apply, eJ, eJ, map_smul, hnk, sub_self]
    intro x y
    have := s (x + y)
    simp only [map_add, LinearMap.add_apply, s, zero_add, add_zero] at this
    exact eq_neg_of_add_eq_zero_right this
  obtain ⟨μ, hμ, b, hb⟩ := exists_isAdapted hsymm hJ hgJ hP
    (P_J_right hJ fun _ _ => rfl) (form_P_right hsymm hΛ' hgJ fun _ _ => rfl) h6 hpos
    (fun k => hP0 fun X Y => by
      have := LinearMap.congr_fun₂ k X Y
      rw [nablaJ_apply, eJ, eJ, map_smul, ← smul_sub] at this
      exact sub_eq_zero.1 ((smul_eq_zero.1 this).resolve_left c0))
  have perf := span_brackets_eq_top hb hμ hpos hsymm hΛ' ht hJ hgJ hP
  -- the complexification
  let W := ℂ ⊗[ℝ] V
  let j : V →+ W := (TensorProduct.mk ℝ ℂ V 1).toAddMonoidHom
  let b' : Basis (Fin 3 ⊕ Fin 3) ℂ W := b.baseChange ℂ
  have hj : ∀ v, j v = (1 : ℂ) ⊗ₜ[ℝ] v := fun _ => rfl
  have cx : IsComplexification b b' j :=
    ⟨fun r v => by
      rw [hj, hj, TensorProduct.tmul_smul, TensorProduct.smul_tmul', TensorProduct.smul_tmul',
        Complex.real_smul, smul_eq_mul],
      fun i => (Basis.baseChange_apply ℂ b i).symm⟩
  let br' : W →ₗ[ℂ] W →ₗ[ℂ] W := (LieModule.toEnd ℂ W W).toLinearMap
  have jl : ∀ x y : V, j ⁅x, y⁆ = ⁅j x, j y⁆ := fun x y => by
    rw [hj, hj, hj, LieAlgebra.ExtendScalars.bracket_tmul, mul_one]
  obtain ⟨g', K', Λ', hg', hK', hL', hbij, s1, s2, s3, s4, s6⟩ :=
    cx.exists_structure (br := lieBilin V) (br' := br') jl (bijective_of_pos hpos) hsymm hskew hK hΛ
      hnk
  let J' : Module.End ℂ W := (c : ℂ) • K'
  have eJ' : ∀ x, J' x = (c : ℂ) • K' x := fun _ => rfl
  have jJ : ∀ v, J' (j v) = j (J v) := fun v => by rw [eJ', hK', eJ, cx.smul]
  have hcc : (c : ℂ) * c = 1 / 3 := by rw [← Complex.ofReal_mul, ← hc]; push_cast; ring
  have jP : ∀ x y, nablaJ (R := ℂ) (M := W) Λ' J' (j x) (j y) =
      j (nablaJ (R := ℝ) (M := V) Λ J x y) := fun x y => by
    rw [nablaJ_apply, nablaJ_apply, jJ, hL', hL', jJ, map_sub]
  have hP' : ∀ x y, nablaJ (R := ℂ) (M := W) Λ' J' x y = -nablaJ (R := ℂ) (M := W) Λ' J' y x := by
    have s : ∀ x, nablaJ (R := ℂ) (M := W) Λ' J' x x = 0 := fun x => by
      rw [nablaJ_apply, eJ', eJ', map_smul, s6, sub_self]
    intro x y
    have := s (x + y)
    simp only [map_add, LinearMap.add_apply, s, zero_add, add_zero] at this
    exact eq_neg_of_add_eq_zero_right this
  have ad' : IsAdapted g' J' (nablaJ (R := ℂ) (M := W) Λ' J') (μ : ℂ) b' := by
    refine ⟨fun i => ?_, fun s t => ?_, ?_, ?_, ?_⟩
    · rw [← cx.basis, ← cx.basis, jJ, hb.inr]
    · rw [← cx.basis, ← cx.basis, hg', hb.orthonormal]
      split_ifs <;> simp
    · rw [← cx.basis, ← cx.basis, ← cx.basis, jP, hb.p01, cx.smul]
    · rw [← cx.basis, ← cx.basis, ← cx.basis, jP, hb.p12, cx.smul]
    · rw [← cx.basis, ← cx.basis, ← cx.basis, jP, hb.p20, cx.smul]
  have perf' : Submodule.span ℂ {z : W | ∃ x y : W, ⁅x, y⁆ = z} = ⊤ := by
    have k : ∀ v : V, j v ∈ Submodule.span ℂ {z : W | ∃ x y : W, ⁅x, y⁆ = z} := fun v => by
      have : v ∈ Submodule.span ℝ {z : V | ∃ x y : V, ⁅x, y⁆ = z} := by rw [perf]; trivial
      induction this using Submodule.span_induction with
      | mem x hx =>
        obtain ⟨x, y, rfl⟩ := hx
        exact Submodule.subset_span ⟨j x, j y, (jl x y).symm⟩
      | zero => rw [map_zero]; exact zero_mem _
      | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
      | smul r x _ hx => rw [cx.smul]; exact Submodule.smul_mem _ _ hx
    rw [eq_top_iff, ← b'.span_eq, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    rw [← cx.basis]
    exact k _
  have hfin' : Module.Finite ℂ W := Module.Finite.of_basis b'
  have d : finrank ℂ W = 6 := by rw [finrank_eq_card_basis b']; rfl
  obtain ⟨φ, hφ⟩ := exists_equiv_of_trace_derivation (L := W) d perf' fun δ hδ =>
    trace_derivation_of_perfect ad' (fun r hr => (mul_eq_zero.1 hr).resolve_right
      (Complex.ofReal_ne_zero.2 hμ.ne')) (IsUnit.mk0 2 two_ne_zero) (IsUnit.mk0 3 three_ne_zero) s1
      (fun x y z => eq_neg_of_add_eq_zero_left (s4.metric x y z)) s4.torsionFree
      (fun x => by
        rw [eJ', eJ', map_smul, s3, smul_neg, smul_neg, smul_smul, smul_smul, hcc]; module)
      (fun x y => by rw [eJ', eJ', map_smul, LinearMap.smul_apply, map_smul, s2, smul_neg])
      hP' perf' δ hδ
  -- the invariant form
  obtain ⟨B, B1, B2, B3, B4⟩ := exists_invariant_form (b := b) (b' := b'.map φ)
    (j := φ.toLinearMap.toAddMonoidHom.comp j) (br := lieBilin V)
    ⟨fun r v => by
      change φ (j (r • v)) = (r : ℂ) • φ (j v)
      rw [cx.smul, map_smul], fun i => by
      change φ (j (b i)) = _
      rw [cx.basis, Basis.map_apply]⟩
    (fun x y => by
      change φ (j ⁅x, y⁆) = prodLie ℂ (φ (j x)) (φ (j y))
      rw [jl, hφ]) hpos hsymm hskew hK hΛ hnk
  exact standard_of_form (br := lieBilin V) B1 B2 (fun x y => (lie_skew x y).symm)
    (fun x y z => leibniz_lie x y z) B3
    (fun x hx => by
      by_contra h0
      exact (B2 x h0).ne' (B4 x (LinearMap.ext hx))) h6 (bijective_of_pos hpos) hsymm hskew hK
    hΛ hnk

end Real

end MathlibExt.ThreeSymmetric
