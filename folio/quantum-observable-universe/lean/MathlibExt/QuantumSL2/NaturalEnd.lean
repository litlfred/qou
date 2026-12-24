import MathlibExt.QuantumSL2.SquareEnd
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.FinCases

/-!
# Naturality of the braiding determines the endomorphisms of `V ⊗ V`

On `V = R²` let `c = q - q e` be the braiding with parameter `q`, where `e` is the cup-cap with parameter `q⁻¹`
(`braiding`, `braiding_apply`). In a braided category every endomorphism of `V ⊗ V` slides
over a third strand (`Slides`) and under it (`SlidesFor (braidingInv q)`). If `q² - 1` is not a zero divisor, the matrices that
slide over and under a third strand are combinations `α • 1 + β • e`, over any commutative ring (`exists_of_slides`).
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSL2

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- The braiding of `V ⊗ V` with parameter `q`: it sends `eᵢ ⊗ eᵢ` to `q eᵢ ⊗ eᵢ`, `e₀ ⊗ e₁` to `e₁ ⊗ e₀` and `e₁ ⊗ e₀`
to `e₀ ⊗ e₁ + (q - q⁻¹) e₁ ⊗ e₀`. -/
def braiding (q : Rˣ) : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R := (q : R) • idEntry - (q : R) • cupCap q⁻¹

theorem braiding_apply (q : Rˣ) (i j k l : Fin 2) : braiding q (i, j) (k, l) =
    ![![![![(q : R), 0], ![0, 0]], ![![0, 0], ![1, 0]]],
      ![![![0, 1], ![(q : R) - ((q⁻¹ : Rˣ) : R), 0]], ![![0, 0], ![0, (q : R)]]]] i j k l := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [braiding, idEntry, cupCap, vol]

/-- The inverse of `braiding q`. -/
def braidingInv (q : Rˣ) : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R := braiding q - ((q : R) - ((q⁻¹ : Rˣ) : R)) • idEntry

/-- `Φ` slides past a third strand for the crossing with matrix `C`: applied before the crossings to the first two strands, or
after them to the last two, it gives the same map. -/
def SlidesFor (C Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R) : Prop :=
  ∀ x y z i j k, ∑ m, ∑ n, (∑ s, C (x, y) (m, s) * C (s, z) (n, k)) * Φ (m, n) (i, j) =
    ∑ m, ∑ n, Φ (y, z) (m, n) * ∑ s, C (x, m) (i, s) * C (s, n) (j, k)

/-- The braiding of `V ⊗ V` with `V`: the third strand passes the second and then the first. -/
def braidingPair (q : Rˣ) (a b c i j k : Fin 2) : R := ∑ m, braiding q (a, b) (i, m) * braiding q (m, c) (j, k)

/-- `Φ` slides past a third strand: applied before the braiding to the first two strands, or after it to the last two,
it gives the same map. -/
def Slides (q : Rˣ) (Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R) : Prop :=
  ∀ a b c i j k, ∑ m, ∑ n, braidingPair q a b c m n k * Φ (m, n) (i, j) =
    ∑ m, ∑ n, Φ (b, c) (m, n) * braidingPair q a m n i j k

theorem slides_one : Slides q idEntry := by
  intro a b c i j k
  simp [idEntry, Prod.ext_iff, ite_and]

theorem Slides.add {Φ Ψ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R} (hΦ : Slides q Φ) (hΨ : Slides q Ψ) :
    Slides q (Φ + Ψ) := fun a b c i j k => by
  simp only [Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib, hΦ a b c i j k, hΨ a b c i j k]

theorem Slides.smul {Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R} (hΦ : Slides q Φ) (r : R) :
    Slides q (r • Φ) := fun a b c i j k => by
  simp only [Pi.smul_apply, smul_eq_mul, mul_left_comm _ r, mul_assoc r, ← Finset.mul_sum, hΦ a b c i j k]

