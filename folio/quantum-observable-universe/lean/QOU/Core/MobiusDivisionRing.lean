import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup

/-!
# QOU.Core.MobiusDivisionRing — linear fractional maps over a (noncommutative) ring

The Poincaré extension of a Möbius transformation to hyperbolic 3-space is the formula

    w ↦ (a w + b) (c w + d)⁻¹

read in the quaternions, with `w = x + y i + t j` a point of upper half-space and
`a, b, c, d` complex (Beardon §4.1; Ratcliffe §4.4). This file is the algebra of that
formula over an arbitrary ring `D`, commutative or not, with `Ring.inverse` for the
inverse. Nothing here needs a field or an order.

For `g : Matrix (Fin 2) (Fin 2) D` put

    num g w = g₀₀ w + g₀₁,    den g w = g₁₀ w + g₁₁,    mob g w = num g w · (den g w)⁻¹.

* `mob_mul` — **the composition law**: `mob (g * h) w = mob g (mob h w)` whenever
  `den h w` and `den (g * h) w` are units. The proof is the one-line identity
  `(N Q⁻¹)(R Q⁻¹)⁻¹ = N R⁻¹`, where `num g (mob h w) = N Q⁻¹` and
  `den g (mob h w) = R Q⁻¹` (`num_mob_mul`, `den_mob_mul`). It needs the entries of `g`
  to multiply `w` on the left and nothing else; this is why the quaternion formula is an
  action although the quaternions do not commute.
* `mob_one` — the identity matrix acts trivially.
* `mob_neg` — `-g` acts as `g`, from `mul_inverse_central_unit`: a central unit scaling
  numerator and denominator leaves `n d⁻¹` unchanged (scalars act trivially on the
  projective line).
* The three generator types: `mob_translation` (`w ↦ w + s`), `mob_matS`
  (`w ↦ -w⁻¹`), `mob_diagonal` (`w ↦ c w c` for `c c' = c' c = 1`).
* `eq_translation_matS_diagonal_translation`, `eq_diagonal_translation` — over a
  commutative ring, every matrix of determinant `1` is a product of those generators
  (Bruhat decomposition): `g = T(a c') S Δ(c, c') T(d c')` when `c c' = 1`, and
  `g = Δ(a, d) T(b d)` when `c = 0`.

The archimedean use (that these maps preserve the hyperbolic volume `dx dy dz / z³`) is in
`QOU.Transcendental.MassTheory.HyperbolicMobiusAction`.

No `sorry`, no axiom, no empirical input.

-- Ref: [beardon1983] §4.1 (the Poincaré extension; the quaternion formula)
-- Ref: [ratcliffe] §4.4 (Möbius transformations of upper half-space)
-/

namespace QOU.Core.MobiusDivisionRing

open Matrix

section Ring

variable {D : Type*} [Ring D]

/-- Numerator `g₀₀ w + g₀₁`. -/
def num (g : Matrix (Fin 2) (Fin 2) D) (w : D) : D := g 0 0 * w + g 0 1

/-- Denominator `g₁₀ w + g₁₁`. -/
def den (g : Matrix (Fin 2) (Fin 2) D) (w : D) : D := g 1 0 * w + g 1 1

/-- **The linear fractional map** `w ↦ (g₀₀ w + g₀₁)(g₁₀ w + g₁₁)⁻¹`. -/
noncomputable def mob (g : Matrix (Fin 2) (Fin 2) D) (w : D) : D :=
  num g w * Ring.inverse (den g w)

theorem mob_def (g : Matrix (Fin 2) (Fin 2) D) (w : D) :
    mob g w = (g 0 0 * w + g 0 1) * Ring.inverse (g 1 0 * w + g 1 1) := rfl

/-- `num g (mob h w) · den h w = num (g h) w`. -/
theorem num_mob_mul (g h : Matrix (Fin 2) (Fin 2) D) {w : D} (hh : IsUnit (den h w)) :
    num g (mob h w) * den h w = num (g * h) w := by
  have hinv : Ring.inverse (den h w) * den h w = 1 := Ring.inverse_mul_cancel _ hh
  have e : mob h w * den h w = num h w := by rw [mob, mul_assoc, hinv, mul_one]
  rw [num, add_mul, mul_assoc, e]
  simp only [num, den, Matrix.mul_apply, Fin.sum_univ_two]
  noncomm_ring

