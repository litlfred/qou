/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import QOU.BringsSurface.KirillovOstrikADE

/-!
# The spin-multiplicity-three block does not derive the flavour object or conductor 7

Follow-on to `QOU.EightfoldWay.SpinMultiplicityThreeUnique`, which proves that the only
3-dimensional multiplicity space of any `V^{⊗n}` (`dim V = 2`) is `M = M_{(3,1)} ⊂ V^{⊗4}`.
That module is recorded as a lead (owner card 2026-12-04, "Keep as a lead, W stays
postulated"). Here the lead is tested, under a test fixed in advance
(preregistration `spin-mult-three-prereg.md`, Dec 26 2026), against the two things it might
derive: the rank-three flavour object `W`, and the conductor `7` of the flavour selection
theorem (`FlavourLevelSelection`, `FlavourEvenPartLevel`).

`M` is the Temperley–Lieb standard module of `TL₄` with one cup. Its basis is the three
one-cup link states `a = (12)`, `b = (23)`, `c = (34)`; a vector is `x a + y b + z c`. The
generators act by
* `e₁ : a ↦ δa, b ↦ a, c ↦ 0`, `e₂ : a ↦ b, b ↦ δb, c ↦ b`, `e₃ : a ↦ 0, b ↦ c, c ↦ δc`,

and the braid group by the Kauffman bracket `σᵢ = A + A⁻¹ eᵢ`, `δ = −A² − A⁻²`, over any
commutative ring with `A` a unit (`A * Ai = 1`).

**Results.**
* `tl_e1_sq`, …, `tl_e1_e3_comm`: these maps satisfy the Temperley–Lieb relations, and
  `braid_12`, `braid_23`, `braid_13`, `sigma_inv_*` say the `σᵢ` are invertible and satisfy the
  braid relations of `B₄` (so this is the honest braid action on `M`).
* **Test T1 fails** (`b3_preserves_cup_plane`, `cup_plane_proper`): the subgroup
  `B₃ = ⟨σ₁, σ₂⟩` preserves the plane `z = 0` spanned by `a, b`, for every unit `A`. So the
  `B₃` action on `M` is never irreducible: it is `2 + 1`. The selection theorem, which needs an
  irreducible 3-dimensional `B₃` representation, cannot be fed by `M`. (`σ₃` does not preserve
  the plane: `sigma3_moves_plane`.)
* `plane_trace_sigma1_sigma2inv`: on that plane `σ₁σ₂⁻¹` has trace `3 − δ²` and determinant
  `1`. This is the input to test T2.
* **Test T3 fails** (`every_simple_self_dual`): in the level-`k` category every simple `L_j`
  has `L₀ ⊂ L_j ⊗ L_j`; in particular the spin-one object `L₂` that carries `M` in
  `V^{⊗4} = ⊕ V_j ⊗ M_j` is self-dual, while the core axiom requires
  `Hom(𝟙, W ⊗ W) = 0`. So the object paired with `M` cannot be `W`.

**Test T2 (cited, with an exact certificate).** At the flavour level `k = 5`, `r = k + 2 = 7`,
`δ = 2cos(π/7)`. A Galois conjugate is `δ' = 2cos(3π/7)`, with `δ'² < 1`, so `3 − δ'² > 2`: at
that conjugate `σ₁σ₂⁻¹` has a real eigenvalue `λ ≠ ±1` on the plane, so it is not a root of
unity, and hence neither is its conjugate at `δ`. So `σ₁σ₂⁻¹` has infinite order (also
projectively, since its third eigenvalue is `1`), and the image of `B₄` on `M` is infinite at
`r = 7`, consistent with Jones (1987) and Freedman–Larsen–Wang (2002) density. The trace
identity is proved here; the Galois step is the exact computation in
`computations/flavour-level-selection/spin_mult_three_b4.py` (characteristic polynomial over
`ℚ(ζ₇)`, norm `(x − 1)⁶ (x⁶ − 4x⁵ + 6x⁴ − 7x³ + 6x² − 4x + 1)²`, a factor with a root of
modulus `2.382…`), not formalised.

**Verdict.** All three preregistered routes fail, so the lead does not derive `W` or the
conductor `7`; `W` stays an axiom datum. No measured value enters.

Tier: proved (the module, its relations, T1, the trace identity, T3 from the truncated
Clebsch–Gordan rule `Fuses`). Cited: that `M` is the multiplicity space of spin one in
`V^{⊗4}` (Temperley–Lieb / Jones–Wenzl duality), Kirillov–Ostrik fusion, and Jones / FLW.
-/

namespace QOU.EightfoldWay.SpinMultiplicityThreeBraidNoGo

open QOU.BringsSurface.KirillovOstrikADE

variable {R : Type*} [CommRing R]

/-- A vector `x a + y b + z c` of the one-cup standard module of `TL₄`. -/
@[ext] structure Cup (R : Type*) where
  x : R
  y : R
  z : R

section Action

variable (A Ai : R)

/-- The loop value `δ = −A² − A⁻²`. -/
def loop : R := -(A ^ 2 + Ai ^ 2)

/-- `e₁ : a ↦ δa, b ↦ a, c ↦ 0`. -/
def e1 (v : Cup R) : Cup R := ⟨loop A Ai * v.x + v.y, 0, 0⟩
/-- `e₂ : a ↦ b, b ↦ δb, c ↦ b`. -/
def e2 (v : Cup R) : Cup R := ⟨0, v.x + loop A Ai * v.y + v.z, 0⟩
/-- `e₃ : a ↦ 0, b ↦ c, c ↦ δc`. -/
def e3 (v : Cup R) : Cup R := ⟨0, 0, v.y + loop A Ai * v.z⟩

/-- Kauffman bracket: `σ = A + A⁻¹ e`, `σ⁻¹ = A⁻¹ + A e`. -/
def kb (a b : R) (e : Cup R → Cup R) (v : Cup R) : Cup R :=
  ⟨a * v.x + b * (e v).x, a * v.y + b * (e v).y, a * v.z + b * (e v).z⟩

/-- `σ₁`, `σ₂`, `σ₃` and their inverses on `M`. -/
def sigma1 := kb A Ai (e1 A Ai)
def sigma2 := kb A Ai (e2 A Ai)
def sigma3 := kb A Ai (e3 A Ai)
def sigma1inv := kb Ai A (e1 A Ai)
def sigma2inv := kb Ai A (e2 A Ai)
def sigma3inv := kb Ai A (e3 A Ai)

/-! ### Temperley–Lieb relations -/

theorem tl_e1_sq (v : Cup R) : e1 A Ai (e1 A Ai v) = kb (loop A Ai) 0 id (e1 A Ai v) := by
  ext <;> simp only [e1, kb, id] <;> ring

theorem tl_e2_sq (v : Cup R) : e2 A Ai (e2 A Ai v) = kb (loop A Ai) 0 id (e2 A Ai v) := by
  ext <;> simp only [e2, kb, id] <;> ring

theorem tl_e3_sq (v : Cup R) : e3 A Ai (e3 A Ai v) = kb (loop A Ai) 0 id (e3 A Ai v) := by
  ext <;> simp only [e3, kb, id] <;> ring

theorem tl_e121 (v : Cup R) : e1 A Ai (e2 A Ai (e1 A Ai v)) = e1 A Ai v := by
  ext <;> simp [e1, e2]

theorem tl_e212 (v : Cup R) : e2 A Ai (e1 A Ai (e2 A Ai v)) = e2 A Ai v := by
  ext <;> simp [e1, e2]

theorem tl_e232 (v : Cup R) : e2 A Ai (e3 A Ai (e2 A Ai v)) = e2 A Ai v := by
  ext <;> simp [e2, e3]

theorem tl_e323 (v : Cup R) : e3 A Ai (e2 A Ai (e3 A Ai v)) = e3 A Ai v := by
  ext <;> simp [e2, e3]

theorem tl_e1_e3_comm (v : Cup R) : e1 A Ai (e3 A Ai v) = e3 A Ai (e1 A Ai v) := by
  ext <;> simp [e1, e3]

/-! ### Braid relations and invertibility (for `A * Ai = 1`) -/

variable {A Ai}

theorem sigma_inv_1 (hA : A * Ai = 1) (v : Cup R) : sigma1 A Ai (sigma1inv A Ai v) = v := by
  ext
  · simp only [sigma1, sigma1inv, kb, e1, loop]
    linear_combination (A ^ 4 * v.x + 2 * A ^ 2 * Ai ^ 2 * v.x - A ^ 2 * v.y
      + Ai ^ 4 * v.x - Ai ^ 2 * v.y + v.x) * hA
  · simp only [sigma1, sigma1inv, kb, e1, loop]
    linear_combination (v.y) * hA
  · simp only [sigma1, sigma1inv, kb, e1, loop]
    linear_combination (v.z) * hA

theorem sigma_inv_2 (hA : A * Ai = 1) (v : Cup R) : sigma2 A Ai (sigma2inv A Ai v) = v := by
  ext
  · simp only [sigma2, sigma2inv, kb, e2, loop]
    linear_combination (v.x) * hA
  · simp only [sigma2, sigma2inv, kb, e2, loop]
    linear_combination (A ^ 4 * v.y + 2 * A ^ 2 * Ai ^ 2 * v.y - A ^ 2 * v.x - A ^ 2 * v.z + Ai ^ 4 * v.y - Ai ^ 2 * v.x - Ai ^ 2 * v.z + v.y) * hA
  · simp only [sigma2, sigma2inv, kb, e2, loop]
    linear_combination (v.z) * hA

theorem sigma_inv_3 (hA : A * Ai = 1) (v : Cup R) : sigma3 A Ai (sigma3inv A Ai v) = v := by
  ext
  · simp only [sigma3, sigma3inv, kb, e3, loop]
    linear_combination (v.x) * hA
  · simp only [sigma3, sigma3inv, kb, e3, loop]
    linear_combination (v.y) * hA
  · simp only [sigma3, sigma3inv, kb, e3, loop]
    linear_combination (A ^ 4 * v.z + 2 * A ^ 2 * Ai ^ 2 * v.z - A ^ 2 * v.y
      + Ai ^ 4 * v.z - Ai ^ 2 * v.y + v.z) * hA

theorem braid_12 (hA : A * Ai = 1) (v : Cup R) :
    sigma1 A Ai (sigma2 A Ai (sigma1 A Ai v)) = sigma2 A Ai (sigma1 A Ai (sigma2 A Ai v)) := by
  ext
  · simp only [sigma1, sigma2, kb, e1, e2, loop]
    linear_combination (Ai * (A ^ 2 + Ai ^ 2) * (A ^ 2 * v.x + Ai ^ 2 * v.x - v.y)) * hA
  · simp only [sigma1, sigma2, kb, e1, e2, loop]
    linear_combination (Ai * (A ^ 2 + Ai ^ 2) * (-A ^ 2 * v.y - Ai ^ 2 * v.y + v.x + v.z)) * hA
  · simp only [sigma1, sigma2, kb, e1, e2, loop] <;> ring

theorem braid_23 (hA : A * Ai = 1) (v : Cup R) :
    sigma2 A Ai (sigma3 A Ai (sigma2 A Ai v)) = sigma3 A Ai (sigma2 A Ai (sigma3 A Ai v)) := by
  ext
  · simp only [sigma2, sigma3, kb, e2, e3, loop] <;> ring
  · simp only [sigma2, sigma3, kb, e2, e3, loop]
    linear_combination (-Ai * (A ^ 2 + Ai ^ 2) * (-A ^ 2 * v.y - Ai ^ 2 * v.y + v.x + v.z)) * hA
  · simp only [sigma2, sigma3, kb, e2, e3, loop]
    linear_combination (Ai * (A ^ 2 + Ai ^ 2) * (-A ^ 2 * v.z - Ai ^ 2 * v.z + v.y)) * hA

theorem braid_13 (v : Cup R) :
    sigma1 A Ai (sigma3 A Ai v) = sigma3 A Ai (sigma1 A Ai v) := by
  ext <;> simp only [sigma1, sigma3, kb, e1, e3] <;> ring

/-! ### Test T1: the `B₃` action on `M` is `2 + 1` -/

/-- `σ₁, σ₂` and their inverses preserve the plane `z = 0` spanned by `a = (12)`, `b = (23)`. -/
theorem b3_preserves_cup_plane (v : Cup R) (hv : v.z = 0) :
    (sigma1 A Ai v).z = 0 ∧ (sigma2 A Ai v).z = 0 ∧
      (sigma1inv A Ai v).z = 0 ∧ (sigma2inv A Ai v).z = 0 := by
  simp [sigma1, sigma2, sigma1inv, sigma2inv, kb, e1, e2, hv]

/-- The plane is a proper nonzero subspace (in a nontrivial ring): it contains `a` and not `c`. -/
theorem cup_plane_proper [Nontrivial R] :
    (⟨1, 0, 0⟩ : Cup R).z = 0 ∧ (⟨1, 0, 0⟩ : Cup R) ≠ ⟨0, 0, 0⟩ ∧ (⟨0, 0, 1⟩ : Cup R).z ≠ 0 := by
  refine ⟨rfl, ?_, one_ne_zero⟩
  intro h; exact one_ne_zero (congrArg Cup.x h)

/-- `σ₃` does not preserve the plane: it sends `b` to a vector with `c`-coefficient `A⁻¹`. -/
theorem sigma3_moves_plane : (sigma3 A Ai ⟨0, 1, 0⟩).z = Ai := by
  simp [sigma3, kb, e3]

/-- On the quotient `M / plane` (the `c`-coordinate), `σ₁` and `σ₂` act by the scalar `A`. -/
theorem b3_quotient_scalar (v : Cup R) :
    (sigma1 A Ai v).z = A * v.z ∧ (sigma2 A Ai v).z = A * v.z := by
  simp [sigma1, sigma2, kb, e1, e2]

/-! ### Input to test T2: trace of `σ₁σ₂⁻¹` on the plane -/

/-- On the plane, `σ₁σ₂⁻¹` has trace `3 − δ²`. -/
theorem plane_trace_sigma1_sigma2inv (hA : A * Ai = 1) :
    (sigma1 A Ai (sigma2inv A Ai ⟨1, 0, 0⟩)).x + (sigma1 A Ai (sigma2inv A Ai ⟨0, 1, 0⟩)).y
      = 3 - loop A Ai ^ 2 := by
  simp only [sigma1, sigma2inv, kb, e1, e2, loop]
  linear_combination 3 * hA

/-- On the plane, `σ₁σ₂⁻¹` has determinant `1`. -/
theorem plane_det_sigma1_sigma2inv (hA : A * Ai = 1) :
    (sigma1 A Ai (sigma2inv A Ai ⟨1, 0, 0⟩)).x * (sigma1 A Ai (sigma2inv A Ai ⟨0, 1, 0⟩)).y
      - (sigma1 A Ai (sigma2inv A Ai ⟨0, 1, 0⟩)).x * (sigma1 A Ai (sigma2inv A Ai ⟨1, 0, 0⟩)).y
      = 1 := by
  simp only [sigma1, sigma2inv, kb, e1, e2, loop]
  linear_combination (A ^ 5 * Ai + 2 * A ^ 3 * Ai ^ 3 + A * Ai ^ 5 + A * Ai + 1) * hA

end Action

/-! ### Test T3: every simple of the level-`k` category is self-dual -/

/-- `L₀ ⊂ L_j ⊗ L_j` for every label `j ≤ k`: no simple `X` of `C_k` has `Hom(𝟙, X ⊗ X) = 0`. -/
theorem every_simple_self_dual (k j : ℕ) (hj : j ≤ k) : Fuses k j j 0 := by
  unfold Fuses; omega

/-- In particular the spin-one simple `L₂` (the object paired with `M` in `V^{⊗4}`) is
self-dual at every level `k ≥ 2`. -/
theorem spin_one_self_dual (k : ℕ) (hk : 2 ≤ k) : Fuses k 2 2 0 :=
  every_simple_self_dual k 2 hk

end QOU.EightfoldWay.SpinMultiplicityThreeBraidNoGo
