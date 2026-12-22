import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Braidings on Temperley–Lieb over any commutative ring

Let `R` be a commutative ring and `δ ∈ R` the loop value. A Temperley–Lieb pair in an
`R`-algebra `E` is `e₁, e₂ ∈ E` with `eᵢ² = δ eᵢ`, `e₁e₂e₁ = e₁` and `e₂e₁e₂ = e₂`.
A candidate crossing is `σᵢ = α + β eᵢ` with `α, β ∈ R`.

Proved here, with no division and no `sorry`:

* `braid_defect`: `σ₁σ₂σ₁ − σ₂σ₁σ₂ = β(α² + δαβ + β²)·(e₁ − e₂)` in every `E`.
* `braid_of_quadratic`: if `α² + δαβ + β² = 0` the braid relation (R-III) holds.
* `inverse_of_quadratic`: if `u² + δu + 1 = 0` then `u` is a unit with `u⁻¹ = −u − δ`, and
  `(u + e)(u⁻¹ + e) = 1 = (u⁻¹ + e)(u + e)`, so R-II holds with an explicit inverse.
* `quadratic_of_braid`: if `e₁ − e₂` has no `R`-torsion and `β` is a unit, R-III forces
  `α² + δαβ + β² = 0`, so `u = α β⁻¹` solves `u² + δu + 1 = 0`.
* `stdRep`: the 2×2 matrices `e₁ = [[δ,1],[0,0]]`, `e₂ = [[0,0],[1,δ]]` form a Temperley–Lieb
  pair over every `R`, and `e₁ − e₂` has no torsion there. So the iff is unconditional in it
  (`stdRep_braid_iff`). The 2×2 matrix algebra is written ring-first, as the `R`-algebra
  `ℍ[R,0,1,1]` with basis `1, i, j, k` and `i² = i`, `j² = 1`, `ij = k`, `ji = j − k`; it is the
  algebra of 2×2 matrices over `R` via `i = E₁₁`, `j = E₁₂ + E₂₁`, `k = E₁₂` (so `E₂₁ = j − k`,
  `E₂₂ = 1 − i`), over every commutative ring.
* `sigma_sub_sigmaInv`: with `σ = u + e`, `σ − σ⁻¹ = u − u⁻¹ =: h`, and `h² = δ² − 4`.
  Hence `σ = σ⁻¹ → δ² = 4`, and `δ² = 4 → (σ − σ⁻¹)² = 0`; over a reduced ring
  `σ = σ⁻¹ ↔ δ² = 4` (`sigma_eq_inv_iff_of_reduced`).

Sign convention: the root `u = α/β` satisfies `u + u⁻¹ = −δ`. With Kauffman's
`α = A, β = A⁻¹` this is `δ = −A² − A⁻²`. The positive loop `[2]_u = u + u⁻¹` belongs to the
rescaled idempotent `−e`, whose loop is `−δ`.
-/

set_option autoImplicit false

namespace QOU.Core.TLBraidingQuadratic

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- A Temperley–Lieb pair with loop value `δ`. -/
structure TLPair (δ : R) (e₁ e₂ : E) : Prop where
  sq₁ : e₁ * e₁ = δ • e₁
  sq₂ : e₂ * e₂ = δ • e₂
  braid₁ : e₁ * e₂ * e₁ = e₁
  braid₂ : e₂ * e₁ * e₂ = e₂

/-- The candidate crossing `α + β e`. -/
def cross (α β : R) (e : E) : E := algebraMap R E α + β • e

theorem braid_defect {δ : R} {e₁ e₂ : E} (T : TLPair δ e₁ e₂) (α β : R) :
    cross α β e₁ * cross α β e₂ * cross α β e₁ - cross α β e₂ * cross α β e₁ * cross α β e₂ =
      (β * (α ^ 2 + δ * α * β + β ^ 2)) • (e₁ - e₂) := by
  simp only [cross, Algebra.algebraMap_eq_smul_one]
  have h1 := T.sq₁; have h2 := T.sq₂; have h3 := T.braid₁; have h4 := T.braid₂
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc,
    mul_smul_comm, smul_add, smul_sub, smul_smul]
  simp only [← mul_assoc, h1, h2, h3, h4, smul_smul]
  module

