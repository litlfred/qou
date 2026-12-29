import MathlibExt.AdjointUnits
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# Blocks of four strands, and the characters of one word

The crossings of four strands on the blocks `(2,2)`, `(3,1)` and `(2,1,1)`, as endomorphisms of `Fin 2 → R` and `Fin 3 → R`,
over a commutative ring with `q p = 1`.

* `rel22`, `rel_cup`, `rel31`, `rel211`: the crossing and braid relations.
* `chi22_eq`, `chi31_eq`, `chi211_eq`: the characters of the word `(σ₀σ₁⁻¹)³ σ₂²`.

That these are the blocks named by the partitions is standard and is not proved here.
-/

namespace MathlibExt.FourStrandBlocks

variable {R : Type*} [CommRing R]

/-- An endomorphism of `Fin 2 → R` from the images of the two coordinates. -/
def end2 (a b c d : R) : Module.End R (Fin 2 → R) where
  toFun f := ![a * f 0 + b * f 1, c * f 0 + d * f 1]
  map_add' f g := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r f := by ext i; fin_cases i <;> simp <;> ring

/-- The endomorphism `f ↦ (a f₀ + b f₁ + c f₂) e_i` of `Fin 3 → R`. -/
def row3 (i : Fin 3) (a b c : R) : Module.End R (Fin 3 → R) where
  toFun f := Pi.single i (a * f 0 + b * f 1 + c * f 2)
  map_add' f g := by rw [← Pi.single_add]; congr 1; simp only [Pi.add_apply]; ring
  map_smul' r f := by
    rw [RingHom.id_apply, ← Pi.single_smul]; congr 1; simp only [Pi.smul_apply, smul_eq_mul]; ring

/-- The trace is the sum of the diagonal coefficients. -/
theorem trace_eq {n : ℕ} (f : Module.End R (Fin n → R)) :
    LinearMap.trace R (Fin n → R) f = ∑ i, f (Pi.single i 1) i := by
  rw [MathlibExt.Adjoint.trace_eq_sum (Pi.basisFun R (Fin n))]
  simp [MathlibExt.Adjoint.coord, Pi.basisFun_apply]

/-- The crossings `σ₀ = σ₂` and `σ₁` on `(2,2)`, and the inverse of `σ₁`. -/
def a0 (q p : R) : Module.End R (Fin 2 → R) := end2 q 1 0 (-p)
def a1 (q p : R) : Module.End R (Fin 2 → R) := end2 (-p) 0 1 q
def a1' (q p : R) : Module.End R (Fin 2 → R) := end2 (-q) 0 1 p

/-- The three cup-cap elements on `(3,1)`. -/
def e0 (q p : R) : Module.End R (Fin 3 → R) := row3 0 (q + p) (-1) 0
def e1 (q p : R) : Module.End R (Fin 3 → R) := row3 1 (-1) (q + p) (-1)
def e2 (q p : R) : Module.End R (Fin 3 → R) := row3 2 0 (-1) (q + p)

def core22 (q p : R) := a0 q p * a1' q p
def core31 (q p : R) := (q • 1 - e0 q p) * (p • 1 - e1 q p)
def core211 (q p : R) := (e0 q p - p • 1) * (e1 q p - q • 1)

/-- The characters of `(σ₀σ₁⁻¹)³ σ₂²` on the three blocks. -/
noncomputable def chi22 (q p : R) : R :=
  LinearMap.trace R (Fin 2 → R) (core22 q p * core22 q p * core22 q p * (a0 q p * a0 q p))
noncomputable def chi31 (q p : R) : R := LinearMap.trace R (Fin 3 → R)
  (core31 q p * core31 q p * core31 q p * ((q • 1 - e2 q p) * (q • 1 - e2 q p)))
noncomputable def chi211 (q p : R) : R := LinearMap.trace R (Fin 3 → R)
  (core211 q p * core211 q p * core211 q p * ((e2 q p - p • 1) * (e2 q p - p • 1)))

theorem end2_mul (a b c d a' b' c' d' : R) : end2 a b c d * end2 a' b' c' d' =
    end2 (a * a' + b * c') (a * b' + b * d') (c * a' + d * c') (c * b' + d * d') := by
  ext i j; fin_cases j <;> simp [end2, Module.End.mul_apply] <;> ring

