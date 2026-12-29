import MathlibExt.BringCyclicFixedPoints
import MathlibExt.BringPlaneSextic
import Mathlib.Tactic.Linarith

/-!
# The face centres of Bring's curve in the plane model

The face centres of the tessellation of Bring's curve by pentagons are the points fixed by an
automorphism of order 5, which are the permutations of `[1 : ζ : ζ² : ζ³ : ζ⁴]`
(`BringCyclicFixedPoints.fixed_order_five_iff`). This file finds the corresponding points of the
plane sextic of Hulek and Craig. `K` is an integral domain with a root `ζ` of
`z⁴ + z³ + z² + z + 1` in which 30 is invertible; `K = ℂ` is the classical case.

## The normalisation map

The sextic has six nodes, so a rational formula for the map from the curve to the sextic is not
defined everywhere. We use the graph of the map instead. Bring's curve lies on the cubic surface
`Σ xₖ = Σ xₖ³ = 0`, which is the plane blown up at the six nodes, and the blow-up is given by three
equations that are linear in the point `v` of the plane and linear in `x` (`LiesOver`). So every
point of the curve lies over exactly one point of the plane (`exists_liesOver`), and it is a point
of the sextic.

## The proof

* On Bring's curve `x` is a face centre if and only if `Σ xₖ⁴ = 0`: by Newton's identities the
  `xₖ` are then the five roots of `t⁵ = c` (`newton`, `exists_perm_of_sum_pow_four`).
* In the coordinates `l` of the plane model `Σ xₖ⁴` is the form `quartic`. The ten smooth points of
  the source are `[2wt : -w²t² : 1]` with `w⁵ = 1` and `t² = t + 1` (`planePoint_form`). Over such a
  point, and over a node, the three linear equations determine `l` well enough to see that
  `quartic l = 0` (`quartic_of_listed`).
* Conversely there are 24 permutations up to a scalar, and each lies over a listed point
  (`exists_listed`).

`faceCentre_plane` is the result.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §3.2.
-/

set_option autoImplicit false

namespace MathlibExt.BringFaceCentres

open Equiv Finset BringCyclicFixedPoints BringPlaneSextic

/-! ## The points of the curve over a point of the plane -/

section Ring

variable {K : Type*} [CommRing K]

/-- The three equations, linear in `v` and in the values `l` of the four cubics. -/
def Incident (v : Fin 3 → K) (l : Fin 4 → K) : Prop :=
  v 2 * l 0 = v 1 * l 1 ∧ v 1 * l 0 = v 0 * l 2 + v 2 * l 3 ∧ v 2 * l 1 = v 0 * l 3 + v 1 * l 2

/-- The point `[x]` of Bring's curve lies over the point `[v]` of the plane sextic. -/
def LiesOver (z : K) (x : Fin 5 → K) (v : Fin 3 → K) : Prop := Incident v (fourier z x)

theorem incident_cubics (v : Fin 3 → K) : Incident v (cubics v) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [cubics, Matrix.cons_val] <;> ring

theorem Incident.cross {v : Fin 3 → K} {l : Fin 4 → K} (h : Incident v l) (i j : Fin 4) :
    cubics v i * l j = cubics v j * l i := by
  obtain ⟨h1, h2, h3⟩ := h
  fin_cases i <;> fin_cases j <;> simp only [cubics, Fin.reduceFinMk, Fin.zero_eta, Fin.mk_one,
    Matrix.cons_val] <;> grind

variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

theorem liesOver_toBring (v : Fin 3 → K) : LiesOver z (toBring z v) v := by
  obtain ⟨h1, h2, h3⟩ := incident_cubics v
  rw [LiesOver, show toBring z v = ofCubics z (cubics v) from rfl, fourier_ofCubics hz]
  exact ⟨by linear_combination 5 * h1, by linear_combination 5 * h2, by linear_combination 5 * h3⟩

theorem sum_pow_four_ofCubics (l : Fin 4 → K) :
    ∑ k, ofCubics z l k ^ 4 = 10 * (3 * (l 0 * l 1) ^ 2 + 3 * (l 2 * l 3) ^ 2 +
      12 * (l 0 * l 1 * l 2 * l 3) - 2 * l 0 ^ 3 * l 2 - 2 * l 1 ^ 3 * l 3 + 2 * l 1 * l 2 ^ 3 +
      2 * l 0 * l 3 ^ 3) := by
  have h5 := pow_five hz
  have h6 : z ^ 6 = z := by linear_combination z * h5
  have h8 : z ^ 8 = z ^ 3 := by linear_combination z ^ 3 * h5
  have h9 : z ^ 9 = z ^ 4 := by linear_combination z ^ 4 * h5
  have h12 : z ^ 12 = z ^ 2 := by linear_combination (z ^ 7 + z ^ 2) * h5
  have h16 : z ^ 16 = z := by linear_combination (z ^ 11 + z ^ 6 + z) * h5
  simp only [Fin.sum_univ_five, ofCubics]
  simp [h6, h8, h9, h12, h16]
  grind

/-- Bring's equations in the coordinates `l`. -/
theorem quadric_fourier (h : IsUnit (30 : K)) {x : Fin 5 → K} (hx : OnBring x) :
    fourier z x 0 * fourier z x 1 + fourier z x 2 * fourier z x 3 = 0 ∧
      fourier z x 1 * fourier z x 3 ^ 2 - fourier z x 0 ^ 2 * fourier z x 3 -
        fourier z x 0 * fourier z x 2 ^ 2 + fourier z x 1 ^ 2 * fourier z x 2 = 0 := by
  obtain ⟨h1, h2, h3⟩ := hx
  have e2 := sum_sq_ofCubics hz (fourier z x)
  have e3 := sum_cube_ofCubics hz (fourier z x)
  simp only [ofCubics_fourier hz h1, mul_pow, ← mul_sum, h2, h3, mul_zero] at e2 e3
  constructor
  · apply h.mul_left_cancel; linear_combination 3 * e2
  · apply h.mul_left_cancel; linear_combination 2 * e3

