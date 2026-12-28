import HeckeTemperleyLieb.TLLoopWeightCoboundary
import HeckeTemperleyLieb.TLRectCategory
import MathlibExt.CentralCornerRadical
import Mathlib.Tactic.LinearCombination

/-!
# A block that is not semisimple

At `δ = 1` the algebra `End(3) ≅ TL_3(1)` over a field is one block, and it is not semisimple (`three_strands`). This is an instance
of the hypotheses of `TLLoopWeightBlocks.loop_weight_class`, if `6 ≠ 0`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLLoopWeightThreeStrands

open CategoryTheory RTL _root_.MathlibExt QOU.HeckeTemperleyLieb.TLRect QOU.HeckeTemperleyLieb.TLLoopWeightCoboundary

universe u

variable {K : Type u} [CommRing K]

/-- One coefficient of the stacking of two diagrams at `δ = 1`. -/
theorem coef_one {a b c : TLDiagram 3 3} {L : ℕ} (h : a.comp b = some (c, L)) (e : TLDiagram 3 3) :
    coef (1 : K) a b e = if c = e then 1 else 0 := by simp only [coef, h, one_pow]

theorem comp_s0 (f g : Hom (𝕜 := K) 3 3) : compLin 1 f g s0 =
    f s0 * (g s0 + g s1 + g s4) + f s2 * (g s0 + g s1) + f s4 * g s0 := by
  simp only [compLin, TLLoopWeightCoboundary.sum3, coef_one scomp00, coef_one scomp01, coef_one scomp02, coef_one scomp03,
    coef_one scomp04, coef_one scomp10, coef_one scomp11, coef_one scomp12, coef_one scomp13, coef_one scomp14, coef_one
    scomp20, coef_one scomp21, coef_one scomp22, coef_one scomp23, coef_one scomp24, coef_one scomp30, coef_one scomp31,
    coef_one scomp32, coef_one scomp33, coef_one scomp34, coef_one scomp40, coef_one scomp41, coef_one scomp42, coef_one
    scomp43, coef_one scomp44, if_true,
    if_neg sne10, if_neg sne20, if_neg sne30, if_neg sne40, mul_one, mul_zero, add_zero]
  ring

theorem comp_s1 (f g : Hom (𝕜 := K) 3 3) : compLin 1 f g s1 =
    f s1 * (g s0 + g s1 + g s4) + f s3 * (g s0 + g s1) + f s4 * g s1 := by
  simp only [compLin, TLLoopWeightCoboundary.sum3, coef_one scomp00, coef_one scomp01, coef_one scomp02, coef_one scomp03,
    coef_one scomp04, coef_one scomp10, coef_one scomp11, coef_one scomp12, coef_one scomp13, coef_one scomp14, coef_one
    scomp20, coef_one scomp21, coef_one scomp22, coef_one scomp23, coef_one scomp24, coef_one scomp30, coef_one scomp31,
    coef_one scomp32, coef_one scomp33, coef_one scomp34, coef_one scomp40, coef_one scomp41, coef_one scomp42, coef_one
    scomp43, coef_one scomp44, if_true,
    if_neg sne01, if_neg sne21, if_neg sne31, if_neg sne41, mul_one, mul_zero, add_zero, zero_add]
  ring

theorem comp_s2 (f g : Hom (𝕜 := K) 3 3) : compLin 1 f g s2 =
    f s0 * (g s2 + g s3) + f s2 * (g s2 + g s3 + g s4) + f s4 * g s2 := by
  simp only [compLin, TLLoopWeightCoboundary.sum3, coef_one scomp00, coef_one scomp01, coef_one scomp02, coef_one scomp03,
    coef_one scomp04, coef_one scomp10, coef_one scomp11, coef_one scomp12, coef_one scomp13, coef_one scomp14, coef_one
    scomp20, coef_one scomp21, coef_one scomp22, coef_one scomp23, coef_one scomp24, coef_one scomp30, coef_one scomp31,
    coef_one scomp32, coef_one scomp33, coef_one scomp34, coef_one scomp40, coef_one scomp41, coef_one scomp42, coef_one
    scomp43, coef_one scomp44, if_true,
    if_neg sne02, if_neg sne12, if_neg sne32, if_neg sne42, mul_one, mul_zero, add_zero, zero_add]
  ring

theorem comp_s3 (f g : Hom (𝕜 := K) 3 3) : compLin 1 f g s3 =
    f s1 * (g s2 + g s3) + f s3 * (g s2 + g s3 + g s4) + f s4 * g s3 := by
  simp only [compLin, TLLoopWeightCoboundary.sum3, coef_one scomp00, coef_one scomp01, coef_one scomp02, coef_one scomp03,
    coef_one scomp04, coef_one scomp10, coef_one scomp11, coef_one scomp12, coef_one scomp13, coef_one scomp14, coef_one
    scomp20, coef_one scomp21, coef_one scomp22, coef_one scomp23, coef_one scomp24, coef_one scomp30, coef_one scomp31,
    coef_one scomp32, coef_one scomp33, coef_one scomp34, coef_one scomp40, coef_one scomp41, coef_one scomp42, coef_one
    scomp43, coef_one scomp44, if_true,
    if_neg sne03, if_neg sne13, if_neg sne23, if_neg sne43, mul_one, mul_zero, add_zero, zero_add]
  ring

