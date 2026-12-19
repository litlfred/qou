import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Fermi channel of the weak vertex: the one-body coproduct vertex preserves the norm

Proved over any commutative ring `R` directly on `I3 → I3 → R` operator kernels (free of `Matrix`).
No empirical input enters.
-/

namespace QOU.Nuclear.LeptonVertexFermiOneBody

variable {R : Type*} [CommRing R]

/-- Index type of three strands. -/
abbrev I3 := (Fin 2 × Fin 2) × Fin 2

/-- Identity operator kernel on `Fin 2`. -/
def opOne2 : Fin 2 → Fin 2 → R
  | 0, 0 => 1
  | 1, 1 => 1
  | _, _ => 0

/-- Tensor-product (Kronecker) operator kernel on `α × β`. -/
def opKron {α β : Type*} (A : α → α → R) (B : β → β → R) : (α × β) → (α × β) → R :=
  fun p q => A p.1 q.1 * B p.2 q.2

/-- Operator action on a vector `v : α → R`. -/
def opVec {α : Type*} [Fintype α] (M : α → α → R) (v : α → R) : α → R :=
  fun i => ∑ j : α, M i j * v j

/-- Single-strand raising `E` (`d ↦ u`). -/
def E1 : Fin 2 → Fin 2 → R
  | 0, 1 => 1
  | _, _ => 0

/-- Single-strand lowering `F` (`u ↦ d`). -/
def F1 : Fin 2 → Fin 2 → R
  | 1, 0 => 1
  | _, _ => 0

/-- `K = diag(q, q⁻¹)`. -/
def K1 (q : Rˣ) : Fin 2 → Fin 2 → R
  | 0, 0 => (q : R)
  | 1, 1 => ((q⁻¹ : Rˣ) : R)
  | _, _ => 0

/-- `K⁻¹ = diag(q⁻¹, q)`. -/
def Kinv1 (q : Rˣ) : Fin 2 → Fin 2 → R
  | 0, 0 => ((q⁻¹ : Rˣ) : R)
  | 1, 1 => (q : R)
  | _, _ => 0

/-- Iterated coproduct `Δ²(E)` on three strands. -/
def E3 (q : Rˣ) : I3 → I3 → R :=
  opKron (opKron (E1 : Fin 2 → Fin 2 → R) (K1 q)) (K1 q) +
    opKron (opKron (opOne2 : Fin 2 → Fin 2 → R) (E1 : Fin 2 → Fin 2 → R)) (K1 q) +
    opKron (opKron (opOne2 : Fin 2 → Fin 2 → R) (opOne2 : Fin 2 → Fin 2 → R)) (E1 : Fin 2 → Fin 2 → R)

/-- Iterated coproduct `Δ²(F)` on three strands. -/
def F3 (q : Rˣ) : I3 → I3 → R :=
  opKron (opKron (F1 : Fin 2 → Fin 2 → R) (opOne2 : Fin 2 → Fin 2 → R)) (opOne2 : Fin 2 → Fin 2 → R) +
    opKron (opKron (Kinv1 q) (F1 : Fin 2 → Fin 2 → R)) (opOne2 : Fin 2 → Fin 2 → R) +
    opKron (opKron (Kinv1 q) (Kinv1 q)) (F1 : Fin 2 → Fin 2 → R)

/-- The general lowest-weight vector `a v₁ + b v₂` of the one-up sector. -/
def nVec (q : Rˣ) (a b : R) : I3 → R
  | ((0, 1), 1) => -(a * q) - b * (q : R) ^ 2
  | ((1, 0), 1) => a
  | ((1, 1), 0) => b
  | _ => 0

/-- Coordinate bilinear form. -/
def form (v w : I3 → R) : R := ∑ i, v i * w i

private lemma sum_I3 (f : I3 → R) :
    ∑ i, f i = f ((0,0),0) + f ((0,0),1) + f ((0,1),0) + f ((0,1),1) +
      f ((1,0),0) + f ((1,0),1) + f ((1,1),0) + f ((1,1),1) := by
  simp only [Fintype.sum_prod_type, Fin.sum_univ_two]; ring

/-- `n` is a lowest-weight vector: `Δ²(F) n = 0`. -/
theorem F3_nVec (q : Rˣ) (a b : R) : opVec (F3 q) (nVec q a b) = 0 := by
  funext i
  obtain ⟨⟨i1, i2⟩, i3⟩ := i
  (fin_cases i1 <;> fin_cases i2 <;> fin_cases i3 <;>
    simp [opVec, F3, F1, Kinv1, opOne2, opKron, sum_I3, nVec]);
    ring

/-- **One-body vertex preserves the norm**: `⟨Δ²(E) n, Δ²(E) n⟩ = ⟨n, n⟩`. -/
theorem form_E3_nVec (q : Rˣ) (a b : R) :
    form (opVec (E3 q) (nVec q a b)) (opVec (E3 q) (nVec q a b)) =
      form (nVec q a b) (nVec q a b) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  simp only [form, sum_I3]
  simp [opVec, E3, E1, K1, opOne2, opKron, sum_I3, nVec]
  linear_combination
    (2 * a * b * (q : R) * ((q : R) * ((q⁻¹ : Rˣ) : R)) +
      a ^ 2 * ((q : R) * ((q⁻¹ : Rˣ) : R) - 1) +
      (q : R) ^ 2 * b ^ 2 * ((q : R) * ((q⁻¹ : Rˣ) : R) + 1)) * hq

end QOU.Nuclear.LeptonVertexFermiOneBody
