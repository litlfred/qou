import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.TauFnCobAnyTripleOfFace
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `isRealLift_tangent4`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- Continuous real lift section `x ↦ ofAdd(tauFn i j x.1 * 2π)` on any test open `T` with
`a : T ⟶ U4 i` and `b : T ⟶ U4 j`. -/
noncomputable def tangentRealSection (i j : Fin 19) {T : Opens Surf}
    (a : T ⟶ U4 i) (b : T ⟶ U4 j) : C(T, Multiplicative ℝ) :=
  ⟨fun x => Multiplicative.ofAdd (tauFn i j x.1.1 * twoPi), by
    have coord := fun w : Fin 19 =>
      (continuous_apply (A := fun _ : Fin 19 => ℝ) w).comp
        (continuous_subtype_val.comp (continuous_subtype_val (p := fun y : Surf => y ∈ T)))
    unfold tauFn
    by_cases h : isAdj i j = true
    · simp only [h, ↓reduceIte]
      have hij : i ≠ j := isAdj_ne i j h
      have hni : ∀ x : T, 1 - x.1.1 i ≠ 0 := fun x =>
        one_sub_coord_ne_zero hij x.1 (a.le x.2) (b.le x.2)
      have hnj : ∀ x : T, 1 - x.1.1 j ≠ 0 := fun x =>
        one_sub_coord_ne_zero hij.symm x.1 (b.le x.2) (a.le x.2)
      exact continuous_ofAdd.comp ((continuous_const.add
        (((coord (oppPos i j)).sub (coord (oppPos j i))).mul
          ((continuous_const.div (continuous_const.sub (coord i)) hni).add
            (continuous_const.div (continuous_const.sub (coord j)) hnj)))).mul continuous_const)
    · simp only [h, Bool.false_eq_true, ↓reduceIte]
      exact continuous_ofAdd.comp (continuous_const.mul continuous_const)⟩

/-- **Explicit local real lift `tangentRealLift4`** of the genus-4 tangent cocycle on `U4`. -/
noncomputable def tangentRealLift4 :
    PresheafOfGroups.OneCochain (contPresheaf Surf (Multiplicative ℝ)) U4 where
  ev i j _ a b := tangentRealSection i j a b
  ev_precomp _ _ _ _ _ _ _ := ContinuousMap.ext fun _ => rfl

/-- **Explicit `U(1)`-valued tangent 1-cocycle `tangentCocycle4`** on the open-star cover `U4` of
`Genus4.Surf`. -/
noncomputable def tangentCocycle4 :
    PresheafOfGroups.OneCocycle (contPresheaf Surf Circle) U4 where
  ev i j T a b := (expExtension Surf).π.app (op T) (tangentRealLift4.ev i j a b)
  ev_precomp i j T T' φ a b := by
    rw [← NatTrans.naturality_apply, tangentRealLift4.ev_precomp]
  ev_trans i j k T a b c := by
    -- On empty `T`, `C(T, Circle)` is subsingleton; on nonempty `T`, `{i, j, k}` lies in a face `f`
    -- and the real coboundary is a constant multiple of `2π`!
    by_cases hne : Nonempty T
    · obtain ⟨x₀⟩ := hne
      have hstar3 : ((U4 i ⊓ U4 j ⊓ U4 k : Opens Surf) : Set Surf).Nonempty :=
        ⟨x₀.1, ⟨a.le x₀.2, b.le x₀.2⟩, c.le x₀.2⟩
      obtain ⟨f, hf⟩ := (star3_nonempty_iff i j k).mp hstar3
      have hi : i ∈ face4 f := hf (by simp)
      have hj : j ∈ face4 f := hf (by simp)
      have hk : k ∈ face4 f := hf (by simp)
      let zInt : (contPresheaf Surf (Multiplicative ℤ)).obj (op T) :=
        ContinuousMap.const T (Multiplicative.ofAdd (tripleChernOnFace f i j k))
      have hcob : tangentRealLift4.ev i j a b * tangentRealLift4.ev j k b c *
          (tangentRealLift4.ev i k a c)⁻¹ =
          (expExtension Surf).ι.app (op T) zInt := by
        apply ContinuousMap.ext
        intro x
        apply Multiplicative.toAdd.injective
        change (tauFn i j x.1.1 * twoPi + tauFn j k x.1.1 * twoPi) - tauFn i k x.1.1 * twoPi =
          Multiplicative.toAdd (intToReal (Multiplicative.ofAdd (tripleChernOnFace f i j k)))
        rw [intToReal_ofAdd_eq_mul_twoPi]
        have htri := tauFn_cob_any_triple_of_face f hi hj hk x.1 (a.le x.2) (b.le x.2) (c.le x.2)
        calc (tauFn i j x.1.1 * twoPi + tauFn j k x.1.1 * twoPi) - tauFn i k x.1.1 * twoPi
            = (tauFn i j x.1.1 + tauFn j k x.1.1 - tauFn i k x.1.1) * twoPi := by ring
          _ = (tripleChernOnFace f i j k : ℝ) * twoPi := by rw [htri]
      have hexact : (expExtension Surf).π.app (op T) ((expExtension Surf).ι.app (op T) zInt) = 1 :=
        ((expExtension Surf).exact (op T) _).mpr ⟨zInt, rfl⟩
      have hmul : (expExtension Surf).π.app (op T)
          (tangentRealLift4.ev i j a b * tangentRealLift4.ev j k b c *
            (tangentRealLift4.ev i k a c)⁻¹) = 1 := by
        rw [hcob, hexact]
      rw [map_mul, map_mul, map_inv] at hmul
      exact mul_inv_eq_one.mp hmul
    · haveI : IsEmpty T := not_nonempty_iff.mp hne
      exact ContinuousMap.ext fun x => isEmptyElim x

/-- `tangentRealLift4` is a genuine `IsRealLift` of `tangentCocycle4` (by definition). -/
theorem isRealLift_tangent4 : IsRealLift tangentCocycle4 tangentRealLift4 :=
  fun _ _ _ _ _ => rfl

end CentralExtension.Cech.Genus4