theorem comp_s4 (f g : Hom (𝕜 := K) 3 3) : compLin 1 f g s4 =
    f s4 * g s4 := by
  simp only [compLin, TLLoopWeightCoboundary.sum3, coef_one scomp00, coef_one scomp01, coef_one scomp02, coef_one scomp03,
    coef_one scomp04, coef_one scomp10, coef_one scomp11, coef_one scomp12, coef_one scomp13, coef_one scomp14, coef_one
    scomp20, coef_one scomp21, coef_one scomp22, coef_one scomp23, coef_one scomp24, coef_one scomp30, coef_one scomp31,
    coef_one scomp32, coef_one scomp33, coef_one scomp34, coef_one scomp40, coef_one scomp41, coef_one scomp42, coef_one
    scomp43, coef_one scomp44, if_true,
    if_neg sne04, if_neg sne14, if_neg sne24, if_neg sne34, mul_one, mul_zero, add_zero, zero_add]

/-- The product of two combinations of the five diagrams at `δ = 1`. -/
theorem comp_apply (f g : obj (1 : K) 3 ⟶ obj (1 : K) 3) :
    (f ≫ g) s0 = f s0 * (g s0 + g s1 + g s4) + f s2 * (g s0 + g s1) + f s4 * g s0 ∧
    (f ≫ g) s1 = f s1 * (g s0 + g s1 + g s4) + f s3 * (g s0 + g s1) + f s4 * g s1 ∧
    (f ≫ g) s2 = f s0 * (g s2 + g s3) + f s2 * (g s2 + g s3 + g s4) + f s4 * g s2 ∧
    (f ≫ g) s3 = f s1 * (g s2 + g s3) + f s3 * (g s2 + g s3 + g s4) + f s4 * g s3 ∧
    (f ≫ g) s4 = f s4 * g s4 :=
  ⟨comp_s0 f g, comp_s1 f g, comp_s2 f g, comp_s3 f g, comp_s4 f g⟩

theorem hom_ext {f g : obj (1 : K) 3 ⟶ obj (1 : K) 3} (h0 : f s0 = g s0) (h1 : f s1 = g s1) (h2 : f s2 = g s2)
    (h3 : f s3 = g s3) (h4 : f s4 = g s4) : f = g := by
  funext e
  rcases all3 e with rfl | rfl | rfl | rfl | rfl <;> assumption

/-- The combination of the five diagrams with given coefficients. -/
def cf (a b c d x : K) : obj (1 : K) 3 ⟶ obj (1 : K) 3 := fun e =>
  if e = s0 then a else if e = s1 then b else if e = s2 then c else if e = s3 then d else x

theorem cf_apply (a b c d x : K) : cf a b c d x s0 = a ∧ cf a b c d x s1 = b ∧ cf a b c d x s2 = c ∧ cf a b c d x s3 = d ∧
    cf a b c d x s4 = x := by
  simp [cf, sne10, sne20, sne21, sne30, sne31, sne32, sne40, sne41, sne42, sne43]

theorem one_eq : (𝟙 (obj (1 : K) 3)) = cf 0 0 0 0 1 := by
  have h : ∀ e, (𝟙 (obj (1 : K) 3) : obj (1 : K) 3 ⟶ obj (1 : K) 3) e = if e = s4 then 1 else 0 := fun _ => rfl
  obtain ⟨h0, h1, h2, h3, h4⟩ := cf_apply (0 : K) 0 0 0 1
  exact hom_ext (by rw [h, h0, if_neg sne04]) (by rw [h, h1, if_neg sne14]) (by rw [h, h2, if_neg sne24])
    (by rw [h, h3, if_neg sne34]) (by rw [h, h4, if_pos rfl])