theorem braid_of_quadratic {δ : R} {e₁ e₂ : E} (T : TLPair δ e₁ e₂) {α β : R}
    (hq : α ^ 2 + δ * α * β + β ^ 2 = 0) :
    cross α β e₁ * cross α β e₂ * cross α β e₁ = cross α β e₂ * cross α β e₁ * cross α β e₂ := by
  rw [← sub_eq_zero, braid_defect T, hq, mul_zero, zero_smul]

theorem quadratic_of_braid {δ : R} {e₁ e₂ : E} (T : TLPair δ e₁ e₂)
    (htor : ∀ c : R, c • (e₁ - e₂) = 0 → c = 0) {α β : R} (hβ : IsUnit β)
    (h : cross α β e₁ * cross α β e₂ * cross α β e₁ = cross α β e₂ * cross α β e₁ * cross α β e₂) :
    α ^ 2 + δ * α * β + β ^ 2 = 0 := by
  have := braid_defect T α β
  rw [h, sub_self] at this
  have h0 := htor _ this.symm
  exact (hβ.mul_right_eq_zero).mp h0

/-- The root form: with `β` a unit and `u = α β⁻¹`, the quadratic is `u² + δu + 1 = 0`. -/
theorem root_of_quadratic {δ α : R} (β : Rˣ) (hq : α ^ 2 + δ * α * β + β ^ 2 = 0) :
    (α * ↑β⁻¹) ^ 2 + δ * (α * ↑β⁻¹) + 1 = 0 := by
  have hb : (β : R) * ↑β⁻¹ = 1 := β.mul_inv
  linear_combination (↑β⁻¹ : R) ^ 2 * hq - (δ * α * ↑β⁻¹ + 1 + (β : R) * ↑β⁻¹) * hb

/-- Converse of `root_of_quadratic`: if `u = α/β` is a root of the loop quadratic, then
`α² + δαβ + β² = 0`. -/
theorem quadratic_of_root {δ α : R} (β : Rˣ) (hu : (α * ↑β⁻¹) ^ 2 + δ * (α * ↑β⁻¹) + 1 = 0) :
    α ^ 2 + δ * α * β + β ^ 2 = 0 := by
  have hb : (β : R) * ↑β⁻¹ = 1 := β.mul_inv
  linear_combination (β : R) ^ 2 * hu
    + (-(α ^ 2) * (β : R) * ↑β⁻¹ - α ^ 2 - δ * α * β) * hb

/-- Over a domain, `δ² = 4` means `δ = 2` or `δ = −2`: the two branch points. -/
theorem branch_points [IsDomain R] {δ : R} (h : δ ^ 2 = 4) : δ = 2 ∨ δ = -2 := by
  have : (δ - 2) * (δ + 2) = 0 := by linear_combination h
  rcases mul_eq_zero.1 this with h1 | h1
  · exact Or.inl (by linear_combination h1)
  · exact Or.inr (by linear_combination h1)

theorem inverse_of_quadratic {δ u : R} {e : E} (he : e * e = δ • e)
    (hq : u ^ 2 + δ * u + 1 = 0) :
    cross u 1 e * cross (-u - δ) 1 e = 1 ∧ cross (-u - δ) 1 e * cross u 1 e = 1 ∧
      u * (-u - δ) = 1 := by
  have hu : u * (-u - δ) = 1 := by linear_combination -hq
  have key : ∀ a b : R, a * b = 1 → a + b + δ = 0 →
      cross a 1 e * cross b 1 e = (1 : E) := by
    intro a b hab hs
    have h0 : (a + b + δ) • e = 0 := by rw [hs, zero_smul]
    simp only [cross, one_smul, Algebra.algebraMap_eq_smul_one, add_mul, mul_add,
      one_mul, mul_one, smul_mul_assoc, mul_smul_comm, he]
    rw [add_smul, add_smul] at h0
    rw [smul_add, smul_smul, mul_comm b a, hab, one_smul, ← sub_eq_zero, ← h0]; abel
  refine ⟨key _ _ hu (by ring), key _ _ (by linear_combination -hq) (by ring), hu⟩

