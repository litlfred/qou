import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Core.QStep

/-!
# Algebraic Core of the Stokes–Jacobian `1/12` Squeeze, Cancellation, & `Â²` Factorisation

Pure `[Field K]` / `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` algebra (`0` `ℝ` imports):

1. `taylor4`: degree-4 Taylor polynomial `x + x²/2 + x³/6 + x⁴/24` over `[Field K]`.
2. `key_identity_alg` & `numerator_expand`: exact rational decomposition of
   `E / x² − 1 / (1 − E⁻¹)² − 1 / 12` with manifestly non-negative polynomial numerator.
3. `stokesJacobian_sub_hbar_bounds_alg`: over any ordered field `K`, for `x > 0` and any `E : K`
   whose degree-4 Taylor remainder `t = E − 1 − taylor4 x` satisfies `0 ≤ t`,
   `1 / 12 ≤ E / x² − 1 / (1 − E⁻¹)²`, and if `x ≤ 1 / 2` and `t ≤ x⁵ / 100`, also
   `≤ 1 / 12 + x / 4`.
4. `mass_ratio_eq_volume_ratio`: common-prefactor cancellation over a commutative ring.
5. `inv_one_sub_sq_eq_ahat_sq_alg`: algebraic `Â²` identity
   `1 / (1 − (u⁻¹)²)² = (u² / t²) · ((t / 2) / ((u − u⁻¹) / 2))²` over a commutative ring,
   with `Ring.inverse` and unit hypotheses. `hbarQAlg` is also over a commutative ring.

Items 1–3 stay over an ordered field: the squeeze is rational analysis with numerals
such as `1/12` and `1/1152`, and it is instantiated only at `ℝ`.

The analytic `Real.exp` / `Real.log` / `HasDerivAt` / `Tendsto` / `HasSum` instantiation lives in
`QOU.Transcendental.Observations.ConnectorStokesJacobianReal`.
-/

namespace QOU.Observations.ConnectorStokesJacobian

/-- Algebraic backward `q`-step `ℏ_q = 1 − q⁻¹` over a commutative ring (`q⁻¹ = Ring.inverse q`). -/
noncomputable def hbarQAlg {K : Type*} [CommRing K] (q : K) : K :=
  QStep.stepBwd (Ring.inverse q)

/-- Over a field, `ℏ_q = 1 − 1/q`. -/
theorem hbarQAlg_eq_one_sub_div {K : Type*} [Field K] (q : K) : hbarQAlg q = 1 - 1 / q := by
  simp [hbarQAlg, QStep.stepBwd, Ring.inverse_eq_inv']

/-- `Ring.inverse a = b` once `a * b = 1`. -/
private lemma inv_eq {R : Type*} [CommRing R] {a b : R} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Rˣ)

/-- Degree-4 Taylor polynomial of `eˣ − 1` over `[Field K]`. -/
def taylor4 {K : Type*} [Field K] (x : K) : K :=
  x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24

/-- Exact rational numerator identity over `[Field K] [CharZero K]`:
`E / x² − 1 / (1 − E⁻¹)² − 1 / 12 = N / (12 x² (E − 1)²)`. -/
theorem key_identity_alg {K : Type*} [Field K] [CharZero K] {E x : K}
    (hE0 : E ≠ 0) (hE1 : E - 1 ≠ 0) (hx : x ≠ 0) :
    E / x ^ 2 - 1 / (1 - E⁻¹) ^ 2 - 1 / 12 =
      (12 * E * ((E - 1) ^ 2 - x ^ 2 * E) - x ^ 2 * (E - 1) ^ 2) /
        (12 * x ^ 2 * (E - 1) ^ 2) := by
  have hE2 : 1 - E⁻¹ ≠ 0 := by
    intro h
    apply hE1
    linear_combination E * h + mul_inv_cancel₀ hE0
  have h12 : (12 : K) ≠ 0 := by norm_num
  have hk : 1 / (1 - E⁻¹) ^ 2 = E ^ 2 / (E - 1) ^ 2 := by
    rw [show 1 - E⁻¹ = (E - 1) / E by
      rw [eq_div_iff hE0]; linear_combination (-1 : K) * mul_inv_cancel₀ hE0, div_pow, one_div_div]
  have hx2 := pow_ne_zero 2 hx
  have hE2' := pow_ne_zero 2 hE1
  rw [hk, div_sub_div _ _ hx2 hE2', div_sub_div _ _ (mul_ne_zero hx2 hE2') h12,
    div_eq_div_iff (mul_ne_zero (mul_ne_zero hx2 hE2') h12) (mul_ne_zero (mul_ne_zero h12 hx2) hE2')]
  ring