/-- **`TL_3(1)` is one block and not semisimple**, over every field. -/
theorem three_strands (hK : IsField K) :
    (∀ g : End (obj (1 : K) 3), (∀ x, g * x = x * g) → g * g = g → 1 * g = g → g = 0 ∨ g = 1) ∧
      ¬ IsSemisimpleRing (IsIdempotentElem.one (M := End (obj (1 : K) 3))).Corner := by
  letI := hK.toField
  constructor
  · intro g hg hgg _
    -- the coefficients of a central element
    have c0 := hg (cf 1 0 0 0 0)
    have c3 := hg (cf 0 0 0 1 0)
    obtain ⟨a0, a1, a2, a3, a4⟩ := cf_apply (1 : K) 0 0 0 0
    obtain ⟨b0, b1, b2, b3, b4⟩ := cf_apply (0 : K) 0 0 1 0
    change cf 1 0 0 0 0 ≫ (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) = g ≫ cf 1 0 0 0 0 at c0
    change cf 0 0 0 1 0 ≫ (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) = g ≫ cf 0 0 0 1 0 at c3
    change (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) ≫ g = g at hgg
    have e0 := comp_apply (cf 1 0 0 0 0) (g : obj (1 : K) 3 ⟶ obj (1 : K) 3)
    have e0' := comp_apply (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) (cf 1 0 0 0 0)
    have e3 := comp_apply (cf 0 0 0 1 0) (g : obj (1 : K) 3 ⟶ obj (1 : K) 3)
    have e3' := comp_apply (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) (cf 0 0 0 1 0)
    have eg := comp_apply (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) g
    rw [c0] at e0
    rw [c3] at e3
    rw [hgg] at eg
    simp only [a0, a1, a2, a3, a4, b0, b1, b2, b3, b4] at e0 e0' e3 e3'
    have h1 : (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) s1 = -g s3 := by linear_combination e0.2.1.symm.trans e0'.2.1 |>.symm
    have h2 : (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) s2 = -g s3 := by linear_combination e0.2.2.1.symm.trans e0'.2.2.1
    have h0 : (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) s0 = g s3 := by
      linear_combination (e3.2.2.1.symm.trans e3'.2.2.1).symm - h2
    obtain ⟨g0, -, -, -, g4⟩ := eg
    rw [h0, h1, h2] at g0
    have hc : (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) s4 * (g s4 - 1) = 0 := by linear_combination -g4
    obtain ⟨z0, z1, z2, z3, z4⟩ := cf_apply (0 : K) 0 0 0 1
    rcases mul_eq_zero.1 hc with hc | hc
    · left
      have h3 : (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) s3 = 0 := by rw [hc] at g0; linear_combination g0
      exact hom_ext (h0.trans h3) (by rw [h1, h3, neg_zero]; rfl) (by rw [h2, h3, neg_zero]; rfl) h3 hc
    · right
      have hc' := sub_eq_zero.1 hc
      have h3 : (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) s3 = 0 := by rw [hc'] at g0; linear_combination -g0
      refine (?_ : (g : obj (1 : K) 3 ⟶ obj (1 : K) 3) = _).trans one_eq.symm
      exact hom_ext (by rw [h0, h3, z0]) (by rw [h1, h3, neg_zero, z1]) (by rw [h2, h3, neg_zero, z2]) (by rw [h3, z3])
        (by rw [hc', z4])
  · -- the central element `r = s0 - s1 - s2 + s3` has square zero
    let r : End (obj (1 : K) 3) := cf 1 (-1) (-1) 1 0
    obtain ⟨r0, r1, r2, r3, r4⟩ := cf_apply (1 : K) (-1) (-1) 1 0
    have hr : ∀ x : End (obj (1 : K) 3), x * r = r * x := fun x => by
      change cf 1 (-1) (-1) 1 0 ≫ (x : obj (1 : K) 3 ⟶ obj (1 : K) 3) = x ≫ cf 1 (-1) (-1) 1 0
      have e := comp_apply (cf 1 (-1) (-1) 1 0) (x : obj (1 : K) 3 ⟶ obj (1 : K) 3)
      have e' := comp_apply (x : obj (1 : K) 3 ⟶ obj (1 : K) 3) (cf 1 (-1) (-1) 1 0)
      simp only [r0, r1, r2, r3, r4] at e e'
      exact hom_ext (by rw [e.1, e'.1]; ring) (by rw [e.2.1, e'.2.1]; ring) (by rw [e.2.2.1, e'.2.2.1]; ring)
        (by rw [e.2.2.2.1, e'.2.2.2.1]; ring) (by rw [e.2.2.2.2, e'.2.2.2.2]; ring)
    have hrr : r * r = 0 := by
      change (cf 1 (-1) (-1) 1 0 : obj (1 : K) 3 ⟶ obj (1 : K) 3) ≫ cf 1 (-1) (-1) 1 0 = 0
      have e := comp_apply (cf (1 : K) (-1) (-1) 1 0) (cf 1 (-1) (-1) 1 0)
      simp only [r0, r1, r2, r3, r4] at e
      have z : ∀ {x : K} {d : TLDiagram 3 3}, x = 0 → x = (0 : obj (1 : K) 3 ⟶ obj (1 : K) 3) d := fun h => h
      exact hom_ext (e.1.trans (z (by ring))) (e.2.1.trans (z (by ring))) (e.2.2.1.trans (z (by ring)))
        (e.2.2.2.1.trans (z (by ring))) (e.2.2.2.2.trans (z (by ring)))
    exact not_isSemisimpleRing_corner_one hr hrr fun h0 => one_ne_zero (r0.symm.trans (congrFun h0 s0))

end QOU.HeckeTemperleyLieb.TLLoopWeightThreeStrands