/-! ### The standard two-dimensional representation

The algebra of 2×2 matrices over `R` is presented ring-first as `ℍ[R,0,1,1]`
(`QuaternionAlgebra R 0 1 1`): basis `1, i, j, k` with `i² = i`, `j² = 1`, `ij = k`,
`ji = j − k`. The matrix units are `E₁₁ = i`, `E₁₂ = k`, `E₂₁ = j − k`, `E₂₂ = 1 − i`
(these four relations hold for the matrix units and the four elements span, so the
presentation is the matrix algebra over every commutative ring). A quaternion
`⟨a, b, c, d⟩ = a + b i + c j + d k` is the matrix `[[a + b, c + d],[c, a]]`. -/

/-- `e₁ = [[δ,1],[0,0]] = δ E₁₁ + E₁₂ = δ i + k`. -/
def std₁ (δ : R) : QuaternionAlgebra R 0 1 1 := ⟨0, δ, 0, 1⟩
/-- `e₂ = [[0,0],[1,δ]] = E₂₁ + δ E₂₂ = δ − δ i + j − k`. -/
def std₂ (δ : R) : QuaternionAlgebra R 0 1 1 := ⟨δ, -δ, 1, -1⟩

theorem stdRep (δ : R) : TLPair δ (std₁ δ) (std₂ δ) where
  sq₁ := by ext <;> simp [std₁]
  sq₂ := by ext <;> simp [std₂]
  braid₁ := by ext <;> simp [std₁, std₂]
  braid₂ := by ext <;> simp [std₁, std₂]

theorem stdRep_noTorsion (δ c : R) (h : c • (std₁ δ - std₂ δ) = 0) : c = 0 := by
  have := congrArg QuaternionAlgebra.imJ h
  simpa [std₁, std₂] using this

/-- The standard representation is faithful on scalars: `R → M₂(R)` is injective. -/
theorem stdRep_faithful :
    Function.Injective (algebraMap R (QuaternionAlgebra R 0 1 1)) := by
  intro a b h
  simpa using congrArg QuaternionAlgebra.re h

/-- **Gap A, unconditional form.** In the standard representation, over any commutative
ring, with `β` a unit: R-III holds iff `α² + δαβ + β² = 0`. -/
theorem stdRep_braid_iff (δ α : R) {β : R} (hβ : IsUnit β) :
    cross α β (std₁ δ) * cross α β (std₂ δ) * cross α β (std₁ δ) =
        cross α β (std₂ δ) * cross α β (std₁ δ) * cross α β (std₂ δ) ↔
      α ^ 2 + δ * α * β + β ^ 2 = 0 :=
  ⟨quadratic_of_braid (stdRep δ) (stdRep_noTorsion δ) hβ, braid_of_quadratic (stdRep δ)⟩

/-! ### Ramification: `σ = σ⁻¹` exactly at `δ² = 4` -/

theorem sigma_sub_sigmaInv (δ u : R) (e : E) :
    cross u 1 e - cross (-u - δ) 1 e = algebraMap R E (u - (-u - δ)) := by
  simp only [cross, map_sub]; abel

theorem h_sq (δ u : R) (hq : u ^ 2 + δ * u + 1 = 0) :
    (u - (-u - δ)) ^ 2 = δ ^ 2 - 4 := by
  linear_combination 4 * hq

/-- In a faithful algebra (`algebraMap` injective), `σ = σ⁻¹` forces `δ² = 4`. -/
theorem delta_sq_of_sigma_eq_inv {δ u : R} {e : E} (hinj : Function.Injective (algebraMap R E))
    (hq : u ^ 2 + δ * u + 1 = 0) (h : cross u 1 e = cross (-u - δ) 1 e) : δ ^ 2 = 4 := by
  have h0 : algebraMap R E (u - (-u - δ)) = algebraMap R E 0 := by
    rw [← sigma_sub_sigmaInv, h, sub_self, map_zero]
  have := hinj h0
  have hs := h_sq δ u hq
  rw [this] at hs
  linear_combination -hs

