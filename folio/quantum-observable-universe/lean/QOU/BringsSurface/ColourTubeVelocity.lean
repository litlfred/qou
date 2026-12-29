import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The velocities of the three colour sheets

The colour tube cubic is `c³ + (4z+1) c² + (6z²+3z+1) c + (4z³+3z²+2z+1)`. In the coordinate
`x = c + z` it is `x³ + (z+1) x² + (z²+z+1) x + (z³+z²+z+1)`, symmetric in `x` and `z`.

Let `a, b, c` be its three roots in a commutative ring `S` and `δ` a derivation of `S` with
`δ z = 1`, so that `δ a, δ b, δ c` are the velocities of the sheets. Write
`E = 16z⁶+24z⁵+35z⁴+50z³+35z²+24z+16`, so the discriminant is `-E`.

* `vandermonde_sq`: the square of `(b-a)(c-a)(c-b)` is `-E`.
* `velocity_vandermonde`: `E² · (δb-δa)(δc-δa)(δc-δb) = s(z) · (b-a)(c-a)(c-b)`, with the explicit
  polynomial `s(z) = (4z³+3z²+2z+1)(64z⁶+96z⁵+120z⁴+120z³+75z²+21z+4)`.

No division is used, and `S` is any commutative ring.
-/

namespace QOU.BringsSurface.ColourTubeVelocity

variable {S : Type*} [CommRing S]

/-- The elementary symmetric functions of the three roots of the colour tube cubic at `z`. -/
structure IsRoots (z a b c : S) : Prop where
  sum : a + b + c = -(4 * z + 1)
  pairs : a * b + a * c + b * c = 6 * z ^ 2 + 3 * z + 1
  prod : a * b * c = -(4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1)

/-- Minus the discriminant of the colour tube cubic. -/
def E (z : S) : S :=
  16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16

/-- The numerator of the velocity Vandermonde. -/
def s (z : S) : S :=
  (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1) *
    (64 * z ^ 6 + 96 * z ^ 5 + 120 * z ^ 4 + 120 * z ^ 3 + 75 * z ^ 2 + 21 * z + 4)

/-- The difference product of three elements. -/
def V (a b c : S) : S := (b - a) * (c - a) * (c - b)

/-- The cubic in the symmetric coordinate `x = c + z`. -/
private def F (z x : S) : S :=
  x ^ 3 + (z + 1) * x ^ 2 + (z ^ 2 + z + 1) * x + (z ^ 3 + z ^ 2 + z + 1)

/-- Its derivative in `x`. -/
private def Fx (z x : S) : S := 3 * x ^ 2 + 2 * (z + 1) * x + (z ^ 2 + z + 1)

/-- Its derivative in `z`. -/
private def Fz (z x : S) : S := x ^ 2 + (2 * z + 1) * x + (3 * z ^ 2 + 2 * z + 1)

/-- The quotient `(Fz(a) Fx(b) - Fz(b) Fx(a)) / (b - a)`. -/
private def Q (z a b : S) : S :=
  4 * a * b * z + a * b + 8 * a * z ^ 2 + 5 * a * z + 2 * a + 8 * b * z ^ 2 + 5 * b * z + 2 * b +
    4 * z ^ 3 + 7 * z ^ 2 + 3 * z + 1

section Reduced

variable {z a b c : S} (h1 : a + b + c + z + 1 = 0)
  (h2 : a ^ 2 + a * b + a * z + a + b ^ 2 + b * z + b + z ^ 2 + z + 1 = 0)
  (h3 : a ^ 3 + a ^ 2 * z + a ^ 2 + a * z ^ 2 + a * z + a + z ^ 3 + z ^ 2 + z + 1 = 0)

include h1 h2 h3