/-- Explicit 22-term polynomial numerator of `E / x² − 1 / (1 − E⁻¹)² − 1 / 12` in `x` and
`t = E − 1 − taylor4 x`, with every coefficient strictly positive. -/
def stokesNumerator {K : Type*} [Field K] (x t : K) : K :=
  12*t^3 + 3*t^2*x^4/2 + 6*t^2*x^3 + 5*t^2*x^2 + 36*t^2*x + 12*t^2 + t*x^8/16
    + t*x^7/2 + 17*t*x^6/12 + 14*t*x^5/3 + 9*t*x^4 + 14*t*x^3 + 24*t*x^2 + 24*t*x
    + x^12/1152 + x^11/96 + 29*x^10/576 + 3*x^9/16 + 71*x^8/144 + 11*x^7/12
    + 5*x^6/4 + x^5

/-- Scaled Stokes numerator `stokesNumerator x (s * x⁵) / x⁵`. -/
def stokesScaledPoly {K : Type*} [Field K] (x s : K) : K :=
  12*s^3*x^10 + 3*s^2*x^9/2 + 6*s^2*x^8 + 5*s^2*x^7 + 36*s^2*x^6 + 12*s^2*x^5
    + s*x^8/16 + s*x^7/2 + 17*s*x^6/12 + 14*s*x^5/3 + 9*s*x^4 + 14*s*x^3 + 24*s*x^2
    + 24*s*x + x^7/1152 + x^6/96 + 29*x^5/576 + 3*x^4/16 + 71*x^3/144 + 11*x^2/12
    + 5*x/4 + 1

/-- Expansion of the Stokes–Jacobian numerator in `x` and Taylor remainder `t = E − 1 − taylor4 x`,
with every coefficient strictly positive. -/
theorem numerator_expand {K : Type*} [Field K] [CharZero K] (x t : K) :
    (12 * (1 + taylor4 x + t) * ((taylor4 x + t) ^ 2 - x ^ 2 * (1 + taylor4 x + t))
        - x ^ 2 * (taylor4 x + t) ^ 2) = stokesNumerator x t := by
  unfold taylor4 stokesNumerator; ring

private lemma stokesNumerator_nonneg {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {x t : K} (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ stokesNumerator x t := by
  unfold stokesNumerator; positivity

private lemma stokesNumerator_scale {K : Type*} [Field K] [CharZero K] (x s : K) :
    stokesNumerator x (s * x ^ 5) = x ^ 5 * stokesScaledPoly x s := by
  unfold stokesNumerator stokesScaledPoly; ring

private lemma s_monom_le {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {s x : K} (hs0 : 0 ≤ s) (hs1 : s ≤ 1 / 100) (hx0 : 0 ≤ x) (hx2 : x ≤ 1 / 2)
    {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) :
    s ^ a * x ^ b ≤ 1 / 200 := by
  have hs_le : s ^ a ≤ 1 / 100 :=
    (pow_le_of_le_one hs0 (by linarith) ha).trans hs1
  have hx_le : x ^ b ≤ 1 / 2 :=
    (pow_le_of_le_one hx0 (by linarith) hb).trans hx2
  calc s ^ a * x ^ b ≤ (1 / 100 : K) * (1 / 2 : K) :=
        mul_le_mul hs_le hx_le (pow_nonneg hx0 b) (by norm_num)
    _ = 1 / 200 := by norm_num

private lemma x_monom_le {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {x : K} (hx0 : 0 ≤ x) (hx2 : x ≤ 1 / 2) {b : ℕ} (hb : 2 ≤ b) :
    x ^ b ≤ 1 / 4 := by
  obtain ⟨k, rfl⟩ : ∃ k, b = 2 + k := ⟨b - 2, by omega⟩
  have hxk : x ^ k ≤ 1 := pow_le_one₀ hx0 (by linarith)
  have hx_sq : x ^ 2 ≤ 1 / 4 := by
    calc x ^ 2 = x * x := sq x
      _ ≤ (1 / 2 : K) * (1 / 2 : K) := mul_le_mul hx2 hx2 hx0 (by norm_num)
      _ = 1 / 4 := by norm_num
  calc x ^ (2 + k) = x ^ 2 * x ^ k := pow_add x 2 k
    _ ≤ (1 / 4 : K) * 1 := mul_le_mul hx_sq hxk (pow_nonneg hx0 k) (by norm_num)
    _ = 1 / 4 := mul_one _

private lemma stokesScaledPoly_le_three {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {x s : K} (hx0 : 0 ≤ x) (hx2 : x ≤ 1 / 2)
    (hs0 : 0 ≤ s) (hs1 : s ≤ 1 / 100) :
    stokesScaledPoly x s ≤ 3 := by
  unfold stokesScaledPoly
  have b1 := s_monom_le hs0 hs1 hx0 hx2 (a := 3) (b := 10) (by decide) (by decide)
  have b2 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 9) (by decide) (by decide)
  have b3 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 8) (by decide) (by decide)
  have b4 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 7) (by decide) (by decide)
  have b5 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 6) (by decide) (by decide)
  have b6 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 5) (by decide) (by decide)
  have b7 : s * x ^ 8 ≤ 1 / 200 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 8) (by decide) (by decide)
  have b8 : s * x ^ 7 ≤ 1 / 200 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 7) (by decide) (by decide)
  have b9 : s * x ^ 6 ≤ 1 / 200 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 6) (by decide) (by decide)
  have b10 : s * x ^ 5 ≤ 1 / 200 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 5) (by decide) (by decide)
  have b11 : s * x ^ 4 ≤ 1 / 200 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 4) (by decide) (by decide)
  have b12 : s * x ^ 3 ≤ 1 / 200 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 3) (by decide) (by decide)
  have b13 : s * x ^ 2 ≤ 1 / 200 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 2) (by decide) (by decide)
  have b14 : s * x ≤ 1 / 200 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 1) (by decide) (by decide)
  have c7 := x_monom_le hx0 hx2 (b := 7) (by decide)
  have c6 := x_monom_le hx0 hx2 (b := 6) (by decide)
  have c5 := x_monom_le hx0 hx2 (b := 5) (by decide)
  have c4 := x_monom_le hx0 hx2 (b := 4) (by decide)
  have c3 := x_monom_le hx0 hx2 (b := 3) (by decide)
  have c2 := x_monom_le hx0 hx2 (b := 2) (by decide)
  linarith