theorem trace_end2 (a b c d : R) : LinearMap.trace R (Fin 2 → R) (end2 a b c d) = a + d := by
  rw [trace_eq]; simp [end2, Fin.sum_univ_two]

theorem end2_one : (1 : Module.End R (Fin 2 → R)) = end2 1 0 0 1 := by
  ext i j; fin_cases j <;> simp [end2]

theorem end2_smul_add (r a b c d a' b' c' d' : R) : r • end2 a b c d + end2 a' b' c' d' =
    end2 (r * a + a') (r * b + b') (r * c + c') (r * d + d') := by
  ext i j; fin_cases j <;> simp [end2] <;> ring

/-- The crossing and braid relations on `(2,2)`. -/
theorem rel22 {q p : R} (h : q * p = 1) :
    a0 q p * a0 q p = (q - p) • a0 q p + 1 ∧ a1 q p * a1 q p = (q - p) • a1 q p + 1 ∧
      a1 q p * a1' q p = 1 ∧ a0 q p * a1 q p * a0 q p = a1 q p * a0 q p * a1 q p := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [a0, a1, a1', end2_mul, end2_one, end2_smul_add] <;> congr 1 <;>
    first
      | ring1
      | linear_combination h
      | linear_combination -h
      | linear_combination p * h
      | linear_combination q * h
      | linear_combination (-p) * h
      | linear_combination (-q) * h
      | linear_combination (p + q) * h
      | linear_combination (-(p + q)) * h

