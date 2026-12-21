import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.TauFnCobAnyTripleOfFace
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `tangentRealSection`, `tangentRealLift`, `tangentCocycle`, `isRealLift_tangent`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- Continuous real lift section `x ↦ ofAdd(S.tauFn i j x.1 * 2π)` on any test open `T` with
`a : T ⟶ S.openStar i` and `b : T ⟶ S.openStar j`. -/
noncomputable def tangentRealSection (i j : Fin nV) {T : Opens S.Surf}
    (a : T ⟶ S.openStar i) (b : T ⟶ S.openStar j) : C(T, Multiplicative ℝ) :=
  ⟨fun x => Multiplicative.ofAdd (S.tauFn i j x.1.1 * twoPi), by
    have coord := fun w : Fin nV =>
      (continuous_apply (A := fun _ : Fin nV => ℝ) w).comp
        (continuous_subtype_val.comp (continuous_subtype_val (p := fun y : S.Surf => y ∈ T)))
    unfold TriSurface.tauFn
    by_cases h : S.isAdj i j = true
    · simp only [h, ↓reduceIte]
      have hij : i ≠ j := hS.isAdj_ne i j h
      have hni : ∀ x : T, 1 - x.1.1 i ≠ 0 := fun x =>
        S.one_sub_coord_ne_zero hij x.1 (a.le x.2) (b.le x.2)
      have hnj : ∀ x : T, 1 - x.1.1 j ≠ 0 := fun x =>
        S.one_sub_coord_ne_zero hij.symm x.1 (b.le x.2) (a.le x.2)
      exact continuous_ofAdd.comp ((continuous_const.add
        (((coord (S.oppPos i j)).sub (coord (S.oppPos j i))).mul
          ((continuous_const.div (continuous_const.sub (coord i)) hni).add
            (continuous_const.div (continuous_const.sub (coord j)) hnj)))).mul continuous_const)
    · simp only [h, Bool.false_eq_true, ↓reduceIte]
      exact continuous_ofAdd.comp (continuous_const.mul continuous_const)⟩

/-- **Explicit local real lift `S.tangentRealLift`** of the genus-4 tangent cocycle on `S.openStar`. -/
noncomputable def tangentRealLift :
    PresheafOfGroups.OneCochain (contPresheaf S.Surf (Multiplicative ℝ)) S.openStar where
  ev i j _ a b := S.tangentRealSection i j a b
  ev_precomp _ _ _ _ _ _ _ := ContinuousMap.ext fun _ => rfl

/-- **Explicit `U(1)`-valued tangent 1-cocycle `S.tangentCocycle`** on the open-star cover `S.openStar` of
`Genus4.Surf`. -/
noncomputable def tangentCocycle :
    PresheafOfGroups.OneCocycle (contPresheaf S.Surf Circle) S.openStar where
  ev i j T a b := (expExtension S.Surf).π.app (op T) (S.tangentRealLift.ev i j a b)
  ev_precomp i j T T' φ a b := by
    rw [← NatTrans.naturality_apply, S.tangentRealLift.ev_precomp]
  ev_trans i j k T a b c := by
    -- On empty `T`, `C(T, Circle)` is subsingleton; on nonempty `T`, `{i, j, k}` lies in a face `f`
    -- and the real coboundary is a constant multiple of `2π`!
    by_cases hne : Nonempty T
    · obtain ⟨x₀⟩ := hne
      have hstar3 : ((S.openStar i ⊓ S.openStar j ⊓ S.openStar k : Opens S.Surf) : Set S.Surf).Nonempty :=
        ⟨x₀.1, ⟨a.le x₀.2, b.le x₀.2⟩, c.le x₀.2⟩
      obtain ⟨f, hf⟩ := (S.star3_nonempty_iff i j k).mp hstar3
      have hi : i ∈ S.face f := hf (by simp)
      have hj : j ∈ S.face f := hf (by simp)
      have hk : k ∈ S.face f := hf (by simp)
      let zInt : (contPresheaf S.Surf (Multiplicative ℤ)).obj (op T) :=
        ContinuousMap.const T (Multiplicative.ofAdd (S.tripleChernOnFace f i j k))
      have hcob : S.tangentRealLift.ev i j a b * S.tangentRealLift.ev j k b c *
          (S.tangentRealLift.ev i k a c)⁻¹ =
          (expExtension S.Surf).ι.app (op T) zInt := by
        apply ContinuousMap.ext
        intro x
        apply Multiplicative.toAdd.injective
        change (S.tauFn i j x.1.1 * twoPi + S.tauFn j k x.1.1 * twoPi) - S.tauFn i k x.1.1 * twoPi =
          Multiplicative.toAdd (intToReal (Multiplicative.ofAdd (S.tripleChernOnFace f i j k)))
        rw [intToReal_ofAdd_eq_mul_twoPi]
        have htri := S.tauFn_cob_any_triple_of_face f hi hj hk x.1 (a.le x.2) (b.le x.2) (c.le x.2)
        calc (S.tauFn i j x.1.1 * twoPi + S.tauFn j k x.1.1 * twoPi) - S.tauFn i k x.1.1 * twoPi
            = (S.tauFn i j x.1.1 + S.tauFn j k x.1.1 - S.tauFn i k x.1.1) * twoPi := by ring
          _ = (S.tripleChernOnFace f i j k : ℝ) * twoPi := by rw [htri]
      have hexact : (expExtension S.Surf).π.app (op T) ((expExtension S.Surf).ι.app (op T) zInt) = 1 :=
        ((expExtension S.Surf).exact (op T) _).mpr ⟨zInt, rfl⟩
      have hmul : (expExtension S.Surf).π.app (op T)
          (S.tangentRealLift.ev i j a b * S.tangentRealLift.ev j k b c *
            (S.tangentRealLift.ev i k a c)⁻¹) = 1 := by
        rw [hcob, hexact]
      rw [map_mul, map_mul, map_inv] at hmul
      exact mul_inv_eq_one.mp hmul
    · haveI : IsEmpty T := not_nonempty_iff.mp hne
      exact ContinuousMap.ext fun x => isEmptyElim x

/-- `S.tangentRealLift` is a genuine `IsRealLift` of `S.tangentCocycle` (by definition). -/
theorem isRealLift_tangent : IsRealLift S.tangentCocycle S.tangentRealLift :=
  fun _ _ _ _ _ => rfl

end CentralExtension.Cech.TriSurface