/-- Conversely `δ² = 4` makes `σ − σ⁻¹` square to zero. -/
theorem sigma_sub_inv_sq_of_delta {δ u : R} (e : E) (hq : u ^ 2 + δ * u + 1 = 0)
    (hd : δ ^ 2 = 4) : (cross u 1 e - cross (-u - δ) 1 e) ^ 2 = 0 := by
  rw [sigma_sub_sigmaInv, ← map_pow, h_sq δ u hq, hd, sub_self, map_zero]

/-- Over a reduced ring with a faithful algebra, `σ = σ⁻¹ ↔ δ² = 4`. -/
theorem sigma_eq_inv_iff_of_reduced [IsReduced R] {δ u : R} {e : E}
    (hinj : Function.Injective (algebraMap R E)) (hq : u ^ 2 + δ * u + 1 = 0) :
    cross u 1 e = cross (-u - δ) 1 e ↔ δ ^ 2 = 4 := by
  refine ⟨delta_sq_of_sigma_eq_inv hinj hq, fun hd => ?_⟩
  have hs := h_sq δ u hq
  rw [hd, sub_self] at hs
  have h0 : u - (-u - δ) = 0 := IsReduced.eq_zero _ ⟨2, hs⟩
  rw [← sub_eq_zero, sigma_sub_sigmaInv, h0, map_zero]

/-- For real `q > 1` the discriminant `δ² − 4`, with `δ = −(q + q⁻¹)`, is `(q − q⁻¹)²`,
a positive square: the extension splits over `ℝ`. -/
theorem real_disc_pos (q : ℝ) (hq : 1 < q) :
    (-(q + q⁻¹)) ^ 2 - 4 = (q - q⁻¹) ^ 2 ∧ 0 < (q - q⁻¹) ^ 2 := by
  have hq0 : q ≠ 0 := by linarith
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  refine ⟨by linear_combination 4 * hqq, ?_⟩
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have : 0 < q - q⁻¹ := by linarith
  positivity

/-! ### The proposition, all five items -/

/-- The inverse of a ring element is unique: a root `u` of the loop quadratic has
`u⁻¹ = −u − δ`. -/
theorem inv_eq_of_quadratic {δ u v : R} (hq : u ^ 2 + δ * u + 1 = 0) (huv : u * v = 1) :
    v = -u - δ := by
  have hw : u * (-u - δ) = 1 := by linear_combination -hq
  linear_combination (-v) * hw + (-u - δ) * huv

/-- **Prop. `tl-braiding-quadratic`, all five items.** Let `e₁, e₂` be a Temperley–Lieb pair
with loop value `δ` in an `R`-algebra `E`, and `σᵢ = α + β eᵢ`.
1. `σ₁σ₂σ₁ − σ₂σ₁σ₂ = β(α² + δαβ + β²)(e₁ − e₂)`;
2. if `β` has an inverse `b` and no non-zero scalar kills `e₁ − e₂` (true in the standard
   representation, which is a Temperley–Lieb pair), the braid relation holds iff
   `u = α b` satisfies `u² + δu + 1 = 0`;
3. for such `u` and `e = e₁` or `e₂`, `u` is a unit, `σ = u + e` has inverse `u⁻¹ + e`,
   `σ − σ⁻¹ = u − u⁻¹`, and `(u − u⁻¹)² = δ² − 4`;
4. in a faithful algebra (as the standard representation is) `σ = σ⁻¹` forces `δ² = 4`;
   over a reduced ring the converse holds; over a domain `δ² = 4 ↔ δ = ±2`;
