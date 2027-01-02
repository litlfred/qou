import QOU.MassTheory.ColourCubicRootMotion
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Maps.Proper.CompactlyGenerated

/-!
# The roots of the colour cubic form a covering off the discriminant

`Curve` is the set of pairs `(x, z)` with `P(x, z) = 0`. The projection to `z` is a closed map with
finite fibres, and by the inverse function theorem it is a local homeomorphism where no two roots
meet. So it is a covering of the complement of the zero set of the discriminant `Δ`.

Archimedean step: T3 isCoveringMapOn_root
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set

/-- The roots of the colour cubic, for all values of the parameter. -/
abbrev Curve : Type := {e : ℂ × ℂ // P e.1 e.2 = 0}

/-- A bound for the roots. -/
lemma norm_root_le {x z : ℂ} (h : P x z = 0) :
    ‖x‖ ≤ 1 + ‖z + 1‖ + ‖z ^ 2 + z + 1‖ + ‖z ^ 3 + z ^ 2 + z + 1‖ := by
  by_contra! hc
  have ha := norm_nonneg (z + 1)
  have hb := norm_nonneg (z ^ 2 + z + 1)
  have hd := norm_nonneg (z ^ 3 + z ^ 2 + z + 1)
  have h1 : 1 ≤ ‖x‖ := by linarith
  have e : x ^ 3 = -((z + 1) * x ^ 2 + (z ^ 2 + z + 1) * x + (z ^ 3 + z ^ 2 + z + 1)) := by
    unfold P at h; linear_combination h
  have hn : ‖x‖ ^ 3 ≤ ‖z + 1‖ * ‖x‖ ^ 2 + ‖z ^ 2 + z + 1‖ * ‖x‖ + ‖z ^ 3 + z ^ 2 + z + 1‖ := by
    rw [← norm_pow, e, norm_neg, ← norm_pow, ← norm_mul, ← norm_mul]
    exact norm_add₃_le
  have h2 : ‖x‖ ≤ ‖x‖ ^ 2 := by nlinarith
  have h3 : 1 ≤ ‖x‖ ^ 2 := h1.trans h2
  nlinarith [mul_le_mul_of_nonneg_left h2 hb, mul_le_mul_of_nonneg_left h3 hd,
    mul_pos (show 0 < ‖x‖ ^ 2 by linarith)
      (show 0 < ‖x‖ - (‖z + 1‖ + ‖z ^ 2 + z + 1‖ + ‖z ^ 3 + z ^ 2 + z + 1‖) by linarith)]

lemma continuous_P : Continuous fun e : ℂ × ℂ => P e.1 e.2 := by unfold P; fun_prop

lemma isClosedMap_root : IsClosedMap fun e : Curve => e.1.2 := by
  refine (isProperMap_iff_isCompact_preimage.mpr
    ⟨continuous_snd.comp continuous_subtype_val, fun K hK => ?_⟩).isClosedMap
  let f : ℂ → ℝ := fun z => 1 + ‖z + 1‖ + ‖z ^ 2 + z + 1‖ + ‖z ^ 3 + z ^ 2 + z + 1‖
  have hf : Continuous f := by fun_prop
  obtain ⟨M, hM⟩ := (hK.image hf).bddAbove
  have hc : IsClosedEmbedding (Subtype.val : Curve → ℂ × ℂ) :=
    (isClosed_singleton.preimage continuous_P).isClosedEmbedding_subtypeVal
  refine (hc.isCompact_preimage ((isCompact_closedBall (0 : ℂ) M).prod hK)).of_isClosed_subset
    (hK.isClosed.preimage (continuous_snd.comp continuous_subtype_val)) fun e he => ?_
  exact ⟨by simpa using (norm_root_le e.2).trans (hM ⟨_, he, rfl⟩), he⟩

lemma finite_root (z : ℂ) : ((fun e : Curve => e.1.2) ⁻¹' {z}).Finite := by
  have h : {x : ℂ | P x z = 0}.Finite := by
    by_cases hs : {x : ℂ | P x z = 0}.Subsingleton
    · exact hs.finite
    · obtain ⟨r, hr, s, hs, hne⟩ := Set.not_subsingleton_iff.mp hs
      refine (Set.toFinite {r, s, -(z + 1) - r - s}).subset fun x hx => ?_
      have := (P_eq_prod hr hs hne x).symm.trans hx
      rcases mul_eq_zero.mp this with h | h
      · rcases mul_eq_zero.mp h with h | h
        · exact Or.inl (sub_eq_zero.mp h)
        · exact Or.inr (Or.inl (sub_eq_zero.mp h))
      · exact Or.inr (Or.inr (sub_eq_zero.mp h))
  refine Set.Finite.of_finite_image (f := fun e : Curve => e.1.1) (h.subset ?_) ?_
  · rintro _ ⟨e, he, rfl⟩
    have h2 : e.1.2 = z := he
    have := e.2
    rw [h2] at this
    exact this
  · intro e he e' he' h1
    exact Subtype.ext (Prod.ext h1 ((show e.1.2 = z from he).trans (show e'.1.2 = z from he').symm))

/-- The linear map `(u, w) ↦ (a u + b w, w)` for `a ≠ 0`. -/
noncomputable def shear {a : ℂ} (b : ℂ) (ha : a ≠ 0) : (ℂ × ℂ) ≃L[ℂ] ℂ × ℂ :=
  LinearEquiv.toContinuousLinearEquiv
    { toFun := fun p => (a * p.1 + b * p.2, p.2)
      map_add' := fun p q => by ext <;> simp; ring
      map_smul' := fun s p => by ext <;> simp; ring
      invFun := fun p => (a⁻¹ * (p.1 - b * p.2), p.2)
      left_inv := fun p => by ext <;> simp [ha]
      right_inv := fun p => by ext <;> simp [ha] }

theorem isCoveringMapOn_root : IsCoveringMapOn (fun e : Curve => e.1.2) {z | Δ z ≠ 0} := by
  refine isClosedMap_root.isCoveringMapOn_of_isLocalHomeomorphOn (fun z _ => finite_root z)
    fun e₀ he₀ => ?_
  have ha : PX e₀.1.1 e₀.1.2 ≠ 0 := fun h => he₀ (disc_of_critical _ _ e₀.2 h)
  let F : ℂ × ℂ → ℂ × ℂ := fun e => (P e.1 e.2, e.2)
  have hF : ContDiff ℂ 1 F := by unfold F P; fun_prop
  have hd : HasFDerivAt F (shear (Pz e₀.1.1 e₀.1.2) ha : ℂ × ℂ →L[ℂ] ℂ × ℂ) e₀.1 := by
    have h1 : HasFDerivAt (fun e : ℂ × ℂ => e.1) (ContinuousLinearMap.fst ℂ ℂ ℂ) e₀.1 :=
      hasFDerivAt_fst
    have h2 : HasFDerivAt (fun e : ℂ × ℂ => e.2) (ContinuousLinearMap.snd ℂ ℂ ℂ) e₀.1 :=
      hasFDerivAt_snd
    have hP := (((h1.pow 3).add ((h2.add_const 1).mul (h1.pow 2))).add
      ((((h2.pow 2).add h2).add_const 1).mul h1)).add
      ((((h2.pow 3).add (h2.pow 2)).add h2).add_const 1)
    refine ((hP.prodMk h2).congr_fderiv ?_).congr_of_eventuallyEq ?_
    · ext <;> simp [shear, PX, Pz] <;> ring
    · exact Filter.Eventually.of_forall fun e => rfl
  let Φ := hF.contDiffAt.toOpenPartialHomeomorph F hd one_ne_zero
  have hΦ : (Φ : ℂ × ℂ → ℂ × ℂ) = F := rfl
  have hmem : e₀.1 ∈ Φ.source := hF.contDiffAt.mem_toOpenPartialHomeomorph_source hd one_ne_zero
  have hinv : ∀ z, ((0 : ℂ), z) ∈ Φ.target → F (Φ.symm (0, z)) = (0, z) := fun z hz =>
    Φ.right_inv hz
  classical
  let inv : ℂ → Curve := fun z =>
    if h : ((0 : ℂ), z) ∈ Φ.target then ⟨Φ.symm (0, z), congrArg Prod.fst (hinv z h)⟩ else e₀
  have hinv' : ∀ z, ((0 : ℂ), z) ∈ Φ.target → (inv z).1 = Φ.symm (0, z) := fun z hz => by
    simp only [inv, dite_eq_left hz]
  have hFe : ∀ e : Curve, F e.1 = (0, e.1.2) := fun e => Prod.ext e.2 rfl
  refine ⟨{ toFun := fun e => e.1.2
            invFun := inv
            source := Subtype.val ⁻¹' Φ.source
            target := (fun z => ((0 : ℂ), z)) ⁻¹' Φ.target
            map_source' := fun e he => by
              have := Φ.map_source he
              rwa [hΦ, hFe] at this
            map_target' := fun z hz => by
              change (inv z).1 ∈ Φ.source
              rw [hinv' z hz]; exact Φ.map_target hz
            left_inv' := fun e he => by
              have h1 := Φ.map_source he
              rw [hΦ, hFe] at h1
              refine Subtype.ext ?_
              rw [hinv' _ h1, ← hFe, ← hΦ]
              exact Φ.left_inv he
            right_inv' := fun z hz => by
              rw [hinv' z hz]
              exact congrArg Prod.snd (hinv z hz)
            open_source := Φ.open_source.preimage continuous_subtype_val
            open_target := Φ.open_target.preimage (by fun_prop)
            continuousOn_toFun := by fun_prop
            continuousOn_invFun := ?_ }, hmem, rfl⟩
  have hi : IsInducing (Subtype.val : Curve → ℂ × ℂ) := .subtypeVal
  exact hi.continuousOn_iff.mpr <| (Φ.continuousOn_symm.comp (f := fun z => ((0 : ℂ), z))
    (by fun_prop) fun z hz => hz).congr fun z hz => hinv' z hz

end QOU.Mass.RootHalfTurn
