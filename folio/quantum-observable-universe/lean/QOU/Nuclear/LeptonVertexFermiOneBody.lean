import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Fermi channel of the weak vertex: the one-body coproduct vertex preserves the norm

Three quark strands, each carrying the `U_q(sl₂)` spin-½ module `V = span{u, d}`
(`u` = index `0`, `d` = index `1`), with `E d = u`, `F u = d`, `K = diag(q, q⁻¹)`.
The weak vertex flips one strand and is summed over the strands by the iterated
coproduct
`Δ²(E) = E ⊗ K ⊗ K + 1 ⊗ E ⊗ K + 1 ⊗ 1 ⊗ E`,
`Δ²(F) = F ⊗ 1 ⊗ 1 + K⁻¹ ⊗ F ⊗ 1 + K⁻¹ ⊗ K⁻¹ ⊗ F`.

The one-up sector of `V^{⊗3}` holds two lowest-weight isospin-doublet vectors
(one per copy of the `(2,1)` Hecke block):
`v₁ = −q·|udd⟩ + |dud⟩` and `v₂ = −q²·|udd⟩ + |ddu⟩`.
For every `n = a v₁ + b v₂` we prove, over any commutative ring:

* `Δ²(F) n = 0` (it is a lowest-weight vector), and
* `⟨Δ²(E) n, Δ²(E) n⟩ = ⟨n, n⟩` for the coordinate bilinear form.

So for a normalised neutron vector, `p := Δ²(E) n` is already normalised and the
Fermi matrix element is `M_F = ⟨p, Δ²(E) n⟩ = 1`, for every doublet and every `q`.
This is the `1` in `1 + 3 g_A²`. Configuration counting and stationary KMS
weighting give `2` and `2q²/(1+q²)³` instead (probe
`computations/qbeta/qbeta_lepton_coupling_configurations_probe.py`, issue #10943).
No empirical input enters.
-/

namespace QOU.Nuclear.LeptonVertexFermiOneBody

open Matrix
open scoped Kronecker

variable {R : Type*} [CommRing R]

/-- Index type of three strands. -/
abbrev I3 := (Fin 2 × Fin 2) × Fin 2

/-- Single-strand raising `E` (`d ↦ u`). -/
def E1 : Matrix (Fin 2) (Fin 2) R := !![0, 1; 0, 0]
/-- Single-strand lowering `F` (`u ↦ d`). -/
def F1 : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]
/-- `K = diag(q, q⁻¹)`. -/
def K1 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![(q : R), 0; 0, ((q⁻¹ : Rˣ) : R)]
/-- `K⁻¹ = diag(q⁻¹, q)`. -/
def Kinv1 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![((q⁻¹ : Rˣ) : R), 0; 0, (q : R)]

/-- Iterated coproduct `Δ²(E)` on three strands. -/
def E3 (q : Rˣ) : Matrix I3 I3 R :=
  (E1 ⊗ₖ K1 q) ⊗ₖ K1 q + ((1 : Matrix (Fin 2) (Fin 2) R) ⊗ₖ E1) ⊗ₖ K1 q +
    ((1 : Matrix (Fin 2) (Fin 2) R) ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) R)) ⊗ₖ E1

/-- Iterated coproduct `Δ²(F)` on three strands. -/
def F3 (q : Rˣ) : Matrix I3 I3 R :=
  (F1 ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) R)) ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) R) +
    (Kinv1 q ⊗ₖ F1) ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) R) + (Kinv1 q ⊗ₖ Kinv1 q) ⊗ₖ F1

/-- The general lowest-weight vector `a v₁ + b v₂` of the one-up sector:
`|udd⟩ ↦ −a q − b q²`, `|dud⟩ ↦ a`, `|ddu⟩ ↦ b`, all else `0`. -/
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
theorem F3_nVec (q : Rˣ) (a b : R) : F3 q *ᵥ nVec q a b = 0 := by
  funext i
  obtain ⟨⟨i1, i2⟩, i3⟩ := i
  fin_cases i1 <;> fin_cases i2 <;> fin_cases i3 <;>
    simp [F3, F1, Kinv1, mulVec, dotProduct, sum_I3, kroneckerMap_apply, nVec] <;>
    ring

/-- **One-body vertex preserves the norm**: `⟨Δ²(E) n, Δ²(E) n⟩ = ⟨n, n⟩`, hence
`|M_F|² = 1` for any normalised lowest-weight doublet vector. -/
theorem form_E3_nVec (q : Rˣ) (a b : R) :
    form (E3 q *ᵥ nVec q a b) (E3 q *ᵥ nVec q a b) = form (nVec q a b) (nVec q a b) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  simp only [form, sum_I3]
  simp [E3, E1, K1, mulVec, dotProduct, sum_I3, kroneckerMap_apply, nVec]
  linear_combination
    (2 * a * b * (q : R) * ((q : R) * ((q⁻¹ : Rˣ) : R)) +
      a ^ 2 * ((q : R) * ((q⁻¹ : Rˣ) : R) - 1) +
      (q : R) ^ 2 * b ^ 2 * ((q : R) * ((q⁻¹ : Rˣ) : R) + 1)) * hq

end QOU.Nuclear.LeptonVertexFermiOneBody
