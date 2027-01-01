import Mathlib.Tactic
import QOU.MassTheory.LeptonBundleNahmTauR6L

/-!
# Which root of the `R⁶L` quartic is the complete structure (bean qou-sdx4)

`LeptonBundleNahmTauR6L` solves the Nahm equations of the ruled τ word `σ₀⁶σ₁⁻¹ ↦ R⁶L`
in the quartic field `ℚ(s)`, `3s⁴ − 13s³ + 25s² − 22s + 8 = 0`. Which root is the complete
structure (every shape in the upper half-plane) had been identified only by a probe. This
file proves the choice, given the real root `a` of a resolvent sextic in a rational cut;
`QOU.Transcendental.MassTheory.LeptonBundleNahmTauSelector` supplies that root and
`Im s` (the one archimedean step).

The quartic has Galois group `S₄`, so it has no factor over a quadratic field. It does
split into two quadratics over the sextic field of `a = s + s̄`:

* `a` is a root of `R a = 27a⁶ − 351a⁵ + 1971a⁴ − 6097a³ + 10895a² − 10595a + 4346`
  (the resolvent of sums of two roots);
* given `R a = 0`, `3s⁴ − 13s³ + 25s² − 22s + 8 = 3 (s² − a s + b(a)) (s² − a' s + b'(a))`
  with `a' = 13/3 − a` and `b, b'` the quintics `tauQb`, `tauQb'` (`tauQuartic_factor`);
* modulo the first factor each shape is `u(a) + v(a)·s` (`tauA_eq_of_quad1` and
  companions), so its imaginary part is `v(a)·Im s`;
* on the cut `16245948 ≤ 10⁷·a ≤ 16245949`: `v_A, v_B, v_C > 0` on the first factor,
  `v_A < 0` on the second, and the first factor has negative discriminant (the `_num_`
  lemmas, over any ordered commutative ring, by `linarith` on the expansion in
  `t = 10⁷·a − 16245948 ∈ [0, 1]`);
* hence (`tau_selector`) for real `a` in the cut with `R a = 0` and `y > 0`,
  `y² = b(a) − a²/4`, the root `a/2 + i·y` is the only root of the quartic with
  `Im s, Im t_A, Im t_B, Im t_C > 0`.

Every step is a polynomial identity or a sign of a polynomial on a rational interval.
Nothing numeric is used.

The field binder of the first section is needed because the shapes `tauA`, `tauB`, `tauC`
of `LeptonBundleNahmTauR6L` are defined over a field (coefficients `3/2`, `3/4`, …).
-/

namespace QOU.Archimedean.LeptonBundleNahm

section Algebra
variable {F : Type*} [Field F] [CharZero F]

private noncomputable abbrev u2F : Fˣ := Units.mk0 (2 : F) two_ne_zero

private theorem u2F_inv_val : (((u2F (F := F))⁻¹ : Fˣ) : F) = (1 / 2 : F) := by
  simp [u2F, one_div]

/-- The `R⁶L` quartic. -/
def tauQuartic (s : F) : F := 3 * s ^ 4 - 13 * s ^ 3 + 25 * s ^ 2 - 22 * s + 8

/-- The resolvent sextic: `a = s + s̄` for a pair of conjugate roots. -/
def tauSextic (a : F) : F :=
  27 * a ^ 6 - 351 * a ^ 5 + 1971 * a ^ 4 - 6097 * a ^ 3 + 10895 * a ^ 2 - 10595 * a + 4346

/-- `b(a) = s · s̄` on the first factor. -/
def tauQb (a : F) : F := (108 / 119 : F) * a ^ 5 + (-1170 / 119 : F) * a ^ 4 + (5349 / 119 : F) * a ^ 3 + (-12739 / 119 : F) * a ^ 2 + (15721 / 119 : F) * a ^ 1 + (-7822 / 119 : F)

/-- `b'(a)` on the second factor. -/
def tauQb' (a : F) : F := (-108 / 119 : F) * a ^ 5 + (1170 / 119 : F) * a ^ 4 + (-5349 / 119 : F) * a ^ 3 + (12858 / 119 : F) * a ^ 2 + (-48710 / 357 : F) * a ^ 1 + (26441 / 357 : F)

/-- First quadratic factor `s² − a s + b(a)`. -/
def tauQuad1 (a s : F) : F := s ^ 2 - a * s + tauQb a

/-- Second quadratic factor `s² − (13/3 − a) s + b'(a)`. -/
def tauQuad2 (a s : F) : F := s ^ 2 - (13 / 3 - a) * s + tauQb' a