end Ring

/-! ## The points with `Σ xₖ⁴ = 0` -/

section Ring
variable {K : Type*} [CommRing K]

/-- Newton's identities for five numbers whose first four power sums vanish. -/
theorem newton (h : IsUnit (30 : K)) {a b c d e : K} (h1 : a + b + c + d + e = 0)
    (h2 : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 = 0)
    (h3 : a ^ 3 + b ^ 3 + c ^ 3 + d ^ 3 + e ^ 3 = 0)
    (h4 : a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4 = 0) :
    a ^ 5 = a * b * c * d * e ∧ (a - b) * (a - c) * (a - d) * (a - e) = 5 * a ^ 4 := by
  have u2 : IsUnit (2 : K) := isUnit_of_mul_isUnit_left (y := 15) (by norm_num; exact h)
  have u3 : IsUnit (3 : K) := isUnit_of_mul_isUnit_left (y := 10) (by norm_num; exact h)
  have e2 : a * b + a * c + a * d + a * e + b * c + b * d + b * e + c * d + c * e + d * e = 0 := by
    apply u2.mul_left_cancel
    linear_combination (a + b + c + d + e) * h1 - h2
  have e3 : a * b * c + a * b * d + a * b * e + a * c * d + a * c * e + a * d * e + b * c * d +
      b * c * e + b * d * e + c * d * e = 0 := by
    apply u3.mul_left_cancel
    linear_combination h3 - (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) * h1 + (a + b + c + d + e) * e2
  have e4 : a * b * c * d + a * b * c * e + a * b * d * e + a * c * d * e + b * c * d * e = 0 := by
    apply (u2.mul u2).mul_left_cancel
    linear_combination -h4 + (a ^ 3 + b ^ 3 + c ^ 3 + d ^ 3 + e ^ 3) * h1 -
      (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) * e2 + (a + b + c + d + e) * e3
  constructor
  · linear_combination a ^ 4 * h1 - a ^ 3 * e2 + a ^ 2 * e3 - a * e4
  · linear_combination -4 * a ^ 3 * h1 + 3 * a ^ 2 * e2 - 2 * a * e3 + e4

theorem cross_eq_zero [IsDomain K] {v w : Fin 3 → K} {l : Fin 4 → K} (hv : Incident v l)
    (hw : Incident w l) (hl : l ≠ 0) : v 0 * w 1 = v 1 * w 0 ∧ v 0 * w 2 = v 2 * w 0 ∧
      v 1 * w 2 = v 2 * w 1 := by
  obtain ⟨a1, a2, a3⟩ := hv
  obtain ⟨b1, b2, b3⟩ := hw
  by_contra hne
  have key : ∀ c : K, (c * (v 0 * w 1 - v 1 * w 0) = 0 ∧ c * (v 0 * w 2 - v 2 * w 0) = 0 ∧
      c * (v 1 * w 2 - v 2 * w 1) = 0) → c = 0 := by
    rintro c ⟨h1, h2, h3⟩
    by_contra hc
    exact hne ⟨sub_eq_zero.1 ((mul_eq_zero.1 h1).resolve_left hc),
      sub_eq_zero.1 ((mul_eq_zero.1 h2).resolve_left hc),
      sub_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left hc)⟩
  have m1 : l 1 * l 3 - l 0 ^ 2 = 0 := key _ (by grind)
  have m2 : l 0 * l 2 = 0 := key _ (by grind)
  have m3 : l 1 * l 2 = 0 := key _ (by grind)
  have m4 : l 1 ^ 2 - l 0 * l 2 = 0 := key _ (by grind)
  have m5 : l 3 ^ 2 + l 1 * l 2 = 0 := key _ (by grind)
  have m6 : l 2 ^ 2 + l 0 * l 3 = 0 := key _ (by grind)
  have n1 : l 1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination m4 + m2)
  have n3 : l 3 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination m5 - m3)
  have n0 : l 0 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination -m1 + l 1 * n3)
  have n2 : l 2 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination m6 - l 3 * n0)
  exact hl (funext fun i => by fin_cases i <;> assumption)

end Ring

section Domain
variable {K : Type*} [CommRing K] [IsDomain K]

variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

/-- A number with the same fifth power as `a ≠ 0` is `a` times a power of `ζ`. -/
theorem exists_pow_mul {a b : K} (h : b ^ 5 = a ^ 5) : ∃ m : Fin 5, b = a * z ^ (m : ℕ) := by
  have h5 := pow_five hz
  have : (b - a) * (b - a * z) * (b - a * z ^ 2) * (b - a * z ^ 3) * (b - a * z ^ 4) = 0 := by
    grind
  simp only [mul_eq_zero, sub_eq_zero] at this
  rcases this with (((h | h) | h) | h) | h
  · exact ⟨0, by simpa using h⟩
  · exact ⟨1, by simpa using h⟩
  · exact ⟨2, by simpa using h⟩
  · exact ⟨3, by simpa using h⟩
  · exact ⟨4, by simpa using h⟩

