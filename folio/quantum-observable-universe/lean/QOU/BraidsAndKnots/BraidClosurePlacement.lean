import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Where a closed braid may sit: the value of the circle it follows

Close a two-strand braid along a circle whose own class has value `z` in a commutative ring `S`.
Scalars come from a commutative ring `R` by ring maps `f : R →+* A` (central, into the ring `A` of
braid diagrams) and `g : R →+* S`. Let `σ = q − e` and `σ' = q' − e` with `q q' = 1` and `δ = q + q'`.
The closure is an additive map `cl` that respects scalars, with `cl 1 = z²` (two parallel circles) and
`cl e = δ` (one small circle). A circle that bounds a disc has `z = δ`.

* `crossing_inverse`: `σ σ' = 1`, from `e² = δ e`.
* `cl_crossing`: the crossing `q − e` closes to `q z² − δ`; at `q'` this is the other curl.
* `removable_curls_iff_disc`: if the curls equal `q² z` and `q'² z`, then `(q − q')(z − δ) = 0`;
  conversely `z = δ` gives both.
* `independent_loop_excluded`: if a relation `a + b z = 0` with `a, b ∈ R` forces `b = 0`, and
  `q ≠ q'`, the two curls are not both removable. For a loop round a hole of a surface that condition
  is Theorem 3.1 of Przytycki, *Fundamentals of Kauffman bracket skein modules*, Kobe J. Math. 16
  (1999). It is a hypothesis here. For a
  nonseparating loop `QOU.CurlOnOddLoop.curl_not_removable` excludes the curls without it.
-/

set_option autoImplicit false

namespace QOU.BraidClosurePlacement

section Crossing

variable {R A : Type*} [CommRing R] [Ring A]

/-- The crossing `q − e`; the inverse crossing is the same expression at `q'`. -/
def crossing (f : R →+* A) (q : R) (e : A) : A := f q - e

theorem crossing_inverse (f : R →+* A) (q q' : R) (e : A) (h : q * q' = 1)
    (hc : e * f q' = f q' * e) (he : e * e = f (q + q') * e) :
    crossing f q e * crossing f q' e = 1 := by
  have h' : f q * f q' = 1 := by rw [← map_mul, h, map_one]
  unfold crossing
  rw [sub_mul, mul_sub, mul_sub, h', he, hc, map_add, add_mul]
  abel

end Crossing

section Closure

variable {R A S : Type*} [CommRing R] [Ring A] [CommRing S]

theorem cl_crossing (f : R →+* A) (g : R →+* S) (q d : R) (e : A) (z : S) (cl : A →+ S)
    (hs : ∀ r a, cl (f r * a) = g r * cl a) (h1 : cl 1 = z ^ 2) (h2 : cl e = g d) :
    cl (crossing f q e) = g q * z ^ 2 - g d := by
  have h := hs q 1
  rw [mul_one, h1] at h
  rw [crossing, map_sub, h2, h]

/-- Both curls removable forces `(q − q')(z − δ) = 0`, and `z = δ` makes both removable. -/
theorem removable_curls_iff_disc (f : R →+* A) (g : R →+* S) (q q' : R) (e : A) (z : S)
    (cl : A →+ S) (hs : ∀ r a, cl (f r * a) = g r * cl a) (h : q * q' = 1)
    (h1 : cl 1 = z ^ 2) (h2 : cl e = g (q + q')) :
    (cl (crossing f q e) = g (q ^ 2) * z → cl (crossing f q' e) = g (q' ^ 2) * z →
        g (q - q') * (z - g (q + q')) = 0) ∧
    (z = g (q + q') →
      cl (crossing f q e) = g (q ^ 2) * z ∧ cl (crossing f q' e) = g (q' ^ 2) * z) := by
  have h' : g q * g q' = 1 := by rw [← map_mul, h, map_one]
  rw [cl_crossing f g q _ e z cl hs h1 h2, cl_crossing f g q' _ e z cl hs h1 h2]
  simp only [map_add, map_sub, map_pow]
  refine ⟨fun hp hn => ?_, fun hz => ⟨?_, ?_⟩⟩
  · linear_combination g q * hn - g q' * hp - (g q - g q') * z * h'
  · subst hz; linear_combination (g q + g q') * h'
  · subst hz; linear_combination (g q + g q') * h'

/-- A circle whose class is independent of the scalars cannot have both curls removable. -/
theorem independent_loop_excluded (f : R →+* A) (g : R →+* S) (q q' : R) (e : A) (z : S)
    (cl : A →+ S) (hs : ∀ r a, cl (f r * a) = g r * cl a) (h : q * q' = 1)
    (h1 : cl 1 = z ^ 2) (h2 : cl e = g (q + q')) (hq : q ≠ q')
    (hz : ∀ a b : R, g a + g b * z = 0 → b = 0) :
    ¬ (cl (crossing f q e) = g (q ^ 2) * z ∧ cl (crossing f q' e) = g (q' ^ 2) * z) := by
  rintro ⟨hp, hn⟩
  have h0 := (removable_curls_iff_disc f g q q' e z cl hs h h1 h2).1 hp hn
  refine hq (sub_eq_zero.1 (hz (-((q - q') * (q + q'))) (q - q') ?_))
  rw [map_neg, map_mul]
  linear_combination h0

end Closure

end QOU.BraidClosurePlacement
