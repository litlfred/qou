import QOU.Transcendental.MathlibExt.CechRealLiftRefinement.ExistsGoodNhd
import QOU.Transcendental.MathlibExt.CechLocalLog
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ShrinkingLemma

/-!
# Local real lifts after refinement, on paracompact Hausdorff spaces

Bean `qou-bvxd`, open item 4(a′). `MathlibExt.CechChernClass` defines the Čech
first Chern class `c₁(γ)` of a `U(1)`-valued 1-cocycle `γ` relative to a local
real lift `ξ` (`IsRealLift γ ξ`, `exp(iξ) = γ`), which it takes as a
hypothesis. `CechLocalLog` produces such a lift when every transition function
misses a point of the circle (`AvoidsPoints`). This file proves that, on a
paracompact Hausdorff space, **every** `U(1)`-cocycle on an open cover avoids
points, hence has a local real lift, after passing to a finer open cover.
So `c₁` is defined for every `U(1)`-cocycle once the cover is refined.

## The argument

This is the standard argument (Godement, *Topologie algébrique et théorie des
faisceaux*, II.5.10; Serre, FAC §20), reconstructed here. Neither source is
held in `library/`.

1. Take a locally finite precise refinement `vᵢ ⊆ Uᵢ` (`precise_refinement`)
   and shrink it (`exists_iUnion_eq_closure_subset`, using normality) to a
   locally finite cover by closed sets `Fᵢ ⊆ Uᵢ`.
2. For each point `x`, let `S(x) = {i | x ∈ Fᵢ}` (finite). Choose an open
   `Wₓ ∋ x` with (a) `Wₓ ⊆ Uᵢ` for `i ∈ S(x)`; (b) `Wₓ ∩ Fⱼ = ∅` for `j ∉ S(x)`;
   (c) `|γᵢⱼ − γᵢⱼ(x)| < 1/2` on `Wₓ` for `i, j ∈ S(x)`. Each condition is one
   of finitely many neighbourhood conditions at `x`.
3. Refine by `x ↦ Wₓ`, with `τ(x) ∈ S(x)`. If `z ∈ Wₓ ∩ W_y`, pick `k` with
   `z ∈ F_k`. By (b), `k ∈ S(x) ∩ S(y)`, so by (a) both `Wₓ, W_y ⊆ U_k`. On
   `Wₓ ∩ W_y` the cocycle gives `γ_{τx τy} = γ_{τx k} · γ_{k τy}`, and by (c)
   each factor is within `1/2` of a constant `c`, `d`. Therefore the product is
   within `1` of `cd` and never equals `−cd`.

## Results

* `exists_refinement_avoidsPoints`: the refinement and the avoided points.
* `exists_refinement_isRealLift`: on a paracompact Hausdorff space, every
  `U(1)`-cocycle on an open cover admits an open refinement `x ↦ Wₓ ∋ x` on
  which it has a local real lift. Consequently `chernClass` (and its class
  `cechChern` in `Ȟ²`) is defined on the refinement with no lift hypothesis.

Sorry-free. The only analytic input is continuity and the norm on `ℂ`; this
is why the file lives under `QOU/Transcendental/`. No number enters except the
radius `1/2`, a choice that does not affect the resulting class (the class is
lift- and cover-independent, `MathlibExt.CechChernClassH2`).

