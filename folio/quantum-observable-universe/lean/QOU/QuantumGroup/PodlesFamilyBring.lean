/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.RingTheory.Ideal.Operations
import QOU.QuantumGroup.FormalProjectiveCayleyTower

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Podleś family against Bring's degree-3 map, the Cayley chart, and closed-surface shears

Beans `qou-geoe`, `qou-geog`, `qou-geoh`. The Podleś spheres are treated as one family with two
parameters `r, s`: generators `A, B, B'` with

  `B A = q² A B`,  `A B' = q² B' A`,  `B' B = s + r A − A²`,  `B B' = s + q² r A − q⁴ A²`.

`(r, s) = (1, 0)` is the standard sphere, `(1, c)` the sphere with parameter `c`, and `(0, 1)` the
equatorial one (`c = ∞`).

* `char_standard`, `char_equatorial`: the characters into a domain. The standard sphere has only
  `A = 0, B B' = 0`; the equatorial one has `A = 0, B B' = 1`, a whole circle. So the two spheres
  are not isomorphic when `q⁴ ≠ 1`.
* `bracket_defect`: the first-order part of `B B' − B' B` in `q − 1`.
* `poisson_vanish_at_ramified`: if a Poisson map kills first-order terms at a point (a ramification
  point), the bracket downstairs vanishes there.
* `height_zero_of_bracket_zero`: the classical bracket of every member of the family vanishes only
  where `A = 0`, a plane section.
* `icosahedron_not_coplanar`: no non-constant affine function vanishes at the twelve vertices.

Together: Bring's degree-3 map, ramified over the twelve vertices, is not the classical limit of a
map onto any Podleś sphere, whatever the quantization of Bring's surface.

* `arctan_fifth`, `tan_sq_factor`, `tan_sq_double`: the order-5 points of the arctan law.
* `puncture_five`, `puncture_ten`: the holonomy around each pentagon centre is trivial when the
  sixty sides carry a primitive fifth root of unity and the thirty diagonals carry `1`.

Commutative rings throughout; no measured value enters.
-/

namespace QOU.QuantumGroup.PodlesFamilyBring

section Characters

variable {K : Type*} [CommRing K] [IsDomain K]