private theorem prod_Q : Q z a b * Q z a c * Q z b c = s z := by
  unfold Q s
  linear_combination (-64*a^3*b^2*z^3 - 48*a^3*b^2*z^2 - 12*a^3*b^2*z - a^3*b^2 - 256*a^3*b*z^4 - 288*a^3*b*z^3 -
      160*a^3*b*z^2 - 42*a^3*b*z - 4*a^3*b - 256*a^3*z^5 - 384*a^3*z^4 - 308*a^3*z^3 - 137*a^3*z^2
      - 36*a^3*z - 4*a^3 - 64*a^2*b^3*z^3 - 48*a^2*b^3*z^2 - 12*a^2*b^3*z - a^2*b^3 +
      64*a^2*b^2*c*z^3 + 48*a^2*b^2*c*z^2 + 12*a^2*b^2*c*z + a^2*b^2*c - 320*a^2*b^2*z^4 -
      400*a^2*b^2*z^3 - 220*a^2*b^2*z^2 - 55*a^2*b^2*z - 5*a^2*b^2 + 256*a^2*b*c*z^4 +
      288*a^2*b*c*z^3 + 160*a^2*b*c*z^2 + 42*a^2*b*c*z + 4*a^2*b*c - 512*a^2*b*z^5 - 928*a^2*b*z^4
      - 756*a^2*b*z^3 - 339*a^2*b*z^2 - 82*a^2*b*z - 8*a^2*b + 256*a^2*c*z^5 + 384*a^2*c*z^4 +
      308*a^2*c*z^3 + 137*a^2*c*z^2 + 36*a^2*c*z + 4*a^2*c - 256*a^2*z^6 - 640*a^2*z^5 -
      692*a^2*z^4 - 445*a^2*z^3 - 173*a^2*z^2 - 40*a^2*z - 4*a^2 - 256*a*b^3*z^4 - 288*a*b^3*z^3 -
      160*a*b^3*z^2 - 42*a*b^3*z - 4*a*b^3 + 256*a*b^2*c*z^4 + 288*a*b^2*c*z^3 + 160*a*b^2*c*z^2 +
      42*a*b^2*c*z + 4*a*b^2*c - 512*a*b^2*z^5 - 928*a*b^2*z^4 - 756*a*b^2*z^3 - 339*a*b^2*z^2 -
      82*a*b^2*z - 8*a*b^2 + 832*a*b*c*z^5 + 1296*a*b*c*z^4 + 1032*a*b*c*z^3 + 458*a*b*c*z^2 +
      119*a*b*c*z + 13*a*b*c - 320*a*b*z^6 - 784*a*b*z^5 - 952*a*b*z^4 - 630*a*b*z^3 - 253*a*b*z^2
      - 56*a*b*z - 5*a*b + 640*a*c*z^6 + 1296*a*c*z^5 + 1328*a*c*z^4 + 820*a*c*z^3 + 327*a*c*z^2 +
      79*a*c*z + 10*a*c - 64*a*z^7 - 160*a*z^6 - 316*a*z^5 - 309*a*z^4 - 191*a*z^3 - 69*a*z^2 -
      15*a*z - a - 256*b^3*z^5 - 384*b^3*z^4 - 308*b^3*z^3 - 137*b^3*z^2 - 36*b^3*z - 4*b^3 +
      256*b^2*c*z^5 + 384*b^2*c*z^4 + 308*b^2*c*z^3 + 137*b^2*c*z^2 + 36*b^2*c*z + 4*b^2*c -
      256*b^2*z^6 - 640*b^2*z^5 - 692*b^2*z^4 - 445*b^2*z^3 - 173*b^2*z^2 - 40*b^2*z - 4*b^2 +
      640*b*c*z^6 + 1296*b*c*z^5 + 1328*b*c*z^4 + 820*b*c*z^3 + 327*b*c*z^2 + 79*b*c*z + 10*b*c -
      64*b*z^7 - 160*b*z^6 - 316*b*z^5 - 309*b*z^4 - 191*b*z^3 - 69*b*z^2 - 15*b*z - b + 256*c*z^7
      + 768*c*z^6 + 980*c*z^5 + 783*c*z^4 + 407*c*z^3 + 145*c*z^2 + 32*c*z + 4*c + 32*z^7 + 44*z^6
      - 9*z^5 - 30*z^4 - 26*z^3 - 9*z^2 - 2*z) * h1 +
      (-64*a^4*z^3 - 48*a^4*z^2 - 12*a^4*z - a^4 + 64*a^3*b*z^3 + 48*a^3*b*z^2 + 12*a^3*b*z + a^3*b
      - 64*a^3*z^4 - 112*a^3*z^3 - 60*a^3*z^2 - 13*a^3*z - a^3 + 64*a^2*b^2*z^3 + 48*a^2*b^2*z^2 +
      12*a^2*b^2*z + a^2*b^2 + 320*a^2*b*z^4 + 400*a^2*b*z^3 + 220*a^2*b*z^2 + 55*a^2*b*z +
      5*a^2*b + 192*a^2*z^5 + 272*a^2*z^4 + 184*a^2*z^3 + 76*a^2*z^2 + 23*a^2*z + 3*a^2 +
      256*a*b^2*z^4 + 288*a*b^2*z^3 + 160*a*b^2*z^2 + 42*a*b^2*z + 4*a*b^2 + 512*a*b*z^5 +
      928*a*b*z^4 + 756*a*b*z^3 + 339*a*b*z^2 + 82*a*b*z + 8*a*b + 448*a*z^6 + 896*a*z^5 +
      884*a*z^4 + 515*a*z^3 + 201*a*z^2 + 49*a*z + 7*a + 256*b^2*z^5 + 384*b^2*z^4 + 308*b^2*z^3 +
      137*b^2*z^2 + 36*b^2*z + 4*b^2 + 256*b*z^6 + 640*b*z^5 + 692*b*z^4 + 445*b*z^3 + 173*b*z^2 +
      40*b*z + 4*b + 64*z^7 + 288*z^6 + 348*z^5 + 263*z^4 + 117*z^3 + 37*z^2 + 7*z + 1) * h2 +
      (64*a^3*z^3 + 48*a^3*z^2 + 12*a^3*z + a^3 + 64*a^2*z^4 + 112*a^2*z^3 + 60*a^2*z^2 + 13*a^2*z
      + a^2 + 64*a*z^5 + 112*a*z^4 + 124*a*z^3 + 61*a*z^2 + 13*a*z + a - 256*z^6 - 368*z^5 -
      316*z^4 - 195*z^3 - 89*z^2 - 22*z - 4) * h3