/-- On Bring's curve the points with `Σ xₖ⁴ = 0` are the permutations of
`[1 : ζ : ζ² : ζ³ : ζ⁴]`. -/
theorem exists_perm_of_sum_pow_four (h : IsUnit (30 : K)) {x : Fin 5 → K} (hx : x ≠ 0)
    (hB : OnBring x) (h4 : ∑ k, x k ^ 4 = 0) :
    ∃ (a : K) (τ : Perm (Fin 5)), a ≠ 0 ∧ ∀ k, x (τ k) = a * faceCentre z k := by
  obtain ⟨h1, h2, h3⟩ := hB
  have h50 : (5 : K) ≠ 0 := fun e => h.ne_zero (by linear_combination 6 * e)
  rw [Fin.sum_univ_five] at h1 h2 h3 h4
  have n0 := newton h h1 h2 h3 h4
  have n1 := newton h (a := x 1) (b := x 0) (c := x 2) (d := x 3) (e := x 4)
    (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
    (by linear_combination h4)
  have n2 := newton h (a := x 2) (b := x 0) (c := x 1) (d := x 3) (e := x 4)
    (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
    (by linear_combination h4)
  have n3 := newton h (a := x 3) (b := x 0) (c := x 1) (d := x 2) (e := x 4)
    (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
    (by linear_combination h4)
  have n4 := newton h (a := x 4) (b := x 0) (c := x 1) (d := x 2) (e := x 3)
    (by linear_combination h1) (by linear_combination h2) (by linear_combination h3)
    (by linear_combination h4)
  have p5 : ∀ k, x k ^ 5 = x 0 ^ 5 := by
    intro k
    fin_cases k <;> simp only [Fin.reduceFinMk, Fin.zero_eta, Fin.mk_one]
    · linear_combination n1.1 - n0.1
    · linear_combination n2.1 - n0.1
    · linear_combination n3.1 - n0.1
    · linear_combination n4.1 - n0.1
  have hx0 : x 0 ≠ 0 := by
    intro e
    refine hx (funext fun k => ?_)
    have := p5 k
    rw [e, zero_pow (by norm_num)] at this
    exact pow_eq_zero_iff (by norm_num) |>.1 this
  have hne : ∀ k, x k ≠ 0 := fun k e => hx0 (pow_eq_zero_iff (n := 5) (by norm_num) |>.1 (by
    rw [← p5 k, e, zero_pow (by norm_num)]))
  choose p hp using fun k => exists_pow_mul hz (p5 k)
  have hinj : Function.Injective p := by
    have f : ∀ k, 5 * x k ^ 4 ≠ 0 := fun k => mul_ne_zero h50 (pow_ne_zero 4 (hne k))
    have g : ∀ i j, p i = p j → x i = x j := fun i j e => by rw [hp i, hp j, e]
    intro i j e
    have e := g i j e
    have f0 := f 0
    have f1 := f 1
    have f2 := f 2
    have f3 := f 3
    rw [← n0.2] at f0
    rw [← n1.2] at f1
    rw [← n2.2] at f2
    rw [← n3.2] at f3
    simp only [mul_ne_zero_iff, sub_ne_zero] at f0 f1 f2 f3
    fin_cases i <;> fin_cases j <;> first | rfl | (exfalso; simp at e; grind)
  refine ⟨x 0, (ofInjective hinj)⁻¹, hx0, fun k => ?_⟩
  rw [hp ((ofInjective hinj)⁻¹ k)]
  congr 3
  exact (ofInjective hinj).apply_symm_apply k

end Domain

/-! ## The quartic form over the listed points -/

section
variable {K : Type*} [CommRing K]

/-- The quartic form `Σ xₖ⁴ / 10`, in the coordinates `l`. -/
def quartic (l : Fin 4 → K) : K :=
  3 * (l 0 * l 1) ^ 2 + 3 * (l 2 * l 3) ^ 2 + 12 * (l 0 * l 1 * l 2 * l 3) - 2 * l 0 ^ 3 * l 2 -
    2 * l 1 ^ 3 * l 3 + 2 * l 1 * l 2 ^ 3 + 2 * l 0 * l 3 ^ 3

theorem quartic_of_smooth (h5 : IsUnit (5 : K)) {v : Fin 3 → K} {l : Fin 4 → K} {w t : K}
    (hw : w ^ 5 = 1) (ht : t ^ 2 = t + 1) (h0 : v 0 = 2 * w * t) (h1 : v 1 = -(w ^ 2 * t ^ 2))
    (h2 : v 2 = 1) (h : Incident v l) : quartic l = 0 := by
  obtain ⟨a, b, c⟩ := h
  rw [h0, h1, h2] at *
  have e0 : l 0 = -(w ^ 2 * (t + 1) * l 1) := by linear_combination a - w ^ 2 * l 1 * ht
  have e2 : l 2 = w ^ 3 * t * l 1 := by
    have g : w ^ 2 * t ^ 2 * l 2 = (1 + 2 * t) * l 1 := by
      apply h5.mul_left_cancel
      linear_combination c - 2 * w * t * b - 2 * w ^ 3 * t ^ 3 * a + 2 * t ^ 5 * l 1 * hw +
        2 * (t ^ 3 + t ^ 2 + 2 * t + 3) * l 1 * ht
    linear_combination w ^ 3 * (2 - t) * g -
      l 2 * hw + w ^ 5 * l 2 * (t - 1) * ht - 2 * w ^ 3 * l 1 * ht
  have e3 : l 3 = w ^ 4 * t * l 1 := by
    rw [e0, e2] at b
    linear_combination -b + w ^ 4 * t * l 1 * ht
  unfold quartic
  rw [e0, e2, e3]
  linear_combination (l 1 ^ 4 * (t ^ 4 * w ^ 9 + 3 * t ^ 4 * w ^ 4 - 2 * t ^ 3 * w ^ 9 -
    6 * t ^ 3 * w ^ 4 - 6 * t ^ 2 * w ^ 4 + 2 * t * w ^ 4)) * hw +
    (3 * l 1 ^ 4 * w ^ 4 * (t ^ 2 - t - 1)) * ht

theorem quartic_of_node {v : Fin 3 → K} {l : Fin 4 → K} {w : K}
    (hw : w ^ 5 = 1) (h0 : v 0 = w) (h1 : v 1 = w ^ 2)
    (h2 : v 2 = 1) (h : Incident v l) (hq : l 0 * l 1 + l 2 * l 3 = 0) : quartic l = 0 := by
  obtain ⟨a, b, c⟩ := h
  rw [h0, h1, h2] at *
  have e0 : l 0 = w ^ 2 * l 1 := by linear_combination a
  have e3 : l 3 = w ^ 4 * l 1 - w * l 2 := by linear_combination w ^ 2 * e0 - b
  rw [e0, e3] at hq
  have H : l 2 ^ 2 - w ^ 3 * l 1 * l 2 - w * l 1 ^ 2 = 0 := by
    linear_combination -w ^ 4 * hq + (w * l 1 ^ 2 + w ^ 3 * l 1 * l 2 - l 2 ^ 2) * hw
  unfold quartic
  rw [e0, e3]
  linear_combination (4 * l 1 ^ 2 * w ^ 8 - 7 * l 1 ^ 2 * w ^ 3 - 5 * l 1 * l 2 * w ^ 5 +
    2 * l 1 * l 2 + 3 * l 2 ^ 2 * w ^ 2) * H + (2 * l 1 ^ 4 * w ^ 9 + 6 * l 1 ^ 4 * w ^ 4 -
    2 * l 1 ^ 3 * l 2 * w ^ 6 - 4 * l 1 ^ 3 * l 2 * w) * hw

end

/-! ## The listed points -/

section
variable {K : Type*} [CommRing K]

/-- The ten smooth points of the plane sextic that are face centres. -/
def planePoint (z : K) : Fin 10 → Fin 3 → K
  | 0 => ![-2 * z ^ 3 - 2 * z ^ 2, z ^ 3 + z ^ 2 - 1, 1]
  | 1 => ![-2 * z ^ 3 - 2, -2 * z ^ 3 - z - 1, 1]
  | 2 => ![-2 * z ^ 2 - 2 * z, -z ^ 3 + z + 1, 1]
  | 3 => ![2 * z ^ 3 + 2 * z ^ 2 + 2 * z, z ^ 3 + 2 * z ^ 2 + 2 * z + 1, 1]
  | 4 => ![-2 * z ^ 2 - 2, z ^ 3 - z ^ 2 + z, 1]
  | 5 => ![2 * z ^ 3 + 2 * z + 2, z ^ 2 - z + 1, 1]
  | 6 => ![-2 * z ^ 3 - 2 * z, 2 * z ^ 3 + z ^ 2 + z + 2, 1]
  | 7 => ![2 * z ^ 3 + 2 * z ^ 2 + 2, -z ^ 3 - z ^ 2 - 2, 1]
  | 8 => ![2 * z ^ 2 + 2 * z + 2, -z ^ 3 - 2 * z ^ 2 - z, 1]
  | 9 => ![-2 * z - 2, -z ^ 2 - 2 * z - 1, 1]

theorem planePoint_two (z : K) (j : Fin 10) : planePoint z j 2 = 1 := by
  fin_cases j <;> rfl

theorem planePoint_eq (z : K) (j : Fin 10) :
    planePoint z j = planePoint z j 2 • planePoint z j := by rw [planePoint_two, one_smul]

/-- The points of the plane sextic under the face centres. -/
def Listed (z : K) (v : Fin 3 → K) : Prop :=
  (v 1 = 0 ∧ v 2 = 0) ∨ (v 0 = 0 ∧ v 2 = 0) ∨ (v 0 = 0 ∧ v 1 = 0) ∨
    (∃ k : Fin 5, v = v 2 • ![z ^ (k : ℕ), z ^ (2 * (k : ℕ)), 1]) ∨
    ∃ j : Fin 10, v = v 2 • planePoint z j

variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

theorem planePoint_form (j : Fin 10) : ∃ w t : K, w ^ 5 = 1 ∧ t ^ 2 = t + 1 ∧
    planePoint z j 0 = 2 * w * t ∧ planePoint z j 1 = -(w ^ 2 * t ^ 2) := by
  have h5 := pow_five hz
  fin_cases j
  · exact ⟨z ^ 0, 1 + z + z ^ 4, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 4, 1 + z ^ 2 + z ^ 3, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 4, 1 + z + z ^ 4, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 2, 1 + z + z ^ 4, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 1, 1 + z ^ 2 + z ^ 3, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 3, 1 + z ^ 2 + z ^ 3, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 2, 1 + z ^ 2 + z ^ 3, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 0, 1 + z ^ 2 + z ^ 3, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 1, 1 + z + z ^ 4, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩
  · exact ⟨z ^ 3, 1 + z + z ^ 4, by grind, by grind, by simp [planePoint]; grind,
      by simp [planePoint]; grind⟩

set_option maxRecDepth 100000 in
omit hz in
theorem perm_cases : ∀ p : Perm (Fin 5), p 0 = 0 → [p 0, p 1, p 2, p 3, p 4] ∈
    ([[0, 1, 2, 3, 4], [0, 1, 2, 4, 3], [0, 1, 3, 2, 4], [0, 1, 3, 4, 2],
    [0, 1, 4, 2, 3], [0, 1, 4, 3, 2], [0, 2, 1, 3, 4], [0, 2, 1, 4, 3],
    [0, 2, 3, 1, 4], [0, 2, 3, 4, 1], [0, 2, 4, 1, 3], [0, 2, 4, 3, 1],
    [0, 3, 1, 2, 4], [0, 3, 1, 4, 2], [0, 3, 2, 1, 4], [0, 3, 2, 4, 1],
    [0, 3, 4, 1, 2], [0, 3, 4, 2, 1], [0, 4, 1, 2, 3], [0, 4, 1, 3, 2],
    [0, 4, 2, 1, 3], [0, 4, 2, 3, 1], [0, 4, 3, 1, 2], [0, 4, 3, 2, 1]] : List (List (Fin 5))) := by
  decide

end

/-! ## The 24 permutations -/

section
variable {K : Type*} [CommRing K] [Nontrivial K]
variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

/-- Each permutation of `[1 : ζ : ζ² : ζ³ : ζ⁴]` lies over a listed point of the plane. -/
theorem exists_listed (p : Perm (Fin 5)) (h0 : p 0 = 0) : ∃ v : Fin 3 → K, v ≠ 0 ∧ Listed z v ∧
    Incident v ![1 + z ^ (4 + (p 1 : ℕ)) + z ^ (8 + (p 2 : ℕ)) + z ^ (12 + (p 3 : ℕ)) +
        z ^ (16 + (p 4 : ℕ)),
      -(1 + z ^ (1 + (p 1 : ℕ)) + z ^ (2 + (p 2 : ℕ)) + z ^ (3 + (p 3 : ℕ)) + z ^ (4 + (p 4 : ℕ))),
      -(1 + z ^ (3 + (p 1 : ℕ)) + z ^ (6 + (p 2 : ℕ)) + z ^ (9 + (p 3 : ℕ)) + z ^ (12 + (p 4 : ℕ))),
      1 + z ^ (2 + (p 1 : ℕ)) + z ^ (4 + (p 2 : ℕ)) + z ^ (6 + (p 3 : ℕ)) +
        z ^ (8 + (p 4 : ℕ))] := by
  have h5 := pow_five hz
  have H := perm_cases p h0
  unfold Listed Incident
  simp only [List.mem_cons, List.cons.injEq, List.not_mem_nil, or_false, and_true] at H
  rcases H with e | e | e | e | e | e | e | e | e | e | e | e |
      e | e | e | e | e | e | e | e | e | e | e | e <;>
    obtain ⟨-, e1, e2, e3, e4⟩ := e <;> rw [e1, e2, e3, e4]
  · exact ⟨![1, 0, 0], by simp, Or.inl (by simp), by simp; grind⟩
  · exact ⟨planePoint z 2, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨2, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨planePoint z 0, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨0, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨![z ^ 1, z ^ (2 * 1), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨1, by simp⟩))), by
      simp; grind⟩
  · exact ⟨![z ^ 3, z ^ (2 * 3), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨3, by simp⟩))), by
      simp; grind⟩
  · exact ⟨planePoint z 6, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨6, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨planePoint z 8, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨8, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨![z ^ 0, z ^ (2 * 0), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨0, by simp⟩))), by
      simp; grind⟩
  · exact ⟨![z ^ 2, z ^ (2 * 2), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨2, by simp⟩))), by
      simp; grind⟩
  · exact ⟨planePoint z 9, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨9, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨![0, 0, 1], by simp, Or.inr (Or.inr (Or.inl (by simp))), by simp; grind⟩
  · exact ⟨![z ^ 4, z ^ (2 * 4), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨4, by simp⟩))), by
      simp; grind⟩
  · exact ⟨![z ^ 4, z ^ (2 * 4), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨4, by simp⟩))), by
      simp; grind⟩
  · exact ⟨![0, 1, 0], by simp, Or.inr (Or.inl (by simp)), by simp; grind⟩
  · exact ⟨planePoint z 5, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨5, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨![z ^ 2, z ^ (2 * 2), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨2, by simp⟩))), by
      simp; grind⟩
  · exact ⟨![z ^ 0, z ^ (2 * 0), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨0, by simp⟩))), by
      simp; grind⟩
  · exact ⟨planePoint z 4, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨4, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨planePoint z 3, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨3, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨![z ^ 3, z ^ (2 * 3), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨3, by simp⟩))), by
      simp; grind⟩
  · exact ⟨![z ^ 1, z ^ (2 * 1), 1], by simp,
      Or.inr (Or.inr (Or.inr (Or.inl ⟨1, by simp⟩))), by
      simp; grind⟩
  · exact ⟨planePoint z 7, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨7, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨planePoint z 1, by simp [planePoint],
      Or.inr (Or.inr (Or.inr (Or.inr ⟨1, planePoint_eq z _⟩))), by
      simp [planePoint]; grind⟩
  · exact ⟨![1, 0, 0], by simp, Or.inl (by simp), by simp; grind⟩

