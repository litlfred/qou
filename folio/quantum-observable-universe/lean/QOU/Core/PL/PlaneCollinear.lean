import Mathlib.Analysis.Convex.Segment
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Collinearity in the plane over an ordered ring

For points of `𝕜 × 𝕜`, `𝕜` an ordered commutative ring: the determinant `det2`, collinearity
`Coll p q r` (`det2 (q − p) (r − p) = 0`) and its symmetries, and the incidence facts used to put
a polygonal link in general position:

* `coll_of_mem_segment`: a point of a segment is collinear with its endpoints;
* `coll_of_two_mem`: two segments meeting in two points lie on one line;
* `eq_of_mem_segment_of_not_coll`: two segments from a common endpoint in non-collinear
  directions meet only there.

Ring arithmetic and the order only (`linarith`, no zero divisors); no division, norm or measure.
Extracted from `QOU.Transcendental.BraidKnotOctonion.PLRegularProjection` and generalised from
`ℝ` by the per-theorem transcendental strangler (bean `qou-tnz4`). Names and namespace are
unchanged.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The determinant of two vectors of the plane. -/
def det2 (u v : 𝕜 × 𝕜) : 𝕜 := u.1 * v.2 - u.2 * v.1

/-- **Three points of the plane are collinear.** -/
def Coll (p q r : 𝕜 × 𝕜) : Prop := det2 (q - p) (r - p) = 0

lemma Coll.swap₁₂ {p q r : 𝕜 × 𝕜} (h : Coll p q r) : Coll q p r := by
  unfold Coll det2 at *
  simp only [Prod.fst_sub, Prod.snd_sub] at *
  linear_combination -h

lemma Coll.swap₂₃ {p q r : 𝕜 × 𝕜} (h : Coll p q r) : Coll p r q := by
  unfold Coll det2 at *
  linear_combination -h

lemma Coll.rot {p q r : 𝕜 × 𝕜} (h : Coll p q r) : Coll q r p := h.swap₁₂.swap₂₃

lemma Coll.rot' {p q r : 𝕜 × 𝕜} (h : Coll p q r) : Coll r p q := h.rot.rot

/-- A point of a segment is collinear with its endpoints. -/
lemma coll_of_mem_segment {p q y : 𝕜 × 𝕜} (hy : y ∈ segment 𝕜 p q) : Coll p q y := by
  obtain ⟨a, b, -, -, hab, rfl⟩ := hy
  obtain rfl : a = 1 - b := by linarith
  unfold Coll det2
  simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
    Prod.smul_snd, smul_eq_mul]
  ring

/-- **Two segments meet in at most one point**, unless the first one's line contains both
endpoints of the second. -/
lemma coll_of_two_mem {p₁ p₂ p₃ p₄ y y' : 𝕜 × 𝕜} (hne : y ≠ y')
    (hy₁ : y ∈ segment 𝕜 p₁ p₂) (hy₂ : y ∈ segment 𝕜 p₃ p₄)
    (hy₁' : y' ∈ segment 𝕜 p₁ p₂) (hy₂' : y' ∈ segment 𝕜 p₃ p₄) :
    Coll p₁ p₂ p₃ ∧ Coll p₁ p₂ p₄ := by
  have h1 := coll_of_mem_segment hy₁
  have h2 := coll_of_mem_segment hy₁'
  obtain ⟨a, b, -, -, hab, rfl⟩ := hy₂
  obtain ⟨a', b', -, -, hab', rfl⟩ := hy₂'
  obtain rfl : a = 1 - b := by linarith
  obtain rfl : a' = 1 - b' := by linarith
  have hb : b' - b ≠ 0 := by
    intro h
    obtain rfl : b' = b := by linarith
    exact hne rfl
  unfold Coll det2 at *
  simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
    Prod.smul_snd, smul_eq_mul] at *
  constructor
  · apply (mul_eq_zero.mp _).resolve_right hb
    linear_combination b' * h1 - b * h2
  · apply (mul_eq_zero.mp _).resolve_right hb
    linear_combination -(1 - b') * h1 + (1 - b) * h2

/-- Two segments from a common endpoint `p` in non-collinear directions meet only in `p`. -/
lemma eq_of_mem_segment_of_not_coll {p q r y : 𝕜 × 𝕜} (h : ¬ Coll p q r)
    (hy : y ∈ segment 𝕜 p q) (hy' : y ∈ segment 𝕜 p r) : y = p := by
  obtain ⟨a, b, -, -, hab, rfl⟩ := hy
  obtain ⟨a', b', -, -, hab', he⟩ := hy'
  obtain rfl : a = 1 - b := by linarith
  obtain rfl : a' = 1 - b' := by linarith
  have hb : b = 0 := by
    by_contra hb
    apply h
    unfold Coll det2
    have e1 := congrArg Prod.fst he
    have e2 := congrArg Prod.snd he
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at e1 e2
    simp only [Prod.fst_sub, Prod.snd_sub]
    apply (mul_eq_zero.mp _).resolve_left hb
    linear_combination -(r.2 - p.2) * e1 + (r.1 - p.1) * e2
  subst hb
  simp

end QOU.MathlibExt.PL