theorem slides_cupCap : Slides q (cupCap q⁻¹ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  intro a b c i j k
  simp only [braidingPair, braiding_apply, Fin.sum_univ_two, cupCap]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [vol] <;> grind

/-- The combinations of the identity and the cup-cap slide past a third strand. -/
theorem slides_smul_one_add (α β : R) : Slides q (α • idEntry + β • cupCap q⁻¹) :=
  (slides_one.smul α).add (slides_cupCap.smul β)

/-- If `q² - 1` is not a zero divisor, the matrices that slide over and under a third strand are combinations of the
identity and the cup-cap. -/
theorem exists_of_slides (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R}
    (h : Slides q Φ) (h' : SlidesFor (braidingInv q) Φ) : ∃ α β : R, Φ = α • idEntry + β • cupCap q⁻¹ := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have k2 : ∀ x : R, x * ((q : R) ^ 2 - 1) = 0 → x = 0 := fun x hx => (mul_right_mem_nonZeroDivisors_eq_zero_iff h2).1 hx
  have a1 := h 0 0 0 0 1 0
  have a2 := h 0 0 0 1 0 0
  have a3 := h 0 0 0 1 1 0
  have a4 := h 0 0 1 0 0 0
  have a5 := h 0 0 1 1 1 0
  have a6 := h 0 1 0 0 0 0
  have a7 := h 0 1 0 1 1 0
  have a8 := h 0 1 1 0 0 0
  have a9 := h 0 1 1 0 1 0
  have a10 := h 0 1 1 1 0 0
  have b1 := h 1 0 0 0 1 0
  have b2 := h 1 0 0 1 0 0
  have b3 := h 1 0 1 1 1 0
  have b4 := h 1 1 0 1 1 0
  simp only [braidingPair, braiding_apply, Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul] at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 b1 b2 b3 b4
  have k1 : ∀ x : R, x * ((q : R) - 1) = 0 → x = 0 := fun x hx => k2 x (by linear_combination ((q : R) + 1) * hx)
  have k3 : ∀ x : R, x * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 0 → x = 0 := fun x hx => k2 x (by
    linear_combination (q : R) * hx + x * hq)
  have x1 : Φ (0, 0) (0, 1) = 0 := k1 _ (by grind)
  have x2 : Φ (0, 0) (1, 0) = 0 := k1 _ (by grind)
  have x3 : Φ (0, 0) (1, 1) = 0 := k2 _ (by linear_combination a3)
  have x4 : Φ (0, 1) (0, 0) = 0 := k1 _ (by grind)
  have x5 : Φ (0, 1) (1, 1) = 0 := k1 _ (by linear_combination a5)
  have x6 : Φ (1, 0) (0, 0) = 0 := k1 _ (by grind)
  have x7 : Φ (1, 0) (1, 1) = 0 := k1 _ (by linear_combination a7)
  have x8 : Φ (1, 1) (0, 0) = 0 := k2 _ (by linear_combination -a8)
  have x9 : Φ (1, 1) (0, 1) = 0 := k1 _ (by linear_combination -a9)
  have x10 : Φ (1, 1) (1, 0) = 0 := k1 _ (by linear_combination -a10)
  have y1 : Φ (0, 0) (0, 0) - Φ (0, 1) (0, 1) - q * Φ (1, 0) (0, 1) = 0 := k3 _ (by linear_combination -b1)
  have y2 : q * Φ (0, 0) (0, 0) - q * Φ (1, 0) (1, 0) - Φ (0, 1) (1, 0) = 0 := k3 _ (by linear_combination -b2)
  have y3 : Φ (1, 1) (1, 1) - Φ (0, 1) (0, 1) - q * Φ (0, 1) (1, 0) = 0 := k3 _ (by linear_combination b3)
  have y4 : q * Φ (1, 1) (1, 1) - q * Φ (1, 0) (1, 0) - Φ (1, 0) (0, 1) = 0 := k3 _ (by linear_combination b4)
  have b5 := h' 0 0 1 0 0 1
  simp [braidingInv, braiding_apply, idEntry, Fin.sum_univ_two] at b5
  have y5' : Φ (0, 0) (0, 0) - Φ (0, 1) (0, 1) - q * Φ (0, 1) (1, 0) = 0 := k3 _ (by
    linear_combination -(q : R) * b5 - ((q : R) - ((q⁻¹ : Rˣ) : R)) * (Φ (0, 0) (0, 0) - Φ (0, 1) (0, 1)) * hq)
  have y5 : Φ (1, 0) (0, 1) - Φ (0, 1) (1, 0) = 0 := by
    linear_combination ((q⁻¹ : Rˣ) : R) * (y5' - y1) - (Φ (1, 0) (0, 1) - Φ (0, 1) (1, 0)) * hq
  have z1 : Φ (0, 1) (0, 1) = Φ (0, 0) (0, 0) - q * Φ (1, 0) (0, 1) := by linear_combination -y1
  have z2 : Φ (0, 1) (1, 0) = Φ (1, 0) (0, 1) := by linear_combination -y5
  have z3 : Φ (1, 1) (1, 1) = Φ (0, 0) (0, 0) := by linear_combination y3 - y1 - (q : R) * y5
  have z4 : Φ (1, 0) (1, 0) = Φ (0, 0) (0, 0) - ((q⁻¹ : Rˣ) : R) * Φ (1, 0) (0, 1) := by
    linear_combination -((q⁻¹ : Rˣ) : R) * (y2 - y5) + (Φ (0, 0) (0, 0) - Φ (1, 0) (1, 0)) * hq
  refine ⟨Φ (0, 0) (0, 0), -(q * Φ (1, 0) (0, 1)), ?_⟩
  clear a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 b1 b2 b3 b4 b5 y1 y2 y3 y4 y5 y5' k1 k2 k3 h h' h2
  ext ⟨i, j⟩ ⟨k, l⟩
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [idEntry, cupCap, vol, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, z1, z2, z3, z4]
  · ring
  · linear_combination -(Φ (1, 0) (0, 1)) * hq
  · linear_combination -(Φ (1, 0) (0, 1)) * hq
  · linear_combination ((q⁻¹ : Rˣ) : R) * Φ (1, 0) (0, 1) * hq

end MathlibExt.QuantumSL2