/-- `den g (mob h w) · den h w = den (g h) w`. -/
theorem den_mob_mul (g h : Matrix (Fin 2) (Fin 2) D) {w : D} (hh : IsUnit (den h w)) :
    den g (mob h w) * den h w = den (g * h) w := by
  have hinv : Ring.inverse (den h w) * den h w = 1 := Ring.inverse_mul_cancel _ hh
  have e : mob h w * den h w = num h w := by rw [mob, mul_assoc, hinv, mul_one]
  rw [den, add_mul, mul_assoc, e]
  simp only [num, den, Matrix.mul_apply, Fin.sum_univ_two]
  noncomm_ring

/-- The denominator after `h` is a unit when the denominators of `h` and of `g h` are. -/
theorem isUnit_den_mob (g h : Matrix (Fin 2) (Fin 2) D) {w : D} (hh : IsUnit (den h w))
    (hgh : IsUnit (den (g * h) w)) : IsUnit (den g (mob h w)) := by
  obtain ⟨Q, hQ⟩ := hh
  have e := den_mob_mul g h (w := w) ⟨Q, hQ⟩
  rw [← hQ] at e
  have : den g (mob h w) = den (g * h) w * ↑Q⁻¹ := by
    rw [← e, mul_assoc, Units.mul_inv, mul_one]
  rw [this]
  exact hgh.mul (Units.isUnit _)

/-- **The composition law.** `mob (g h) = mob g ∘ mob h` wherever the two denominators
`den h w` and `den (g h) w` are units. -/
theorem mob_mul (g h : Matrix (Fin 2) (Fin 2) D) {w : D} (hh : IsUnit (den h w))
    (hgh : IsUnit (den (g * h) w)) : mob (g * h) w = mob g (mob h w) := by
  obtain ⟨Q, hQ⟩ := hh
  obtain ⟨R, hR⟩ := hgh
  have en := num_mob_mul g h (w := w) ⟨Q, hQ⟩
  have ed := den_mob_mul g h (w := w) ⟨Q, hQ⟩
  rw [← hQ] at en ed
  rw [← hR] at ed
  have hn : num g (mob h w) = num (g * h) w * ↑Q⁻¹ := by
    rw [← en, mul_assoc, Units.mul_inv, mul_one]
  have hd : den g (mob h w) = ↑(R * Q⁻¹) := by
    rw [Units.val_mul, ← ed, mul_assoc, Units.mul_inv, mul_one]
  rw [mob, mob, hn, hd, Ring.inverse_unit, ← hR, Ring.inverse_unit, _root_.mul_inv_rev, inv_inv,
    Units.val_mul, mul_assoc, ← mul_assoc (↑Q⁻¹ : D), Units.inv_mul, one_mul]

/-- The identity matrix acts as the identity. -/
theorem mob_one (w : D) : mob 1 w = w := by
  simp [mob, num, den, Ring.inverse_one]

/-- The denominator of the identity is the unit `1`. -/
theorem den_one (w : D) : den 1 w = 1 := by
  simp [den]

/-! ## The generators -/

/-- Translation `T(s) = [[1, s], [0, 1]]`. -/
def translation (s : D) : Matrix (Fin 2) (Fin 2) D := !![1, s; 0, 1]

/-- The inversion `S = [[0, -1], [1, 0]]`. -/
def matS : Matrix (Fin 2) (Fin 2) D := !![0, -1; 1, 0]

/-- The diagonal matrix `Δ(c, c') = [[c, 0], [0, c']]`. -/
def diagonal (c c' : D) : Matrix (Fin 2) (Fin 2) D := !![c, 0; 0, c']

theorem den_translation (s w : D) : den (translation s) w = 1 := by
  simp [den, translation]

theorem den_matS (w : D) : den (matS : Matrix (Fin 2) (Fin 2) D) w = w := by
  simp [den, matS]

theorem den_diagonal (c c' w : D) : den (diagonal c c') w = c' := by
  simp [den, diagonal]

/-- `T(s)` acts by `w ↦ w + s`. -/
theorem mob_translation (s w : D) : mob (translation s) w = w + s := by
  simp [mob, num, den, translation, Ring.inverse_one]

/-- `S` acts by `w ↦ -w⁻¹`. -/
theorem mob_matS (w : D) : mob (matS : Matrix (Fin 2) (Fin 2) D) w = -Ring.inverse w := by
  simp [mob, num, den, matS]