private theorem prod_Fx : Fx z a * Fx z b * Fx z c = E z := by
  unfold Fx E
  linear_combination (-27*a^3*b^2 - 18*a^3*b*z - 18*a^3*b - 9*a^3*z^2 - 9*a^3*z - 9*a^3 - 27*a^2*b^3 +
      27*a^2*b^2*c - 45*a^2*b^2*z - 45*a^2*b^2 + 18*a^2*b*c*z + 18*a^2*b*c - 27*a^2*b*z^2 -
      45*a^2*b*z - 27*a^2*b + 9*a^2*c*z^2 + 9*a^2*c*z + 9*a^2*c - 9*a^2*z^3 - 18*a^2*z^2 -
      18*a^2*z - 9*a^2 - 18*a*b^3*z - 18*a*b^3 + 18*a*b^2*c*z + 18*a*b^2*c - 27*a*b^2*z^2 -
      45*a*b^2*z - 27*a*b^2 + 12*a*b*c*z^2 + 24*a*b*c*z + 12*a*b*c - 16*a*b*z^3 - 36*a*b*z^2 -
      36*a*b*z - 16*a*b + 6*a*c*z^3 + 12*a*c*z^2 + 12*a*c*z + 6*a*c - 5*a*z^4 - 12*a*z^3 -
      17*a*z^2 - 12*a*z - 5*a - 9*b^3*z^2 - 9*b^3*z - 9*b^3 + 9*b^2*c*z^2 + 9*b^2*c*z + 9*b^2*c -
      9*b^2*z^3 - 18*b^2*z^2 - 18*b^2*z - 9*b^2 + 6*b*c*z^3 + 12*b*c*z^2 + 12*b*c*z + 6*b*c -
      5*b*z^4 - 12*b*z^3 - 17*b*z^2 - 12*b*z - 5*b + 3*c*z^4 + 6*c*z^3 + 9*c*z^2 + 6*c*z + 3*c -
      z^5 - 3*z^4 - 5*z^3 - 5*z^2 - 3*z - 1) * h1 +
      (-27*a^4 + 27*a^3*b - 27*a^3*z - 27*a^3 + 27*a^2*b^2 + 45*a^2*b*z + 45*a^2*b - 18*a^2*z^2 -
      18*a^2*z - 18*a^2 + 18*a*b^2*z + 18*a*b^2 + 27*a*b*z^2 + 45*a*b*z + 27*a*b - 5*a*z^3 -
      6*a*z^2 - 6*a*z - 5*a + 9*b^2*z^2 + 9*b^2*z + 9*b^2 + 9*b*z^3 + 18*b*z^2 + 18*b*z + 9*b -
      z^4 - z^2 - 1) * h2 +
      (27*a^3 + 27*a^2*z + 27*a^2 + 27*a*z^2 + 27*a*z + 27*a - 13*z^3 - 3*z^2 - 3*z - 13) * h3

