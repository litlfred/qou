/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic

/-!
# `QOU.StandardModel.VevResolventContraction` — the electroweak vev fixed point as a
# contraction and as a resolvent

The electroweak vev self-consistency `1/α_v = T − α_v·H·(1 − c·α_v)` of
`QOU.StandardModel.ElectroweakBringSchwingerBridge` (`IsElectroweakVevFixedPointP`), with
`T = T_EW`, `H = [2]_q/(8p)` and, in the corpus, `c = h² = ewLoopContraction q`,
`h = q − q⁻¹` (owner ruling 2026-12-18), read three ways. The statements are generic in
`T, H, c`; nothing here uses a measured value. Audit:
`docs/audits/2026-12-18-ew-vev-attack.md` (slot "self-consistency κ").

Ring-first (`qou-lean-rules` §7c): everything is over a strictly ordered commutative ring `K`.
The vev map `F(α) = 1/(T − αH(1 − cα))` enters as any function `F` with `F x · D x = 1` on the
interval (over a field, `F = 1/D`), and `x ≤ 2/T` is written `x·T ≤ 2`.

Human-readable statements (`D T H c x = T − x·H·(1 − c·x)`, interval `I = {x | 0 ≤ x, x·T ≤ 2}`,
hypotheses `T > 0`, `H, c ≥ 0`, `4H ≤ T²`, `2c ≤ T`):
* (C1) `D_ge` : on `I`, `T ≤ 2·D x`.
* (C2) `F_mapsTo` : `F` maps `I` into `{x | 1 ≤ T·x, x·T ≤ 2}`.
* (C3) `F_lipschitz` : `T²·|F x − F y| ≤ 4H·|x − y|` on `I` (Lipschitz constant `4H/T²`).
* (C4) `iterate_error` : `T^{2n}·|Fⁿ x₀ − α*| ≤ (4H)ⁿ·|x₀ − α*|` for a fixed point `α* ∈ I`.
       Since the constant `4H/T²` is proportional to `H` (the loop factor), the `n`-th iterate is
       exact through order `H^{n−1}`: iteration is the loop expansion.
* (C5) `fixedPoint_unique` : with `4H < T²` the fixed point in `I` is unique.
* (R1) `fixedPoint_iff_Rtransform` : `a⁻¹ = T − aH(1 − ca)` iff `T = a⁻¹ + R(a)` with
       `R(w) = H·w − c·H·w²` (Voiculescu R-transform with free cumulants `κ₂ = H`, `κ₃ = −cH`).
* (R2) `semicircle_resolvent_root` : for `c = 0`, `a = 2/(T + s)` with `s² = T² − 4H` solves
       `H a² − T a + 1 = 0`; it is the Stieltjes transform of the semicircle of variance `H` at
       the real point `T`, and `4H < T²` says `T` lies outside the support `[−2√H, 2√H]`.
* (L1) `loopCount_cubic`, `loopCount_quartic` : a connected 1PI two-point graph with only cubic
       vertices has `V = 2L`; with only quartic vertices `V = L` (Euler: `L = I − V + 1`).
       So a term linear in a Yukawa vertex coupling `y` is not a one-loop self-energy.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VevResolventContraction

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Denominator of the vev map. -/
def D (T H c x : K) : K := T - x * H * (1 - c * x)

theorem D_ge (T H c x : K) (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c) (h4 : 4 * H ≤ T ^ 2)
    (hx0 : 0 ≤ x) (hx1 : x * T ≤ 2) : T ≤ 2 * D T H c x := by
  unfold D
  have h1 : x * H * T ≤ 2 * H := by nlinarith
  have h2 : 2 * (x * H) ≤ T := by
    by_contra hcon
    push_neg at hcon
    have : T * T < 2 * (x * H) * T := mul_lt_mul_of_pos_right hcon hT
    nlinarith
  have h3 : 0 ≤ c * x * x * H := by positivity
  nlinarith

theorem D_le (T H c x : K) (hH : 0 ≤ H) (hx0 : 0 ≤ x) (hcx : c * x ≤ 1) :
    D T H c x ≤ T := by
  unfold D
  have : 0 ≤ x * H * (1 - c * x) := mul_nonneg (mul_nonneg hx0 hH) (by linarith)
  linarith

theorem cx_le_one (T c x : K) (hc2 : 2 * c ≤ T) (_hc : 0 ≤ c)
    (hx0 : 0 ≤ x) (hx1 : x * T ≤ 2) : c * x ≤ 1 := by
  nlinarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem D_sub (T H c x y : K) :
    D T H c y - D T H c x = H * (x - y) * (1 - c * (x + y)) := by
  unfold D; ring