/-- `Δ(c, c')` with `c c' = c' c = 1` acts by `w ↦ c w c`. -/
theorem mob_diagonal {c c' : D} (h₁ : c * c' = 1) (h₂ : c' * c = 1) (w : D) :
    mob (diagonal c c') w = c * w * c := by
  have hu : IsUnit c' := ⟨⟨c', c, h₂, h₁⟩, rfl⟩
  have hinv : Ring.inverse c' = c := by
    have := Ring.inverse_unit (⟨c', c, h₂, h₁⟩ : Dˣ)
    simpa using this
  simp [mob, num, den, diagonal, hinv]

/-- **A central unit acts trivially on the fraction `n d⁻¹`.** Scaling numerator and
denominator by the same central unit `u` leaves `n · d⁻¹` unchanged: this is the projective
line's statement that scalars act trivially, with no matrix in it. -/
theorem mul_inverse_central_unit (u : Dˣ) (hu : ∀ x : D, (u : D) * x = x * u) (n d : D) :
    (u * n) * Ring.inverse (u * d) = n * Ring.inverse d := by
  by_cases hd : IsUnit d
  · obtain ⟨v, rfl⟩ := hd
    rw [← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, _root_.mul_inv_rev,
      Units.val_mul, ← mul_assoc, mul_assoc (u : D) n, hu (n * _), mul_assoc, Units.mul_inv,
      mul_one]
  · have hn : ¬ IsUnit ((u : D) * d) := fun h => hd (by simpa using h)
    rw [Ring.inverse_non_unit _ hn, Ring.inverse_non_unit _ hd, mul_zero, mul_zero]

/-- **`-g` and `g` give the same linear fractional map**: negating `g` negates numerator
and denominator, and the central unit `-1` acts trivially (`mul_inverse_central_unit`). -/
theorem mob_neg (g : Matrix (Fin 2) (Fin 2) D) (w : D) : mob (-g) w = mob g w := by
  have hn : num (-g) w = ((-1 : Dˣ) : D) * num g w := by simp [num, neg_apply]; abel
  have hd : den (-g) w = ((-1 : Dˣ) : D) * den g w := by simp [den, neg_apply]; abel
  rw [mob, mob, hn, hd, mul_inverse_central_unit _ (fun x => by simp)]

end Ring

/-! ## Bruhat decomposition over a commutative ring -/

section CommRing

variable {K : Type*} [CommRing K]

/-- **Bruhat decomposition, `c` a unit.** If `ad − bc = 1` and `c c' = 1`, then
`[[a, b], [c, d]] = T(a c') · S · Δ(c, c') · T(d c')`. -/
theorem eq_translation_matS_diagonal_translation {a b c d c' : K}
    (hdet : a * d - b * c = 1) (hc : c * c' = 1) :
    !![a, b; c, d] = translation (a * c') * matS * diagonal c c' * translation (d * c') := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [translation, matS, diagonal, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-a) * hc
  · linear_combination (-(c * c' ^ 2)) * hdet + (-c' - b * (c * c' + 1)) * hc
  · linear_combination (-d) * hc

/-- **Bruhat decomposition, `c = 0`.** If `ad = 1` then `[[a, b], [0, d]] = Δ(a, d) · T(b d)`. -/
theorem eq_diagonal_translation {a b d : K} (hdet : a * d = 1) :
    !![a, b; 0, d] = diagonal a d * translation (b * d) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [translation, diagonal, Matrix.mul_apply, Fin.sum_univ_two]
  linear_combination (-b) * hdet


/-! ## `SL(2)` on column vectors, in entries

The bridge from the coordinate action `g *ᵥ v` to the entry formulas, used to pass from
`SL(2)` acting on vectors to the basis-free forms of `QOU.Core.IdealFaceForm`. -/

theorem sl_det (g : SpecialLinearGroup (Fin 2) K) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have h := g.2
  rwa [det_fin_two] at h

theorem sl_mulVec_zero (g : SpecialLinearGroup (Fin 2) K) (v : Fin 2 → K) :
    (g.1 *ᵥ v) 0 = g 0 0 * v 0 + g 0 1 * v 1 := by
  simp [mulVec, dotProduct, Fin.sum_univ_two]

theorem sl_mulVec_one (g : SpecialLinearGroup (Fin 2) K) (v : Fin 2 → K) :
    (g.1 *ᵥ v) 1 = g 1 0 * v 0 + g 1 1 * v 1 := by
  simp [mulVec, dotProduct, Fin.sum_univ_two]

theorem sl_inv_entries (g : SpecialLinearGroup (Fin 2) K) :
    g⁻¹ 0 0 = g 1 1 ∧ g⁻¹ 0 1 = - g 0 1 ∧ g⁻¹ 1 0 = - g 1 0 ∧ g⁻¹ 1 1 = g 0 0 := by
  rw [SpecialLinearGroup.coe_inv]
  simp [adjugate_fin_two]

/-- The entries of a product in `SL(2)`. -/
theorem sl_mul_entries (g h : SpecialLinearGroup (Fin 2) K) :
    (g * h) 0 0 = g 0 0 * h 0 0 + g 0 1 * h 1 0 ∧ (g * h) 0 1 = g 0 0 * h 0 1 + g 0 1 * h 1 1 ∧
      (g * h) 1 0 = g 1 0 * h 0 0 + g 1 1 * h 1 0 ∧
      (g * h) 1 1 = g 1 0 * h 0 1 + g 1 1 * h 1 1 := by
  simp [SpecialLinearGroup.coe_mul, mul_apply, Fin.sum_univ_two]

/-- The element of `SL(2)` with rows `(a, b)`, `(c, d)`, when `ad − bc = 1`. -/
def slMk (a b c d : K) (h : a * d - b * c = 1) : SpecialLinearGroup (Fin 2) K :=
  ⟨of ![![a, b], ![c, d]], by rw [det_fin_two_of]; exact h⟩

theorem slMk_entries (a b c d : K) (h : a * d - b * c = 1) :
    slMk a b c d h 0 0 = a ∧ slMk a b c d h 0 1 = b ∧ slMk a b c d h 1 0 = c ∧
      slMk a b c d h 1 1 = d := by
  simp [slMk]

/-! ### Triples of vectors in the plane

With `[u, v] = u₀ v₁ - u₁ v₀`: if `[a, b]` is a unit and the areas of `a, b, c` are those of
`α a', β b', γ c'`, an element of `SL(2)` sends `a, b, c` to `α a', β b', γ c'`. -/

theorem exists_sl_triple {R : Type*} [CommRing R] {a b c a' b' c' : Fin 2 → R} {α β γ u : R}
    (hu : u * (a 0 * b 1 - a 1 * b 0) = 1)
    (h1 : α * β * (a' 0 * b' 1 - a' 1 * b' 0) = a 0 * b 1 - a 1 * b 0)
    (h2 : β * γ * (b' 0 * c' 1 - b' 1 * c' 0) = b 0 * c 1 - b 1 * c 0)
    (h3 : α * γ * (a' 0 * c' 1 - a' 1 * c' 0) = a 0 * c 1 - a 1 * c 0) :
    ∃ g : SpecialLinearGroup (Fin 2) R,
      g.1.mulVec a = α • a' ∧ g.1.mulVec b = β • b' ∧ g.1.mulVec c = γ • c' := by
  refine ⟨slMk (u * (b 1 * α * a' 0 - a 1 * β * b' 0)) (u * (a 0 * β * b' 0 - b 0 * α * a' 0))
    (u * (b 1 * α * a' 1 - a 1 * β * b' 1)) (u * (a 0 * β * b' 1 - b 0 * α * a' 1)) ?_, ?_, ?_, ?_⟩
  · linear_combination u ^ 2 * (a 0 * b 1 - a 1 * b 0) * h1 +
      (u * (a 0 * b 1 - a 1 * b 0) + 1) * hu
  · ext j
    fin_cases j
    · simp [slMk, mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination α * a' 0 * hu
    · simp [slMk, mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination α * a' 1 * hu
  · ext j
    fin_cases j
    · simp [slMk, mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination β * b' 0 * hu
    · simp [slMk, mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination β * b' 1 * hu
  · ext j
    fin_cases j
    · simp [slMk, mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination γ * c' 0 * hu + u * γ * c' 0 * h1 + u * α * a' 0 * h2 - u * β * b' 0 * h3
    · simp [slMk, mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination γ * c' 1 * hu + u * γ * c' 1 * h1 + u * α * a' 1 * h2 - u * β * b' 1 * h3

theorem inv_mulVec {R : Type*} [CommRing R] {g : SpecialLinearGroup (Fin 2) R} {v w : Fin 2 → R}
    {c c' : R} (hc : c' * c = 1) (h : g.1.mulVec v = c • w) : g⁻¹.1.mulVec w = c' • v := by
  have e : g⁻¹.1 * g.1 = 1 := congrArg Subtype.val (inv_mul_cancel g)
  have : w = c' • g.1.mulVec v := by rw [h, smul_smul, hc, one_smul]
  rw [this, mulVec_smul, mulVec_mulVec, e, one_mulVec]

/-- The group `SL(2, R)`. -/
abbrev SL2 (R : Type*) [CommRing R] := SpecialLinearGroup (Fin 2) R

/-- The scalars `1` and `-1`. -/
def signScalar (R : Type*) [CommRing R] (u : ℤˣ) : SL2 R :=
  slMk ((u : ℤ) : R) 0 0 ((u : ℤ) : R) (by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]
    simp)

theorem signScalar_mulVec {R : Type*} [CommRing R] (u : ℤˣ) (v : Fin 2 → R) :
    (signScalar R u).1.mulVec v = ((u : ℤ) : R) • v := by
  ext j
  fin_cases j <;> simp [signScalar, slMk, mulVec, dotProduct, Fin.sum_univ_two]

theorem mul_mulVec {R : Type*} [CommRing R] (g h : SL2 R) (v : Fin 2 → R) :
    (g * h).1.mulVec v = g.1.mulVec (h.1.mulVec v) := (mulVec_mulVec _ _ _).symm

theorem one_mulVec' {R : Type*} [CommRing R] (v : Fin 2 → R) : (1 : SL2 R).1.mulVec v = v :=
  one_mulVec v

theorem mulVec_smul' {R : Type*} [CommRing R] (g : SL2 R) (c : R) (v : Fin 2 → R) :
    g.1.mulVec (c • v) = c • g.1.mulVec v := mulVec_smul _ _ _

theorem signScalar_comm {R : Type*} [CommRing R] (u : ℤˣ) (g : SL2 R) :
    signScalar R u * g = g * signScalar R u := by
  ext i j
  change ((signScalar R u : Matrix (Fin 2) (Fin 2) R) * g) i j = ((g : Matrix (Fin 2) (Fin 2) R) * signScalar R u) i j
  fin_cases i <;> fin_cases j <;> simp [signScalar, slMk, mul_apply, Fin.sum_univ_two, mul_comm,
    Matrix.SpecialLinearGroup.coe_mul]

theorem signScalar_inv {R : Type*} [CommRing R] (u : ℤˣ) :
    (signScalar R u)⁻¹ = signScalar R u := by
  rw [inv_eq_iff_mul_eq_one]
  have : ((u : ℤ) : R) * ((u : ℤ) : R) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]
    simp
  ext i j
  change ((signScalar R u : Matrix (Fin 2) (Fin 2) R) * signScalar R u) i j = (1 : Matrix (Fin 2) (Fin 2) R) i j
  fin_cases i <;> fin_cases j <;> simp [signScalar, slMk, mul_apply, Fin.sum_univ_two, this]

theorem area_mulVec {R : Type*} [CommRing R] (g : SL2 R) (v w : Fin 2 → R) :
    g.1.mulVec v 0 * g.1.mulVec w 1 - g.1.mulVec v 1 * g.1.mulVec w 0 = v 0 * w 1 - v 1 * w 0 := by
  have h := g.2
  rw [det_fin_two] at h
  simp only [mulVec, dotProduct, Fin.sum_univ_two]
  linear_combination (v 0 * w 1 - v 1 * w 0) * h

theorem eq_one_of_mulVec {R : Type*} [CommRing R] {g : SL2 R} {v w : Fin 2 → R}
    (hu : IsUnit (v 0 * w 1 - v 1 * w 0)) (hv : g.1.mulVec v = v) (hw : g.1.mulVec w = w) :
    g = 1 := by
  obtain ⟨u, hu⟩ := hu
  have key : ∀ x : R, u * x = 0 → x = 0 := fun x hx => by
    rwa [Units.mul_right_eq_zero] at hx
  have v0 := congrFun hv 0
  have v1 := congrFun hv 1
  have w0 := congrFun hw 0
  have w1 := congrFun hw 1
  simp only [mulVec, dotProduct, Fin.sum_univ_two] at v0 v1 w0 w1
  ext i j
  fin_cases i <;> fin_cases j
  · refine sub_eq_zero.1 (key _ ?_)
    simp only [hu, Fin.zero_eta, SpecialLinearGroup.coe_one, one_apply_eq]
    linear_combination w 1 * v0 - v 1 * w0
  · refine sub_eq_zero.1 (key _ ?_)
    simp [hu]
    linear_combination v 0 * w0 - w 0 * v0
  · refine sub_eq_zero.1 (key _ ?_)
    simp [hu]
    linear_combination w 1 * v1 - v 1 * w1
  · refine sub_eq_zero.1 (key _ ?_)
    simp only [hu, Fin.mk_one, SpecialLinearGroup.coe_one, one_apply_eq]
    linear_combination v 0 * w1 - w 0 * v1

end CommRing

end QOU.Core.MobiusDivisionRing
