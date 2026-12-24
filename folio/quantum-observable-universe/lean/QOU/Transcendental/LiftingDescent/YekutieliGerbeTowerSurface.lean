/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Convex.Contractible
import QOU.LiftingDescent.YekutieliGerbeTower
import QOU.Transcendental.BraidKnotOctonion.CechPLComplex.StarsCover
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh
import QOU.Transcendental.LiftingDescent.YekutieliGerbeTowerSurface.ClassEqOneUnits
import QOU.Transcendental.LiftingDescent.YekutieliGerbeTowerSurface.ComplexLogOfContractible

/-!
# A gerbe tower on a triangulated surface with band `C(-, ℂˣ)` is unobstructed

Let `F` be a finite simplicial complex all of whose faces have at most three vertices, for
instance a triangulated closed surface, and take the cover of its realisation by the open stars of
the vertices. Four distinct stars never meet, and an intersection of three stars is empty or
star-convex, so it carries continuous logarithms. Hence `Ȟ²` of this cover with values in
`C(-, ℂˣ)` is trivial, and a tower of central extensions of gerbes with that
band lifts at every level.

This is the second part of `prop:yekutieli-lifting` for the band of continuous functions, with no
hypothesis on the cover. That every closed surface can be triangulated is Radó's theorem, which is
not proved here. `CechBand.smooth_class_eq_one` is the vanishing for smooth functions on a smooth
manifold, and `CechBand.holomorphic_pull_class_eq_one` for holomorphic functions on a complex curve.

Archimedean step: T3 star_band_unobstructed

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open CategoryTheory TopologicalSpace CentralExtension.Cech CentralExtension.Cech.PL
open MathlibExt.StackGerbeCentralExtensionTheorem417

namespace QOU.Transcendental.LiftingDescent

instance isCommPresheaf_contPresheaf (X : Type) [TopologicalSpace X] :
    IsCommPresheaf (contPresheaf X ℂˣ) := ⟨fun T x y => contPresheaf_comm T x y⟩

/-- **No obstruction on a triangulated surface with band `C(-, ℂˣ)`.** Let `F` be a finite complex
of dimension at most two, covered by its open stars.

