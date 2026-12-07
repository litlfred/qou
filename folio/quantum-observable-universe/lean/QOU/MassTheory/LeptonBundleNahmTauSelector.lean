import Mathlib.Tactic
import QOU.MassTheory.LeptonBundleNahmTauR6L

/-!
# Which root of the `R⁶L` quartic is the complete structure: the algebra (bean qou-sdx4)

`LeptonBundleNahmTauR6L` solves the Nahm equations of the ruled τ word `σ₀⁶σ₁⁻¹ ↦ R⁶L`
in the quartic field `ℚ(s)`, `3s⁴ − 13s³ + 25s² − 22s + 8 = 0`, and left the choice of
root (all shapes in the upper half-plane) to a probe. This file is the exact algebra
behind that choice; `QOU.Transcendental.MassTheory.LeptonBundleNahmTauSelector` takes the
one archimedean step.

The quartic has Galois group `S₄`, so it has no factor over a quadratic field. It does
split into two quadratics over the sextic field of `a = s + s̄`:

* `a` is a root of `R a = 27a⁶ − 351a⁵ + 1971a⁴ − 6097a³ + 10895a² − 10595a + 4346`
  (the resolvent of sums of two roots);
* given `R a = 0`, `3s⁴ − 13s³ + 25s² − 22s + 8 = 3 (s² − a s + b(a)) (s² − a' s + b'(a))`
  with `a' = 13/3 − a` and `b, b'` the quintics `tauQb`, `tauQb'` (`tauQuartic_factor`);
* modulo the first factor each shape is `u(a) + v(a)·s` (`tauA_eq_of_quad1` and
  companions), so its imaginary part is `v(a)·Im s`;
* on the rational cut `a ∈ [16245948/10⁷, 16245949/10⁷]` (where `R` changes sign,
  `tauSextic_lo_pos`, `tauSextic_hi_neg`): `v_A, v_B, v_C > 0` on the first factor,
  `v_A < 0` on the second, and the first factor has negative discriminant.

Every step is a polynomial identity (`linear_combination`) or a sign of a polynomial on
a rational interval (`linarith` on the Taylor expansion at the left end). Nothing numeric
is used.
-/

namespace QOU.Archimedean.LeptonBundleNahm

section Algebra
variable {F : Type*} [Field F] [CharZero F]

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