/-- (C2) `F` maps the interval into `[1/T, 2/T]`. -/
theorem F_mapsTo (F : K → K) (T H c x : K) (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c)
    (h4 : 4 * H ≤ T ^ 2) (hc2 : 2 * c ≤ T) (hx0 : 0 ≤ x) (hx1 : x * T ≤ 2)
    (hF : F x * D T H c x = 1) :
    1 ≤ T * F x ∧ F x * T ≤ 2 := by
  have hDl := D_ge T H c x hT hH hc h4 hx0 hx1
  have hDu := D_le T H c x hH hx0 (cx_le_one T c x hc2 hc hx0 hx1)
  have hDpos : 0 < D T H c x := by linarith
  have hFpos : 0 < F x := by
    by_contra hle
    push_neg at hle
    have : F x * D T H c x ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hDpos.le
    linarith
  constructor
  · nlinarith
  · nlinarith

/-- (C3) Contraction: `T²·|F x − F y| ≤ 4H·|x − y|` on the interval. -/
theorem F_lipschitz (F : K → K) (T H c x y : K) (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c)
    (h4 : 4 * H ≤ T ^ 2) (hc2 : 2 * c ≤ T)
    (hx0 : 0 ≤ x) (hx1 : x * T ≤ 2) (hy0 : 0 ≤ y) (hy1 : y * T ≤ 2)
    (hFx : F x * D T H c x = 1) (hFy : F y * D T H c y = 1) :
    T ^ 2 * |F x - F y| ≤ 4 * H * |x - y| := by
  obtain ⟨hx1', hx2'⟩ := F_mapsTo F T H c x hT hH hc h4 hc2 hx0 hx1 hFx
  obtain ⟨hy1', hy2'⟩ := F_mapsTo F T H c y hT hH hc h4 hc2 hy0 hy1 hFy
  have hTFx : T * F x ≤ 2 := by linarith [mul_comm (F x) T]
  have hTFy : T * F y ≤ 2 := by linarith [mul_comm (F y) T]
  have hFx0 : 0 ≤ F x := by
    by_contra hneg; push_neg at hneg
    have : T * F x < 0 := mul_neg_of_pos_of_neg hT hneg
    linarith
  have hFy0 : 0 ≤ F y := by
    by_contra hneg; push_neg at hneg
    have : T * F y < 0 := mul_neg_of_pos_of_neg hT hneg
    linarith
  have hdiff : F x - F y = F x * F y * (H * (x - y) * (1 - c * (x + y))) := by
    have e := D_sub T H c x y
    linear_combination (F x * F y) * e + F y * hFx - F x * hFy
  have hcx := cx_le_one T c x hc2 hc hx0 hx1
  have hcy := cx_le_one T c y hc2 hc hy0 hy1
  have hk : |1 - c * (x + y)| ≤ 1 := by
    have e1 : c * (x + y) = c * x + c * y := by ring
    have p1 := mul_nonneg hc hx0
    have p2 := mul_nonneg hc hy0
    rw [abs_le, e1]; constructor <;> linarith
  have hTF : T ^ 2 * (F x * F y) ≤ 4 := by
    have h1 : (T * F x) * (T * F y) ≤ 2 * 2 :=
      mul_le_mul hTFx hTFy (mul_nonneg hT.le hFy0) (by norm_num)
    have e2 : T ^ 2 * (F x * F y) = (T * F x) * (T * F y) := by ring
    rw [e2]; linarith
  have hprod0 : 0 ≤ F x * F y := mul_nonneg hFx0 hFy0
  have habs : |F x - F y| = F x * F y * (H * |x - y| * |1 - c * (x + y)|) := by
    rw [hdiff, abs_mul, abs_mul, abs_mul, abs_mul, abs_of_nonneg hFx0, abs_of_nonneg hFy0,
      abs_of_nonneg hH]
  rw [habs]
  have hxy0 : 0 ≤ |x - y| := abs_nonneg _
  have hk0 : 0 ≤ |1 - c * (x + y)| := abs_nonneg _
  calc T ^ 2 * (F x * F y * (H * |x - y| * |1 - c * (x + y)|))
      = (T ^ 2 * (F x * F y)) * (H * |x - y|) * |1 - c * (x + y)| := by ring
    _ ≤ (T ^ 2 * (F x * F y)) * (H * |x - y|) * 1 := by
        apply mul_le_mul_of_nonneg_left hk
        exact mul_nonneg (by positivity) (mul_nonneg hH hxy0)
    _ ≤ 4 * (H * |x - y|) * 1 := by
        have := mul_le_mul_of_nonneg_right hTF (mul_nonneg hH hxy0)
        linarith
    _ = 4 * H * |x - y| := by ring