1. A nowhere-zero continuous function on the intersection of three stars has a continuous logarithm.
2. The Čech group `Ȟ²` of the cover with values in `C(-, ℂˣ)` is trivial.
3. Every level of a tower of central extensions of gerbes with this band lifts. -/
-- Ref: [yekutieli2010] Theorem 4.17
-- Ref: [leitner2026] lifting-and-descent/yekutieli-lifting
theorem star_band_unobstructed {V : Type} [Fintype V] [LinearOrder V] (F : Finset (Finset V))
    (hF : ∀ s ∈ F, s.card ≤ 3) :
    (∀ (i j k : V) (f : PSpace F → ℂ),
      ContinuousOn f {x | x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k} →
      (∀ x, x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k → f x ≠ 0) →
      ∃ L : PSpace F → ℂ, ContinuousOn L {x | x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k} ∧
        ∀ x, x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k → Complex.exp (L x) = f x) ∧
    (∀ c : CentralExtension.CechGerbe.TwoCocycle (star F) (contPresheaf (PSpace F) ℂˣ),
      c.class = 1) ∧
    ∀ {J : GrothendieckTopology (Opens (PSpace F))}
      (E : ℕ → StackGerbeCentralExtension.{0, 0, 0, 0} J (contPresheaf (PSpace F) ℂˣ))
      (j : ∀ n, (E n).ObjG) (D : ∀ n, LocalLiftDatum (E n) (star F) (j n)),
      (∀ T : Opens (PSpace F), Sieve.ofObjects (star F) T ∈ J T) →
      (∀ n, (E n).StackEffectiveDescentOn (star F)) →
      (∀ n (i : (E n).ObjE) (φ : (E n).GlobalIsoG ((E n).mapObj i) (j n)) (k : V),
        ∃ h : ((E n).IsoE i ((D n).locObj k)).obj (Opposite.op (star F k)),
          (E n).mapIso.app (Opposite.op (star F k)) h =
            (E n).compG (φ.app (star F k)) ((E n).invG ((D n).locIso k))) →
      ∀ n, ∃ i : (E n).ObjE, Nonempty ((E n).GlobalIsoG ((E n).mapObj i) (j n)) := by
  have hlog : ∀ (i j k : V) (f : PSpace F → ℂ),
      ContinuousOn f {x | x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k} →
      (∀ x, x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k → f x ≠ 0) →
      ∃ L : PSpace F → ℂ, ContinuousOn L {x | x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k} ∧
        ∀ x, x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k → Complex.exp (L x) = f x := by
    intro i j k f hf h0
    let S : Finset V := {i, j, k}
    have hT : {x | x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k} = piece F S ∅ := by
      ext x; simp [S, PL.star, piece]
    have hT' : ∀ x, x ∈ star F i ∧ x ∈ star F j ∧ x ∈ star F k ↔ x ∈ piece F S ∅ := fun x =>
      Set.ext_iff.mp hT x
    simp only [hT'] at h0 ⊢
    rw [Set.setOf_mem_eq]
    rw [hT] at hf
    rcases (piece (K := ℝ) F S ∅).eq_empty_or_nonempty with he | hne
    · exact ⟨0, continuousOn_const, fun x hx => by simp [he] at hx⟩
    haveI : ContractibleSpace (pieceA F S ∅) := by
      obtain ⟨x, hx⟩ := hne
      have hp : x.1 ∈ pieceA F S ∅ := by rw [← piece_image]; exact ⟨x, hx, rfl⟩
      have hs : 0 < ∑ u ∈ S, x.1 u := Finset.sum_pos (fun u hu => hp.2.1 u hu) ⟨i, by simp [S]⟩
      have hq := proj_mem F (admissible_empty S) hp (inv_pos.2 hs) (mul_inv_cancel₀ hs.ne')
      exact (piece_starConvex F hq fun w h => proj_pos_mem h).contractibleSpace ⟨_, hq⟩
    have hmem : ∀ p : pieceA F S ∅, (⟨p.1, p.2.1⟩ : PSpace F) ∈ piece F S ∅ := fun p => p.2.2
    let g : C(pieceA F S ∅, ℂ) := ⟨fun p => f ⟨p.1, p.2.1⟩,
      hf.comp_continuous (continuous_subtype_val.subtype_mk _) hmem⟩
    obtain ⟨L, hL⟩ := exists_complexLog_of_contractible g fun p => h0 _ (hmem p)
    have hA : ∀ x : PSpace F, x ∈ piece F S ∅ → x.1 ∈ pieceA F S ∅ := fun x hx => ⟨x.2, hx⟩
    have hext : ∀ x : PSpace F, ∃ z : ℂ, ∀ h : x.1 ∈ pieceA F S ∅, z = L ⟨x.1, h⟩ := fun x => by
      by_cases h : x.1 ∈ pieceA F S ∅
      · exact ⟨L ⟨x.1, h⟩, fun _ => rfl⟩
      · exact ⟨0, fun h' => absurd h' h⟩
    choose L' hL' using hext
    refine ⟨L', ?_, fun x hx => ?_⟩
    · rw [continuousOn_iff_continuous_restrict]
      refine (L.continuous.comp ((continuous_subtype_val.comp
        continuous_subtype_val).subtype_mk fun x : piece F S ∅ => hA x.1 x.2)).congr fun x => ?_
      exact (hL' x.1 (hA x.1 x.2)).symm
    · rw [hL' x (hA x hx)]
      exact hL ⟨x.1, hA x hx⟩
  have hfour : ∀ m i j k x, x ∈ star F m → x ∈ star F i → x ∈ star F j → x ∈ star F k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k := by
    intro m i j k x hm hi hj hk
    by_contra h
    push_neg at h
    obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
    obtain ⟨-, -, s, hs, hxs⟩ := x.2
    have hsub : ({m, i, j, k} : Finset V) ⊆ s := by
      intro v hv
      simp only [Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl | rfl | rfl
      exacts [hxs _ hm, hxs _ hi, hxs _ hj, hxs _ hk]
    have hc : ({m, i, j, k} : Finset V).card = 4 := by
      rw [Finset.card_insert_of_notMem (by simp [h1, h2, h3]),
        Finset.card_insert_of_notMem (by simp [h4, h6]), Finset.card_pair h5]
    have := (Finset.card_le_card hsub).trans (hF s hs)
    omega
  have hclass : ∀ c : CentralExtension.CechGerbe.TwoCocycle (star F)
      (contPresheaf (PSpace F) ℂˣ), c.class = 1 :=
    class_eq_one_units (stars_cover F) hfour fun i j k _ _ _ => hlog i j k
  exact ⟨hlog, hclass, fun E j D hJ hDesc hLocal n =>
    ((QOU.LiftingDescent.yekutieli_gerbe_tower_lift_iff E j D (fun _ => hJ) hDesc hLocal).1 n).2
      (hclass _)⟩

end QOU.Transcendental.LiftingDescent