end

/-! ## The face centres in the plane model -/

section Domain
variable {K : Type*} [CommRing K] [IsDomain K]
variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)

omit [IsDomain K] in
theorem fourier_smul (a : K) (x : Fin 5 → K) (i : Fin 4) :
    fourier z (fun k => a * x k) i = a * fourier z x i := by
  fin_cases i <;> simp [fourier, mul_sum, mul_left_comm]

omit [IsDomain K] in
theorem Incident.smul {v : Fin 3 → K} {l : Fin 4 → K} (h : Incident v l) (a : K) :
    Incident v fun i => a * l i := by
  obtain ⟨h1, h2, h3⟩ := h
  exact ⟨by linear_combination a * h1, by linear_combination a * h2, by linear_combination a * h3⟩

include hz

theorem fourier_ne_zero (h : IsUnit (30 : K)) {x : Fin 5 → K} (hx : x ≠ 0) (hB : OnBring x) :
    fourier z x ≠ 0 := fun e => hx <| funext fun k => by
  have h50 : (5 : K) ≠ 0 := fun e => h.ne_zero (by linear_combination 6 * e)
  have := congrFun (ofCubics_fourier hz hB.1) k
  rw [e] at this
  simpa [ofCubics, h50] using this.symm

/-- The quartic form is `Σ xₖ⁴`, up to a factor. -/
theorem sum_pow_four_eq_zero_iff (h : IsUnit (30 : K)) {x : Fin 5 → K} (hB : OnBring x) :
    ∑ k, x k ^ 4 = 0 ↔ quartic (fourier z x) = 0 := by
  have h50 : (5 : K) ≠ 0 := fun e => h.ne_zero (by linear_combination 6 * e)
  have h10 : (10 : K) ≠ 0 := fun e => h.ne_zero (by linear_combination 3 * e)
  have e := sum_pow_four_ofCubics hz (fourier z x)
  simp only [ofCubics_fourier hz hB.1] at e
  have e' : 5 ^ 4 * ∑ k, x k ^ 4 = 10 * quartic (fourier z x) := by
    rw [quartic, ← e, mul_sum]
    exact sum_congr rfl fun k _ => by ring
  constructor <;> intro H <;> rw [H, mul_zero] at e'
  · exact (mul_eq_zero.1 e'.symm).resolve_left h10
  · exact (mul_eq_zero.1 e').resolve_left (pow_ne_zero 4 h50)

/-- The points with the coordinates of a permutation of `[1 : ζ : ζ² : ζ³ : ζ⁴]` are given by a
permutation of the exponents that fixes `0`. -/
theorem exists_exponents {x : Fin 5 → K} {a : K} {τ : Perm (Fin 5)} (ha : a ≠ 0)
    (hx : ∀ k, x (τ k) = a * faceCentre z k) : ∃ (c : K) (p : Perm (Fin 5)), c ≠ 0 ∧ p 0 = 0 ∧
      ∀ k, x k = c * z ^ (p k : ℕ) := by
  have h5 := pow_five hz
  have hz0 : z ≠ 0 := fun e => by simp [e] at h5
  refine ⟨a * z ^ ((τ⁻¹ 0 : Fin 5) : ℕ), τ⁻¹.trans (Equiv.subRight (τ⁻¹ 0)),
    mul_ne_zero ha (pow_ne_zero _ hz0), by simp, fun k => ?_⟩
  have e : x k = a * z ^ ((τ⁻¹ k : Fin 5) : ℕ) := by
    rw [← show τ (τ⁻¹ k) = k from τ.apply_symm_apply k, hx, faceCentre]
    simp
  rw [e, mul_assoc, ← pow_add]
  congr 1
  simp only [Equiv.trans_apply, Equiv.subRight_apply]
  generalize τ⁻¹ k = i
  generalize τ⁻¹ 0 = j
  have key : ∀ i j : Fin 5, (j : ℕ) + ((i - j : Fin 5) : ℕ) = i ∨
      (j : ℕ) + ((i - j : Fin 5) : ℕ) = i + 5 := by decide
  rcases key i j with e | e <;> rw [e]
  rw [pow_add, h5, mul_one]

theorem listed_of_faceCentre (h : IsUnit (30 : K)) {x : Fin 5 → K} (hx : x ≠ 0) (hB : OnBring x)
    {v : Fin 3 → K} (hxv : LiesOver z x v) {a : K} {τ : Perm (Fin 5)} (ha : a ≠ 0)
    (hτ : ∀ k, x (τ k) = a * faceCentre z k) : Listed z v := by
  obtain ⟨c, p, hc, hp, hxp⟩ := exists_exponents hz ha hτ
  obtain ⟨w, hw0, hw, hi⟩ := exists_listed hz p hp
  have hi' : Incident w (fourier z x) := by
    convert hi.smul c using 1
    funext i
    fin_cases i <;> simp [fourier, Fin.sum_univ_five, hxp, hp, pow_add] <;> ring
  obtain ⟨c1, c2, c3⟩ := cross_eq_zero hxv hi' (fourier_ne_zero hz h hx hB)
  have ext0 : (w 0 = 0 → w 1 = 0 → w 2 ≠ 0) := fun e0 e1 e2 =>
    hw0 (funext fun i => by fin_cases i <;> assumption)
  have key : ∀ P : Fin 3 → K, P 2 = 1 → w = w 2 • P → v = v 2 • P := fun P hP e => by
    have e0 : w 0 = w 2 * P 0 := congrFun e 0
    have e1 : w 1 = w 2 * P 1 := congrFun e 1
    have h2 : w 2 ≠ 0 := fun h2 => ext0 (by rw [e0, h2, zero_mul]) (by rw [e1, h2, zero_mul]) h2
    funext i
    fin_cases i
    · change v 0 = v 2 * P 0
      exact mul_right_cancel₀ h2 (by linear_combination c2 + v 2 * e0)
    · change v 1 = v 2 * P 1
      exact mul_right_cancel₀ h2 (by linear_combination c3 + v 2 * e1)
    · simp [hP]
  rcases hw with ⟨e1, e2⟩ | ⟨e0, e2⟩ | ⟨e0, e1⟩ | ⟨k, e⟩ | ⟨j, e⟩
  · have h0 : w 0 ≠ 0 := fun e0 => ext0 e0 e1 e2
    rw [e1, mul_zero] at c1
    rw [e2, mul_zero] at c2
    exact Or.inl ⟨(mul_eq_zero.1 c1.symm).resolve_right h0,
      (mul_eq_zero.1 c2.symm).resolve_right h0⟩
  · have h1 : w 1 ≠ 0 := fun e1 => ext0 e0 e1 e2
    rw [e0, mul_zero] at c1
    rw [e2, mul_zero] at c3
    exact Or.inr (Or.inl ⟨(mul_eq_zero.1 c1).resolve_right h1,
      (mul_eq_zero.1 c3.symm).resolve_right h1⟩)
  · have h2 : w 2 ≠ 0 := ext0 e0 e1
    rw [e0, mul_zero] at c2
    rw [e1, mul_zero] at c3
    exact Or.inr (Or.inr (Or.inl ⟨(mul_eq_zero.1 c2).resolve_right h2,
      (mul_eq_zero.1 c3).resolve_right h2⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨k, key _ rfl e⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨j, key _ (planePoint_two z j) e⟩)))

omit hz in
theorem Incident.of_smul {c : K} {P : Fin 3 → K} {l : Fin 4 → K} (hc : c ≠ 0)
    (h : Incident (c • P) l) : Incident P l := by
  obtain ⟨h1, h2, h3⟩ := h
  simp only [Pi.smul_apply, smul_eq_mul] at h1 h2 h3
  exact ⟨mul_left_cancel₀ hc (by linear_combination h1),
    mul_left_cancel₀ hc (by linear_combination h2), mul_left_cancel₀ hc (by linear_combination h3)⟩

/-- The quartic form vanishes at every point of the curve over a listed point of the plane. -/
theorem quartic_of_listed (h5 : IsUnit (5 : K)) {v : Fin 3 → K} {l : Fin 4 → K} (hv : v ≠ 0)
    (h : Incident v l) (hq : l 0 * l 1 + l 2 * l 3 = 0) (hL : Listed z v) : quartic l = 0 := by
  have hz5 := pow_five hz
  have key : ∀ P : Fin 3 → K, v = v 2 • P → Incident P l := fun P e => by
    refine Incident.of_smul (c := v 2) (fun h2 => hv ?_) (e ▸ h)
    rw [e, h2, zero_smul]
  rcases hL with ⟨e1, e2⟩ | ⟨e0, e2⟩ | ⟨e0, e1⟩ | ⟨k, e⟩ | ⟨j, e⟩
  · have h0 : v 0 ≠ 0 := fun e0 => hv (funext fun i => by fin_cases i <;> assumption)
    obtain ⟨a, b, c⟩ := h
    have l2 : l 2 = 0 := mul_left_cancel₀ h0 (by rw [e1, e2] at b; linear_combination -b)
    have l3 : l 3 = 0 := mul_left_cancel₀ h0 (by rw [e1, e2] at c; linear_combination -c)
    have q : l 0 * l 1 = 0 := by linear_combination hq - l 3 * l2
    simp [quartic, l2, l3, q]
  · have h1 : v 1 ≠ 0 := fun e1 => hv (funext fun i => by fin_cases i <;> assumption)
    obtain ⟨a, b, c⟩ := h
    have l1 : l 1 = 0 := mul_left_cancel₀ h1 (by rw [e2] at a; linear_combination -a)
    have l0 : l 0 = 0 := mul_left_cancel₀ h1 (by rw [e0, e2] at b; linear_combination b)
    have l2 : l 2 = 0 := mul_left_cancel₀ h1 (by rw [e0, e2] at c; linear_combination -c)
    simp [quartic, l0, l1, l2]
  · have h2 : v 2 ≠ 0 := fun e2 => hv (funext fun i => by fin_cases i <;> assumption)
    obtain ⟨a, b, c⟩ := h
    have l0 : l 0 = 0 := mul_left_cancel₀ h2 (by rw [e1] at a; linear_combination a)
    have l3 : l 3 = 0 := mul_left_cancel₀ h2 (by rw [e0, e1] at b; linear_combination -b)
    have l1 : l 1 = 0 := mul_left_cancel₀ h2 (by rw [e0, e1] at c; linear_combination c)
    simp [quartic, l0, l1, l3]
  · exact quartic_of_node (w := z ^ (k : ℕ)) (by rw [← pow_mul, mul_comm, pow_mul, hz5, one_pow])
      rfl (by simp [← pow_mul, mul_comm]) rfl (key _ e) hq
  · obtain ⟨w, t, hw, ht, h0, h1⟩ := planePoint_form hz j
    exact quartic_of_smooth h5 hw ht h0 h1 (planePoint_two z j) (key _ e)

/-- The points of Bring's curve fixed by an automorphism of order 5, for a chosen `ζ`. -/
theorem fixed_five_iff (h : IsUnit (30 : K)) {x : Fin 5 → K} (hx : x ≠ 0) (hB : OnBring x) :
    ((∃ σ : Perm (Fin 5), orderOf σ = 5 ∧ FixesPoint σ x) ↔ quartic (fourier z x) = 0) ∧
      ((∃ σ : Perm (Fin 5), orderOf σ = 5 ∧ FixesPoint σ x) ↔
        ∃ (a : K) (τ : Perm (Fin 5)), a ≠ 0 ∧ ∀ k, x (τ k) = a * faceCentre z k) := by
  have h1 : (∃ σ : Perm (Fin 5), orderOf σ = 5 ∧ FixesPoint σ x) → ∑ k, x k ^ 4 = 0 := fun H => by
    obtain ⟨w, a, τ, hw, -, e⟩ := (fixed_order_five_iff hx).1 ⟨hB, H⟩
    rw [← Equiv.sum_comp τ, Fin.sum_univ_five]
    simp only [e, faceCentre]
    simp
    have := pow_five hw
    grind
  have h2 := exists_perm_of_sum_pow_four hz h hx hB
  have h3 : (∃ (a : K) (τ : Perm (Fin 5)), a ≠ 0 ∧ ∀ k, x (τ k) = a * faceCentre z k) →
      ∃ σ : Perm (Fin 5), orderOf σ = 5 ∧ FixesPoint σ x := fun ⟨a, τ, ha, e⟩ =>
    ((fixed_order_five_iff hx).2 ⟨z, a, τ, hz, ha, e⟩).2
  rw [← sum_pow_four_eq_zero_iff hz h hB]
  exact ⟨⟨h1, fun H => h3 (h2 H)⟩, fun H => h2 (h1 H), h3⟩

/-- **The face centres in the plane model.** A point of Bring's curve is fixed by an automorphism
of order 5 if and only if it lies over a node of the sextic, over `[0:1:0]` or `[0:0:1]`, or over
one of the ten points `planePoint`. -/
theorem faceCentre_plane (h : IsUnit (30 : K)) {x : Fin 5 → K} (hx : x ≠ 0) (hB : OnBring x)
    {v : Fin 3 → K} (hv : v ≠ 0) (hxv : LiesOver z x v) :
    (∃ σ : Perm (Fin 5), orderOf σ = 5 ∧ FixesPoint σ x) ↔ Listed z v := by
  have h5 : IsUnit (5 : K) := isUnit_of_mul_isUnit_left (y := 6) (by norm_num; exact h)
  obtain ⟨h1, h2⟩ := fixed_five_iff hz h hx hB
  constructor
  · intro H
    obtain ⟨a, τ, ha, e⟩ := h2.1 H
    exact listed_of_faceCentre hz h hx hB hxv ha e
  · exact fun H => h1.2 (quartic_of_listed hz h5 hv hxv (quadric_fourier hz h hB).1 H)

/-- **Every point of the curve lies over exactly one point of the plane**, a point of the
sextic. -/
theorem exists_liesOver (h : IsUnit (30 : K)) {x : Fin 5 → K} (hx : x ≠ 0) (hB : OnBring x) :
    ∃ v : Fin 3 → K, v ≠ 0 ∧ LiesOver z x v ∧ sextic v = 0 ∧
      ∀ w, LiesOver z x w → ∃ a b : K, a ≠ 0 ∧ a • w = b • v := by
  have hl := fourier_ne_zero hz h hx hB
  obtain ⟨hq, hc⟩ := quadric_fourier hz h hB
  have huniq : ∀ v : Fin 3 → K, v ≠ 0 → LiesOver z x v → sextic v = 0 ∧
      ∀ w, LiesOver z x w → ∃ a b : K, a ≠ 0 ∧ a • w = b • v := by
    intro v hv hxv
    constructor
    · obtain ⟨j, hj⟩ := Function.ne_iff.1 hl
      have c := fun i => hxv.cross i j
      apply mul_left_cancel₀ (pow_ne_zero 2 hj)
      have e : sextic v = -(cubics v 0 * cubics v 1 + cubics v 2 * cubics v 3) := by
        simp only [cubics, sextic, Matrix.cons_val]; ring
      rw [e]
      have c0 := c 0
      have c1 := c 1
      have c2 := c 2
      have c3 := c 3
      linear_combination -(fourier z x j * cubics v 1) * c0 -
        (cubics v j * fourier z x 0) * c1 - (fourier z x j * cubics v 3) * c2 -
        (cubics v j * fourier z x 2) * c3 - cubics v j ^ 2 * hq
    · intro w hw
      obtain ⟨c1, c2, c3⟩ := cross_eq_zero hw hxv hl
      obtain ⟨j, hj⟩ := Function.ne_iff.1 hv
      refine ⟨v j, w j, hj, funext fun i => ?_⟩
      simp only [Pi.smul_apply, smul_eq_mul]
      fin_cases i <;> fin_cases j <;> simp <;> grind
  suffices H : ∃ v : Fin 3 → K, v ≠ 0 ∧ LiesOver z x v from
    let ⟨v, hv, hxv⟩ := H
    ⟨v, hv, hxv, huniq v hv hxv⟩
  unfold LiesOver
  generalize fourier z x = l at hl hq hc
  by_contra H
  simp only [not_exists, not_and'] at H
  have H' : ∀ v : Fin 3 → K, Incident v l → v 0 = 0 ∧ v 1 = 0 ∧ v 2 = 0 := fun v hv => by
    have := not_not.1 (H v hv)
    simp [this]
  have m1 := H' ![l 1 ^ 2 - l 0 * l 2, l 0 * l 3, l 1 * l 3]
    ⟨by simp; grind, by simp; grind, by simp; grind⟩
  have m2 := H' ![l 1 * l 3 - l 0 ^ 2, -(l 0 * l 2), -(l 1 * l 2)]
    ⟨by simp; grind, by simp; grind, by simp; grind⟩
  have m3 := H' ![l 0 * l 1 - l 2 * l 3, l 3 ^ 2 + l 1 * l 2, l 2 ^ 2 + l 0 * l 3]
    ⟨by simp; grind, by simp; grind, by simp; grind⟩
  simp only [Matrix.cons_val] at m1 m2 m3
  have n1 : l 1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination m1.1 - m2.2.1)
  have n0 : l 0 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by
    linear_combination -m2.1 + m1.2.2)
  have n3 : l 3 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination m3.2.1 + m2.2.2)
  have n2 : l 2 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination m3.2.2 - m1.2.1)
  exact hl (funext fun i => by fin_cases i <;> assumption)

end Domain

end MathlibExt.BringFaceCentres