/-- **The quartic splits** over the sextic field. -/
theorem tauQuartic_factor {a : F} (hR : tauSextic a = 0) (s : F) :
    tauQuartic s = 3 * tauQuad1 a s * tauQuad2 a s := by
  simp only [tauQuartic, tauQuad1, tauQuad2, tauQb, tauQb', tauSextic] at *
  linear_combination ((1296 / 14161 : F) * a ^ 4 + (-11232 / 14161 : F) * a ^ 3 + (39852 / 14161 : F) * a ^ 2 + (-67236 / 14161 : F) * a ^ 1 + (-24 / 119 : F) * s ^ 1 + (47615 / 14161 : F)) * hR

/-- `u` of `tauA` modulo factor 1. -/
def tauAU1 (a : F) : F := (27 / 17 : F) * a ^ 5 + (-585 / 34 : F) * a ^ 4 + (2649 / 34 : F) * a ^ 3 + (-6259 / 34 : F) * a ^ 2 + (3824 / 17 : F) * a ^ 1 + (-3775 / 34 : F)

/-- `v` of `tauA` modulo factor 1: `Im tauA = v · Im s`. -/
def tauAV1 (a : F) : F := (-162 / 119 : F) * a ^ 5 + (1755 / 119 : F) * a ^ 4 + (-16047 / 238 : F) * a ^ 3 + (19287 / 119 : F) * a ^ 2 + (-48353 / 238 : F) * a ^ 1 + (12447 / 119 : F)

theorem tauA_eq_of_quad1 {a s : F} (hR : tauSextic a = 0) (hq : tauQuad1 a s = 0) :
    tauA s = tauAU1 a + tauAV1 a * s := by
  simp only [tauA, tauAU1, tauAV1, tauQuad1, tauQb, tauSextic] at *
  linear_combination ((3 / 2 : F) * a ^ 1 + (3 / 2 : F) * s ^ 1 + (-5 : F)) * hq + ((-6 / 119 : F)) * hR

/-- `u` of `tauB` modulo factor 1. -/
def tauBU1 (a : F) : F := (27 / 238 : F) * a ^ 5 + (-585 / 476 : F) * a ^ 4 + (624 / 119 : F) * a ^ 3 + (-1399 / 119 : F) * a ^ 2 + (6373 / 476 : F) * a ^ 1 + (-591 / 119 : F)

/-- `v` of `tauB` modulo factor 1: `Im tauB = v · Im s`. -/
def tauBV1 (a : F) : F := (-81 / 119 : F) * a ^ 5 + (1755 / 238 : F) * a ^ 4 + (-16047 / 476 : F) * a ^ 3 + (19287 / 238 : F) * a ^ 2 + (-11999 / 119 : F) * a ^ 1 + (24299 / 476 : F)

theorem tauB_eq_of_quad1 {a s : F} (hR : tauSextic a = 0) (hq : tauQuad1 a s = 0) :
    tauB s = tauBU1 a + tauBV1 a * s := by
  simp only [tauB, tauBU1, tauBV1, tauQuad1, tauQb, tauSextic] at *
  linear_combination ((3 / 4 : F) * a ^ 1 + (3 / 4 : F) * s ^ 1 + (-7 / 4 : F)) * hq + ((-3 / 119 : F)) * hR

/-- `u` of `tauC` modulo factor 1. -/
def tauCU1 (a : F) : F := (-729 / 238 : F) * a ^ 5 + (15795 / 476 : F) * a ^ 4 + (-17919 / 119 : F) * a ^ 3 + (42414 / 119 : F) * a ^ 2 + (-207771 / 476 : F) * a ^ 1 + (52025 / 238 : F)

/-- `v` of `tauC` modulo factor 1: `Im tauC = v · Im s`. -/
def tauCV1 (a : F) : F := (243 / 119 : F) * a ^ 5 + (-5265 / 238 : F) * a ^ 4 + (48141 / 476 : F) * a ^ 3 + (-57861 / 238 : F) * a ^ 2 + (36354 / 119 : F) * a ^ 1 + (-74801 / 476 : F)

theorem tauC_eq_of_quad1 {a s : F} (hR : tauSextic a = 0) (hq : tauQuad1 a s = 0) :
    tauC s = tauCU1 a + tauCV1 a * s := by
  simp only [tauC, tauCU1, tauCV1, tauQuad1, tauQb, tauSextic] at *
  linear_combination ((-9 / 4 : F) * a ^ 1 + (-9 / 4 : F) * s ^ 1 + (33 / 4 : F)) * hq + ((9 / 119 : F)) * hR

/-- `u` of `tauA` modulo factor 2. -/
def tauAU2 (a : F) : F := (-27 / 17 : F) * a ^ 5 + (585 / 34 : F) * a ^ 4 + (-2649 / 34 : F) * a ^ 3 + (3104 / 17 : F) * a ^ 2 + (-7427 / 34 : F) * a ^ 1 + (1811 / 17 : F)

/-- `v` of `tauA` modulo factor 2: `Im tauA = v · Im s`. -/
def tauAV2 (a : F) : F := (162 / 119 : F) * a ^ 5 + (-1755 / 119 : F) * a ^ 4 + (16047 / 238 : F) * a ^ 3 + (-38217 / 238 : F) * a ^ 2 + (23403 / 119 : F) * a ^ 1 + (-11733 / 119 : F)

theorem tauA_eq_of_quad2 {a s : F} (hR : tauSextic a = 0) (hq : tauQuad2 a s = 0) :
    tauA s = tauAU2 a + tauAV2 a * s := by
  simp only [tauA, tauAU2, tauAV2, tauQuad2, tauQb', tauSextic] at *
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

omit [CharZero F] in
theorem tauQuad1_sub {a s : F} (hs : tauQuad1 a s = 0) : tauQuad1 a (a - s) = 0 := by
  unfold tauQuad1 at *; linear_combination hs

end Algebra

section Signs
variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

theorem tauSextic_lo_pos : 0 < tauSextic ((16245948 / 10 ^ 7 : ℚ) : F) := by
  unfold tauSextic; push_cast; norm_num

theorem tauSextic_hi_neg : tauSextic ((16245949 / 10 ^ 7 : ℚ) : F) < 0 := by
  unfold tauSextic; push_cast; norm_num

theorem tauAV1_pos {a : F} (hlo : (16245948 / 10 ^ 7 : F) ≤ a) (hhi : a ≤ (16245949 / 10 ^ 7 : F)) : 0 < tauAV1 a := by
  have h0 : 0 ≤ a - (16245948 / 10 ^ 7 : F) := by linarith
  have h1 : a - (16245948 / 10 ^ 7 : F) ≤ (1 / 10 ^ 7 : F) := by linarith
  have p1 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 1 := pow_nonneg h0 1
  have q1 : (a - (16245948 / 10 ^ 7 : F)) ^ 1 ≤ (1 / 10 ^ 7 : F) ^ 1 := pow_le_pow_left₀ h0 h1 1
  have p2 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 2 := pow_nonneg h0 2
  have q2 : (a - (16245948 / 10 ^ 7 : F)) ^ 2 ≤ (1 / 10 ^ 7 : F) ^ 2 := pow_le_pow_left₀ h0 h1 2
  have p3 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 3 := pow_nonneg h0 3
  have q3 : (a - (16245948 / 10 ^ 7 : F)) ^ 3 ≤ (1 / 10 ^ 7 : F) ^ 3 := pow_le_pow_left₀ h0 h1 3
  have p4 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 4 := pow_nonneg h0 4
  have q4 : (a - (16245948 / 10 ^ 7 : F)) ^ 4 ≤ (1 / 10 ^ 7 : F) ^ 4 := pow_le_pow_left₀ h0 h1 4
  have p5 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 5 := pow_nonneg h0 5
  have q5 : (a - (16245948 / 10 ^ 7 : F)) ^ 5 ≤ (1 / 10 ^ 7 : F) ^ 5 := pow_le_pow_left₀ h0 h1 5
  have e : tauAV1 a = (3077019717845162581885302903217233 / 5810546875000000000000000000000000 : F) + (-2269008706929943665969391441 / 464843750000000000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 1 + (803015928363405557457 / 92968750000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 2 + (-279538716244689 / 37187500000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 3 + (109769553 / 29750000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 4 + (-162 / 119 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 5 := by unfold tauAV1; ring
  rw [e]
  norm_num at *
  linarith

theorem tauBV1_pos {a : F} (hlo : (16245948 / 10 ^ 7 : F) ≤ a) (hhi : a ≤ (16245949 / 10 ^ 7 : F)) : 0 < tauBV1 a := by
  have h0 : 0 ≤ a - (16245948 / 10 ^ 7 : F) := by linarith
  have h1 : a - (16245948 / 10 ^ 7 : F) ≤ (1 / 10 ^ 7 : F) := by linarith
  have p1 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 1 := pow_nonneg h0 1
  have q1 : (a - (16245948 / 10 ^ 7 : F)) ^ 1 ≤ (1 / 10 ^ 7 : F) ^ 1 := pow_le_pow_left₀ h0 h1 1
  have p2 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 2 := pow_nonneg h0 2
  have q2 : (a - (16245948 / 10 ^ 7 : F)) ^ 2 ≤ (1 / 10 ^ 7 : F) ^ 2 := pow_le_pow_left₀ h0 h1 2
  have p3 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 3 := pow_nonneg h0 3
  have q3 : (a - (16245948 / 10 ^ 7 : F)) ^ 3 ≤ (1 / 10 ^ 7 : F) ^ 3 := pow_le_pow_left₀ h0 h1 3
  have p4 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 4 := pow_nonneg h0 4
  have q4 : (a - (16245948 / 10 ^ 7 : F)) ^ 4 ≤ (1 / 10 ^ 7 : F) ^ 4 := pow_le_pow_left₀ h0 h1 4
  have p5 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 5 := pow_nonneg h0 5
  have q5 : (a - (16245948 / 10 ^ 7 : F)) ^ 5 ≤ (1 / 10 ^ 7 : F) ^ 5 := pow_le_pow_left₀ h0 h1 5
  have e : tauBV1 a = (2710328887767037581885302903217233 / 11621093750000000000000000000000000 : F) + (-1571743081929943665969391441 / 929687500000000000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 1 + (803015928363405557457 / 185937500000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 2 + (-279538716244689 / 74375000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 3 + (109769553 / 59500000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 4 + (-81 / 119 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 5 := by unfold tauBV1; ring
  rw [e]
  norm_num at *
  linarith

theorem tauCV1_pos {a : F} (hlo : (16245948 / 10 ^ 7 : F) ≤ a) (hhi : a ≤ (16245949 / 10 ^ 7 : F)) : 0 < tauCV1 a := by
  have h0 : 0 ≤ a - (16245948 / 10 ^ 7 : F) := by linarith
  have h1 : a - (16245948 / 10 ^ 7 : F) ≤ (1 / 10 ^ 7 : F) := by linarith
  have p1 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 1 := pow_nonneg h0 1
  have q1 : (a - (16245948 / 10 ^ 7 : F)) ^ 1 ≤ (1 / 10 ^ 7 : F) ^ 1 := pow_le_pow_left₀ h0 h1 1
  have p2 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 2 := pow_nonneg h0 2
  have q2 : (a - (16245948 / 10 ^ 7 : F)) ^ 2 ≤ (1 / 10 ^ 7 : F) ^ 2 := pow_le_pow_left₀ h0 h1 2
  have p3 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 3 := pow_nonneg h0 3
  have q3 : (a - (16245948 / 10 ^ 7 : F)) ^ 3 ≤ (1 / 10 ^ 7 : F) ^ 3 := pow_le_pow_left₀ h0 h1 3
  have p4 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 4 := pow_nonneg h0 4
  have q4 : (a - (16245948 / 10 ^ 7 : F)) ^ 4 ≤ (1 / 10 ^ 7 : F) ^ 4 := pow_le_pow_left₀ h0 h1 4
  have p5 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 5 := pow_nonneg h0 5
  have q5 : (a - (16245948 / 10 ^ 7 : F)) ^ 5 ≤ (1 / 10 ^ 7 : F) ^ 5 := pow_le_pow_left₀ h0 h1 5
  have e : tauCV1 a = (2023343766386387254344091290348301 / 11621093750000000000000000000000000 : F) + (7504291745789830997908174323 / 929687500000000000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 1 + (-2409047785090216672371 / 185937500000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 2 + (838616148734067 / 74375000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 3 + (-329308659 / 59500000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 4 + (243 / 119 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 5 := by unfold tauCV1; ring
  rw [e]
  norm_num at *
  linarith

theorem tauAV2_neg {a : F} (hlo : (16245948 / 10 ^ 7 : F) ≤ a) (hhi : a ≤ (16245949 / 10 ^ 7 : F)) : tauAV2 a < 0 := by
  have h0 : 0 ≤ a - (16245948 / 10 ^ 7 : F) := by linarith
  have h1 : a - (16245948 / 10 ^ 7 : F) ≤ (1 / 10 ^ 7 : F) := by linarith
  have p1 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 1 := pow_nonneg h0 1
  have q1 : (a - (16245948 / 10 ^ 7 : F)) ^ 1 ≤ (1 / 10 ^ 7 : F) ^ 1 := pow_le_pow_left₀ h0 h1 1
  have p2 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 2 := pow_nonneg h0 2
  have q2 : (a - (16245948 / 10 ^ 7 : F)) ^ 2 ≤ (1 / 10 ^ 7 : F) ^ 2 := pow_le_pow_left₀ h0 h1 2
  have p3 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 3 := pow_nonneg h0 3
  have q3 : (a - (16245948 / 10 ^ 7 : F)) ^ 3 ≤ (1 / 10 ^ 7 : F) ^ 3 := pow_le_pow_left₀ h0 h1 3
  have p4 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 4 := pow_nonneg h0 4
  have q4 : (a - (16245948 / 10 ^ 7 : F)) ^ 4 ≤ (1 / 10 ^ 7 : F) ^ 4 := pow_le_pow_left₀ h0 h1 4
  have p5 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 5 := pow_nonneg h0 5
  have q5 : (a - (16245948 / 10 ^ 7 : F)) ^ 5 ≤ (1 / 10 ^ 7 : F) ^ 5 := pow_le_pow_left₀ h0 h1 5
  have e : tauAV2 a = (-6568599436722768050635302903217233 / 5810546875000000000000000000000000 : F) + (1513072549117443665969391441 / 464843750000000000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 1 + (-663562803363405557457 / 92968750000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 2 + (279538716244689 / 37187500000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 3 + (-109769553 / 29750000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 4 + (162 / 119 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 5 := by unfold tauAV2; ring
  rw [e]
  norm_num at *
  linarith

/-- `b(a) − a²/4`: minus the discriminant of the first factor, over 4. -/
def tauQ1Disc (a : F) : F := tauQb a - a ^ 2 / 4

theorem tauQuad1_disc_pos {a : F} (hlo : (16245948 / 10 ^ 7 : F) ≤ a) (hhi : a ≤ (16245949 / 10 ^ 7 : F)) : 0 < tauQ1Disc a := by
  have h0 : 0 ≤ a - (16245948 / 10 ^ 7 : F) := by linarith
  have h1 : a - (16245948 / 10 ^ 7 : F) ≤ (1 / 10 ^ 7 : F) := by linarith
  have p1 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 1 := pow_nonneg h0 1
  have q1 : (a - (16245948 / 10 ^ 7 : F)) ^ 1 ≤ (1 / 10 ^ 7 : F) ^ 1 := pow_le_pow_left₀ h0 h1 1
  have p2 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 2 := pow_nonneg h0 2
  have q2 : (a - (16245948 / 10 ^ 7 : F)) ^ 2 ≤ (1 / 10 ^ 7 : F) ^ 2 := pow_le_pow_left₀ h0 h1 2
  have p3 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 3 := pow_nonneg h0 3
  have q3 : (a - (16245948 / 10 ^ 7 : F)) ^ 3 ≤ (1 / 10 ^ 7 : F) ^ 3 := pow_le_pow_left₀ h0 h1 3
  have p4 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 4 := pow_nonneg h0 4
  have q4 : (a - (16245948 / 10 ^ 7 : F)) ^ 4 ≤ (1 / 10 ^ 7 : F) ^ 4 := pow_le_pow_left₀ h0 h1 4
  have p5 : 0 ≤ (a - (16245948 / 10 ^ 7 : F)) ^ 5 := pow_nonneg h0 5
  have q5 : (a - (16245948 / 10 ^ 7 : F)) ^ 5 ≤ (1 / 10 ^ 7 : F) ^ 5 := pow_le_pow_left₀ h0 h1 5
  have e : tauQ1Disc a = (613380925237159022184065698927589 / 2905273437500000000000000000000000 : F) + (547983706606856221989797147 / 232421875000000000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 1 + (-232808694871135185819 / 46484375000000000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 2 + (93179572081563 / 18593750000000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 3 + (-36589851 / 14875000 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 4 + (108 / 119 : F) * (a - (16245948 / 10 ^ 7 : F)) ^ 5 := by unfold tauQ1Disc tauQb; ring
  rw [e]
  norm_num at *
  linarith

end Signs

end QOU.Archimedean.LeptonBundleNahm