This file is split into a chain under `CechRealLiftRefinement/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

open CategoryTheory Opposite TopologicalSpace Filter Topology Set
namespace CentralExtension
namespace Cech
variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

/-- Every restriction of `γᵢⱼ` is a restriction of `overlapFn γ i j`. -/
theorem sec_ev_eq_overlapFn (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)
    (i j : I) {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j) (t : T) :
    sec (γ.ev i j a b) t = overlapFn γ i j ⟨t.1, a.le t.2, b.le t.2⟩ := by
  have hT : T ≤ U i ⊓ U j := le_inf a.le b.le
  have e := γ.ev_precomp i j (homOfLE hT) (homOfLE inf_le_left) (homOfLE inf_le_right)
  have ha : a = homOfLE hT ≫ homOfLE inf_le_left := rfl
  have hb : b = homOfLE hT ≫ homOfLE inf_le_right := rfl
  rw [ha, hb, ← e]
  rfl
section Refinement
variable [ParacompactSpace X] [T2Space X] (hU : ∀ x : X, ∃ i, x ∈ U i)
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)
variable {F : I → Set X} (Fc : ∀ i, IsClosed (F i)) (FU : ∀ i, F i ⊆ U i)
  (Flf : LocallyFinite F)

omit [ParacompactSpace X] [T2Space X] in
include Fc FU Flf in
/-- **Step 3.** Given a locally finite closed cover `Fᵢ ⊆ Uᵢ`, the refinement
`x ↦ Wₓ` makes `γ` avoid points. -/
theorem exists_refinement_avoidsPoints_of_shrinking (hF : ∀ x, ∃ i, x ∈ F i) :
    ∃ (V : X → Opens X) (r : X → I) (f : ∀ x, V x ⟶ U (r x)) (w : X → X → _root_.Circle),
      (∀ x, x ∈ V x) ∧ AvoidsPoints (pullOneCocycle U r f γ) w := by
  choose W Wo xW Wa Wb Wc using exists_good_nhd γ Fc FU Flf
  choose τ hτ using id hF
  let V : X → Opens X := fun x => ⟨W x, Wo x⟩
  let f : ∀ x, V x ⟶ U (τ x) := fun x => homOfLE (Wa x (τ x) (hτ x))
  have key : ∀ x y, ∃ w : _root_.Circle, ∀ ⦃T : Opens X⦄ (a : T ⟶ V x) (b : T ⟶ V y) (t : T),
      sec ((pullOneCocycle U τ f γ).ev x y a b) t ≠ w := by
    intro x y
    by_cases h : ∃ z, z ∈ W x ∧ z ∈ W y
    · obtain ⟨z, hzx, hzy⟩ := h
      obtain ⟨k, hzk⟩ := hF z
      have hkx : x ∈ F k := by
        by_contra hk; exact Wb x k hk z hzx hzk
      have hky : y ∈ F k := by
        by_contra hk; exact Wb y k hk z hzy hzk
      refine ⟨_root_.Circle.exp Real.pi *
        (overlapFn γ (τ x) k ⟨x, FU _ (hτ x), FU k hkx⟩ *
          overlapFn γ k (τ y) ⟨y, FU k hky, FU _ (hτ y)⟩), fun T a b t => ?_⟩
      have htx : t.1 ∈ W x := a.le t.2
      have hty : t.1 ∈ W y := b.le t.2
      let c : T ⟶ U k := homOfLE fun u hu => Wa x k hkx (a.le hu)
      change sec (γ.ev (τ x) (τ y) (a ≫ f x) (b ≫ f y)) t ≠ _
      rw [← γ.ev_trans (τ x) k (τ y) (a ≫ f x) c (b ≫ f y)]
      change sec (γ.ev (τ x) k (a ≫ f x) c) t * sec (γ.ev k (τ y) c (b ≫ f y)) t ≠ _
      rw [sec_ev_eq_overlapFn, sec_ev_eq_overlapFn]
      obtain ⟨_, h1⟩ := Wc x (τ x) k (hτ x) hkx t.1 htx
      obtain ⟨_, h2⟩ := Wc y k (τ y) hky (hτ y) t.1 hty
      exact circle_mul_ne_neg _ _ _ _ h1 h2
    · refine ⟨1, fun T a b t => absurd ⟨t.1, a.le t.2, b.le t.2⟩ h⟩
  choose w hw using key
  exact ⟨V, τ, f, w, xW, fun x y T a b t => hw x y a b t⟩
end Refinement
end Cech
end CentralExtension