/-- `b(a) − a²/4`: minus a quarter of the discriminant of the first factor. -/
def tauQ1Disc (a : F) : F := tauQb a - a ^ 2 / 4

/-- **The quartic splits** over the sextic field. -/
theorem tauQuartic_factor {a : F} (hR : tauSextic a = 0) (s : F) :
    tauQuartic s = 3 * tauQuad1 a s * tauQuad2 a s := by
  simp only [tauQuartic, tauQuad1, tauQuad2, tauQb, tauQb', tauSextic] at *
  linear_combination ((1296 / 14161 : F) * a ^ 4 + (-11232 / 14161 : F) * a ^ 3 + (39852 / 14161 : F) * a ^ 2 + (-67236 / 14161 : F) * a ^ 1 + (-24 / 119 : F) * s ^ 1 + (47615 / 14161 : F)) * hR

/-- `u` of `tauA` modulo factor 1. -/
def tauAU1 (a : F) : F := (27 / 17 : F) * a ^ 5 + (-585 / 34 : F) * a ^ 4 + (2649 / 34 : F) * a ^ 3 + (-6259 / 34 : F) * a ^ 2 + (3824 / 17 : F) * a ^ 1 + (-3775 / 34 : F)

/-- `v` of `tauA` modulo factor 1: `Im tauA = v · Im s` on a root. -/
def tauAV1 (a : F) : F := (-162 / 119 : F) * a ^ 5 + (1755 / 119 : F) * a ^ 4 + (-16047 / 238 : F) * a ^ 3 + (19287 / 119 : F) * a ^ 2 + (-48353 / 238 : F) * a ^ 1 + (12447 / 119 : F)

theorem tauA_eq_of_quad1 {a s : F} (hR : tauSextic a = 0) (hq : tauQuad1 a s = 0) :
    tauA u2F s = tauAU1 a + tauAV1 a * s := by
  simp only [tauA, u2F_inv_val, tauAU1, tauAV1, tauQuad1, tauQb, tauSextic] at *
  linear_combination ((3 / 2 : F) * a ^ 1 + (3 / 2 : F) * s ^ 1 + (-5 : F)) * hq + ((-6 / 119 : F)) * hR

/-- `u` of `tauB` modulo factor 1. -/
def tauBU1 (a : F) : F := (27 / 238 : F) * a ^ 5 + (-585 / 476 : F) * a ^ 4 + (624 / 119 : F) * a ^ 3 + (-1399 / 119 : F) * a ^ 2 + (6373 / 476 : F) * a ^ 1 + (-591 / 119 : F)

/-- `v` of `tauB` modulo factor 1: `Im tauB = v · Im s` on a root. -/
def tauBV1 (a : F) : F := (-81 / 119 : F) * a ^ 5 + (1755 / 238 : F) * a ^ 4 + (-16047 / 476 : F) * a ^ 3 + (19287 / 238 : F) * a ^ 2 + (-11999 / 119 : F) * a ^ 1 + (24299 / 476 : F)

theorem tauB_eq_of_quad1 {a s : F} (hR : tauSextic a = 0) (hq : tauQuad1 a s = 0) :
    tauB u2F s = tauBU1 a + tauBV1 a * s := by
  simp only [tauB, u2F_inv_val, tauBU1, tauBV1, tauQuad1, tauQb, tauSextic] at *
  linear_combination ((3 / 4 : F) * a ^ 1 + (3 / 4 : F) * s ^ 1 + (-7 / 4 : F)) * hq + ((-3 / 119 : F)) * hR

/-- `u` of `tauC` modulo factor 1. -/
def tauCU1 (a : F) : F := (-729 / 238 : F) * a ^ 5 + (15795 / 476 : F) * a ^ 4 + (-17919 / 119 : F) * a ^ 3 + (42414 / 119 : F) * a ^ 2 + (-207771 / 476 : F) * a ^ 1 + (52025 / 238 : F)

/-- `v` of `tauC` modulo factor 1: `Im tauC = v · Im s` on a root. -/
def tauCV1 (a : F) : F := (243 / 119 : F) * a ^ 5 + (-5265 / 238 : F) * a ^ 4 + (48141 / 476 : F) * a ^ 3 + (-57861 / 238 : F) * a ^ 2 + (36354 / 119 : F) * a ^ 1 + (-74801 / 476 : F)

theorem tauC_eq_of_quad1 {a s : F} (hR : tauSextic a = 0) (hq : tauQuad1 a s = 0) :
    tauC u2F s = tauCU1 a + tauCV1 a * s := by
  simp only [tauC, u2F_inv_val, tauCU1, tauCV1, tauQuad1, tauQb, tauSextic] at *
  linear_combination ((-9 / 4 : F) * a ^ 1 + (-9 / 4 : F) * s ^ 1 + (33 / 4 : F)) * hq + ((9 / 119 : F)) * hR

/-- `u` of `tauA` modulo factor 2. -/
def tauAU2 (a : F) : F := (-27 / 17 : F) * a ^ 5 + (585 / 34 : F) * a ^ 4 + (-2649 / 34 : F) * a ^ 3 + (3104 / 17 : F) * a ^ 2 + (-7427 / 34 : F) * a ^ 1 + (1811 / 17 : F)

/-- `v` of `tauA` modulo factor 2: `Im tauA = v · Im s` on a root. -/
def tauAV2 (a : F) : F := (162 / 119 : F) * a ^ 5 + (-1755 / 119 : F) * a ^ 4 + (16047 / 238 : F) * a ^ 3 + (-38217 / 238 : F) * a ^ 2 + (23403 / 119 : F) * a ^ 1 + (-11733 / 119 : F)

theorem tauA_eq_of_quad2 {a s : F} (hR : tauSextic a = 0) (hq : tauQuad2 a s = 0) :
    tauA u2F s = tauAU2 a + tauAV2 a * s := by
  simp only [tauA, u2F_inv_val, tauAU2, tauAV2, tauQuad2, tauQb', tauSextic] at *
  linear_combination ((-3 / 2 : F) * a ^ 1 + (3 / 2 : F) * s ^ 1 + (3 / 2 : F)) * hq + ((-6 / 119 : F)) * hR

omit [CharZero F] in
/-- The two roots of the first factor are `s` and `a − s`. -/
theorem tauQuad1_root_cases {a s s' : F} (hs : tauQuad1 a s = 0) (hs' : tauQuad1 a s' = 0) :
    s' = s ∨ s' = a - s := by
  have h : (s' - s) * (s' - (a - s)) = 0 := by
    unfold tauQuad1 at hs hs'; linear_combination hs' - hs
  rcases mul_eq_zero.mp h with h | h
  · left; linear_combination h
  · right; linear_combination h

end Algebra

section Signs
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- `` -/
theorem tauAV1_num_pos {a : F} (hlo : 16245948 ≤ 10 ^ 7 * a) (hhi : 10 ^ 7 * a ≤ 16245949) :
    0 < (-324) * a ^ 5 + (3510) * a ^ 4 + (-16047) * a ^ 3 + (38574) * a ^ 2 + (-48353) * a ^ 1 + (24894) := by
  set t := 10 ^ 7 * a - 16245948 with ht
  have h0 : 0 ≤ t := by linarith
  have h1 : t ≤ 1 := by linarith
  have p1 : 0 ≤ t ^ 1 := pow_nonneg h0 1
  have q1 : t ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ t ^ 2 := pow_nonneg h0 2
  have q2 : t ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ t ^ 3 := pow_nonneg h0 3
  have q3 : t ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ t ^ 4 := pow_nonneg h0 4
  have q4 : t ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  have p5 : 0 ≤ t ^ 5 := pow_nonneg h0 5
  have q5 : t ^ 5 ≤ 1 := pow_le_one₀ h0 h1
  have e : (10 : F) ^ 35 * ((-324) * a ^ 5 + (3510) * a ^ 4 + (-16047) * a ^ 3 + (38574) * a ^ 2 + (-48353) * a ^ 1 + (24894)) = (12603472764293785935402200691577786368) + (-11617324579481311569763284177920) * t ^ 1 + (2055720776610318227089920) * t ^ 2 + (-178904778396600960) * t ^ 3 + (8781564240) * t ^ 4 + (-324) * t ^ 5 := by
    rw [ht]; ring
  exact pos_of_mul_pos_right (by rw [e]; linarith) (by positivity)

/-- `` -/
theorem tauBV1_num_pos {a : F} (hlo : 16245948 ≤ 10 ^ 7 * a) (hhi : 10 ^ 7 * a ≤ 16245949) :
    0 < (-324) * a ^ 5 + (3510) * a ^ 4 + (-16047) * a ^ 3 + (38574) * a ^ 2 + (-47996) * a ^ 1 + (24299) := by
  set t := 10 ^ 7 * a - 16245948 with ht
  have h0 : 0 ≤ t := by linarith
  have h1 : t ≤ 1 := by linarith
  have p1 : 0 ≤ t ^ 1 := pow_nonneg h0 1
  have q1 : t ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ t ^ 2 := pow_nonneg h0 2
  have q2 : t ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ t ^ 3 := pow_nonneg h0 3
  have q3 : t ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ t ^ 4 := pow_nonneg h0 4
  have q4 : t ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  have p5 : 0 ≤ t ^ 5 := pow_nonneg h0 5
  have q5 : t ^ 5 ≤ 1 := pow_le_one₀ h0 h1
  have e : (10 : F) ^ 35 * ((-324) * a ^ 5 + (3510) * a ^ 4 + (-16047) * a ^ 3 + (38574) * a ^ 2 + (-47996) * a ^ 1 + (24299)) = (11101507124293785935402200691577786368) + (-8047324579481311569763284177920) * t ^ 1 + (2055720776610318227089920) * t ^ 2 + (-178904778396600960) * t ^ 3 + (8781564240) * t ^ 4 + (-324) * t ^ 5 := by
    rw [ht]; ring
  exact pos_of_mul_pos_right (by rw [e]; linarith) (by positivity)

/-- `` -/
theorem tauCV1_num_pos {a : F} (hlo : 16245948 ≤ 10 ^ 7 * a) (hhi : 10 ^ 7 * a ≤ 16245949) :
    0 < (972) * a ^ 5 + (-10530) * a ^ 4 + (48141) * a ^ 3 + (-115722) * a ^ 2 + (145416) * a ^ 1 + (-74801) := by
  set t := 10 ^ 7 * a - 16245948 with ht
  have h0 : 0 ≤ t := by linarith
  have h1 : t ≤ 1 := by linarith
  have p1 : 0 ≤ t ^ 1 := pow_nonneg h0 1
  have q1 : t ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ t ^ 2 := pow_nonneg h0 2
  have q2 : t ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ t ^ 3 := pow_nonneg h0 3
  have q3 : t ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ t ^ 4 := pow_nonneg h0 4
  have q4 : t ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  have p5 : 0 ≤ t ^ 5 := pow_nonneg h0 5
  have q5 : t ^ 5 ≤ 1 := pow_le_one₀ h0 h1
  have e : (10 : F) ^ 35 * ((972) * a ^ 5 + (-10530) * a ^ 4 + (48141) * a ^ 3 + (-115722) * a ^ 2 + (145416) * a ^ 1 + (-74801)) = (8287616067118642193793397925266640896) + (38421973738443934709289852533760) * t ^ 1 + (-6167162329830954681269760) * t ^ 2 + (536714335189802880) * t ^ 3 + (-26344692720) * t ^ 4 + (972) * t ^ 5 := by
    rw [ht]; ring
  exact pos_of_mul_pos_right (by rw [e]; linarith) (by positivity)

/-- `` -/
theorem tauAV2_num_neg {a : F} (hlo : 16245948 ≤ 10 ^ 7 * a) (hhi : 10 ^ 7 * a ≤ 16245949) :
    (324) * a ^ 5 + (-3510) * a ^ 4 + (16047) * a ^ 3 + (-38217) * a ^ 2 + (46806) * a ^ 1 + (-23466) < 0 := by
  set t := 10 ^ 7 * a - 16245948 with ht
  have h0 : 0 ≤ t := by linarith
  have h1 : t ≤ 1 := by linarith
  have p1 : 0 ≤ t ^ 1 := pow_nonneg h0 1
  have q1 : t ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ t ^ 2 := pow_nonneg h0 2
  have q2 : t ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ t ^ 3 := pow_nonneg h0 3
  have q3 : t ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ t ^ 4 := pow_nonneg h0 4
  have q4 : t ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  have p5 : 0 ≤ t ^ 5 := pow_nonneg h0 5
  have q5 : t ^ 5 ≤ 1 := pow_le_one₀ h0 h1
  have e : (10 : F) ^ 35 * ((324) * a ^ 5 + (-3510) * a ^ 4 + (16047) * a ^ 3 + (-38217) * a ^ 2 + (46806) * a ^ 1 + (-23466)) = (-26904983292816457935402200691577786368) + (7746931451481311569763284177920) * t ^ 1 + (-1698720776610318227089920) * t ^ 2 + (178904778396600960) * t ^ 3 + (-8781564240) * t ^ 4 + (324) * t ^ 5 := by
    rw [ht]; ring
  exact neg_of_mul_neg_right (by rw [e]; linarith) (by positivity)

/-- The first factor has negative discriminant on the cut, cleared of denominators. -/
theorem tauQ1Disc_num_pos {a : F} (hlo : 16245948 ≤ 10 ^ 7 * a) (hhi : 10 ^ 7 * a ≤ 16245949) :
    0 < (432) * a ^ 5 + (-4680) * a ^ 4 + (21396) * a ^ 3 + (-51075) * a ^ 2 + (62884) * a ^ 1 + (-31288) := by
  set t := 10 ^ 7 * a - 16245948 with ht
  have h0 : 0 ≤ t := by linarith
  have h1 : t ≤ 1 := by linarith
  have p1 : 0 ≤ t ^ 1 := pow_nonneg h0 1
  have q1 : t ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ t ^ 2 := pow_nonneg h0 2
  have q2 : t ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ t ^ 3 := pow_nonneg h0 3
  have q3 : t ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ t ^ 4 := pow_nonneg h0 4
  have q4 : t ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  have p5 : 0 ≤ t ^ 5 := pow_nonneg h0 5
  have q5 : t ^ 5 ≤ 1 := pow_le_one₀ h0 h1
  have e : (10 : F) ^ 35 * ((432) * a ^ 5 + (-4680) * a ^ 4 + (21396) * a ^ 3 + (-51075) * a ^ 2 + (62884) * a ^ 1 + (-31288)) = (10049633079085613419463732411229618176) + (11222706311308415426351045570560) * t ^ 1 + (-2383961035480424302786560) * t ^ 2 + (238539704528801280) * t ^ 3 + (-11708752320) * t ^ 4 + (432) * t ^ 5 := by
    rw [ht]; ring
  exact pos_of_mul_pos_right (by rw [e]; linarith) (by positivity)

end Signs

section Selector

/-- `Im (u + v s) = v · Im s` for real `u, v`. -/
theorem im_ofReal_add_ofReal_mul (u v : ℝ) (s : ℂ) : ((u : ℂ) + (v : ℂ) * s).im = v * s.im := by
  simp

theorem tauAV1_pos {a : ℝ} (hlo : (16245948 / 10 ^ 7 : ℝ) ≤ a)
    (hhi : a ≤ 16245949 / 10 ^ 7) : 0 < tauAV1 a := by
  have h := tauAV1_num_pos (F := ℝ) (a := a) (by linarith) (by linarith)
  unfold tauAV1
  linarith

theorem tauBV1_pos {a : ℝ} (hlo : (16245948 / 10 ^ 7 : ℝ) ≤ a)
    (hhi : a ≤ 16245949 / 10 ^ 7) : 0 < tauBV1 a := by
  have h := tauBV1_num_pos (F := ℝ) (a := a) (by linarith) (by linarith)
  unfold tauBV1
  linarith

theorem tauCV1_pos {a : ℝ} (hlo : (16245948 / 10 ^ 7 : ℝ) ≤ a)
    (hhi : a ≤ 16245949 / 10 ^ 7) : 0 < tauCV1 a := by
  have h := tauCV1_num_pos (F := ℝ) (a := a) (by linarith) (by linarith)
  unfold tauCV1
  linarith

theorem tauAV2_neg {a : ℝ} (hlo : (16245948 / 10 ^ 7 : ℝ) ≤ a)
    (hhi : a ≤ 16245949 / 10 ^ 7) : tauAV2 a < 0 := by
  have h := tauAV2_num_neg (F := ℝ) (a := a) (by linarith) (by linarith)
  unfold tauAV2
  linarith

theorem tauQ1Disc_pos {a : ℝ} (hlo : (16245948 / 10 ^ 7 : ℝ) ≤ a)
    (hhi : a ≤ 16245949 / 10 ^ 7) : 0 < tauQ1Disc a := by
  have h := tauQ1Disc_num_pos (F := ℝ) (a := a) (by linarith) (by linarith)
  unfold tauQ1Disc tauQb
  linarith

private theorem cast_poly_eq {a : ℝ} :
    tauSextic (a : ℂ) = ((tauSextic a : ℝ) : ℂ) ∧ tauQb (a : ℂ) = ((tauQb a : ℝ) : ℂ) ∧
    tauAU1 (a : ℂ) = ((tauAU1 a : ℝ) : ℂ) ∧ tauAV1 (a : ℂ) = ((tauAV1 a : ℝ) : ℂ) ∧
    tauBU1 (a : ℂ) = ((tauBU1 a : ℝ) : ℂ) ∧ tauBV1 (a : ℂ) = ((tauBV1 a : ℝ) : ℂ) ∧
    tauCU1 (a : ℂ) = ((tauCU1 a : ℝ) : ℂ) ∧ tauCV1 (a : ℂ) = ((tauCV1 a : ℝ) : ℂ) ∧
    tauAU2 (a : ℂ) = ((tauAU2 a : ℝ) : ℂ) ∧ tauAV2 (a : ℂ) = ((tauAV2 a : ℝ) : ℂ) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · simp only [tauSextic, tauQb, tauAU1, tauAV1, tauBU1, tauBV1, tauCU1, tauCV1, tauAU2, tauAV2]
    push_cast; ring

/-- `a/2 + i·y` is a root of the first factor when `y² = b(a) − a²/4`. -/
theorem tauQuad1_mk {a y : ℝ} (hy : y ^ 2 = tauQ1Disc a) :
    tauQuad1 (a : ℂ) ⟨a / 2, y⟩ = 0 := by
  unfold tauQuad1
  rw [cast_poly_eq.2.1]
  unfold tauQ1Disc at hy
  apply Complex.ext
  · simp [pow_two]
    linear_combination (-1 : ℝ) * hy
  · simp [pow_two]
    ring

/-- **The complete structure of `R⁶L`.** For a real root `a` of the resolvent sextic in the
cut and `y > 0` with `y² = b(a) − a²/4`, a root `s` of the quartic has every shape in the upper
half-plane iff `s = a/2 + i·y`. -/
theorem tau_selector {a y : ℝ} (hlo : (16245948 / 10 ^ 7 : ℝ) ≤ a) (hhi : a ≤ 16245949 / 10 ^ 7)
    (hR : tauSextic a = 0) (hy0 : 0 < y) (hy : y ^ 2 = tauQ1Disc a) (s : ℂ) :
    (tauQuartic s = 0 ∧ 0 < s.im ∧ 0 < (tauA (Units.mk0 (2 : ℂ) two_ne_zero) s).im ∧
      0 < (tauB (Units.mk0 (2 : ℂ) two_ne_zero) s).im ∧
      0 < (tauC (Units.mk0 (2 : ℂ) two_ne_zero) s).im) ↔
      s = ⟨a / 2, y⟩ := by
  obtain ⟨cS, -, cAU1, cAV1, cBU1, cBV1, cCU1, cCV1, cAU2, cAV2⟩ := cast_poly_eq (a := a)
  have hRc : tauSextic (a : ℂ) = 0 := by rw [cS, hR]; simp
  have hq1 : tauQuad1 (a : ℂ) ⟨a / 2, y⟩ = 0 := tauQuad1_mk hy
  have him : (⟨a / 2, y⟩ : ℂ).im = y := rfl
  constructor
  · rintro ⟨hP, hs, hA, -, -⟩
    rw [tauQuartic_factor hRc] at hP
    rcases mul_eq_zero.mp hP with h | h
    · rcases mul_eq_zero.mp h with h | h
      · norm_num at h
      · rcases tauQuad1_root_cases hq1 h with h' | h'
        · exact h'
        · exfalso
          have : s.im = -y := by rw [h']; simp
          linarith
    · exfalso
      rw [tauA_eq_of_quad2 hRc h, cAU2, cAV2, im_ofReal_add_ofReal_mul] at hA
      have := mul_neg_of_neg_of_pos (tauAV2_neg hlo hhi) hs
      linarith
  · rintro rfl
    refine ⟨?_, by rw [him]; exact hy0, ?_, ?_, ?_⟩
    · rw [tauQuartic_factor hRc, hq1]; ring
    · rw [tauA_eq_of_quad1 hRc hq1, cAU1, cAV1, im_ofReal_add_ofReal_mul, him]
      exact mul_pos (tauAV1_pos hlo hhi) hy0
    · rw [tauB_eq_of_quad1 hRc hq1, cBU1, cBV1, im_ofReal_add_ofReal_mul, him]
      exact mul_pos (tauBV1_pos hlo hhi) hy0
    · rw [tauC_eq_of_quad1 hRc hq1, cCU1, cCV1, im_ofReal_add_ofReal_mul, him]
      exact mul_pos (tauCV1_pos hlo hhi) hy0

end Selector

end QOU.Archimedean.LeptonBundleNahm
