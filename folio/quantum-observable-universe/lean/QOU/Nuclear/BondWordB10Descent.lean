import QOU.Nuclear.BondWordB10Characters

/-!
# Coordinates for the bond word `B10` on one to four strands

Bean `qou-qfnb`. Reading 3 asks for the characters of the deuteron `F · bond` after the conditional
expectation onto `H_m(q)`, for every `m ≤ 6`. This file sets up the coordinates in
which that expectation is computed for `m ≤ 4`, for the word `B10` and its reverse.

* **Normalisation.** `T_i = q σ_i` satisfies `T² = (t - 1) T + t` with `t = q²`, so every
  coefficient is a polynomial in `t` with integer coefficients. The inverse is `t T⁻¹ = T - (t - 1)`.
* **Coordinates.** `⟨f, g⟩ = H₃` has the basis `1, f, g, fg, gf, fgf`, and `⟨f, g, s⟩ = H₄` is a free
  left `H₃`-module on `1, s, sg, sgf` (Geck–Pfeiffer, §4.4). `r3f`, `r3g`, `mF`, `mG`, `mS` are right
  multiplication in these coordinates, and `ev3`, `ev4` read coordinates back as elements.
* **Expectation.** On coordinates it is `ex4`, and one level down `exa`, `exb`, from
  `(q² + 1) E(T_last) = t²` and the bimodule property.
* `BondWordB10Levels` applies this to the two words.

Everything holds over a commutative ring with `q · qi = 1` and `z (q² + 1) = q³`. Nothing numerical
enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondWordB10Characters

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.OcneanuExpectationHecke

variable {R : Type*} [CommRing R]
set_option maxHeartbeats 4000000

local macro "coord_ring" "[" ls:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (funext i j
             fin_cases i <;> fin_cases j <;> simp [$ls,*] <;> ring))

local macro "coord_ring1" "[" ls:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (funext j
             fin_cases j <;> simp [$ls,*] <;> ring))

/-! ## 1. Coordinates -/

section Coord
variable (t : R)

/-- Right multiplication by `f` on the coordinates `1, f, g, fg, gf, fgf`. -/
def r3f (w : Fin 6 → R) : Fin 6 → R :=
  ![t * w 1, w 0 + (t - 1) * w 1, t * w 4, t * w 5, w 2 + (t - 1) * w 4, w 3 + (t - 1) * w 5]

/-- Right multiplication by `g`. -/
def r3g (w : Fin 6 → R) : Fin 6 → R :=
  ![t * w 2, t * w 3, w 0 + (t - 1) * w 2, w 1 + (t - 1) * w 3, t * w 5, w 4 + (t - 1) * w 5]

/-- Right multiplication by `f` on the slots `1, s, sg, sgf`. -/
def mF (v : Fin 4 → Fin 6 → R) : Fin 4 → Fin 6 → R :=
  ![r3f t (v 0), r3f t (v 1), t • v 3, v 2 + (t - 1) • v 3]

/-- Right multiplication by `g` on the slots. -/
def mG (v : Fin 4 → Fin 6 → R) : Fin 4 → Fin 6 → R :=
  ![r3g t (v 0), t • v 2, v 1 + (t - 1) • v 2, r3f t (v 3)]

/-- Right multiplication by `s` on the slots. -/
def mS (v : Fin 4 → Fin 6 → R) : Fin 4 → Fin 6 → R :=
  ![t • v 1, v 0 + (t - 1) • v 1, r3g t (v 2), r3g t (v 3)]

/-! The entries of these vectors, as rewriting rules. -/

theorem r3f_0 (w : Fin 6 → R) : r3f t w 0 = t * w 1 := rfl
theorem r3f_1 (w : Fin 6 → R) : r3f t w 1 = w 0 + (t - 1) * w 1 := rfl
theorem r3f_2 (w : Fin 6 → R) : r3f t w 2 = t * w 4 := rfl
theorem r3f_3 (w : Fin 6 → R) : r3f t w 3 = t * w 5 := rfl
theorem r3f_4 (w : Fin 6 → R) : r3f t w 4 = w 2 + (t - 1) * w 4 := rfl
theorem r3f_5 (w : Fin 6 → R) : r3f t w 5 = w 3 + (t - 1) * w 5 := rfl
theorem r3g_0 (w : Fin 6 → R) : r3g t w 0 = t * w 2 := rfl
theorem r3g_1 (w : Fin 6 → R) : r3g t w 1 = t * w 3 := rfl
theorem r3g_2 (w : Fin 6 → R) : r3g t w 2 = w 0 + (t - 1) * w 2 := rfl
theorem r3g_3 (w : Fin 6 → R) : r3g t w 3 = w 1 + (t - 1) * w 3 := rfl
theorem r3g_4 (w : Fin 6 → R) : r3g t w 4 = t * w 5 := rfl
theorem r3g_5 (w : Fin 6 → R) : r3g t w 5 = w 4 + (t - 1) * w 5 := rfl
theorem mF_0 (v : Fin 4 → Fin 6 → R) : mF t v 0 = r3f t (v 0) := rfl
theorem mF_1 (v : Fin 4 → Fin 6 → R) : mF t v 1 = r3f t (v 1) := rfl
theorem mF_2 (v : Fin 4 → Fin 6 → R) : mF t v 2 = t • v 3 := rfl
theorem mF_3 (v : Fin 4 → Fin 6 → R) : mF t v 3 = v 2 + (t - 1) • v 3 := rfl
theorem mG_0 (v : Fin 4 → Fin 6 → R) : mG t v 0 = r3g t (v 0) := rfl
theorem mG_1 (v : Fin 4 → Fin 6 → R) : mG t v 1 = t • v 2 := rfl
theorem mG_2 (v : Fin 4 → Fin 6 → R) : mG t v 2 = v 1 + (t - 1) • v 2 := rfl
theorem mG_3 (v : Fin 4 → Fin 6 → R) : mG t v 3 = r3f t (v 3) := rfl
theorem mS_0 (v : Fin 4 → Fin 6 → R) : mS t v 0 = t • v 1 := rfl
theorem mS_1 (v : Fin 4 → Fin 6 → R) : mS t v 1 = v 0 + (t - 1) • v 1 := rfl
theorem mS_2 (v : Fin 4 → Fin 6 → R) : mS t v 2 = r3g t (v 2) := rfl
theorem mS_3 (v : Fin 4 → Fin 6 → R) : mS t v 3 = r3g t (v 3) := rfl