5. over `ℝ`, with `δ = −(q + q⁻¹)` and `q > 1`, `δ² − 4 = (q − q⁻¹)² > 0`. -/
theorem tl_braiding_quadratic {δ : R} {e₁ e₂ : E} (T : TLPair δ e₁ e₂) (α β : R) :
    -- 1
    (cross α β e₁ * cross α β e₂ * cross α β e₁ - cross α β e₂ * cross α β e₁ * cross α β e₂ =
      (β * (α ^ 2 + δ * α * β + β ^ 2)) • (e₁ - e₂)) ∧
    -- 2
    (∀ b : R, β * b = 1 → (∀ c : R, c • (e₁ - e₂) = 0 → c = 0) →
      (cross α β e₁ * cross α β e₂ * cross α β e₁ =
          cross α β e₂ * cross α β e₁ * cross α β e₂ ↔
        (α * b) ^ 2 + δ * (α * b) + 1 = 0)) ∧
    (TLPair δ (std₁ δ) (std₂ δ) ∧ ∀ c : R, c • (std₁ δ - std₂ δ) = 0 → c = 0) ∧
    -- 3
    (∀ u : R, u ^ 2 + δ * u + 1 = 0 → ∀ e : E, (e = e₁ ∨ e = e₂) →
      IsUnit u ∧ ∀ v : R, u * v = 1 →
        cross u 1 e * cross v 1 e = 1 ∧ cross v 1 e * cross u 1 e = 1 ∧
        cross u 1 e - cross v 1 e = algebraMap R E (u - v) ∧ (u - v) ^ 2 = δ ^ 2 - 4) ∧
    -- 4
    (Function.Injective (algebraMap R (QuaternionAlgebra R 0 1 1))) ∧
    (Function.Injective (algebraMap R E) →
      ∀ u v : R, u ^ 2 + δ * u + 1 = 0 → u * v = 1 → ∀ e : E, (e = e₁ ∨ e = e₂) →
        cross u 1 e = cross v 1 e → δ ^ 2 = 4) ∧
    (IsReduced R → Function.Injective (algebraMap R E) →
      ∀ u v : R, u ^ 2 + δ * u + 1 = 0 → u * v = 1 → ∀ e : E, (e = e₁ ∨ e = e₂) →
        (cross u 1 e = cross v 1 e ↔ δ ^ 2 = 4)) ∧
    (IsDomain R → (δ ^ 2 = 4 ↔ δ = 2 ∨ δ = -2)) ∧
    -- 5
    (∀ q : ℝ, 1 < q → (-(q + q⁻¹)) ^ 2 - 4 = (q - q⁻¹) ^ 2 ∧ 0 < (q - q⁻¹) ^ 2) := by
  have hsq : ∀ e : E, (e = e₁ ∨ e = e₂) → e * e = δ • e := by
    rintro e (rfl | rfl)
    · exact T.sq₁
    · exact T.sq₂
  refine ⟨braid_defect T α β, ?_, ⟨stdRep δ, stdRep_noTorsion δ⟩, ?_, stdRep_faithful, ?_, ?_,
    ?_, real_disc_pos⟩
  · -- 2: the iff in the u-form
    intro b hb htor
    have hβ : IsUnit β := isUnit_of_mul_eq_one _ _ hb
    constructor
    · intro hbr
      have hq := quadratic_of_braid T htor hβ hbr
      linear_combination b ^ 2 * hq - (δ * α * b + 1 + β * b) * hb
    · intro hu
      apply braid_of_quadratic T
      linear_combination β ^ 2 * hu + (-(α ^ 2) * β * b - α ^ 2 - δ * α * β) * hb
  · -- 3: σ = u + e is invertible with inverse u⁻¹ + e
    intro u hq e he
    obtain ⟨h1, h2, hu⟩ := inverse_of_quadratic (hsq e he) hq
    refine ⟨isUnit_of_mul_eq_one _ _ hu, fun v huv => ?_⟩
    obtain rfl := inv_eq_of_quadratic hq huv
    exact ⟨h1, h2, sigma_sub_sigmaInv δ u e, h_sq δ u hq⟩
  · -- 4: faithful algebra, σ = σ⁻¹ → δ² = 4
    intro hinj u v hq huv e _ h
    obtain rfl := inv_eq_of_quadratic hq huv
    exact delta_sq_of_sigma_eq_inv hinj hq h
  · -- 4: over a reduced ring, σ = σ⁻¹ ↔ δ² = 4
    intro hred hinj u v hq huv e _
    obtain rfl := inv_eq_of_quadratic hq huv
    exact sigma_eq_inv_iff_of_reduced hinj hq
  · -- 4: over a domain, δ² = 4 ↔ δ = ±2
    intro hdom
    refine ⟨branch_points, ?_⟩
    rintro (rfl | rfl) <;> norm_num

end QOU.Core.TLBraidingQuadratic
