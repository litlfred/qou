import QOU.Nuclear.BondWordB10Descent

/-!
# The `B10` deuteron on one to six strands

Bean `qou-qfnb`. With `T_i = q σ_i` and `t = q²` every relation of the Hecke algebra has coefficients
in `ℤ[t]`. This file writes `B10` and its reverse in these letters, with the cancelling pair
`σ₁⁻¹ σ₁` removed (`wB`, `wC`), and takes the conditional expectation of `F · bond` one strand at a
time: `x5_eq` on five strands, `x4_b10` and `x4_b10rev` on four, and `x3_of`, `x2_of`, `x1_of` below,
in the coordinates of `BondWordB10Descent`. Over any commutative ring with `q · qi = 1` and
`z (q² + 1) = q³`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondWordB10Characters

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.OcneanuExpectationHecke

variable {R : Type*} [CommRing R]
set_option maxHeartbeats 4000000

/-! ## 1. The normalised generators -/

section Gen
variable (q qi : R)

/-- `T_i = q σ_i`. -/
def T (n : ℕ) (i : Fin n) : Hecke R q qi n := q • Hecke.σ R q qi n i

variable {q qi}

theorem T_quad (hq : q * qi = 1) (n : ℕ) (i : Fin n) :
    T q qi n i * T q qi n i = (q ^ 2 - 1) • T q qi n i + q ^ 2 • 1 := by
  rw [T, smul_mul_smul_comm, Hecke.σ_quadratic_qou R q qi n hq i, smul_add, smul_smul, smul_smul]
  congr 2 <;> [linear_combination -q * hq; ring]