theorem row3_mul (i j : Fin 3) (a b c a' b' c' : R) : row3 i a b c * row3 j a' b' c' =
    row3 i (![a, b, c] j * a') (![a, b, c] j * b') (![a, b, c] j * c') := by
  ext k l
  fin_cases j <;> simp [row3, Module.End.mul_apply] <;> congr 1 <;> ring_nf

theorem row3_smul (i : Fin 3) (r a b c : R) : r • row3 i a b c = row3 i (r * a) (r * b) (r * c) := by
  ext k l; simp only [row3, LinearMap.smul_apply, LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_mk,
    AddHom.coe_mk, ← Pi.single_smul, smul_eq_mul]
  congr 1; ring

theorem row3_zero (i : Fin 3) : row3 i (0 : R) 0 0 = 0 := by ext k l; simp [row3]

/-- The cup-cap relations. They give the crossing and braid relations for `q - e` and for `e - q⁻¹`. -/
theorem rel_cup (q p : R) :
    e0 q p * e0 q p = (q + p) • e0 q p ∧ e1 q p * e1 q p = (q + p) • e1 q p ∧
      e2 q p * e2 q p = (q + p) • e2 q p ∧ e0 q p * e1 q p * e0 q p = e0 q p ∧
      e1 q p * e0 q p * e1 q p = e1 q p ∧ e1 q p * e2 q p * e1 q p = e1 q p ∧
      e2 q p * e1 q p * e2 q p = e2 q p ∧ e0 q p * e2 q p = 0 ∧ e2 q p * e0 q p = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [e0, e1, e2, row3_mul, row3_smul, row3_zero]

section Relations
variable {A : Type*} [Ring A] [Algebra R A]

/-- From cup-cap elements to crossings, on `(3,1)`: `σ = q - e`. -/
theorem rel31 {q p : R} (h : q * p = 1) {x y : A} (hx : x * x = (q + p) • x) (hy : y * y = (q + p) • y)
    (hxy : x * y * x = x) (hyx : y * x * y = y) :
    (q • 1 - x) * (q • 1 - x) = (q - p) • (q • 1 - x) + 1 ∧ (q • 1 - x) * (p • 1 - x) = 1 ∧
      (q • 1 - x) * (q • 1 - y) * (q • 1 - x) = (q • 1 - y) * (q • 1 - x) * (q • 1 - y) := by
  have h1 : (q * p) • (1 : A) = 1 := by rw [h, one_smul]
  refine ⟨?_, ?_, ?_⟩
  · have : (q • 1 - x) * (q • 1 - x) = (q * q) • (1 : A) - (2 * q) • x + x * x := by
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module
    rw [this, hx]
    linear_combination (norm := module) h1
  · have : (q • 1 - x) * (p • 1 - x) = (q * p) • (1 : A) - (q + p) • x + x * x := by
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module
    rw [this, hx, h1]; abel
  · have k : ∀ u v : A, u * u = (q + p) • u → u * v * u = u →
        (q • 1 - u) * (q • 1 - v) * (q • 1 - u) =
          (q * q * q) • (1 : A) - (q * q) • u - (q * q) • v + q • (u * v) + q • (v * u) := fun u v hu huv => by
      have : (q • 1 - u) * (q • 1 - v) * (q • 1 - u) = (q * q * q) • (1 : A) - (2 * (q * q)) • u - (q * q) • v
          + q • (u * v) + q • (v * u) + q • (u * u) - u * v * u := by
        simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module
      rw [this, hu, huv, smul_smul, mul_add, h, add_smul, one_smul]; module
    rw [k x y hx hxy, k y x hy hyx]; abel

/-- The same on `(2,1,1)`: `σ = e - q⁻¹`. -/
theorem rel211 {q p : R} (h : q * p = 1) {x y : A} (hx : x * x = (q + p) • x) (hy : y * y = (q + p) • y)
    (hxy : x * y * x = x) (hyx : y * x * y = y) :
    (x - p • 1) * (x - p • 1) = (q - p) • (x - p • 1) + 1 ∧ (x - p • 1) * (x - q • 1) = 1 ∧
      (x - p • 1) * (y - p • 1) * (x - p • 1) = (y - p • 1) * (x - p • 1) * (y - p • 1) := by
  have h' : p * q = 1 := by rw [mul_comm, h]
  obtain ⟨a, b, c⟩ := rel31 h' (x := x) (y := y) (by rw [add_comm, hx]) (by rw [add_comm, hy]) hxy hyx
  refine ⟨?_, ?_, ?_⟩
  · have : (x - p • 1) * (x - p • 1) = (p • 1 - x) * (p • 1 - x) := by
      rw [← neg_sub (p • 1) x, neg_mul_neg]
    rw [this, a]; module
  · have : (x - p • 1) * (x - q • 1) = (p • 1 - x) * (q • 1 - x) := by
      rw [← neg_sub (p • 1) x, ← neg_sub (q • 1) x, neg_mul_neg]
    rw [this, b]
  · have e : ∀ u v w : A, (u - p • 1) * (v - p • 1) * (w - p • 1) =
        -((p • 1 - u) * (p • 1 - v) * (p • 1 - w)) := fun u v w => by
      rw [← neg_sub (p • 1) u, ← neg_sub (p • 1) v, ← neg_sub (p • 1) w]; simp only [neg_mul, mul_neg, neg_neg]
    rw [e x y x, e y x y, c]
end Relations

/-- **The character on `(2,2)`.** -/
theorem chi22_eq {q p : R} (h : q * p = 1) :
    chi22 q p = ((q - p) ^ 2 + 2) * (1 - 3 * (q - p) ^ 4 - (q - p) ^ 6) := by
  simp only [chi22, core22, a0, a1', end2_mul, trace_end2]
  linear_combination (-8*p^6 + 28*p^5*q - 56*p^4*q^2 - 3*p^4 + 70*p^3*q^3 + 22*p^3*q - 56*p^2*q^4 - 31*p^2*q^2 + 28*p*q^5 + 22*p*q^3 + p*q - 8*q^6 - 3*q^4 + 2) * h

theorem chi31_eq {q p : R} (h : q * p = 1) :
    chi31 q p = -p^4 + 5*p^2 - q^8 + 4*q^6 - 7*q^4 + 10*q^2 - 7 := by
  rw [chi31, trace_eq]
  simp [core31, e0, e1, e2, row3, Module.End.mul_apply, Fin.sum_univ_three]
  linear_combination (-p^5*q + p^4*q^2 - p^4 + 4*p^3*q - p^2*q^2 + 5*p^2 + 5*p*q^3 - 6*p*q - 2*q^4 + 8*q^2 - 7) * h

theorem chi211_eq {q p : R} (h : q * p = 1) :
    chi211 q p = -p^8 + 4*p^6 - 7*p^4 + 10*p^2 - q^4 + 5*q^2 - 7 := by
  rw [chi211, trace_eq]
  simp [core211, e0, e1, e2, row3, Module.End.mul_apply, Fin.sum_univ_three]
  linear_combination (-2*p^4 + 5*p^3*q + p^2*q^4 - p^2*q^2 + 8*p^2 - p*q^5 + 4*p*q^3 - 6*p*q - q^4 + 5*q^2 - 7) * h

end MathlibExt.FourStrandBlocks
