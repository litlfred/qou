import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.DegreeRatio
import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.TwOfLifts

/-!
# The composition law for two pairs of curves: `exists_compare`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare`.

Archimedean step: T2 `exists_compare`

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The composition law for two pairs of curves.** -/
theorem exists_compare {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : CurvePair X Y) (h' : CurvePair X' Y') {b b' : S3} {r : ℤ}
    (hr : IsLink X Y r) (hr' : IsLink X' Y' r) {cx cy cx' cy' : ℝ → S3} (bx : BaseLoop X Y b cx) (dx : LoopDegs X Y r cx 0 1) (by' : BaseLoop X Y b cy)
    (dy : LoopDegs X Y r cy 1 0) (bx' : BaseLoop X' Y' b' cx') (dx' : LoopDegs X' Y' r cx' 0 1) (by'' : BaseLoop X' Y' b' cy') (dy' : LoopDegs X' Y' r cy' 1 0) :
    ∃ ζ ζ' : (ℝ → S3) → ℤ, (IsZeta X Y b r D ζ ∧ 2 * r ∣ ζ cx ∧ 2 * r ∣ ζ cy) ∧ (IsZeta X' Y' b' r D ζ' ∧ 2 * r ∣ ζ' cx' ∧ 2 * r ∣ ζ' cy') ∧
      ∃ i j : ℤ, IsConjTwist D (charQ X Y cx) (charQ X' Y' cx') i ∧ IsConjTwist D (charQ X Y cy) (charQ X' Y' cy') j ∧
        ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c → BaseLoop X' Y' b' c' → LoopDegs X Y r c p q → LoopDegs X' Y' r c' p q →
          IsConjTwist D (charQ X Y c) (charQ X' Y' c') (ζ c - ζ' c' + (q * i + p * j)) := by
  obtain ⟨u, uu, fu, hu⟩ := exists_conj_chB h h' bx.mem bx'.mem hr hr'
  let V : C(E3, UQ) := ⟨fun x => toUQ (u x) (uu.unit x), uu.cont.subtype_mk _⟩
  have pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x := fun x i => Subtype.ext (uu.per x i)
  have fV : D (fun x => (V x : ℍ[ℝ])) = 0 := hD.flat uu 2 fu
  obtain ⟨ζ, x, y, hζ, z1, z2, hx, hy, hl⟩ := exists_zeta_lift hD h hr bx dx by' dy
  obtain ⟨ζ', x', y', hζ', z1', z2', hx', hy', hl'⟩ := exists_zeta_lift hD h' hr' bx' dx' by'' dy'
  obtain ⟨mx, tx⟩ := tw_of_lifts hD h pV fV hu bx bx' hx hx'
  obtain ⟨my, ty⟩ := tw_of_lifts hD h pV fV hu by' by'' hy hy'
  refine ⟨ζ, ζ', ⟨hζ, z1, z2⟩, ⟨hζ', z1', z2'⟩, _, _, tx, ty, fun {c c' p q} hc hc' hp hp' => ?_⟩
  obtain ⟨W, hW, mW, eW⟩ := hl hc hp
  obtain ⟨W', hW', mW', eW'⟩ := hl' hc' hp'
  obtain ⟨-, tw⟩ := tw_of_lifts hD h pV fV hu hc hc' hW hW'
  rw [degree_ratio hD (isUI_chB h bx.mem) pV hu mx my mW mW', ← eW, ← eW'] at tw
  exact tw

end QOU.TripleLinking