/-- The expectation `H₄ → H₃` in coordinates, times `t + 1`. -/
def ex4 (v : Fin 4 → Fin 6 → R) : Fin 6 → R :=
  (t + 1) • v 0 + t ^ 2 • (v 1 + r3g t (v 2) + r3f t (r3g t (v 3)))

/-- The expectation `H₃ → H₂` in coordinates, times `t + 1`: the unit part. -/
def exa (w : Fin 6 → R) : R := (t + 1) * w 0 + t ^ 2 * (w 2 + t * w 5)

/-- The expectation `H₃ → H₂` in coordinates, times `t + 1`: the coefficient of `f`. -/
def exb (w : Fin 6 → R) : R := (t + 1) * w 1 + t ^ 2 * (w 3 + w 4 + (t - 1) * w 5)

variable {A : Type*} [Ring A] [Algebra R A] {f g s : A}

/-- The element of `⟨f, g⟩` with coordinates `w`. -/
def ev3 (f g : A) (w : Fin 6 → R) : A :=
  w 0 • 1 + w 1 • f + w 2 • g + w 3 • (f * g) + w 4 • (g * f) + w 5 • (f * g * f)

/-- The element of `⟨f, g, s⟩` with coordinates `v`. -/
def ev4 (f g s : A) (v : Fin 4 → Fin 6 → R) : A :=
  ev3 f g (v 0) + ev3 f g (v 1) * s + ev3 f g (v 2) * (s * g) + ev3 f g (v 3) * (s * g * f)

theorem ev3_add (f g : A) (v w : Fin 6 → R) : ev3 f g (v + w) = ev3 f g v + ev3 f g w := by
  simp only [ev3, Pi.add_apply]; module
theorem ev3_smul (f g : A) (c : R) (w : Fin 6 → R) : ev3 f g (c • w) = c • ev3 f g w := by
  simp only [ev3, Pi.smul_apply, smul_eq_mul]; module
theorem ev3_sub (f g : A) (v w : Fin 6 → R) : ev3 f g (v - w) = ev3 f g v - ev3 f g w := by
  simp only [ev3, Pi.sub_apply]; module

variable {t}