/-- (C4) Error of the iterates (loop expansion): `T^{2n}·|Fⁿ x₀ − α*| ≤ (4H)ⁿ·|x₀ − α*|`. -/
theorem iterate_error (F : K → K) (T H c a x0 : K) (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c)
    (h4 : 4 * H ≤ T ^ 2) (hc2 : 2 * c ≤ T)
    (hF : ∀ x, 0 ≤ x → x * T ≤ 2 → F x * D T H c x = 1)
    (ha0 : 0 ≤ a) (ha1 : a * T ≤ 2) (hfix : F a = a)
    (hx0 : 0 ≤ x0) (hx1 : x0 * T ≤ 2) (n : ℕ) :
    T ^ (2 * n) * |F^[n] x0 - a| ≤ (4 * H) ^ n * |x0 - a| := by
  have hinv : ∀ m : ℕ, 0 ≤ F^[m] x0 ∧ F^[m] x0 * T ≤ 2 := by
    intro m
    induction m with
    | zero => exact ⟨hx0, hx1⟩
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      have := F_mapsTo F T H c _ hT hH hc h4 hc2 ih.1 ih.2 (hF _ ih.1 ih.2)
      exact ⟨by nlinarith, this.2⟩
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    have hl := F_lipschitz F T H c (F^[k] x0) a hT hH hc h4 hc2 (hinv k).1 (hinv k).2 ha0 ha1
      (hF _ (hinv k).1 (hinv k).2) (hF a ha0 ha1)
    rw [hfix] at hl
    have hT2 : 0 ≤ T ^ (2 * k) := by positivity
    have h4H : 0 ≤ 4 * H := by positivity
    calc T ^ (2 * (k + 1)) * |F (F^[k] x0) - a|
        = T ^ (2 * k) * (T ^ 2 * |F (F^[k] x0) - a|) := by ring
      _ ≤ T ^ (2 * k) * (4 * H * |F^[k] x0 - a|) := mul_le_mul_of_nonneg_left hl hT2
      _ = 4 * H * (T ^ (2 * k) * |F^[k] x0 - a|) := by ring
      _ ≤ 4 * H * ((4 * H) ^ k * |x0 - a|) := mul_le_mul_of_nonneg_left ih h4H
      _ = (4 * H) ^ (k + 1) * |x0 - a| := by ring

/-- (C5) Uniqueness of the fixed point on the interval when `4H < T²`. -/
theorem fixedPoint_unique (F : K → K) (T H c a b : K) (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c)
    (h4 : 4 * H < T ^ 2) (hc2 : 2 * c ≤ T)
    (ha0 : 0 ≤ a) (ha1 : a * T ≤ 2) (hb0 : 0 ≤ b) (hb1 : b * T ≤ 2)
    (hFa : F a * D T H c a = 1) (hFb : F b * D T H c b = 1)
    (hfa : F a = a) (hfb : F b = b) : a = b := by
  have hl := F_lipschitz F T H c a b hT hH hc h4.le hc2 ha0 ha1 hb0 hb1 hFa hFb
  rw [hfa, hfb] at hl
  by_contra hne
  have hpos : 0 < |a - b| := abs_pos.mpr (sub_ne_zero.mpr hne)
  have : 4 * H * |a - b| < T ^ 2 * |a - b| := mul_lt_mul_of_pos_right h4 hpos
  linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- (R1) Fixed point ⇔ R-transform form with free cumulants `κ₂ = H`, `κ₃ = −cH`
(`ainv` stands for `a⁻¹`). -/
theorem fixedPoint_iff_Rtransform (T H c a ainv : K) :
    ainv = T - a * H * (1 - c * a) ↔ T = ainv + (H * a - c * H * a ^ 2) := by
  constructor <;> intro h <;> linear_combination (-1 : K) * h

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- (R2) For `c = 0` the small root is the semicircle resolvent `2/(T + s)`, `s² = T² − 4H`
(`w` stands for `(T + s)⁻¹`). -/
theorem semicircle_resolvent_root (T H s w : K) (hs : s ^ 2 = T ^ 2 - 4 * H)
    (hw : (T + s) * w = 1) : H * (2 * w) ^ 2 - T * (2 * w) + 1 = 0 := by
  linear_combination w ^ 2 * hs + (-(T + s) * w - 1 + 2 * T * w) * hw

/-- (L1) Loop counting, cubic vertices, two external legs: `3V = 2I + 2`, `L = I − V + 1` ⇒ `V = 2L`. -/
theorem loopCount_cubic (V I L : ℤ) (h3 : 3 * V = 2 * I + 2) (hL : L = I - V + 1) :
    V = 2 * L := by omega

/-- (L1) Quartic vertices: `4V = 2I + 2` ⇒ `V = L`. -/
theorem loopCount_quartic (V I L : ℤ) (h4 : 4 * V = 2 * I + 2) (hL : L = I - V + 1) :
    V = L := by omega

end QOU.StandardModel.VevResolventContraction
