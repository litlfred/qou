import QOU.Transcendental.SimplexGluing.PillowCell
import QOU.Transcendental.SimplexGluing.DrawnTriangle
import QOU.Transcendental.SimplexGluing.TrapezoidFlip

/-!
# SimplexGluing: the flip in the trapezoid moves the pillowcase by an isotopy

* `exists_pillow_flip`: the homeomorphism of `exists_trapezoid_homeo` acts on the pillowcase without its corners. It
  is isotopic to the identity, and it does not move the points over the part `x ≥ 1` of the triangle `x, y ≥ 0`,
  `x + y ≤ 2`.

Archimedean step: T3 `exists_pillow_flip`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The flip in the trapezoid, on the pillowcase.** -/
theorem exists_pillow_flip : ∃ W : OpenPillow ≃ OpenPillow, Continuous W ∧ Continuous W.symm ∧
    IsotopicMaps (id : OpenPillow → OpenPillow) W ∧
    (∀ (x : ℝ × ℝ) (z : OpenPillow), x.1 ≤ 1 → -x.1 ≤ x.2 → x.2 ≤ 2 - x.1 → x.2 ≤ 2 + x.1 →
      z.1 = Pillowcase.mk (trapMap x) →
        (W z).1 = Pillowcase.mk ((trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).1,
          2 - (trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).1 - (trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).2)) ∧
    ∀ (x : ℝ × ℝ) (z : OpenPillow), 1 ≤ x.1 → 0 ≤ x.2 → x.1 + x.2 ≤ 2 → z.1 = Pillowcase.mk x → W z = z := by
  obtain ⟨h, ch, ch', hid, hh⟩ := exists_trapezoid_homeo
  have oT : IsOpen trapInt := ((isOpen_lt continuous_const continuous_fst).inter
    (isOpen_lt continuous_fst continuous_const)).inter ((isOpen_lt continuous_const continuous_snd).inter
      (isOpen_lt (continuous_fst.add continuous_snd) continuous_const))
  have vT : Convex ℝ trapInt := by
    rintro ⟨x, y⟩ ⟨⟨a, b⟩, d, e⟩ ⟨x', y'⟩ ⟨⟨a', b'⟩, d', e'⟩ s t s0 t0 hs
    dsimp only at a b d e a' b' d' e'
    change (0 < s * x + t * x' ∧ s * x + t * x' < 1) ∧ 0 < s * y + t * y' ∧
      s * x + t * x' + (s * y + t * y') < 2
    obtain rfl : t = 1 - s := by linarith
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> rcases s0.eq_or_lt with rfl | s1 <;> nlinarith
  obtain ⟨W, cW, cW', iW, hW⟩ := exists_pillow_cell (c := (1 / 2, 1 / 2))
    (show ((1 / 2 : ℝ), (1 / 2 : ℝ)) ∈ trapInt from ⟨by norm_num, by norm_num⟩) oT vT
    (fun x hx => ⟨hx.1.1, hx.2⟩) h ch ch' hid
  refine ⟨W, cW, cW', iW, fun x z x1 x2 x3 x4 e => ?_, fun x z x1 x2 x3 e => Subtype.ext ?_⟩
  · obtain ⟨⟨⟨a, b⟩, d, f⟩, hx⟩ := hh x x1 x2 x3 x4
    rw [hW _ z a d f e, hx]
  · rw [hW x z (by linarith) x2 x3 e, hid x fun hx => absurd hx.1.2 (not_lt.2 x1), e]

end QOU.Core.SimplexGluing
