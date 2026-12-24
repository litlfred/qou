import QOU.Core.FiveTwoSaddleCubic
import QOU.Core.ComplexCutDomains
import Mathlib.Analysis.Complex.Basic

/-!
# The 5₂ saddle cubic's roots as data: the algebra

**Algebraic part, moved out of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`**
(per-theorem transcendental strangler, milestone `qou-tnz0`; `skills/local/qou-lean-rules.md`
§7e). Every declaration keeps its old name and namespace.

`SaddleRoots` packages the roots of the saddle cubic `X³ − 2X² + 3X − 1` as a real root
`t ∈ (0,1)` and a conjugate pair with upper member `a`, through the three symmetric
functions. Everything here is complex arithmetic on those relations: the cubic at each
root, the trace and norm, the composite arguments `A₃ = (1−t)/(1−a·t)` and `B₃ = conj A₃`
and their inverses. The polynomial identities come from `QOU.Core.FiveTwoSaddleCubic`
(over a commutative ring). `inv_A3` and `one_sub_inv_conj` are now proved by
cross-multiplication rather than `field_simp`.

The pentagon's regularity predicate `PentagonRegular` and the `rogersDomain`
memberships (`mem_a`, `mem_A3`, `Im A₃ > 0`, ...) are sign conditions on real and imaginary
parts, so they are here too.

What stays in the Transcendental module: the branch values (`branch_real`,
`branch_upper`, `branch_lower`), the connectedness of `rogersDomain`, the pentagon
instances, the logarithms, and the inhabitation by the intermediate value
theorem and an explicit square root.

-- Ref: [leitner2026] bean qou-tnz8
-/

namespace QOU.QBeta.FiveTwoComplexPentagon

open QOU.Core.FiveTwoSaddleCubic QOU.MathlibExt

/-- The pentagon's arguments, as reals in `(0,1)`, on the positive real square. -/
theorem pentagon_args_mem_Ioo {x y : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y)
    (hy1 : y < 1) :
    x * y < 1 ∧ 0 < 1 - x * y ∧ 1 - x * y < 1
      ∧ 0 < (1 - x) / (1 - x * y) ∧ (1 - x) / (1 - x * y) < 1
      ∧ 0 < (1 - y) / (1 - x * y) ∧ (1 - y) / (1 - x * y) < 1 := by
  have hxy : x * y < 1 := by nlinarith
  have hd : (0 : ℝ) < 1 - x * y := by linarith
  refine ⟨hxy, hd, by nlinarith, div_pos (by linarith) hd, ?_,
    div_pos (by linarith) hd, ?_⟩
  · rw [div_lt_one hd]; nlinarith [mul_pos hx0 (sub_pos.mpr hy1)]
  · rw [div_lt_one hd]; nlinarith [mul_pos hy0 (sub_pos.mpr hx1)]

/-- `z.re = 1/2` from `z + conj z = 1`. -/
theorem re_eq_half_of_add_conj {z w : ℂ} (hw : w = (starRingEnd ℂ) z) (h : z + w = 1) :
    z.re = 1 / 2 := by
  rw [hw] at h
  have := congrArg Complex.re h
  simp [Complex.add_re, Complex.conj_re] at this
  linarith

/-- **The 5₂ saddle cubic's roots as data**: a real root `t ∈ (0,1)` and a
conjugate pair whose upper member is `a`. The three symmetric functions are the
cubic `X³ − 2X² + 3X − 1`. -/
structure SaddleRoots where
  /-- the real root -/
  t : ℝ
  /-- the root in the upper half plane -/
  a : ℂ
  ht0 : 0 < t
  ht1 : t < 1
  hsum : a + (starRingEnd ℂ) a + (t : ℂ) = 2
  hp2 : a * (starRingEnd ℂ) a + a * (t : ℂ) + (starRingEnd ℂ) a * (t : ℂ) = 3
  hprod : a * (starRingEnd ℂ) a * (t : ℂ) = 1
  him : 0 < a.im

namespace SaddleRoots

variable (S : SaddleRoots)

theorem cubic_t : (S.t : ℂ) ^ 3 - 2 * (S.t : ℂ) ^ 2 + 3 * (S.t : ℂ) - 1 = 0 := by
  linear_combination (S.t : ℂ) ^ 2 * S.hsum - (S.t : ℂ) * S.hp2 + S.hprod

theorem cubic_a : S.a ^ 3 - 2 * S.a ^ 2 + 3 * S.a - 1 = 0 := by
  linear_combination S.a ^ 2 * S.hsum - S.a * S.hp2 + S.hprod

theorem cubic_conj_a : ((starRingEnd ℂ) S.a) ^ 3 - 2 * ((starRingEnd ℂ) S.a) ^ 2
    + 3 * ((starRingEnd ℂ) S.a) - 1 = 0 := by
  have h := congrArg (starRingEnd ℂ) S.cubic_a
  simpa [map_ofNat] using h

theorem ne_zero : S.a ≠ 0 := fun hc => absurd (by rw [hc]; simp : S.a.im = 0) (ne_of_gt S.him)

theorem one_sub_ne_zero : (1 : ℂ) - S.a ≠ 0 := by
  intro hc
  have : ((1 : ℂ) - S.a).im = 0 := by rw [hc]; simp
  simp only [Complex.sub_im, Complex.one_im, zero_sub, neg_eq_zero] at this
  exact absurd this (ne_of_gt S.him)

/-- `2·Re a = 2 − t`, from the trace. -/
theorem two_re : 2 * S.a.re = 2 - S.t := by
  have h := congrArg Complex.re S.hsum
  simp only [Complex.add_re, Complex.conj_re, Complex.ofReal_re] at h
  norm_num at h
  linarith

theorem re_le_one : S.a.re ≤ 1 := by
  have := S.two_re
  have := S.ht0
  linarith

/-- The pair relation the angle identity needs. -/
theorem pair_rel :
    S.a ^ 2 * (S.t : ℂ) + S.a * (S.t : ℂ) ^ 2 - 2 * (S.a * (S.t : ℂ)) + 1 = 0 :=
  saddle_pair_rel S.hsum S.hprod

/-- `|a|²·t = 1` — the modulus fact, immediate from the norm. -/
theorem normSq_mul : ((Complex.normSq S.a : ℝ) : ℂ) * (S.t : ℂ) = 1 := by
  rw [← Complex.mul_conj]
  linear_combination S.hprod

/-- The upper composite argument `A₃ = (1−t)/(1−a·t)`. -/
noncomputable def A3 : ℂ := (1 - (S.t : ℂ)) / (1 - S.a * (S.t : ℂ))

theorem one_sub_t_pos : (0 : ℝ) < 1 - S.t := by linarith [S.ht1]

theorem one_sub_t_cast : (1 : ℂ) - (S.t : ℂ) = ((1 - S.t : ℝ) : ℂ) := by push_cast; ring

theorem den_ne_zero : (1 : ℂ) - S.a * (S.t : ℂ) ≠ 0 := by
  intro hc
  have h : ((1 : ℂ) - S.a * (S.t : ℂ)).im = 0 := by rw [hc]; simp
  simp only [Complex.sub_im, Complex.one_im, zero_sub, neg_eq_zero, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im, mul_zero, zero_add] at h
  exact absurd h (mul_ne_zero (ne_of_gt S.him) (ne_of_gt S.ht0))

theorem den_im_neg : ((1 : ℂ) - S.a * (S.t : ℂ)).im < 0 := by
  simp only [Complex.sub_im, Complex.one_im, zero_sub, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im, mul_zero, zero_add]
  have := mul_pos S.him S.ht0
  linarith

/-- `(1−a)/(1−at) = A₃⁻¹` — Route 55's `(1−a)(1−b) = (1−ab)²` with the pair
`(a, t)` and third root `conj a`. Cross-multiplied, so no `field_simp`. -/
theorem inv_A3 : (1 - S.a) / (1 - S.a * (S.t : ℂ)) = S.A3⁻¹ := by
  have hq := S.den_ne_zero
  have hnum : (1 : ℂ) - (S.t : ℂ) ≠ 0 := by
    rw [S.one_sub_t_cast]; exact_mod_cast S.one_sub_t_pos.ne'
  have hc : (starRingEnd ℂ) S.a ≠ 0 := by simpa using S.ne_zero
  have hrec : (1 - S.a) * (1 - (S.t : ℂ)) = (1 - S.a * (S.t : ℂ)) ^ 2 :=
    pentagon_arg_reciprocal (a := S.a) (b := (S.t : ℂ)) (c := (starRingEnd ℂ) S.a)
      (by linear_combination S.hsum) (by linear_combination S.hprod) S.cubic_conj_a
      (mul_inv_cancel₀ hc)
  show (1 - S.a) / (1 - S.a * (S.t : ℂ)) = ((1 - (S.t : ℂ)) / (1 - S.a * (S.t : ℂ)))⁻¹
  rw [inv_div, div_eq_div_iff hq hnum]
  linear_combination hrec

/-- `1 − b⁻¹ = 1 − a·t`, since `a·b·t = 1`. -/
theorem one_sub_inv_conj : (1 : ℂ) - ((starRingEnd ℂ) S.a)⁻¹ = 1 - S.a * (S.t : ℂ) := by
  have h : S.a * (S.t : ℂ) * (starRingEnd ℂ) S.a = 1 := by linear_combination S.hprod
  rw [← eq_inv_of_mul_eq_one_left h]

/-- The lower composite argument, `B₃ = conj A₃` — the same expression at the
conjugate root, since `t` is real. -/
noncomputable def B3 : ℂ := (starRingEnd ℂ) S.A3

theorem B3_eq : S.B3 = (1 - (S.t : ℂ)) / (1 - (starRingEnd ℂ) S.a * (S.t : ℂ)) := by
  show (starRingEnd ℂ) ((1 - (S.t : ℂ)) / (1 - S.a * (S.t : ℂ))) = _
  simp [map_div₀, map_sub, Complex.conj_ofReal]

theorem inv_B3 :
    (1 - (starRingEnd ℂ) S.a) / (1 - (starRingEnd ℂ) S.a * (S.t : ℂ)) = S.B3⁻¹ := by
  have h := congrArg (starRingEnd ℂ) S.inv_A3
  simpa [map_div₀, map_sub, map_inv₀, Complex.conj_ofReal, SaddleRoots.B3] using h

theorem one_sub_inv_a : (1 : ℂ) - S.a⁻¹ = 1 - (starRingEnd ℂ) S.a * (S.t : ℂ) := by
  have h := congrArg (starRingEnd ℂ) S.one_sub_inv_conj
  simpa [map_sub, map_inv₀, Complex.conj_ofReal] using h

theorem norm_sq_eq : ‖S.a‖ ^ 2 * S.t = 1 := by
  have h' : Complex.normSq S.a * S.t = 1 := by exact_mod_cast S.normSq_mul
  rwa [← Complex.normSq_eq_norm_sq]

theorem norm_pos : 0 < ‖S.a‖ := norm_pos_iff.mpr S.ne_zero

theorem den_comm : (1 : ℂ) - (S.t : ℂ) * S.a = 1 - S.a * (S.t : ℂ) := by ring

theorem A3_alt : (1 - (S.t : ℂ)) / (1 - (S.t : ℂ) * S.a) = S.A3 := by
  rw [S.den_comm]; rfl

/-- The discriminant of the residual quadratic is negative — unconditionally, not
just on `(0,1)`: `3t² − 4t + 8` has discriminant `16 − 96 < 0`. -/
theorem disc_pos (t : ℝ) : 0 < 3 * t ^ 2 - 4 * t + 8 := by nlinarith [sq_nonneg (3 * t - 2)]

end SaddleRoots

/-! ### Pentagon regularity: the cut conditions, as sign conditions -/

/-- The pentagon's analytic side conditions at `w`, for a fixed `y`: all four
`x`-dependent arguments avoid both real cuts. Everything else the pentagon needs
— `w ≠ 0`, `1−w ≠ 0`, `y ≠ 0`, `1−y ≠ 0`, `1−wy ≠ 0`, and slit-plane membership
for each logarithm — is a consequence. -/
def PentagonRegular (y w : ℂ) : Prop :=
  w ∈ rogersDomain ∧ (1 - w) / (1 - w * y) ∈ rogersDomain
    ∧ (1 : ℂ) - w * y ∈ rogersDomain ∧ (1 - y) / (1 - w * y) ∈ rogersDomain

namespace PentagonRegular

variable {y w : ℂ}

theorem ne_zero (h : PentagonRegular y w) : w ≠ 0 := ne_zero_of_mem_rogersDomain h.1

theorem one_sub_ne_zero (h : PentagonRegular y w) : (1 : ℂ) - w ≠ 0 :=
  one_sub_ne_zero_of_mem_rogersDomain h.1

theorem den_ne_zero (h : PentagonRegular y w) : (1 : ℂ) - w * y ≠ 0 :=
  ne_zero_of_mem_rogersDomain h.2.2.1

theorem mul_ne_zero' (h : PentagonRegular y w) : w * y ≠ 0 := by
  have := one_sub_ne_zero_of_mem_rogersDomain h.2.2.1
  simpa using this

theorem y_ne_zero (h : PentagonRegular y w) : y ≠ 0 :=
  fun hy => h.mul_ne_zero' (by simp [hy])

theorem one_sub_y_ne_zero (h : PentagonRegular y w) : (1 : ℂ) - y ≠ 0 :=
  fun hy => ne_zero_of_mem_rogersDomain h.2.2.2 (by rw [hy]; simp)

/-- On the positive real square, every point is regular. -/
theorem of_real {x y : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    PentagonRegular (y : ℂ) (x : ℂ) := by
  obtain ⟨-, hd, hdlt, h3p, h3lt, h5p, h5lt⟩ := pentagon_args_mem_Ioo hx0 hx1 hy0 hy1
  have cD : (1 : ℂ) - (x : ℂ) * (y : ℂ) = ((1 - x * y : ℝ) : ℂ) := by push_cast; ring
  have c3 : ((1 : ℂ) - (x : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = (((1 - x) / (1 - x * y) : ℝ) : ℂ) := by push_cast; ring
  have c5 : ((1 : ℂ) - (y : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = (((1 - y) / (1 - x * y) : ℝ) : ℂ) := by push_cast; ring
  exact ⟨ofReal_mem_rogersDomain hx0 hx1, by rw [c3]; exact ofReal_mem_rogersDomain h3p h3lt,
    by rw [cD]; exact ofReal_mem_rogersDomain hd hdlt,
    by rw [c5]; exact ofReal_mem_rogersDomain h5p h5lt⟩

end PentagonRegular

/-- Non-zero imaginary part puts a point off both cuts. -/
theorem mem_rogersDomain_of_im_ne_zero {z : ℂ} (h : z.im ≠ 0) : z ∈ rogersDomain :=
  ⟨Or.inr h, Or.inl h⟩

/-- `Im(p/q) ≠ 0` from the numerator of `Complex.div_im`. -/
theorem im_div_ne_zero {p q : ℂ} (hq : q ≠ 0)
    (h : p.im * q.re - p.re * q.im ≠ 0) : (p / q).im ≠ 0 := by
  rw [Complex.div_im, div_sub_div_same]
  exact div_ne_zero h fun hc => hq (Complex.normSq_eq_zero.mp hc)

/-- `rogersDomain` is the union of two convex-joined pieces: each half-plane
glued to the strip `0 < re < 1`. -/
theorem rogersDomain_eq_union :
    rogersDomain = ({w : ℂ | 0 < w.im} ∪ {w : ℂ | 0 < w.re ∧ w.re < 1})
      ∪ ({w : ℂ | w.im < 0} ∪ {w : ℂ | 0 < w.re ∧ w.re < 1}) := by
  ext w
  simp only [rogersDomain, Set.mem_inter_iff, Complex.mem_slitPlane_iff, mem_notCut_iff,
    Set.mem_union, Set.mem_setOf_eq]
  constructor
  · rintro ⟨ha, hb⟩
    rcases eq_or_ne w.im 0 with hz | hz
    · exact Or.inl (Or.inr ⟨ha.resolve_right (not_not_intro hz),
        hb.resolve_left (not_not_intro hz)⟩)
    · rcases hz.lt_or_gt with h | h
      · exact Or.inr (Or.inl h)
      · exact Or.inl (Or.inl h)
  · rintro ((h | ⟨h, h'⟩) | (h | ⟨h, h'⟩))
    · exact ⟨Or.inr h.ne', Or.inl h.ne'⟩
    · exact ⟨Or.inl h, Or.inr h'⟩
    · exact ⟨Or.inr h.ne, Or.inl h.ne⟩
    · exact ⟨Or.inl h, Or.inr h'⟩

/-- **Every point of `rogersDomain` is regular, against a real `a ∈ (0,1)`.**

Two cases, and neither is delicate: `Im w ≠ 0` propagates to all four arguments,
and `Im w = 0` puts `w` in `(0,1)` where `PentagonRegular.of_real` applies. -/
theorem pentagonRegular_of_mem_rogersDomain {a : ℝ} (h0 : 0 < a) (h1 : a < 1)
    {w : ℂ} (hw : w ∈ rogersDomain) : PentagonRegular (a : ℂ) w := by
  rcases eq_or_ne w.im 0 with hz | hz
  · have hre : w = ((w.re : ℝ) : ℂ) := by
      apply Complex.ext <;> simp [hz]
    rw [hre]
    exact PentagonRegular.of_real (hw.1.resolve_right (not_not_intro hz))
      (hw.2.resolve_left (not_not_intro hz)) h0 h1
  · have hq : ((1 : ℂ) - w * (a : ℂ)).im = -(w.im * a) := by
      simp [Complex.sub_im, Complex.mul_im]
    have hqre : ((1 : ℂ) - w * (a : ℂ)).re = 1 - w.re * a := by
      simp [Complex.sub_re, Complex.mul_re]
    have hqim : ((1 : ℂ) - w * (a : ℂ)).im ≠ 0 := by
      rw [hq]; simpa using mul_ne_zero hz h0.ne'
    have hqne : (1 : ℂ) - w * (a : ℂ) ≠ 0 :=
      ne_zero_of_mem_rogersDomain (mem_rogersDomain_of_im_ne_zero hqim)
    have hnum3 : ((1 : ℂ) - w).im * ((1 : ℂ) - w * (a : ℂ)).re
        - ((1 : ℂ) - w).re * ((1 : ℂ) - w * (a : ℂ)).im = w.im * (a - 1) := by
      rw [hq, hqre]
      simp only [Complex.sub_im, Complex.sub_re, Complex.one_re, Complex.one_im]
      ring
    have hnum5 : ((1 : ℂ) - (a : ℂ)).im * ((1 : ℂ) - w * (a : ℂ)).re
        - ((1 : ℂ) - (a : ℂ)).re * ((1 : ℂ) - w * (a : ℂ)).im = (1 - a) * (w.im * a) := by
      rw [hq, hqre]
      simp only [Complex.sub_im, Complex.sub_re, Complex.one_re, Complex.one_im,
        Complex.ofReal_re, Complex.ofReal_im]
      ring
    exact ⟨mem_rogersDomain_of_im_ne_zero hz,
      mem_rogersDomain_of_im_ne_zero (im_div_ne_zero hqne
        (by rw [hnum3]; exact mul_ne_zero hz (sub_ne_zero.mpr h1.ne))),
      mem_rogersDomain_of_im_ne_zero hqim,
      mem_rogersDomain_of_im_ne_zero (im_div_ne_zero hqne
        (by rw [hnum5]
            exact mul_ne_zero (sub_ne_zero.mpr h1.ne') (mul_ne_zero hz h0.ne')))⟩

/-- `rogersDomain` is invariant under `z ↦ 1 − z`: the involution swaps the two
cuts `(−∞,0]` and `[1,∞)`. -/
theorem one_sub_mem_rogersDomain_iff {z : ℂ} :
    (1 : ℂ) - z ∈ rogersDomain ↔ z ∈ rogersDomain := by
  have key : (1 : ℂ) - ((1 : ℂ) - z) = z := by ring
  have h1 : z ∈ Complex.slitPlane ↔ ((1 : ℂ) - z ∈ notCut) := by
    have h := one_sub_mem_slitPlane_iff (z := (1 : ℂ) - z)
    rwa [key] at h
  constructor
  · rintro ⟨hs, hn⟩
    exact ⟨h1.mpr hn, one_sub_mem_slitPlane_iff.mp hs⟩
  · rintro ⟨hs, hn⟩
    exact ⟨one_sub_mem_slitPlane_iff.mpr hn, h1.mp hs⟩

/-- A point off the real axis has its inverse off both cuts. -/
theorem inv_mem_rogersDomain_of_im_ne_zero {z : ℂ} (h : z.im ≠ 0) : z⁻¹ ∈ rogersDomain := by
  refine mem_rogersDomain_of_im_ne_zero ?_
  rw [Complex.inv_im]
  have hz : z ≠ 0 := fun hc => h (by rw [hc]; simp)
  exact div_ne_zero (neg_ne_zero.mpr h) (fun hc => hz (Complex.normSq_eq_zero.mp hc))

namespace SaddleRoots

variable (S : SaddleRoots)

/-- `Im A₃ > 0`: positive real numerator over a denominator below the axis. -/
theorem A3_im_pos : 0 < S.A3.im := by
  have h : S.A3 = ((1 - S.t : ℝ) : ℂ) / (1 - S.a * (S.t : ℂ)) := by
    show (1 - (S.t : ℂ)) / (1 - S.a * (S.t : ℂ)) = _
    rw [S.one_sub_t_cast]
  rw [h]
  exact im_div_ofReal_pos S.one_sub_t_pos S.den_ne_zero S.den_im_neg

theorem mem_a : S.a ∈ rogersDomain := mem_rogersDomain_of_im_ne_zero (ne_of_gt S.him)

theorem mem_A3 : S.A3 ∈ rogersDomain :=
  mem_rogersDomain_of_im_ne_zero (ne_of_gt S.A3_im_pos)

theorem B3_im_neg : S.B3.im < 0 := by
  show ((starRingEnd ℂ) S.A3).im < 0
  simpa using S.A3_im_pos

theorem mem_conj_a : (starRingEnd ℂ) S.a ∈ rogersDomain :=
  mem_rogersDomain_of_im_ne_zero (by simpa using ne_of_gt S.him)

end SaddleRoots

end QOU.QBeta.FiveTwoComplexPentagon