/-- **Ordered-Field Two-Sided `1/12` Squeeze (`0` `ℝ`):** for `x > 0` and `0 ≤ E − 1 − taylor4 x`,
`1 / 12 ≤ E / x² − 1 / (1 − E⁻¹)²`; if also `E − 1 − taylor4 x ≤ x⁵ / 100` when `x ≤ 1 / 2`, then
`E / x² − 1 / (1 − E⁻¹)² ≤ 1 / 12 + x / 4`. -/
theorem stokesJacobian_sub_hbar_bounds_alg {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {E x : K} (hx : 0 < x)
    (ht0_in : 0 ≤ E - 1 - taylor4 x)
    (ht1_in : x ≤ 1 / 2 → E - 1 - taylor4 x ≤ x ^ 5 / 100) :
    1 / 12 ≤ E / x ^ 2 - 1 / (1 - E⁻¹) ^ 2 ∧
      (x ≤ 1 / 2 → E / x ^ 2 - 1 / (1 - E⁻¹) ^ 2 ≤ 1 / 12 + x / 4) := by
  obtain ⟨t, ht⟩ : ∃ t : K, t = E - 1 - taylor4 x := ⟨_, rfl⟩
  have ht0 : 0 ≤ t := ht ▸ ht0_in
  have hEt : E = 1 + taylor4 x + t := by rw [ht]; ring
  have hu : E - 1 = taylor4 x + t := by rw [hEt]; ring
  have hux : x ≤ taylor4 x + t := by
    have : (0 : K) ≤ x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 := by positivity
    unfold taylor4; linarith
  have hux0 : 0 < taylor4 x + t := lt_of_lt_of_le hx hux
  have hE1_pos : 0 < E - 1 := by rwa [hu]
  have hE_pos : 0 < E := by linarith
  have hkey := key_identity_alg hE_pos.ne' hE1_pos.ne' hx.ne'
  rw [hu] at hkey
  rw [hEt] at hkey ⊢
  rw [numerator_expand] at hkey
  have hden : 0 < 12 * x ^ 2 * (taylor4 x + t) ^ 2 := by positivity
  constructor
  · have hN := stokesNumerator_nonneg hx.le ht0
    have := div_nonneg hN hden.le
    linarith
  · intro hx2
    have ht1 : t ≤ x ^ 5 / 100 := ht ▸ ht1_in hx2
    obtain ⟨s, hs⟩ : ∃ s : K, s = t / x ^ 5 := ⟨_, rfl⟩
    have hx5 : 0 < x ^ 5 := by positivity
    have hts : t = s * x ^ 5 := by rw [hs, div_mul_cancel₀ _ hx5.ne']
    have hs0 : 0 ≤ s := hs ▸ div_nonneg ht0 hx5.le
    have hs1 : s ≤ 1 / 100 := by
      rw [hs, div_le_iff₀ hx5]; linarith
    have hR := stokesScaledPoly_le_three hx.le hx2 hs0 hs1
    have hNle : stokesNumerator x t ≤ 3 * x ^ 5 := by
      rw [hts, stokesNumerator_scale]
      exact (mul_le_mul_of_nonneg_left hR hx5.le).trans_eq (mul_comm _ _)
    have hden' : 12 * x ^ 4 ≤ 12 * x ^ 2 * (taylor4 x + t) ^ 2 := by
      have h2 : x ^ 2 ≤ (taylor4 x + t) ^ 2 := pow_le_pow_left₀ hx.le hux 2
      have hx2_nn : (0 : K) ≤ 12 * x ^ 2 := mul_nonneg (by norm_num) (sq_nonneg x)
      calc 12 * x ^ 4 = 12 * x ^ 2 * x ^ 2 := by ring
        _ ≤ 12 * x ^ 2 * (taylor4 x + t) ^ 2 := mul_le_mul_of_nonneg_left h2 hx2_nn
    have hq : stokesNumerator x t / (12 * x ^ 2 * (taylor4 x + t) ^ 2) ≤ x / 4 := by
      rw [div_le_iff₀ hden]
      refine hNle.trans ?_
      have hx4' : (0 : K) ≤ x / 4 := div_nonneg hx.le (by norm_num)
      calc 3 * x ^ 5 = x / 4 * (12 * x ^ 4) := by ring
        _ ≤ x / 4 * (12 * x ^ 2 * (taylor4 x + t) ^ 2) :=
          mul_le_mul_of_nonneg_left hden' hx4'
    rw [← sub_le_iff_le_add', hkey]
    exact hq

/-- **Cancellation.** If `m K = S K · F` for every hyperbolic `K`, with a common unit `F`,
then for hyperbolic `a, b` the mass ratio is the `S`-ratio; `F` drops out. -/
theorem mass_ratio_eq_volume_ratio {K ι : Type*} [CommRing K]
    (hyperbolic : ι → Prop) (m S : ι → K) (F : K) (hF : IsUnit F)
    (hm : ∀ k, hyperbolic k → m k = S k * F) {a b : ι}
    (ha : hyperbolic a) (hb : hyperbolic b) :
    m a * Ring.inverse (m b) = S a * Ring.inverse (S b) := by
  rw [hm a ha, hm b hb, Ring.mul_inverse_rev]
  linear_combination S a * Ring.inverse (S b) * Ring.mul_inverse_cancel F hF

/-- **Algebraic `Â²` identity (`4 sinh²(t/2) = eᵗ (1 − e⁻ᵗ)²` over a commutative ring):**
with `u` standing for `e^{t/2}`, `1 / (1 − (u⁻¹)²)² = (u² / t²) · ((t / 2) / ((u − u⁻¹) / 2))²`,
every inverse being `Ring.inverse`. -/
theorem inv_one_sub_sq_eq_ahat_sq_alg {K : Type*} [CommRing K] {u t : K}
    (hu : IsUnit u) (ht : IsUnit t) (h2 : IsUnit (2 : K))
    (hdiff : IsUnit (u - Ring.inverse u)) :
    Ring.inverse ((1 - Ring.inverse u ^ 2) ^ 2)
      = (u ^ 2 * Ring.inverse (t ^ 2))
        * ((t * Ring.inverse 2) * Ring.inverse ((u - Ring.inverse u) * Ring.inverse 2)) ^ 2 := by
  have hu' := Ring.mul_inverse_cancel u hu
  have ht' := Ring.mul_inverse_cancel t ht
  have h2' := Ring.mul_inverse_cancel _ h2
  have hd' := Ring.mul_inverse_cancel _ hdiff
  rw [← Ring.inverse_pow t 2]
  set ui := Ring.inverse u
  set ti := Ring.inverse t
  set i2 := Ring.inverse (2 : K)
  set di := Ring.inverse (u - ui)
  clear_value ui ti i2 di
  rw [inv_eq (b := (u * di) ^ 2) (by
        linear_combination (u * (1 - ui ^ 2) * di + 1) * hd'
          - (u * (1 - ui ^ 2) * di + 1) * ui * di * hu'),
      inv_eq (b := di * 2) (by linear_combination di * (u - ui) * h2' + hd')]
  linear_combination (-4 * di ^ 2 * i2 ^ 2 * u ^ 2 * (t * ti + 1)) * ht'
    + (-di ^ 2 * u ^ 2 * (2 * i2 + 1)) * h2'

end QOU.Observations.ConnectorStokesJacobian