theorem T_braid (n : ℕ) (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    T q qi n i * T q qi n ⟨i + 1, hi⟩ * T q qi n i =
      T q qi n ⟨i + 1, hi⟩ * T q qi n i * T q qi n ⟨i + 1, hi⟩ := by
  simp only [T, smul_mul_smul_comm, Hecke.σ_braid R q qi n i hi]

theorem T_comm (n : ℕ) (i j : Fin n) (h : (j : ℕ) + 2 ≤ i) :
    T q qi n i * T q qi n j = T q qi n j * T q qi n i := by
  simp only [T, smul_mul_smul_comm, Hecke.σ_commute R q qi n i j h]

theorem incl_T (n : ℕ) (i : Fin n) :
    heckeIncl R q qi n (T q qi n i) = T q qi (n + 1) i.castSucc := by
  rw [T, map_smul, heckeIncl_σ, T]

/-- `q² V(i) = T_i (T_{i+1} - (q² - 1))`. -/
theorem smul_vtx (hq : q * qi = 1) (n i : ℕ) (h : i + 1 < n) :
    q ^ 2 • vtx q qi n i h =
      T q qi n ⟨i, by omega⟩ * (T q qi n ⟨i + 1, h⟩ - (q ^ 2 - 1) • 1) := by
  have hc : q ^ 2 - 1 = q * (q - qi) := by linear_combination hq
  rw [vtx, Hecke.σInv, T, T, hc, ← smul_smul, ← smul_sub, smul_mul_smul_comm, pow_two]

end Gen

/-! ## 2. One step of the expectation -/

section Step
variable {q qi z : R}

theorem incl_ev3 (m : ℕ) (F G : Hecke R q qi m) (w : Fin 6 → R) :
    ev3 (heckeIncl R q qi m F) (heckeIncl R q qi m G) w = heckeIncl R q qi m (ev3 F G w) := by
  simp only [ev3, map_add, map_smul, map_mul, map_one]

theorem condExp_T (hz : z * (q ^ 2 + 1) = q ^ 3) (m : ℕ) (v w : Hecke R q qi m) :
    (q ^ 2 + 1) • condExp q qi z m
        (heckeIncl R q qi m v * T q qi (m + 1) (Fin.last m) * heckeIncl R q qi m w) =
      (q ^ 2) ^ 2 • (v * w) := by
  rw [T, mul_smul_comm, smul_mul_assoc, map_smul, condExp_sandwich, smul_smul, smul_smul]
  congr 1
  linear_combination q * hz

/-- **`H_{m+1} → H_m` on `H_m · ⟨f, g, s⟩`**, with `s` the last generator. -/
theorem down4 (hz : z * (q ^ 2 + 1) = q ^ 3) (m : ℕ) (a F G : Hecke R q qi m)
    (hF : F * F = (q ^ 2 - 1) • F + q ^ 2 • 1) (hG : G * G = (q ^ 2 - 1) • G + q ^ 2 • 1)
    (hb : F * G * F = G * F * G) (v : Fin 4 → Fin 6 → R) :
    (q ^ 2 + 1) • condExp q qi z m (heckeIncl R q qi m a *
        ev4 (heckeIncl R q qi m F) (heckeIncl R q qi m G) (T q qi (m + 1) (Fin.last m)) v) =
      a * ev3 F G (ex4 (q ^ 2) v) := by
  have h1 := condExp_T hz m (ev3 F G (v 1)) 1
  have h2 := condExp_T hz m (ev3 F G (v 2)) G
  have h3 := condExp_T hz m (ev3 F G (v 3)) (G * F)
  simp only [map_one, mul_one, map_mul, ← mul_assoc] at h1 h2 h3
  rw [condExp_incl_mul, ← mul_smul_comm]
  congr 1
  simp only [ev4, incl_ev3, map_add, smul_add, ← mul_assoc, h1, h2, h3, condExp_incl]
  simp only [ex4, ev3_add, ev3_smul, ev3_f hF, ev3_g hF hG hb]
  module

/-- **`H_{m+1} → H_m` on `H_m · ⟨f, g⟩`**, with `g` the last generator. -/
theorem down3 (hz : z * (q ^ 2 + 1) = q ^ 3) (m : ℕ) (a F : Hecke R q qi m)
    (hF : F * F = (q ^ 2 - 1) • F + q ^ 2 • 1) (w : Fin 6 → R) :
    (q ^ 2 + 1) • condExp q qi z m (heckeIncl R q qi m a *
        ev3 (heckeIncl R q qi m F) (T q qi (m + 1) (Fin.last m)) w) =
      a * (exa (q ^ 2) w • 1 + exb (q ^ 2) w • F) := by
  have h2 := condExp_T hz m (1 : Hecke R q qi m) 1
  have h3 := condExp_T hz m F 1
  have h4 := condExp_T hz m 1 F
  have h5 := condExp_T hz m F F
  have h0 := condExp_incl q qi z m 1
  simp only [map_one, mul_one, one_mul, hF] at h0 h2 h3 h4 h5
  rw [condExp_incl_mul, ← mul_smul_comm]
  congr 1
  have c : ∀ (k : R) (x : Hecke R q qi m), (q ^ 2 + 1) • k • x = k • (q ^ 2 + 1) • x :=
    fun k x => smul_comm _ _ _
  simp only [ev3, map_add, map_smul, smul_add, c, h0, condExp_incl, h2, h3, h4, h5, exa, exb]
  module

end Step

/-! ## 3. The two words -/

section Word
variable {A : Type*} [Ring A] [Algebra R A] {t : R} {f g s : A}

/-- `B10` in the normalised letters, with `g⁻¹ g` cancelled. -/
def wB (t : R) (f g s : A) : A :=
  f * (s - (t - 1) • 1) * g * (s - (t - 1) • 1) * f * (s - (t - 1) • 1) * g * (s - (t - 1) • 1)

/-- The reverse word in the normalised letters, with `g⁻¹ g` cancelled. -/
def wC (t : R) (f g s : A) : A :=
  g * (s - (t - 1) • 1) * g * (s - (t - 1) • 1) * f * (s - (t - 1) • 1) * g * (s - (t - 1) • 1) *
    f * (g - (t - 1) • 1)

variable (hf : f * f = (t - 1) • f + t • 1) (hg : g * g = (t - 1) • g + t • 1)
  (hs : s * s = (t - 1) • s + t • 1) (hb : f * g * f = g * f * g) (hc : f * s = s * f)
  (hb' : g * s * g = s * g * s)

include hf hg hs hb hc hb'

theorem ev4_wB : ev4 f g s (bV8 t) = (cA t • 1 + cB t • s) * wB t f g s := by
  have h0 : ev4 f g s (bV0 t) = cA t • 1 + cB t • s := by
    simp [ev4, ev3, bV0, cA, cB]
  rw [← bV8_eq, ← bV7_eq, ← bV6_eq, ← bV5_eq, ← bV4_eq, ← bV3_eq, ← bV2_eq, ← bV1_eq]
  simp only [ev4_sub_smul, ev4_f hf hc, ev4_g hf hg hb hc, ev4_s hf hg hs hb hc hb', h0]
  simp only [wB, mul_sub, mul_smul_comm, mul_one, ← mul_assoc]

theorem ev4_wC : ev4 f g s (cV10 t) = (cA t • 1 + cB t • s) * wC t f g s := by
  have h0 : ev4 f g s (cV0 t) = cA t • 1 + cB t • s := by
    simp [ev4, ev3, cV0, cA, cB]
  rw [← cV10_eq, ← cV9_eq, ← cV8_eq, ← cV7_eq, ← cV6_eq, ← cV5_eq, ← cV4_eq, ← cV3_eq, ← cV2_eq,
    ← cV1_eq]
  simp only [ev4_sub_smul, ev4_f hf hc, ev4_g hf hg hb hc, ev4_s hf hg hs hb hc hb', h0]
  simp only [wC, mul_sub, mul_smul_comm, mul_one, ← mul_assoc]

omit hf hs hb hc hb' in
/-- `B10` in the vertices, times `t^6`. -/
theorem vtx_wB : ((f * (g - (t - 1) • 1)) * (g * (s - (t - 1) • 1)) ^ 2) ^ 2 =
    t ^ 2 • wB t f g s := by
  have h : (g - (t - 1) • 1) * g = t • 1 := by rw [sub_mul, hg, smul_mul_assoc, one_mul]; module
  have e : ∀ x : A, f * (g - (t - 1) • 1) * (g * x) = t • (f * x) := fun x => by
    calc _ = f * ((g - (t - 1) • 1) * g) * x := by simp only [mul_assoc]
      _ = _ := by rw [h, mul_smul_comm, mul_one, smul_mul_assoc]
  rw [pow_two (g * _), ← mul_assoc, e, pow_two, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, smul_smul,
    ← pow_two, wB]
  simp only [mul_assoc]

omit hf hs hb hc hb' in
/-- The reverse word in the vertices, times `t^6`. -/
theorem vtx_wC : ((g * (s - (t - 1) • 1)) ^ 2 * (f * (g - (t - 1) • 1))) ^ 2 =
    t • wC t f g s := by
  have h : (g - (t - 1) • 1) * g = t • 1 := by rw [sub_mul, hg, smul_mul_assoc, one_mul]; module
  have e : ∀ x y : A, x * (f * (g - (t - 1) • 1)) * (g * y) = t • (x * (f * y)) := fun x y => by
    calc _ = x * f * ((g - (t - 1) • 1) * g) * y := by simp only [mul_assoc]
      _ = _ := by
        rw [h, mul_smul_comm, mul_one, smul_mul_assoc]; simp only [mul_assoc]
  rw [pow_two (_ * (f * _)), pow_two (g * _), mul_assoc (g * _) (g * _) (f * _)]
  have e2 := e (g * (s - (t - 1) • 1) * (g * (s - (t - 1) • 1)))
    ((s - (t - 1) • 1) * (g * (s - (t - 1) • 1) * (f * (g - (t - 1) • 1))))
  rw [wC]
  simp only [mul_assoc] at e2 ⊢
  exact e2

end Word

/-! ## 4. The expected deuterons -/

section Levels
variable {q qi z : R}

/-- `(q² V)³` in coordinates. -/
theorem cube_ev3 {A : Type*} [Ring A] [Algebra R A] {t : R} {f g : A}
    (hf : f * f = (t - 1) • f + t • 1) (hg : g * g = (t - 1) • g + t • 1)
    (hb : f * g * f = g * f * g) : (f * (g - (t - 1) • 1)) ^ 3 = ev3 f g (cube t) := by
  have h : ∀ w, ev3 f g (r3g t (r3f t w) - (t - 1) • r3f t w) =
      ev3 f g w * (f * (g - (t - 1) • 1)) := fun w => by
    rw [ev3_sub, ev3_smul, ev3_g hf hg hb, ev3_f hf, mul_sub, mul_sub, mul_smul_comm, mul_one,
      mul_smul_comm, mul_assoc]
  have h1 : ev3 f g (![1, 0, 0, 0, 0, 0] : Fin 6 → R) = (1 : A) := by simp [ev3]
  rw [← cube_eq]
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id, h, h1, one_mul,
    pow_succ, pow_zero]

/-- `q² V(0)` on any number of strands. -/
def vT (q qi : R) (n : ℕ) (h : 1 < n) : Hecke R q qi n :=
  T q qi n ⟨0, by omega⟩ * (T q qi n ⟨1, h⟩ - (q ^ 2 - 1) • 1)

theorem incl_vT (n : ℕ) (h : 1 < n) :
    heckeIncl R q qi n (vT q qi n h) = vT q qi (n + 1) (by omega) := by
  simp only [vT, map_mul, map_sub, map_smul, map_one, incl_T]; rfl

/-- The second nucleon, expected onto `H₅(q)`, in the normalised generator. -/
theorem nucleon_coeff (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    ((q ^ 2 + 1) * q ^ 6) • ((1 - (q - qi) ^ 4 + (q - qi) ^ 3 * z) • (1 : Hecke R q qi 4) +
      (-(q - qi) ^ 5 - (q - qi) ^ 3 + (q - qi) ^ 4 * z) • Hecke.σ R q qi 4 3) =
      cA (q ^ 2) • 1 + cB (q ^ 2) • T q qi 4 3 := by
  have hc : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
  have hA : (q ^ 2 + 1) * q ^ 6 * (1 - (q - qi) ^ 4 + (q - qi) ^ 3 * z) = cA (q ^ 2) := by
    calc _ = (q ^ 2 + 1) * q ^ 2 * (q ^ 4 - (q * (q - qi)) ^ 4) +
          q ^ 3 * (q * (q - qi)) ^ 3 * (z * (q ^ 2 + 1)) := by ring
      _ = _ := by rw [hc, hz, cA]; ring
  have hB : (q ^ 2 + 1) * q ^ 5 * (-(q - qi) ^ 5 - (q - qi) ^ 3 + (q - qi) ^ 4 * z) =
      cB (q ^ 2) := by
    calc _ = -(q ^ 2 + 1) * ((q * (q - qi)) ^ 5 + q ^ 2 * (q * (q - qi)) ^ 3) +
          q * (q * (q - qi)) ^ 4 * (z * (q ^ 2 + 1)) := by ring
      _ = _ := by rw [hc, hz, cB]; ring
  rw [smul_add, smul_smul, smul_smul, hA, T, smul_smul, ← hB]
  congr 2
  ring

/-- The deuteron with bond `B`, expected onto `H₅(q)`. -/
theorem x5_eq (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (B : Hecke R q qi 4) :
    (q ^ 12 * (q ^ 2 + 1)) • condExp q qi z 4 (free6 q qi * heckeIncl R q qi 4 B) =
      vT q qi 4 (by omega) ^ 3 * (cA (q ^ 2) • 1 + cB (q ^ 2) • T q qi 4 3) * B := by
  have hv : vT q qi 4 (by omega) ^ 3 = q ^ 6 • vtx q qi 4 0 (by omega) ^ 3 := by
    rw [vT, ← smul_vtx hq 4 0 (by omega), smul_pow, ← pow_mul]
  rw [condExp_word z hq, ← nucleon_coeff hq hz, hv, smul_mul_smul_comm, smul_mul_assoc]
  congr 1
  ring

theorem b10_wB (hq : q * qi = 1) : q ^ 12 • b10 q qi 4 (by omega) =
    q ^ 4 • wB (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3) := by
  have h := vtx_wB (f := T q qi 4 1) (s := T q qi 4 3) (T_quad hq 4 2)
  have h1 := smul_vtx hq 4 1 (by omega)
  have h2 := smul_vtx hq 4 2 (by omega)
  rw [show q ^ 4 = (q ^ 2) ^ 2 by ring, ← h]
  change _ = ((T q qi 4 ⟨1, by omega⟩ * (T q qi 4 ⟨1 + 1, by omega⟩ - (q ^ 2 - 1) • 1)) *
    (T q qi 4 ⟨2, by omega⟩ * (T q qi 4 ⟨2 + 1, by omega⟩ - (q ^ 2 - 1) • 1)) ^ 2) ^ 2
  rw [← h1, ← h2, b10, smul_pow, smul_mul_smul_comm, smul_pow]
  congr 1
  ring

theorem b10rev_wC (hq : q * qi = 1) : q ^ 12 • b10rev q qi 4 (by omega) =
    q ^ 2 • wC (q ^ 2) (T q qi 4 1) (T q qi 4 2) (T q qi 4 3) := by
  have h := vtx_wC (f := T q qi 4 1) (s := T q qi 4 3) (T_quad hq 4 2)
  have h1 := smul_vtx hq 4 1 (by omega)
  have h2 := smul_vtx hq 4 2 (by omega)
  rw [← h]
  change _ = ((T q qi 4 ⟨2, by omega⟩ * (T q qi 4 ⟨2 + 1, by omega⟩ - (q ^ 2 - 1) • 1)) ^ 2 *
    (T q qi 4 ⟨1, by omega⟩ * (T q qi 4 ⟨1 + 1, by omega⟩ - (q ^ 2 - 1) • 1))) ^ 2
  rw [← h1, ← h2, b10rev, smul_pow, smul_mul_smul_comm, smul_pow]
  congr 1
  ring

/-- The deuteron with bond word `w`, expected onto `H₄(q)`, `H₃(q)`, `H₂(q)` and `H₁(q)`. -/
noncomputable def x4 (q qi z : R) (w : Hecke R q qi 5) : Hecke R q qi 3 :=
  condExp q qi z 3 (condExp q qi z 4 (free6 q qi * w))
/-- See `x4`. -/
noncomputable def x3 (q qi z : R) (w : Hecke R q qi 5) : Hecke R q qi 2 :=
  condExp q qi z 2 (x4 q qi z w)
/-- See `x4`. -/
noncomputable def x2 (q qi z : R) (w : Hecke R q qi 5) : Hecke R q qi 1 :=
  condExp q qi z 1 (x3 q qi z w)
/-- See `x4`. -/
noncomputable def x1 (q qi z : R) (w : Hecke R q qi 5) : Hecke R q qi 0 :=
  condExp q qi z 0 (x2 q qi z w)

/-- From five strands to four, for a bond word given in coordinates. -/
theorem x4_of (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) {B W : Hecke R q qi 4} {c : R}
    {v : Fin 4 → Fin 6 → R} (hB : q ^ 12 • B = c • W)
    (hv : ev4 (T q qi 4 1) (T q qi 4 2) (T q qi 4 3) v =
      (cA (q ^ 2) • 1 + cB (q ^ 2) • T q qi 4 3) * W) :
    (q ^ 24 * (q ^ 2 + 1) ^ 2) • x4 q qi z (heckeIncl R q qi 4 B) =
      c • (vT q qi 3 (by omega) ^ 3 * ev3 (T q qi 3 1) (T q qi 3 2) (ex4 (q ^ 2) v)) := by
  have h5 := x5_eq hq hz B
  have hd := down4 hz 3 (vT q qi 3 (by omega) ^ 3) (T q qi 3 1) (T q qi 3 2) (T_quad hq 3 1)
    (T_quad hq 3 2) (T_braid 3 1 (by decide)) v
  rw [map_pow, incl_vT, incl_T, incl_T] at hd
  rw [← hd, smul_comm c, ← map_smul]
  change _ = (q ^ 2 + 1) • condExp q qi z 3 (c • (vT q qi 4 (by omega) ^ 3 *
    ev4 (T q qi 4 1) (T q qi 4 2) (T q qi 4 3) v))
  rw [hv, ← mul_assoc, ← mul_smul_comm, ← hB, mul_smul_comm, ← h5, x4, map_smul, map_smul,
    smul_smul, smul_smul]
  congr 1
  ring

theorem x4_b10 (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1) ^ 2) • x4 q qi z (b10 q qi 5 (by omega)) =
      q ^ 4 • (vT q qi 3 (by omega) ^ 3 * ev3 (T q qi 3 1) (T q qi 3 2) (bY (q ^ 2))) := by
  rw [← incl_b10, ← bY_eq]
  exact x4_of hq hz (b10_wB hq) (ev4_wB (T_quad hq 4 1) (T_quad hq 4 2) (T_quad hq 4 3)
    (T_braid 4 1 (by decide)) (T_comm 4 3 1 (by decide)).symm (T_braid 4 2 (by decide)))

theorem x4_b10rev (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 24 * (q ^ 2 + 1) ^ 2) • x4 q qi z (b10rev q qi 5 (by omega)) =
      q ^ 2 • (vT q qi 3 (by omega) ^ 3 * ev3 (T q qi 3 1) (T q qi 3 2) (cY (q ^ 2))) := by
  rw [← incl_b10rev, ← cY_eq]
  exact x4_of hq hz (b10rev_wC hq) (ev4_wC (T_quad hq 4 1) (T_quad hq 4 2) (T_quad hq 4 3)
    (T_braid 4 1 (by decide)) (T_comm 4 3 1 (by decide)).symm (T_braid 4 2 (by decide)))

variable {c : R} {w : Hecke R q qi 5}

theorem x3_of (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) {y : Fin 6 → R}
    (h : (q ^ 24 * (q ^ 2 + 1) ^ 2) • x4 q qi z w =
      c • (vT q qi 3 (by omega) ^ 3 * ev3 (T q qi 3 1) (T q qi 3 2) y)) :
    (q ^ 24 * (q ^ 2 + 1) ^ 3) • x3 q qi z w =
      c • (vT q qi 2 (by omega) ^ 3 * (exa (q ^ 2) y • 1 + exb (q ^ 2) y • T q qi 2 1)) := by
  have hd := down3 hz 2 (vT q qi 2 (by omega) ^ 3) (T q qi 2 1) (T_quad hq 2 1) y
  rw [map_pow, incl_vT, incl_T] at hd
  rw [← hd, smul_comm c, ← map_smul]
  change _ = (q ^ 2 + 1) • condExp q qi z 2 (c • (vT q qi 3 (by omega) ^ 3 *
    ev3 (T q qi 3 1) (T q qi 3 2) y))
  rw [← h, x3, map_smul, smul_smul]
  congr 1
  ring

theorem x2_of (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) {a b : R}
    (h : (q ^ 24 * (q ^ 2 + 1) ^ 3) • x3 q qi z w =
      c • (vT q qi 2 (by omega) ^ 3 * (a • 1 + b • T q qi 2 1))) :
    (q ^ 24 * (q ^ 2 + 1) ^ 4) • x2 q qi z w =
      c • (exa (q ^ 2) (a • cube (q ^ 2) + b • r3g (q ^ 2) (cube (q ^ 2))) • 1 +
        exb (q ^ 2) (a • cube (q ^ 2) + b • r3g (q ^ 2) (cube (q ^ 2))) • T q qi 1 0) := by
  have hd := down3 hz 1 1 (T q qi 1 0) (T_quad hq 1 0)
    (a • cube (q ^ 2) + b • r3g (q ^ 2) (cube (q ^ 2)))
  have hq0 := T_quad hq 2 0
  have hq1 := T_quad hq 2 1
  have hb := T_braid (q := q) (qi := qi) 2 0 (by decide)
  have e : ev3 (T q qi 2 0) (T q qi 2 1) (a • cube (q ^ 2) + b • r3g (q ^ 2) (cube (q ^ 2))) =
      vT q qi 2 (by omega) ^ 3 * (a • 1 + b • T q qi 2 1) := by
    have hc := cube_ev3 hq0 hq1 hb
    rw [ev3_add, ev3_smul, ev3_smul, ev3_g hq0 hq1 hb, ← hc, mul_add, mul_smul_comm,
      mul_smul_comm, mul_one]
    rfl
  rw [one_mul, map_one, one_mul, incl_T] at hd
  rw [← hd, smul_comm c, ← map_smul]
  change _ = (q ^ 2 + 1) • condExp q qi z 1 (c • ev3 (T q qi 2 0) (T q qi 2 1) _)
  rw [e, ← h, x2, map_smul, smul_smul]
  congr 1
  ring

theorem x1_of (hz : z * (q ^ 2 + 1) = q ^ 3) {a b : R}
    (h : (q ^ 24 * (q ^ 2 + 1) ^ 4) • x2 q qi z w = c • (a • 1 + b • T q qi 1 0)) :
    (q ^ 24 * (q ^ 2 + 1) ^ 5) • x1 q qi z w =
      (c * ((q ^ 2 + 1) * a + (q ^ 2) ^ 2 * b)) • 1 := by
  have h0 := condExp_incl q qi z 0 1
  have h1 := condExp_T hz 0 (1 : Hecke R q qi 0) 1
  simp only [map_one, one_mul, mul_one] at h0 h1
  have h2 := congrArg (fun x => (q ^ 2 + 1) • condExp q qi z 0 x) h
  simp only [map_smul, map_add, h0] at h2
  change _ = (q ^ 2 + 1) • c • (a • 1 + b • condExp q qi z 0 (T q qi 1 (Fin.last 0))) at h2
  rw [smul_comm _ c, smul_add, smul_comm _ b, h1] at h2
  rw [x1, show q ^ 24 * (q ^ 2 + 1) ^ 5 = (q ^ 2 + 1) * (q ^ 24 * (q ^ 2 + 1) ^ 4) by ring,
    mul_smul, h2]
  module

end Levels

end QOU.Nuclear.BondWordB10Characters