theorem ev3_f (hf : f * f = (t - 1) • f + t • 1) (w : Fin 6 → R) :
    ev3 f g (r3f t w) = ev3 f g w * f := by
  have h1 : g * f * f = (t - 1) • (g * f) + t • g := by
    rw [mul_assoc, hf, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  have h2 : f * g * f * f = (t - 1) • (f * g * f) + t • (f * g) := by
    rw [mul_assoc, hf, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  simp only [ev3, add_mul, smul_mul_assoc, one_mul, hf, h1, h2]
  simp only [r3f_0, r3f_1, r3f_2, r3f_3, r3f_4, r3f_5]
  module

theorem ev3_g (hf : f * f = (t - 1) • f + t • 1) (hg : g * g = (t - 1) • g + t • 1)
    (hb : f * g * f = g * f * g) (w : Fin 6 → R) :
    ev3 f g (r3g t w) = ev3 f g w * g := by
  have h1 : f * g * g = (t - 1) • (f * g) + t • f := by
    rw [mul_assoc, hg, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  have h2 : f * g * f * g = (t - 1) • (f * g * f) + t • (g * f) := by
    calc f * g * f * g = f * (g * f * g) := by simp only [mul_assoc]
      _ = f * f * (g * f) := by rw [← hb]; simp only [mul_assoc]
      _ = _ := by rw [hf, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, mul_assoc]
  simp only [ev3, add_mul, smul_mul_assoc, one_mul, hg, h1, h2, ← hb]
  simp only [r3g_0, r3g_1, r3g_2, r3g_3, r3g_4, r3g_5]
  module

theorem quad_right (hf : f * f = (t - 1) • f + t • 1) (x : A) :
    x * f * f = (t - 1) • (x * f) + t • x := by
  rw [mul_assoc, hf, mul_add, mul_smul_comm, mul_smul_comm, mul_one]

theorem ev4_f (hf : f * f = (t - 1) • f + t • 1) (hc : f * s = s * f)
    (v : Fin 4 → Fin 6 → R) : ev4 f g s (mF t v) = ev4 f g s v * f := by
  simp only [ev4, mF_0, mF_1, mF_2, mF_3, ev3_f hf, ev3_add, ev3_smul, add_mul]
  generalize ev3 f g (v 0) = a, ev3 f g (v 1) = b, ev3 f g (v 2) = c, ev3 f g (v 3) = d
  have h1 : b * f * s = b * s * f := by rw [mul_assoc, hc, mul_assoc]
  have h3 := quad_right hf (d * (s * g))
  simp only [← mul_assoc] at h3 ⊢
  rw [h1, h3]
  simp only [smul_mul_assoc]
  module

theorem ev4_g (hf : f * f = (t - 1) • f + t • 1) (hg : g * g = (t - 1) • g + t • 1)
    (hb : f * g * f = g * f * g) (hc : f * s = s * f)
    (v : Fin 4 → Fin 6 → R) : ev4 f g s (mG t v) = ev4 f g s v * g := by
  simp only [ev4, mG_0, mG_1, mG_2, mG_3, ev3_f hf, ev3_g hf hg hb, ev3_add, ev3_smul, add_mul]
  generalize ev3 f g (v 0) = a, ev3 f g (v 1) = b, ev3 f g (v 2) = c, ev3 f g (v 3) = d
  have h2 := quad_right hg (c * s)
  have h3 : d * (s * g * f) * g = d * f * (s * g * f) := by
    calc d * (s * g * f) * g = d * (s * (g * f * g)) := by simp only [mul_assoc]
      _ = d * (s * f * (g * f)) := by rw [← hb]; simp only [mul_assoc]
      _ = _ := by rw [← hc]; simp only [mul_assoc]
  rw [h3]
  simp only [← mul_assoc] at h2 ⊢
  rw [h2]
  simp only [smul_mul_assoc]
  module

theorem ev4_s (hf : f * f = (t - 1) • f + t • 1) (hg : g * g = (t - 1) • g + t • 1)
    (hs : s * s = (t - 1) • s + t • 1) (hb : f * g * f = g * f * g) (hc : f * s = s * f)
    (hb' : g * s * g = s * g * s)
    (v : Fin 4 → Fin 6 → R) : ev4 f g s (mS t v) = ev4 f g s v * s := by
  simp only [ev4, mS_0, mS_1, mS_2, mS_3, ev3_g hf hg hb, ev3_add, ev3_smul, add_mul]
  generalize ev3 f g (v 0) = a, ev3 f g (v 1) = b, ev3 f g (v 2) = c, ev3 f g (v 3) = d
  have h1 := quad_right hs b
  have h2 : c * (s * g) * s = c * g * (s * g) := by
    rw [mul_assoc c, ← hb']; simp only [mul_assoc]
  have h3 : d * (s * g * f) * s = d * g * (s * g * f) := by
    calc d * (s * g * f) * s = d * (s * g * (f * s)) := by simp only [mul_assoc]
      _ = d * (s * g * s * f) := by rw [hc]; simp only [mul_assoc]
      _ = _ := by rw [← hb']; simp only [mul_assoc]
  rw [h1, h2, h3]
  simp only [smul_mul_assoc]
  module

theorem ev4_sub_smul (f g s : A) (c : R) (v w : Fin 4 → Fin 6 → R) :
    ev4 f g s (v - c • w) = ev4 f g s v - c • ev4 f g s w := by
  simp only [ev4, Pi.sub_apply, Pi.smul_apply, ev3_sub, ev3_smul, sub_mul, smul_mul_assoc]
  module

end Coord

/-! ## 3. The words, in coordinates

`bV k` and `cV k` are the coordinates of the partial products of `A + B s` with the first `k`
letters of `B10 ~ (f s⁻¹ g s⁻¹)²` and of its reverse `~ g s⁻¹ g s⁻¹ f s⁻¹ g s⁻¹ f g⁻¹`. -/

section Data
variable (t : R)

/-- The unit part of `(q² + 1) q⁶ E(V(3)³)`. -/
def cA : R := 2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 - t

/-- The coefficient of `q σ_3` in `(q² + 1) q⁶ E(V(3)³)`. -/
def cB : R := -t ^ 5 + 3 * t ^ 4 - 4 * t ^ 3 + 4 * t ^ 2 - 3 * t + 1

/-- Coordinates after 0 letters. -/
def bV0 : Fin 4 → Fin 6 → R :=
  ![![2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 - t, 0, 0, 0, 0, 0],
    ![-t ^ 5 + 3 * t ^ 4 - 4 * t ^ 3 + 4 * t ^ 2 - 3 * t + 1, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

/-- Coordinates after 1 letters. -/
def bV1 : Fin 4 → Fin 6 → R :=
  ![![0, 2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 - t, 0, 0, 0, 0],
    ![0, -t ^ 5 + 3 * t ^ 4 - 4 * t ^ 3 + 4 * t ^ 2 - 3 * t + 1, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem bV1_eq : mF t (bV0 t) = bV1 t := by
  coord_ring [mF, r3f, r3g, bV0, bV1]

/-- Coordinates after 2 letters. -/
def bV2 : Fin 4 → Fin 6 → R :=
  ![![0, -t ^ 6 + t ^ 5 - t ^ 3 + t ^ 2, 0, 0, 0, 0],
    ![0, 2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 - t, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem bV2_eq : mS t (bV1 t) - (t - 1) • bV1 t = bV2 t := by
  coord_ring [mS, r3f, r3g, bV1, bV2]

/-- Coordinates after 3 letters. -/
def bV3 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, -t ^ 6 + t ^ 5 - t ^ 3 + t ^ 2, 0, 0],
    ![0, 0, 0, 0, 0, 0],
    ![0, 2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 - t, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem bV3_eq : mG t (bV2 t) = bV3 t := by
  coord_ring [mG, r3f, r3g, bV2, bV3]

/-- Coordinates after 4 letters. -/
def bV4 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, t ^ 7 - 2 * t ^ 6 + t ^ 5 + t ^ 4 - 2 * t ^ 3 + t ^ 2, 0, 0],
    ![0, 0, 0, -t ^ 6 + t ^ 5 - t ^ 3 + t ^ 2, 0, 0],
    ![0, -2 * t ^ 5 + 4 * t ^ 4 - 5 * t ^ 3 + 4 * t ^ 2 - t, 0, 2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 -
      t, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem bV4_eq : mS t (bV3 t) - (t - 1) • bV3 t = bV4 t := by
  coord_ring [mS, r3f, r3g, bV3, bV4]

/-- Coordinates after 5 letters. -/
def bV5 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, 0, 0, t ^ 7 - 2 * t ^ 6 + t ^ 5 + t ^ 4 - 2 * t ^ 3 + t ^ 2],
    ![0, 0, 0, 0, 0, -t ^ 6 + t ^ 5 - t ^ 3 + t ^ 2],
    ![0, 0, 0, 0, 0, 0],
    ![0, -2 * t ^ 5 + 4 * t ^ 4 - 5 * t ^ 3 + 4 * t ^ 2 - t, 0, 2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 -
      t, 0, 0]]

theorem bV5_eq : mF t (bV4 t) = bV5 t := by
  coord_ring [mF, r3f, r3g, bV4, bV5]

/-- Coordinates after 6 letters. -/
def bV6 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, 0, 0, -t ^ 8 + 2 * t ^ 7 - 2 * t ^ 6 + 2 * t ^ 4 - 2 * t ^ 3 + t ^ 2],
    ![0, 0, 0, 0, 0, t ^ 7 - 2 * t ^ 6 + t ^ 5 + t ^ 4 - 2 * t ^ 3 + t ^ 2],
    ![0, 0, 0, 0, 0, 0],
    ![0, 2 * t ^ 6 - 4 * t ^ 5 + 7 * t ^ 4 - 6 * t ^ 3 + 4 * t ^ 2 - t, 0, -2 * t ^ 5 + 4 * t ^ 4 -
      5 * t ^ 3 + 4 * t ^ 2 - t, 0, 0]]

theorem bV6_eq : mS t (bV5 t) - (t - 1) • bV5 t = bV6 t := by
  coord_ring [mS, r3f, r3g, bV5, bV6]

/-- Coordinates after 7 letters. -/
def bV7 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, 0, -t ^ 9 + 2 * t ^ 8 - 2 * t ^ 7 + 2 * t ^ 5 - 2 * t ^ 4 + t ^ 3, -t ^ 9 +
      3 * t ^ 8 - 4 * t ^ 7 + 2 * t ^ 6 + 2 * t ^ 5 - 4 * t ^ 4 + 3 * t ^ 3 - t ^ 2],
    ![0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, t ^ 7 - 2 * t ^ 6 + t ^ 5 + t ^ 4 - 2 * t ^ 3 + t ^ 2],
    ![2 * t ^ 7 - 4 * t ^ 6 + 7 * t ^ 5 - 6 * t ^ 4 + 4 * t ^ 3 - t ^ 2, 2 * t ^ 7 - 6 * t ^ 6 +
      11 * t ^ 5 - 13 * t ^ 4 + 10 * t ^ 3 - 5 * t ^ 2 + t, 0, 0, 0, -2 * t ^ 5 + 4 * t ^ 4 -
      5 * t ^ 3 + 4 * t ^ 2 - t]]

theorem bV7_eq : mG t (bV6 t) = bV7 t := by
  coord_ring [mG, r3f, r3g, bV6, bV7]

/-- Coordinates after 8 letters. -/
def bV8 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, 0, t ^ 10 - 3 * t ^ 9 + 4 * t ^ 8 - 2 * t ^ 7 - 2 * t ^ 6 + 4 * t ^ 5 - 3 * t ^ 4 +
      t ^ 3, t ^ 10 - 4 * t ^ 9 + 7 * t ^ 8 - 6 * t ^ 7 + 6 * t ^ 5 - 7 * t ^ 4 + 4 * t ^ 3 -
      t ^ 2],
    ![0, 0, 0, 0, -t ^ 9 + 2 * t ^ 8 - 2 * t ^ 7 + 2 * t ^ 5 - 2 * t ^ 4 + t ^ 3, -t ^ 9 +
      3 * t ^ 8 - 4 * t ^ 7 + 2 * t ^ 6 + 2 * t ^ 5 - 4 * t ^ 4 + 3 * t ^ 3 - t ^ 2],
    ![0, 0, 0, 0, t ^ 8 - 2 * t ^ 7 + t ^ 6 + t ^ 5 - 2 * t ^ 4 + t ^ 3, 0],
    ![-2 * t ^ 8 + 6 * t ^ 7 - 11 * t ^ 6 + 13 * t ^ 5 - 10 * t ^ 4 + 5 * t ^ 3 - t ^ 2,
      -2 * t ^ 8 + 8 * t ^ 7 - 17 * t ^ 6 + 24 * t ^ 5 - 23 * t ^ 4 + 15 * t ^ 3 - 6 * t ^ 2 + t,
      2 * t ^ 7 - 4 * t ^ 6 + 7 * t ^ 5 - 6 * t ^ 4 + 4 * t ^ 3 - t ^ 2, 2 * t ^ 7 - 6 * t ^ 6 +
      11 * t ^ 5 - 13 * t ^ 4 + 10 * t ^ 3 - 5 * t ^ 2 + t, -2 * t ^ 6 + 4 * t ^ 5 - 5 * t ^ 4 +
      4 * t ^ 3 - t ^ 2, 0]]

theorem bV8_eq : mS t (bV7 t) - (t - 1) • bV7 t = bV8 t := by
  coord_ring [mS, r3f, r3g, bV7, bV8]

/-- Coordinates of the word expected onto `H₄(q)`. -/
def bY : Fin 6 → R :=
  ![2 * t ^ 11 - 6 * t ^ 10 + 11 * t ^ 9 - 13 * t ^ 8 + 10 * t ^ 7 - 5 * t ^ 6 + t ^ 5,
      2 * t ^ 11 - 6 * t ^ 10 + 13 * t ^ 9 - 17 * t ^ 8 + 17 * t ^ 7 - 11 * t ^ 6 + 5 * t ^ 5 -
      t ^ 4, 0, -2 * t ^ 9 + 4 * t ^ 8 - 5 * t ^ 7 + 4 * t ^ 6 - t ^ 5, -t ^ 9 + 2 * t ^ 8 -
      2 * t ^ 7 + 2 * t ^ 5 - 2 * t ^ 4 + t ^ 3, t ^ 10 - 5 * t ^ 9 + 10 * t ^ 8 - 12 * t ^ 7 +
      9 * t ^ 6 - 2 * t ^ 5 - 3 * t ^ 4 + 3 * t ^ 3 - t ^ 2]

theorem bY_eq : ex4 t (bV8 t) = bY t := by
  coord_ring1 [ex4, r3f, r3g, bV8, bY]

/-- Unit part, expected onto `H₃(q)`. -/
def ba : R := t ^ 13 - 3 * t ^ 12 + 6 * t ^ 11 - 7 * t ^ 10 + 7 * t ^ 9 - 5 * t ^ 8 + 2 * t ^ 7 -
      t ^ 6

/-- Coefficient of `q σ_1`, expected onto `H₃(q)`. -/
def bb : R := t ^ 13 - 4 * t ^ 12 + 8 * t ^ 11 - 9 * t ^ 10 + 10 * t ^ 9 - 7 * t ^ 8 + 6 * t ^ 7 -
      2 * t ^ 6 + t ^ 5

theorem ba_eq : exa t (bY t) = ba t := by simp [exa, bY, ba]; ring
theorem bb_eq : exb t (bY t) = bb t := by simp [exb, bY, bb]; ring

/-- Coordinates of `(q² V(0))³`. -/
def cube : Fin 6 → R :=
  ![-t ^ 5 + 4 * t ^ 4 - 5 * t ^ 3 + 4 * t ^ 2 - t, -t ^ 5 + 4 * t ^ 4 - 7 * t ^ 3 + 7 * t ^ 2 -
      4 * t + 1, t ^ 4 - 3 * t ^ 3 + 3 * t ^ 2 - t, t ^ 4 - 3 * t ^ 3 + 4 * t ^ 2 - 3 * t + 1,
      -t ^ 3 + 2 * t ^ 2 - t, 0]

theorem cube_eq :
    (fun w => r3g t (r3f t w) - (t - 1) • r3f t w)^[3] ![1, 0, 0, 0, 0, 0] = cube t := by
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id]
  coord_ring1 [r3f, r3g, cube]

/-- Unit part, expected onto `H₂(q)`. -/
def bal : R := t ^ 18 - 3 * t ^ 17 + 6 * t ^ 16 - 5 * t ^ 15 + 3 * t ^ 14 + 6 * t ^ 13 -
      9 * t ^ 12 + 10 * t ^ 11 - 6 * t ^ 10 + 2 * t ^ 9 - t ^ 8

/-- Coefficient of `q σ_0`, expected onto `H₂(q)`. -/
def bbe : R := -t ^ 16 + 6 * t ^ 15 - 14 * t ^ 14 + 23 * t ^ 13 - 28 * t ^ 12 + 25 * t ^ 11 -
      18 * t ^ 10 + 9 * t ^ 9 - 3 * t ^ 8 + t ^ 7

theorem bal_eq : exa t (ba t • cube t + bb t • r3g t (cube t)) = bal t := by
  simp [exa, r3g, cube, ba, bb, bal]; ring
theorem bbe_eq : exb t (ba t • cube t + bb t • r3g t (cube t)) = bbe t := by
  simp [exb, r3g, cube, ba, bb, bbe]; ring

/-- Coordinates after 0 letters. -/
def cV0 : Fin 4 → Fin 6 → R :=
  ![![2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 - t, 0, 0, 0, 0, 0],
    ![-t ^ 5 + 3 * t ^ 4 - 4 * t ^ 3 + 4 * t ^ 2 - 3 * t + 1, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

/-- Coordinates after 1 letters. -/
def cV1 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 - t, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0],
    ![-t ^ 5 + 3 * t ^ 4 - 4 * t ^ 3 + 4 * t ^ 2 - 3 * t + 1, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem cV1_eq : mG t (cV0 t) = cV1 t := by
  coord_ring [mG, r3f, r3g, cV0, cV1]

/-- Coordinates after 2 letters. -/
def cV2 : Fin 4 → Fin 6 → R :=
  ![![0, 0, -2 * t ^ 5 + 4 * t ^ 4 - 5 * t ^ 3 + 4 * t ^ 2 - t, 0, 0, 0],
    ![0, 0, 2 * t ^ 4 - 2 * t ^ 3 + 3 * t ^ 2 - t, 0, 0, 0],
    ![t ^ 6 - 4 * t ^ 5 + 7 * t ^ 4 - 8 * t ^ 3 + 7 * t ^ 2 - 4 * t + 1, 0, -t ^ 5 + 3 * t ^ 4 -
      4 * t ^ 3 + 4 * t ^ 2 - 3 * t + 1, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem cV2_eq : mS t (cV1 t) - (t - 1) • cV1 t = cV2 t := by
  coord_ring [mS, r3f, r3g, cV1, cV2]

/-- Coordinates after 3 letters. -/
def cV3 : Fin 4 → Fin 6 → R :=
  ![![-2 * t ^ 6 + 4 * t ^ 5 - 5 * t ^ 4 + 4 * t ^ 3 - t ^ 2, 0, -2 * t ^ 6 + 6 * t ^ 5 -
      9 * t ^ 4 + 9 * t ^ 3 - 5 * t ^ 2 + t, 0, 0, 0],
    ![t ^ 7 - 4 * t ^ 6 + 7 * t ^ 5 - 8 * t ^ 4 + 7 * t ^ 3 - 4 * t ^ 2 + t, 0, -t ^ 6 +
      3 * t ^ 5 - 4 * t ^ 4 + 4 * t ^ 3 - 3 * t ^ 2 + t, 0, 0, 0],
    ![t ^ 7 - 5 * t ^ 6 + 11 * t ^ 5 - 15 * t ^ 4 + 15 * t ^ 3 - 11 * t ^ 2 + 5 * t - 1, 0,
      -t ^ 6 + 4 * t ^ 5 - 5 * t ^ 4 + 6 * t ^ 3 - 4 * t ^ 2 + 3 * t - 1, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem cV3_eq : mG t (cV2 t) = cV3 t := by
  coord_ring [mG, r3f, r3g, cV2, cV3]

/-- Coordinates after 4 letters. -/
def cV4 : Fin 4 → Fin 6 → R :=
  ![![t ^ 8 - 2 * t ^ 7 + t ^ 6 + t ^ 5 - 2 * t ^ 4 + t ^ 3, 0, t ^ 7 - 5 * t ^ 6 + 11 * t ^ 5 -
      14 * t ^ 4 + 11 * t ^ 3 - 5 * t ^ 2 + t, 0, 0, 0],
    ![-2 * t ^ 6 + 4 * t ^ 5 - 5 * t ^ 4 + 4 * t ^ 3 - t ^ 2, 0, -2 * t ^ 6 + 6 * t ^ 5 -
      9 * t ^ 4 + 9 * t ^ 3 - 5 * t ^ 2 + t, 0, 0, 0],
    ![-t ^ 8 + 5 * t ^ 7 - 12 * t ^ 6 + 21 * t ^ 5 - 24 * t ^ 4 + 22 * t ^ 3 - 13 * t ^ 2 + 5 * t -
      1, 0, t ^ 7 - 5 * t ^ 6 + 11 * t ^ 5 - 15 * t ^ 4 + 15 * t ^ 3 - 11 * t ^ 2 + 5 * t - 1, 0,
      0, 0],
    ![0, 0, 0, 0, 0, 0]]

theorem cV4_eq : mS t (cV3 t) - (t - 1) • cV3 t = cV4 t := by
  coord_ring [mS, r3f, r3g, cV3, cV4]

/-- Coordinates after 5 letters. -/
def cV5 : Fin 4 → Fin 6 → R :=
  ![![0, t ^ 8 - 2 * t ^ 7 + t ^ 6 + t ^ 5 - 2 * t ^ 4 + t ^ 3, 0, 0, t ^ 7 - 5 * t ^ 6 +
      11 * t ^ 5 - 14 * t ^ 4 + 11 * t ^ 3 - 5 * t ^ 2 + t, 0],
    ![0, -2 * t ^ 6 + 4 * t ^ 5 - 5 * t ^ 4 + 4 * t ^ 3 - t ^ 2, 0, 0, -2 * t ^ 6 + 6 * t ^ 5 -
      9 * t ^ 4 + 9 * t ^ 3 - 5 * t ^ 2 + t, 0],
    ![0, 0, 0, 0, 0, 0],
    ![-t ^ 8 + 5 * t ^ 7 - 12 * t ^ 6 + 21 * t ^ 5 - 24 * t ^ 4 + 22 * t ^ 3 - 13 * t ^ 2 + 5 * t -
      1, 0, t ^ 7 - 5 * t ^ 6 + 11 * t ^ 5 - 15 * t ^ 4 + 15 * t ^ 3 - 11 * t ^ 2 + 5 * t - 1, 0,
      0, 0]]

theorem cV5_eq : mF t (cV4 t) = cV5 t := by
  coord_ring [mF, r3f, r3g, cV4, cV5]

/-- Coordinates after 6 letters. -/
def cV6 : Fin 4 → Fin 6 → R :=
  ![![0, -t ^ 9 + 3 * t ^ 8 - 5 * t ^ 7 + 4 * t ^ 6 - 2 * t ^ 5 + t ^ 4, 0, 0, -t ^ 8 + 4 * t ^ 7 -
      10 * t ^ 6 + 16 * t ^ 5 - 16 * t ^ 4 + 11 * t ^ 3 - 5 * t ^ 2 + t, 0],
    ![0, t ^ 8 - 2 * t ^ 7 + t ^ 6 + t ^ 5 - 2 * t ^ 4 + t ^ 3, 0, 0, t ^ 7 - 5 * t ^ 6 +
      11 * t ^ 5 - 14 * t ^ 4 + 11 * t ^ 3 - 5 * t ^ 2 + t, 0],
    ![0, 0, 0, 0, 0, 0],
    ![t ^ 9 - 5 * t ^ 8 + 12 * t ^ 7 - 22 * t ^ 6 + 30 * t ^ 5 - 31 * t ^ 4 + 24 * t ^ 3 -
      13 * t ^ 2 + 5 * t - 1, 0, -t ^ 8 + 5 * t ^ 7 - 12 * t ^ 6 + 21 * t ^ 5 - 24 * t ^ 4 +
      22 * t ^ 3 - 13 * t ^ 2 + 5 * t - 1, 0, 0, 0]]

theorem cV6_eq : mS t (cV5 t) - (t - 1) • cV5 t = cV6 t := by
  coord_ring [mS, r3f, r3g, cV5, cV6]

/-- Coordinates after 7 letters. -/
def cV7 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, -t ^ 9 + 3 * t ^ 8 - 5 * t ^ 7 + 4 * t ^ 6 - 2 * t ^ 5 + t ^ 4, 0, -t ^ 8 +
      4 * t ^ 7 - 10 * t ^ 6 + 16 * t ^ 5 - 16 * t ^ 4 + 11 * t ^ 3 - 5 * t ^ 2 + t],
    ![0, 0, 0, 0, 0, 0],
    ![0, t ^ 8 - 2 * t ^ 7 + t ^ 6 + t ^ 5 - 2 * t ^ 4 + t ^ 3, 0, 0, t ^ 7 - 5 * t ^ 6 +
      11 * t ^ 5 - 14 * t ^ 4 + 11 * t ^ 3 - 5 * t ^ 2 + t, 0],
    ![0, t ^ 9 - 5 * t ^ 8 + 12 * t ^ 7 - 22 * t ^ 6 + 30 * t ^ 5 - 31 * t ^ 4 + 24 * t ^ 3 -
      13 * t ^ 2 + 5 * t - 1, 0, 0, -t ^ 8 + 5 * t ^ 7 - 12 * t ^ 6 + 21 * t ^ 5 - 24 * t ^ 4 +
      22 * t ^ 3 - 13 * t ^ 2 + 5 * t - 1, 0]]

theorem cV7_eq : mG t (cV6 t) = cV7 t := by
  coord_ring [mG, r3f, r3g, cV6, cV7]

/-- Coordinates after 8 letters. -/
def cV8 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, t ^ 10 - 4 * t ^ 9 + 8 * t ^ 8 - 9 * t ^ 7 + 6 * t ^ 6 - 3 * t ^ 5 + t ^ 4, 0,
      t ^ 9 - 5 * t ^ 8 + 14 * t ^ 7 - 26 * t ^ 6 + 32 * t ^ 5 - 27 * t ^ 4 + 16 * t ^ 3 -
      6 * t ^ 2 + t],
    ![0, 0, 0, -t ^ 9 + 3 * t ^ 8 - 5 * t ^ 7 + 4 * t ^ 6 - 2 * t ^ 5 + t ^ 4, 0, -t ^ 8 +
      4 * t ^ 7 - 10 * t ^ 6 + 16 * t ^ 5 - 16 * t ^ 4 + 11 * t ^ 3 - 5 * t ^ 2 + t],
    ![0, -t ^ 9 + 3 * t ^ 8 - 3 * t ^ 7 + 3 * t ^ 5 - 3 * t ^ 4 + t ^ 3, 0, t ^ 8 - 2 * t ^ 7 +
      t ^ 6 + t ^ 5 - 2 * t ^ 4 + t ^ 3, -t ^ 8 + 6 * t ^ 7 - 16 * t ^ 6 + 25 * t ^ 5 -
      25 * t ^ 4 + 16 * t ^ 3 - 6 * t ^ 2 + t, t ^ 7 - 5 * t ^ 6 + 11 * t ^ 5 - 14 * t ^ 4 +
      11 * t ^ 3 - 5 * t ^ 2 + t],
    ![0, -t ^ 10 + 6 * t ^ 9 - 17 * t ^ 8 + 34 * t ^ 7 - 52 * t ^ 6 + 61 * t ^ 5 - 55 * t ^ 4 +
      37 * t ^ 3 - 18 * t ^ 2 + 6 * t - 1, 0, t ^ 9 - 5 * t ^ 8 + 12 * t ^ 7 - 22 * t ^ 6 +
      30 * t ^ 5 - 31 * t ^ 4 + 24 * t ^ 3 - 13 * t ^ 2 + 5 * t - 1, t ^ 9 - 6 * t ^ 8 +
      17 * t ^ 7 - 33 * t ^ 6 + 45 * t ^ 5 - 46 * t ^ 4 + 35 * t ^ 3 - 18 * t ^ 2 + 6 * t - 1,
      -t ^ 8 + 5 * t ^ 7 - 12 * t ^ 6 + 21 * t ^ 5 - 24 * t ^ 4 + 22 * t ^ 3 - 13 * t ^ 2 + 5 * t -
      1]]

theorem cV8_eq : mS t (cV7 t) - (t - 1) • cV7 t = cV8 t := by
  coord_ring [mS, r3f, r3g, cV7, cV8]

/-- Coordinates after 9 letters. -/
def cV9 : Fin 4 → Fin 6 → R :=
  ![![0, 0, 0, t ^ 10 - 5 * t ^ 9 + 14 * t ^ 8 - 26 * t ^ 7 + 32 * t ^ 6 - 27 * t ^ 5 +
      16 * t ^ 4 - 6 * t ^ 3 + t ^ 2, 0, 2 * t ^ 10 - 10 * t ^ 9 + 27 * t ^ 8 - 49 * t ^ 7 +
      64 * t ^ 6 - 62 * t ^ 5 + 44 * t ^ 4 - 22 * t ^ 3 + 7 * t ^ 2 - t],
    ![0, 0, 0, -t ^ 9 + 4 * t ^ 8 - 10 * t ^ 7 + 16 * t ^ 6 - 16 * t ^ 5 + 11 * t ^ 4 - 5 * t ^ 3 +
      t ^ 2, 0, -2 * t ^ 9 + 8 * t ^ 8 - 19 * t ^ 7 + 30 * t ^ 6 - 34 * t ^ 5 + 28 * t ^ 4 -
      16 * t ^ 3 + 6 * t ^ 2 - t],
    ![0, -t ^ 11 + 6 * t ^ 10 - 17 * t ^ 9 + 34 * t ^ 8 - 52 * t ^ 7 + 61 * t ^ 6 - 55 * t ^ 5 +
      37 * t ^ 4 - 18 * t ^ 3 + 6 * t ^ 2 - t, 0, t ^ 10 - 5 * t ^ 9 + 12 * t ^ 8 - 22 * t ^ 7 +
      30 * t ^ 6 - 31 * t ^ 5 + 24 * t ^ 4 - 13 * t ^ 3 + 5 * t ^ 2 - t, t ^ 10 - 6 * t ^ 9 +
      17 * t ^ 8 - 33 * t ^ 7 + 45 * t ^ 6 - 46 * t ^ 5 + 35 * t ^ 4 - 18 * t ^ 3 + 6 * t ^ 2 - t,
      -t ^ 9 + 5 * t ^ 8 - 12 * t ^ 7 + 21 * t ^ 6 - 24 * t ^ 5 + 22 * t ^ 4 - 13 * t ^ 3 +
      5 * t ^ 2 - t],
    ![0, -t ^ 11 + 7 * t ^ 10 - 24 * t ^ 9 + 54 * t ^ 8 - 89 * t ^ 7 + 113 * t ^ 6 - 113 * t ^ 5 +
      89 * t ^ 4 - 54 * t ^ 3 + 24 * t ^ 2 - 7 * t + 1, 0, t ^ 10 - 6 * t ^ 9 + 18 * t ^ 8 -
      36 * t ^ 7 + 53 * t ^ 6 - 60 * t ^ 5 + 53 * t ^ 4 - 36 * t ^ 3 + 18 * t ^ 2 - 6 * t + 1,
      t ^ 10 - 7 * t ^ 9 + 22 * t ^ 8 - 44 * t ^ 7 + 62 * t ^ 6 - 66 * t ^ 5 + 56 * t ^ 4 -
      37 * t ^ 3 + 18 * t ^ 2 - 6 * t + 1, -t ^ 9 + 6 * t ^ 8 - 16 * t ^ 7 + 28 * t ^ 6 -
      34 * t ^ 5 + 32 * t ^ 4 - 24 * t ^ 3 + 13 * t ^ 2 - 5 * t + 1]]

theorem cV9_eq : mF t (cV8 t) = cV9 t := by
  coord_ring [mF, r3f, r3g, cV8, cV9]

/-- Coordinates after 10 letters. -/
def cV10 : Fin 4 → Fin 6 → R :=
  ![![0, t ^ 11 - 5 * t ^ 10 + 14 * t ^ 9 - 26 * t ^ 8 + 32 * t ^ 7 - 27 * t ^ 6 + 16 * t ^ 5 -
      6 * t ^ 4 + t ^ 3, 0, 0, 2 * t ^ 11 - 10 * t ^ 10 + 27 * t ^ 9 - 49 * t ^ 8 + 64 * t ^ 7 -
      62 * t ^ 6 + 44 * t ^ 5 - 22 * t ^ 4 + 7 * t ^ 3 - t ^ 2, 0],
    ![0, -t ^ 12 + 6 * t ^ 11 - 17 * t ^ 10 + 34 * t ^ 9 - 52 * t ^ 8 + 61 * t ^ 7 - 55 * t ^ 6 +
      37 * t ^ 5 - 18 * t ^ 4 + 6 * t ^ 3 - t ^ 2, 0, t ^ 11 - 4 * t ^ 10 + 7 * t ^ 9 - 8 * t ^ 8 +
      4 * t ^ 7 + t ^ 6 - 3 * t ^ 5 + 3 * t ^ 4 - t ^ 3, t ^ 11 - 6 * t ^ 10 + 17 * t ^ 9 -
      33 * t ^ 8 + 45 * t ^ 7 - 46 * t ^ 6 + 35 * t ^ 5 - 18 * t ^ 4 + 6 * t ^ 3 - t ^ 2, t ^ 10 -
      5 * t ^ 9 + 15 * t ^ 8 - 28 * t ^ 7 + 40 * t ^ 6 - 40 * t ^ 5 + 31 * t ^ 4 - 17 * t ^ 3 +
      6 * t ^ 2 - t],
    ![0, 0, 0, -t ^ 9 + 4 * t ^ 8 - 10 * t ^ 7 + 16 * t ^ 6 - 16 * t ^ 5 + 11 * t ^ 4 - 5 * t ^ 3 +
      t ^ 2, 0, -2 * t ^ 9 + 8 * t ^ 8 - 19 * t ^ 7 + 30 * t ^ 6 - 34 * t ^ 5 + 28 * t ^ 4 -
      16 * t ^ 3 + 6 * t ^ 2 - t],
    ![-t ^ 12 + 7 * t ^ 11 - 24 * t ^ 10 + 54 * t ^ 9 - 89 * t ^ 8 + 113 * t ^ 7 - 113 * t ^ 6 +
      89 * t ^ 5 - 54 * t ^ 4 + 24 * t ^ 3 - 7 * t ^ 2 + t, 0, t ^ 11 - 7 * t ^ 10 + 22 * t ^ 9 -
      44 * t ^ 8 + 62 * t ^ 7 - 66 * t ^ 6 + 56 * t ^ 5 - 37 * t ^ 4 + 18 * t ^ 3 - 6 * t ^ 2 + t,
      -t ^ 11 + 6 * t ^ 10 - 18 * t ^ 9 + 38 * t ^ 8 - 61 * t ^ 7 + 79 * t ^ 6 - 81 * t ^ 5 +
      65 * t ^ 4 - 41 * t ^ 3 + 19 * t ^ 2 - 6 * t + 1, 0, t ^ 10 - 6 * t ^ 9 + 18 * t ^ 8 -
      36 * t ^ 7 + 53 * t ^ 6 - 60 * t ^ 5 + 53 * t ^ 4 - 36 * t ^ 3 + 18 * t ^ 2 - 6 * t + 1]]

theorem cV10_eq : mG t (cV9 t) - (t - 1) • cV9 t = cV10 t := by
  coord_ring [mG, r3f, r3g, cV9, cV10]

/-- Coordinates of the word expected onto `H₄(q)`. -/
def cY : Fin 6 → R :=
  ![-t ^ 15 + 6 * t ^ 14 - 18 * t ^ 13 + 38 * t ^ 12 - 61 * t ^ 11 + 79 * t ^ 10 - 81 * t ^ 9 +
      65 * t ^ 8 - 41 * t ^ 7 + 19 * t ^ 6 - 6 * t ^ 5 + t ^ 4, -t ^ 15 + 7 * t ^ 14 -
      25 * t ^ 13 + 61 * t ^ 12 - 109 * t ^ 11 + 149 * t ^ 10 - 161 * t ^ 9 + 137 * t ^ 8 -
      90 * t ^ 7 + 44 * t ^ 6 - 14 * t ^ 5 + 2 * t ^ 4, t ^ 14 - 6 * t ^ 13 + 18 * t ^ 12 -
      36 * t ^ 11 + 53 * t ^ 10 - 60 * t ^ 9 + 53 * t ^ 8 - 36 * t ^ 7 + 18 * t ^ 6 - 6 * t ^ 5 +
      t ^ 4, t ^ 14 - 6 * t ^ 13 + 19 * t ^ 12 - 42 * t ^ 11 + 67 * t ^ 10 - 83 * t ^ 9 +
      82 * t ^ 8 - 65 * t ^ 7 + 41 * t ^ 6 - 19 * t ^ 5 + 6 * t ^ 4 - t ^ 3, t ^ 14 - 7 * t ^ 13 +
      23 * t ^ 12 - 49 * t ^ 11 + 71 * t ^ 10 - 75 * t ^ 9 + 57 * t ^ 8 - 28 * t ^ 7 + 3 * t ^ 6 +
      10 * t ^ 5 - 10 * t ^ 4 + 5 * t ^ 3 - t ^ 2, -t ^ 13 + 6 * t ^ 12 - 17 * t ^ 11 +
      32 * t ^ 10 - 41 * t ^ 9 + 42 * t ^ 8 - 34 * t ^ 7 + 24 * t ^ 6 - 13 * t ^ 5 + 5 * t ^ 4 -
      t ^ 3]

theorem cY_eq : ex4 t (cV10 t) = cY t := by
  coord_ring1 [ex4, r3f, r3g, cV10, cY]

/-- Unit part, expected onto `H₃(q)`. -/
def ca : R := -t ^ 16 + 5 * t ^ 15 - 11 * t ^ 14 + 16 * t ^ 13 - 11 * t ^ 12 + 17 * t ^ 10 -
      28 * t ^ 9 + 29 * t ^ 8 - 23 * t ^ 7 + 13 * t ^ 6 - 5 * t ^ 5 + t ^ 4

/-- Coefficient of `q σ_1`, expected onto `H₃(q)`. -/
def cb : R := t ^ 14 - 6 * t ^ 13 + 17 * t ^ 12 - 35 * t ^ 11 + 51 * t ^ 10 - 59 * t ^ 9 +
      54 * t ^ 8 - 37 * t ^ 7 + 20 * t ^ 6 - 7 * t ^ 5 + t ^ 4

theorem ca_eq : exa t (cY t) = ca t := by simp [exa, cY, ca]; ring
theorem cb_eq : exb t (cY t) = cb t := by simp [exb, cY, cb]; ring

/-- Unit part, expected onto `H₂(q)`. -/
def cal : R := -2 * t ^ 20 + 13 * t ^ 19 - 42 * t ^ 18 + 95 * t ^ 17 - 157 * t ^ 16 +
      207 * t ^ 15 - 212 * t ^ 14 + 171 * t ^ 13 - 95 * t ^ 12 + 19 * t ^ 11 + 32 * t ^ 10 -
      49 * t ^ 9 + 39 * t ^ 8 - 21 * t ^ 7 + 7 * t ^ 6 - t ^ 5

/-- Coefficient of `q σ_0`, expected onto `H₂(q)`. -/
def cbe : R := t ^ 21 - 8 * t ^ 20 + 31 * t ^ 19 - 81 * t ^ 18 + 157 * t ^ 17 - 240 * t ^ 16 +
      297 * t ^ 15 - 295 * t ^ 14 + 229 * t ^ 13 - 121 * t ^ 12 + 10 * t ^ 11 + 65 * t ^ 10 -
      92 * t ^ 9 + 80 * t ^ 8 - 50 * t ^ 7 + 23 * t ^ 6 - 7 * t ^ 5 + t ^ 4

theorem cal_eq : exa t (ca t • cube t + cb t • r3g t (cube t)) = cal t := by
  simp [exa, r3g, cube, ca, cb, cal]; ring
theorem cbe_eq : exb t (ca t • cube t + cb t • r3g t (cube t)) = cbe t := by
  simp [exb, r3g, cube, ca, cb, cbe]; ring

end Data

end QOU.Nuclear.BondWordB10Characters