private theorem V_sq : V a b c ^ 2 = -E z := by
  unfold V E
  linear_combination (-4*a^5 - 8*a^4*b + 4*a^4*c - 8*a^4*z - 8*a^4 + 12*a^3*b^2 + 2*a^3*b*c - 2*a^3*b*z - 2*a^3*b
      - 3*a^3*c^2 + 4*a^3*c*z + 4*a^3*c - 5*a^3*z^2 - 10*a^3*z - 5*a^3 + 12*a^2*b^3 - 12*a^2*b^2*c
      + 20*a^2*b^2*z + 20*a^2*b^2 + 3*a^2*b*c^2 - 4*a^2*b*c*z - 4*a^2*b*c + 5*a^2*b*z^2 +
      10*a^2*b*z + 5*a^2*b + a^2*c^3 - a^2*c^2*z - a^2*c^2 + a^2*c*z^2 + 2*a^2*c*z + a^2*c -
      a^2*z^3 - 3*a^2*z^2 - 3*a^2*z - a^2 - 8*a*b^4 + 2*a*b^3*c - 2*a*b^3*z - 2*a*b^3 +
      3*a*b^2*c^2 - 4*a*b^2*c*z - 4*a*b^2*c + 5*a*b^2*z^2 + 10*a*b^2*z + 5*a*b^2 - 2*a*b*c^3 +
      2*a*b*c^2*z + 2*a*b*c^2 - 2*a*b*c*z^2 - 4*a*b*c*z - 2*a*b*c + 2*a*b*z^3 + 6*a*b*z^2 +
      6*a*b*z + 2*a*b - 4*b^5 + 4*b^4*c - 8*b^4*z - 8*b^4 - 3*b^3*c^2 + 4*b^3*c*z + 4*b^3*c -
      5*b^3*z^2 - 10*b^3*z - 5*b^3 + b^2*c^3 - b^2*c^2*z - b^2*c^2 + b^2*c*z^2 + 2*b^2*c*z + b^2*c
      - b^2*z^3 - 3*b^2*z^2 - 3*b^2*z - b^2) * h1 +
      (31*a^4 - 19*a^3*b + 35*a^3*z + 35*a^3 - 15*a^2*b^2 - 29*a^2*b*z - 29*a^2*b + 28*a^2*z^2 +
      33*a^2*z + 28*a^2 + 8*a*b^3 - 2*a*b^2*z - 2*a*b^2 - 13*a*b*z^2 - 22*a*b*z - 13*a*b +
      11*a*z^3 + 19*a*z^2 + 19*a*z + 11*a + 4*b^4 + 8*b^3*z + 8*b^3 + b^2*z^2 + 6*b^2*z + b^2 -
      3*b*z^3 - 5*b*z^2 - 5*b*z - 3*b + 3*z^4 + 5*z^3 + 8*z^2 + 5*z + 3) * h2 +
      (-27*a^3 - 27*a^2*z - 27*a^2 - 27*a*z^2 - 27*a*z - 27*a + 13*z^3 + 3*z^2 + 3*z + 13) * h3

end Reduced

namespace IsRoots

variable {z a b c : S} (h : IsRoots z a b c)

include h

private theorem red1 : (a + z) + (b + z) + (c + z) + z + 1 = 0 := by
  linear_combination h.sum

