import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Tactic

/-!
# Conductance complexity: Kirchhoff determinants, gluing at a point, and knot determinants

Front F8f (epic `qou-mfx2`). Owner, 2026-12-01: *"Is conductivity the complexity of the intertwining
knot so has something to do with the conductivity and the resistance of the free versus bound?"*

The "conductance complexity" of a network is the determinant of its Dirichlet-reduced weighted
Laplacian (Kirchhoff: the weighted spanning-tree / rooted-forest count). The knot determinant
`det K = |Δ_K(−1)|` is the spanning-tree count of a Tait graph of an alternating diagram, i.e. the
same kind of determinant on a different network.

* `reducedLap`: the Dirichlet-reduced Laplacian `M i i = s i + Σ_j c i j`, `M i j = −c i j`, with
  `s i` the conductance from `i` to the grounded (cut) vertex.
* **`reducedLap_wedge`, `det_wedge`**: gluing two networks at the grounded vertex (no edges between the
  two sides) gives a block-diagonal reduced Laplacian, so **complexities multiply**. For Tait graphs this
  is the multiplicativity of the knot determinant under connected sum (a connected sum glues the Tait
  graphs at one vertex), so `ln` of the complexity is additive and a connected-sum bond carries no
  binding in any log-complexity functional.
* `cycle_trees`: the cycle `C_n` (Tait graph of the torus link `T(2,n)`) has `n` spanning trees,
  checked as the reduced-Laplacian determinant for `n = 2, …, 6`.
* `torus_alex_at_neg_one`: `Σ_{j<n} (−t)^j` at `t = −1` is `n`, the Alexander-polynomial side of
  `det T(2,n) = n`.

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.ConductanceComplexity

open Matrix

variable {R : Type*} [CommRing R]

/-- The Dirichlet-reduced weighted Laplacian on `V`, with grounding conductances `s`. -/
def reducedLap {V : Type*} [Fintype V] [DecidableEq V] (c : V → V → R) (s : V → R) :
    Matrix V V R :=
  fun i j => if i = j then s i + ∑ k, c i k else -c i j

/-- The conductances of a wedge: two networks on `V₁`, `V₂` with no edge between them. -/
def wedgeC {V₁ V₂ : Type*} (c₁ : V₁ → V₁ → R) (c₂ : V₂ → V₂ → R) : V₁ ⊕ V₂ → V₁ ⊕ V₂ → R
  | Sum.inl a, Sum.inl b => c₁ a b
  | Sum.inr a, Sum.inr b => c₂ a b
  | _, _ => 0

/-- **Gluing at the grounded vertex gives a block-diagonal reduced Laplacian.** -/
theorem reducedLap_wedge {V₁ V₂ : Type*} [Fintype V₁] [Fintype V₂] [DecidableEq V₁]
    [DecidableEq V₂] (c₁ : V₁ → V₁ → R) (c₂ : V₂ → V₂ → R) (s₁ : V₁ → R) (s₂ : V₂ → R) :
    reducedLap (wedgeC c₁ c₂) (Sum.elim s₁ s₂) =
      fromBlocks (reducedLap c₁ s₁) 0 0 (reducedLap c₂ s₂) := by
  ext i j
  rcases i with a | a <;> rcases j with b | b <;>
    simp [reducedLap, wedgeC, fromBlocks, Fintype.sum_sum_type]

/-- **Conductance complexities multiply under gluing at a point** (knot determinants multiply under
connected sum). -/
theorem det_wedge {V₁ V₂ : Type*} [Fintype V₁] [Fintype V₂] [DecidableEq V₁] [DecidableEq V₂]
    (c₁ : V₁ → V₁ → R) (c₂ : V₂ → V₂ → R) (s₁ : V₁ → R) (s₂ : V₂ → R) :
    (reducedLap (wedgeC c₁ c₂) (Sum.elim s₁ s₂)).det =
      (reducedLap c₁ s₁).det * (reducedLap c₂ s₂).det := by
  rw [reducedLap_wedge, det_fromBlocks_zero₂₁]

/-- The cycle `C_n`, grounded at one vertex, leaves a path of `n − 1` vertices whose two ends are each
joined to the ground: its reduced Laplacian is tridiagonal `(2, −1)`. Its determinant (the number of
spanning trees of `C_n`, the determinant of `T(2,n)`) is `n`; checked for `n = 2, …, 6`. -/
theorem cycle_trees :
    (!![(2 : ℤ)] : Matrix (Fin 1) (Fin 1) ℤ).det = 2 ∧
    (!![(2 : ℤ), -1; -1, 2]).det = 3 ∧
    (!![(2 : ℤ), -1, 0; -1, 2, -1; 0, -1, 2]).det = 4 ∧
    (!![(2 : ℤ), -1, 0, 0; -1, 2, -1, 0; 0, -1, 2, -1; 0, 0, -1, 2]).det = 5 ∧
    (!![(2 : ℤ), -1, 0, 0, 0; -1, 2, -1, 0, 0; 0, -1, 2, -1, 0; 0, 0, -1, 2, -1;
        0, 0, 0, -1, 2]).det = 6 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [det_succ_row_zero, Fin.sum_univ_succ] <;> decide

/-- `Δ_{T(2,n)}(t) ∝ Σ_{j<n} (−t)^j`, and at `t = −1` it equals `n`. -/
theorem torus_alex_at_neg_one (n : ℕ) : ∑ j ∈ Finset.range n, (-(-1 : ℤ)) ^ j = n := by
  simp

end QOU.MTower.ConductanceComplexity