/-- Every character of the standard sphere has `A = 0` and `B B' = 0`. -/
theorem char_standard {q A B B' : K} (hq0 : q ≠ 0) (hq : q ^ 2 ≠ 1)
    (h1 : B * A = q ^ 2 * (A * B)) (h2 : B' * B = A - A ^ 2)
    (h3 : B * B' = q ^ 2 * A - q ^ 4 * A ^ 2) : A = 0 ∧ B * B' = 0 := by
  have hAB : A * B = 0 := by
    have : (1 - q ^ 2) * (A * B) = 0 := by linear_combination h1
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 (Ne.symm hq))
  have hA : A = 0 := by
    by_contra hA
    have hB : B = 0 := (mul_eq_zero.1 hAB).resolve_left hA
    have e1 : A * (1 - A) = 0 := by rw [hB] at h2; linear_combination -h2
    have a1 : A = 1 := by linear_combination -((mul_eq_zero.1 e1).resolve_left hA)
    have e2 : q ^ 2 * (1 - q ^ 2) = 0 := by rw [hB, a1] at h3; linear_combination -h3
    exact (mul_ne_zero (pow_ne_zero 2 hq0) (sub_ne_zero.2 (Ne.symm hq))) e2
  exact ⟨hA, by rw [h3, hA]; ring⟩

/-- Every character of the equatorial sphere has `A = 0` and `B B' = 1`. -/
theorem char_equatorial {q A B B' : K} (hq : q ^ 4 ≠ 1)
    (h2 : B' * B = 1 - A ^ 2) (h3 : B * B' = 1 - q ^ 4 * A ^ 2) : A = 0 ∧ B * B' = 1 := by
  have h : (1 - q ^ 4) * A ^ 2 = 0 := by linear_combination h2 - h3
  have hA : A = 0 :=
    pow_eq_zero_iff (two_ne_zero) |>.1
      ((mul_eq_zero.1 h).resolve_left (sub_ne_zero.2 (Ne.symm hq)))
  exact ⟨hA, by rw [h3, hA]; ring⟩

/-- Conversely every unit `u` is a character of the equatorial sphere: `A = 0, B = u, B' = u⁻¹`. -/
theorem equatorial_circle {R : Type*} [CommRing R] (q : R) (u : Rˣ) :
    (u : R) * 0 = q ^ 2 * (0 * u) ∧ ((u⁻¹ : Rˣ) : R) * u = 1 - 0 ^ 2 ∧
      (u : R) * ((u⁻¹ : Rˣ) : R) = 1 - q ^ 4 * 0 ^ 2 := by simp

end Characters

section Poisson

/-- `B B' − B' B`, divided by `q − 1`; at `q = 1` it is `2 r A − 4 A²`. -/
theorem bracket_defect {R : Type*} [CommRing R] (q r s A : R) :
    (s + q ^ 2 * r * A - q ^ 4 * A ^ 2) - (s + r * A - A ^ 2) =
      (q - 1) * ((q + 1) * r * A - (q + 1) * (q ^ 2 + 1) * A ^ 2) := by ring

/-- An additive map `D` with the Leibniz rule sends `I²` into `I`. -/
theorem leibniz_sq_mem {T : Type*} [CommRing T] (D : T → T)
    (hadd : ∀ a b, D (a + b) = D a + D b) (hmul : ∀ a b, D (a * b) = a * D b + b * D a)
    (I : Ideal T) {x : T} (hx : x ∈ I ^ 2) : D x ∈ I := by
  have h0 : D 0 = 0 := by simpa using hadd 0 0
  let K : Ideal T :=
    { carrier := {x | x ∈ I ∧ D x ∈ I}
      zero_mem' := ⟨I.zero_mem, by rw [h0]; exact I.zero_mem⟩
      add_mem' := fun ha hb => ⟨I.add_mem ha.1 hb.1, by rw [hadd]; exact I.add_mem ha.2 hb.2⟩
      smul_mem' := fun t x hx => ⟨I.mul_mem_left t hx.1, by
        rw [smul_eq_mul, hmul]
        exact I.add_mem (I.mul_mem_left _ hx.2) (I.mul_mem_right _ hx.1)⟩ }
  have hK : I * I ≤ K := Ideal.mul_le.2 fun a ha b hb => ⟨I.mul_mem_right _ ha, by
    rw [hmul]; exact I.add_mem (I.mul_mem_right _ ha) (I.mul_mem_right _ hb)⟩
  exact (hK (by rwa [pow_two] at hx)).2

/-- Let `φ` carry a bracket on `S` to a bracket on `T` that is additive and Leibniz in the first
slot. If `φ f = c + x` with `x ∈ I²` and `c` a constant (`{c, ·} = 0`), then `φ {f, g} ∈ I`: the
bracket downstairs vanishes at the image of every ramification point. -/
theorem poisson_vanish_at_ramified {S T : Type*} [CommRing S] [CommRing T] (φ : S →+* T)
    (brS : S → S → S) (brT : T → T → T) (hadd : ∀ a b g, brT (a + b) g = brT a g + brT b g)
    (hmul : ∀ a b g, brT (a * b) g = a * brT b g + b * brT a g)
    (hφ : ∀ f g, φ (brS f g) = brT (φ f) (φ g)) (I : Ideal T) {f : S} {c x : T}
    (hc : ∀ g, brT c g = 0) (hx : x ∈ I ^ 2) (hf : φ f = c + x) (g : S) : φ (brS f g) ∈ I := by
  rw [hφ, hf, hadd, hc, zero_add]
  exact leibniz_sq_mem (fun a => brT a (φ g)) (fun a b => hadd a b _) (fun a b => hmul a b _) I hx

/-- Where the classical brackets `{B, A} = 2AB`, `{B', A} = −2AB'`, `{B, B'} = 2rA − 4A²` vanish on a
sphere of non-zero radius (`r² + 4s ≠ 0`), the height `A` is `0`. -/
theorem height_zero_of_bracket_zero {K : Type*} [CommRing K] [IsDomain K] (h2 : (2 : K) ≠ 0)
    {r s A B B' : K} (hrad : r ^ 2 + 4 * s ≠ 0) (hs : B' * B = s + r * A - A ^ 2)
    (e1 : 2 * (A * B) = 0) (e2 : 2 * r * A - 4 * A ^ 2 = 0) : A = 0 := by
  by_contra hA
  have hB : B = 0 := (mul_eq_zero.1 ((mul_eq_zero.1 e1).resolve_left h2)).resolve_left hA
  have h3 : 2 * A * (r - 2 * A) = 0 := by linear_combination e2
  have h4 : r = 2 * A :=
    sub_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left (mul_ne_zero h2 hA))
  apply hrad
  rw [hB] at hs
  rw [h4] at hs ⊢
  linear_combination -4 * hs

/-- An affine function `a x + b y + c z + d` that vanishes at the icosahedron's vertices
`(0, ±1, ±φ)` and their cyclic shifts is zero. -/
theorem icosahedron_not_coplanar {K : Type*} [CommRing K] [IsDomain K] (h2 : (2 : K) ≠ 0)
    {φ a b c d : K}
    (h : ∀ e₁ e₂ : ℤˣ, (b * (e₁ : ℤ) + c * ((e₂ : ℤ) * φ) + d = 0) ∧
      (c * (e₁ : ℤ) + a * ((e₂ : ℤ) * φ) + d = 0) ∧
      (a * (e₁ : ℤ) + b * ((e₂ : ℤ) * φ) + d = 0)) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  have pp := h 1 1
  have pm := h 1 (-1)
  have mp := h (-1) 1
  have mm := h (-1) (-1)
  push_cast [Units.val_neg, Units.val_one] at pp pm mp mm
  have h4 : (2 : K) * 2 ≠ 0 := mul_ne_zero h2 h2
  refine ⟨(mul_eq_zero.1 (?_ : 2 * 2 * a = 0)).resolve_left h4,
    (mul_eq_zero.1 (?_ : 2 * 2 * b = 0)).resolve_left h4,
    (mul_eq_zero.1 (?_ : 2 * 2 * c = 0)).resolve_left h4,
    (mul_eq_zero.1 (?_ : 2 * 2 * d = 0)).resolve_left h4⟩
  · linear_combination pp.2.2 + pm.2.2 - mp.2.2 - mm.2.2
  · linear_combination pp.1 + pm.1 - mp.1 - mm.1
  · linear_combination pp.2.1 + pm.2.1 - mp.2.1 - mm.2.1
  · linear_combination pp.1 + pm.1 + mp.1 + mm.1

end Poisson

section Cayley

open QOU.QuantumGroup.FormalProjectiveCayley

variable {R : Type*} [CommRing R]

/-- The fifth power of `(t, 1)` under the arctan law has first coordinate `t (t⁴ − 10 t² + 5)`. -/
theorem arctan_fifth (t : R) :
    (mulC (mulC (mulC (mulC (t, 1) (t, 1)) (t, 1)) (t, 1)) (t, 1)).1 =
      t * (t ^ 4 - 10 * t ^ 2 + 5) := by
  simp only [mulC]; ring

/-- The two halves of the order-5 points are exchanged by `√5 ↦ −√5`. -/
theorem tan_sq_factor (t s : R) (hs : s ^ 2 = 5) :
    t ^ 4 - 10 * t ^ 2 + 5 = (t ^ 2 - (5 - 2 * s)) * (t ^ 2 - (5 + 2 * s)) := by
  linear_combination 4 * hs

/-- Doubling under the arctan law moves one half to the other: if `t² = 5 − 2√5` and
`(a, b) = (t, 1) * (t, 1)`, then `a² = (5 + 2√5) b²`. -/
theorem tan_sq_double (t s : R) (hs : s ^ 2 = 5) (ht : t ^ 2 = 5 - 2 * s) :
    (mulC (t, 1) (t, 1)).1 ^ 2 = (5 + 2 * s) * (mulC (t, 1) (t, 1)).2 ^ 2 := by
  have h4 : t ^ 4 = (5 - 2 * s) ^ 2 := by rw [← ht]; ring
  simp only [mulC]
  linear_combination (4 + 2 * (5 + 2 * s)) * ht - (5 + 2 * s) * h4 + (-8 * s + 12) * hs

end Cayley

section Shears

variable {R : Type*} [CommRing R]

/-- The framed step `(x, y) ↦ (X (x + n y) + m y, y)` past the sides at a pentagon centre. -/
def step (X n m : R) : AddMonoid.End (R × R) where
  toFun v := (X * (v.1 + n * v.2) + m * v.2, v.2)
  map_zero' := by simp
  map_add' v w := by ext <;> simp; ring

theorem step_apply (X n m : R) (v : R × R) :
    step X n m v = (X * (v.1 + n * v.2) + m * v.2, v.2) := rfl

/-- The step commutes with scalars. -/
theorem step_scalar (X n m r : R) (v : R × R) :
    step X n m (r * v.1, r * v.2) = (r * (step X n m v).1, r * (step X n m v).2) := by
  rw [step_apply, step_apply, Prod.mk.injEq]; exact ⟨by ring, rfl⟩

theorem step_pow_five {X : R} (n m : R) (hX : 1 + X + X ^ 2 + X ^ 3 + X ^ 4 = 0) :
    step X n m ^ 5 = 1 := by
  have h5 : X ^ 5 = 1 := by linear_combination (X - 1) * hX
  refine AddMonoidHom.ext fun v => ?_
  have e : (step X n m ^ 5) v =
      step X n m (step X n m (step X n m (step X n m (step X n m v)))) := rfl
  rw [e]
  change _ = v
  simp only [step_apply]
  refine Prod.ext ?_ rfl
  linear_combination (v.1) * h5 + (X * n + m) * v.2 * hX

/-- Centres with five sides, all with shear `X`: trivial holonomy. -/
theorem puncture_five {X : R} (hX : 1 + X + X ^ 2 + X ^ 3 + X ^ 4 = 0) :
    step X 0 1 ^ 5 = 1 := step_pow_five 0 1 hX

/-- Centres with five sides of shear `X` alternating with five diagonals of shear `1`:
trivial holonomy. -/
theorem puncture_ten {X : R} (hX : 1 + X + X ^ 2 + X ^ 3 + X ^ 4 = 0) :
    (step X 0 1 * step 1 0 1) ^ 5 = 1 := by
  have : step X 0 1 * step (1 : R) 0 1 = step X 1 1 := by
    refine AddMonoidHom.ext fun v => ?_
    change step X 0 1 (step 1 0 1 v) = step X 1 1 v
    exact Prod.ext (by simp only [step_apply]; ring) rfl
  rw [this]; exact step_pow_five 1 1 hX

end Shears

end QOU.QuantumGroup.PodlesFamilyBring