private theorem red2 : (a + z) ^ 2 + (a + z) * (b + z) + (a + z) * z + (a + z) + (b + z) ^ 2 +
    (b + z) * z + (b + z) + z ^ 2 + z + 1 = 0 := by
  linear_combination (a + b) * h.sum - h.pairs

/-- Each of the three elements is a root of the colour tube cubic. -/
theorem root : a ^ 3 + (4 * z + 1) * a ^ 2 + (6 * z ^ 2 + 3 * z + 1) * a +
    (4 * z ^ 3 + 3 * z ^ 2 + 2 * z + 1) = 0 := by
  linear_combination h.prod - a * h.pairs + a ^ 2 * h.sum

theorem swap12 : IsRoots z b a c :=
  ⟨by linear_combination h.sum, by linear_combination h.pairs, by linear_combination h.prod⟩

theorem swap13 : IsRoots z c b a :=
  ⟨by linear_combination h.sum, by linear_combination h.pairs, by linear_combination h.prod⟩

private theorem red3 : (a + z) ^ 3 + (a + z) ^ 2 * z + (a + z) ^ 2 + (a + z) * z ^ 2 +
    (a + z) * z + (a + z) + z ^ 3 + z ^ 2 + z + 1 = 0 := by
  linear_combination h.root

/-- **The difference product of the roots squares to the discriminant** `-E(z)`. -/
theorem vandermonde_sq : V a b c ^ 2 = -E z := by
  have := V_sq h.red1 h.red2 h.red3
  rw [← this]; unfold V; ring

/-- Differentiating the cubic along a derivation with `δ z = 1`. -/
private theorem deriv_root (δ : Derivation ℤ S S) (hz : δ z = 1) :
    Fx z (a + z) * δ (a + z) = -Fz z (a + z) := by
  have h0 := h.red3
  set x := a + z
  have h1 := congrArg δ h0
  simp only [map_add, map_zero, Derivation.leibniz, Derivation.leibniz_pow, hz, smul_eq_mul,
    Derivation.map_one_eq_zero, nsmul_eq_mul] at h1
  unfold Fx Fz
  push_cast at h1
  linear_combination h1

/-- **The velocity Vandermonde is a polynomial over `E²` times the Vandermonde of the roots.** -/
theorem velocity_vandermonde (δ : Derivation ℤ S S) (hz : δ z = 1) :
    E z ^ 2 * V (δ a) (δ b) (δ c) = s z * V a b c := by
  have ha := h.deriv_root δ hz
  have hb := h.swap12.deriv_root δ hz
  have hc := h.swap13.deriv_root δ hz
  have hE := prod_Fx h.red1 h.red2 h.red3
  have hs := prod_Q h.red1 h.red2 h.red3
  have key : ∀ x y dx dy : S, Fx z x * dx = -Fz z x → Fx z y * dy = -Fz z y →
      Fx z x * Fx z y * (dy - dx) = (y - x) * Q z x y := by
    intro x y dx dy hx hy
    have e : Fz z x * Fx z y - Fz z y * Fx z x = (y - x) * Q z x y := by
      unfold Fz Fx Q; ring
    linear_combination Fx z x * hy - Fx z y * hx + e
  have hab := key _ _ _ _ ha hb
  have hac := key _ _ _ _ ha hc
  have hbc := key _ _ _ _ hb hc
  have hV : V (δ a) (δ b) (δ c) = (δ (b + z) - δ (a + z)) * (δ (c + z) - δ (a + z)) *
      (δ (c + z) - δ (b + z)) := by
    simp only [map_add, V]; ring
  have hV' : V a b c = ((b + z) - (a + z)) * ((c + z) - (a + z)) * ((c + z) - (b + z)) := by
    simp only [V]; ring
  rw [← hE, ← hs, hV, hV']
  calc _ = (Fx z (a + z) * Fx z (b + z) * (δ (b + z) - δ (a + z))) *
        (Fx z (a + z) * Fx z (c + z) * (δ (c + z) - δ (a + z))) *
        (Fx z (b + z) * Fx z (c + z) * (δ (c + z) - δ (b + z))) := by ring
    _ = _ := by rw [hab, hac, hbc]; ring

end IsRoots

end QOU.BringsSurface.ColourTubeVelocity
