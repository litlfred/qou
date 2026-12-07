/-
P-EO, the finite core. Pre-registered in `peo_preregistration.md`. Sources (ingested):
Etingof–Ostrik math/0302130 (Thm "main", eqs (1)–(3)) and Bichon math/0111114 (Thm 1.1, Thm 1.2).

A fibre functor sends the generating object V to W = Kⁿ, the cup α to a tensor A ∈ W ⊗ W (matrix A) and
the cap β : W ⊗ W → K to a bilinear form (matrix E). Proved here:
* `zig1_eq`, `zig2_eq`  the two zigzag composites are v ↦ (A E) v and v ↦ v (E A) (contraction in coordinates);
* `zigzag_iff`         both zigzags are the identity ⇔ A E = 1 ∧ E A = 1;
* `zigzag_inv`         then A = E⁻¹ and E is invertible: the cup is determined by the cap;
* `loop_eq`            the loop β ∘ α equals Σ A_ij E_ij = tr(A Eᵗ), so = tr(E⁻¹ Eᵗ) under the zigzags;
* `main_eq_iff`        tr = −(q + q⁻¹) ⇔ q² + tr·q + 1 = 0 (q ≠ 0): Bichon's form of the EO equation;
* `gauge_invariant`    tr((MᵗEM)⁻¹(MᵗEM)ᵗ) = tr(E⁻¹Eᵗ) for invertible M (Bichon's isomorphism classes);
* `standard_solution`  E = [[0,1],[−q,0]] (EO's φ: x ↦ δ_y, y ↦ −q δ_x) has tr(E⁻¹Eᵗ) = −(q + q⁻¹).
The category-level statement that tensor functors out of Rep U_q(sl₂) are exactly such data (Turaev's
universal property, EO Thm "turaev1", q not a root of unity) is NOT proved here: premise R-TL (F20): Rep U_q(sl₂) ≃ Karoubi(TL(−[2])) with Turaev's universal property.
-/
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace PEO

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n] {K : Type*} [Field K]

/-- First zigzag (id ⊗ β)(α ⊗ id), in coordinates. -/
def zig1 (A E : Matrix n n K) (v : n → K) : n → K := fun i => ∑ j, A i j * ∑ k, E j k * v k
/-- Second zigzag (β ⊗ id)(id ⊗ α), in coordinates. -/
def zig2 (A E : Matrix n n K) (v : n → K) : n → K := fun k => ∑ i, ∑ j, v i * E i j * A j k

theorem zig1_eq (A E : Matrix n n K) (v : n → K) : zig1 A E v = (A * E) *ᵥ v := by
  ext i
  simp only [zig1, mulVec, dotProduct, mul_apply, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring

theorem zig2_eq (A E : Matrix n n K) (v : n → K) : zig2 A E v = v ᵥ* (E * A) := by
  ext k
  simp only [zig2, vecMul, dotProduct, mul_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem mulVec_id_iff (M : Matrix n n K) : (∀ v, M *ᵥ v = v) ↔ M = 1 := by
  constructor
  · intro h
    ext i j
    have := congrFun (h (Pi.single j 1)) i
    simpa [Matrix.mulVec_single, Pi.single_apply, Matrix.one_apply, eq_comm] using this
  · rintro rfl v; simp

theorem vecMul_id_iff (M : Matrix n n K) : (∀ v, v ᵥ* M = v) ↔ M = 1 := by
  constructor
  · intro h
    have : ∀ v, Mᵀ *ᵥ v = v := fun v => by rw [mulVec_transpose]; exact h v
    have h1 := (mulVec_id_iff Mᵀ).mp this
    simpa using congrArg Matrix.transpose h1
  · rintro rfl v; simp

theorem zigzag_iff (A E : Matrix n n K) :
    ((∀ v, zig1 A E v = v) ∧ (∀ v, zig2 A E v = v)) ↔ (A * E = 1 ∧ E * A = 1) := by
  simp only [zig1_eq, zig2_eq, mulVec_id_iff, vecMul_id_iff]

theorem zigzag_inv (A E : Matrix n n K) (h : A * E = 1) : IsUnit E.det ∧ A = E⁻¹ := by
  have hdet : IsUnit E.det := Matrix.isUnit_det_of_left_inverse h
  exact ⟨hdet, (Matrix.inv_eq_left_inv h).symm⟩

/-- The loop β ∘ α. -/
def loop (A E : Matrix n n K) : K := ∑ i, ∑ j, A i j * E i j

theorem loop_eq (A E : Matrix n n K) : loop A E = trace (A * Eᵀ) := by
  simp [loop, trace, mul_apply, transpose_apply]

theorem loop_of_zigzag (A E : Matrix n n K) (h : A * E = 1) : loop A E = trace (E⁻¹ * Eᵀ) := by
  rw [loop_eq, (zigzag_inv A E h).2]

theorem main_eq_iff (q t : K) (hq : q ≠ 0) : t = -(q + q⁻¹) ↔ q ^ 2 + t * q + 1 = 0 := by
  constructor
  · rintro rfl; field_simp; ring
  · intro h
    field_simp
    linear_combination h

theorem gauge_invariant (E M : Matrix n n K) (hE : IsUnit E.det) (hM : IsUnit M.det) :
    trace ((Mᵀ * E * M)⁻¹ * (Mᵀ * E * M)ᵀ) = trace (E⁻¹ * Eᵀ) := by
  have hMt : IsUnit (Mᵀ).det := by rwa [det_transpose]
  rw [Matrix.mul_inv_rev, Matrix.mul_inv_rev, transpose_mul, transpose_mul, transpose_transpose]
  have key : M⁻¹ * (E⁻¹ * (Mᵀ)⁻¹) * (Mᵀ * (Eᵀ * M)) = M⁻¹ * (E⁻¹ * Eᵀ) * M := by
    have : (Mᵀ)⁻¹ * Mᵀ = 1 := Matrix.nonsing_inv_mul _ hMt
    calc M⁻¹ * (E⁻¹ * (Mᵀ)⁻¹) * (Mᵀ * (Eᵀ * M))
        = M⁻¹ * E⁻¹ * ((Mᵀ)⁻¹ * Mᵀ) * Eᵀ * M := by simp only [Matrix.mul_assoc]
      _ = M⁻¹ * (E⁻¹ * Eᵀ) * M := by rw [this, Matrix.mul_one]; simp only [Matrix.mul_assoc]
  rw [key, trace_mul_comm, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hM, Matrix.one_mul]

theorem standard_solution (q : K) (hq : q ≠ 0) :
    trace ((!![0, 1; -q, 0] : Matrix (Fin 2) (Fin 2) K)⁻¹ * (!![0, 1; -q, 0])ᵀ) = -(q + q⁻¹) := by
  have hinv : (!![0, 1; -q, 0] : Matrix (Fin 2) (Fin 2) K)⁻¹ = !![0, -q⁻¹; 1, 0] := by
    apply Matrix.inv_eq_left_inv
    ext i j; fin_cases i <;> fin_cases j <;> simp [hq]
  have ht : (!![0, 1; -q, 0] : Matrix (Fin 2) (Fin 2) K)ᵀ = !![0, -q; 1, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  rw [hinv, ht]
  simp [trace_fin_two]
/-- F20's form of the condition: tr(E (Eᵗ)⁻¹) = tr(E⁻¹ Eᵗ). -/
theorem f20_form (E : Matrix n n K) : trace (E * (Eᵀ)⁻¹) = trace (E⁻¹ * Eᵀ) := by
  rw [← trace_transpose, transpose_mul, transpose_nonsing_inv, transpose_transpose]

end PEO
