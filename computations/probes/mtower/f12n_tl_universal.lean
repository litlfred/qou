/-
F12n-TL: the finite-dimensional content of P-TL / P-EO (pre-registration:
`f12n_tl_universal_preregistration.md`). Lead: *"a rank-n fibre functor is determined by its
value on the cup/cap"*.

Proved (sorry-free, standard axioms):
* T1 `cup_forced`: the zigzags force the cup, X = E⁻¹; the duality data on V₁ are fixed by the cap.
* T2 `zigzag_gauge`, `loop_gauge`, `U_gauge`: under a change of basis P ∈ GL_n
  (E ↦ PᵗEP, X ↦ P⁻¹XP⁻ᵗ) the zigzags hold, the loop value is unchanged and the TL generator is
  conjugated by P ⊗ P. So congruent forms give isomorphic TL representations.
* T3 `U_scale`, `loop_scale`: E ↦ tE, X ↦ t⁻¹X leaves U and the loop unchanged.
Together with `F12nBDV.TL_relation` (#10681), every word in U₁, U₂ is a function of the
congruence-and-scaling class of E.

Cited (P-TL): TL(δ) is the free rigid monoidal category on a self-dual object of dimension δ,
and Rep U_q(sl₂) is its idempotent completion at δ = −[2]_q, so a monoidal functor is
determined up to isomorphism by its values on V₁, cup and cap. Not constructed here.
-/
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace F12nTL

open Matrix Kronecker

variable {n : ℕ}

/-- The loop value cap(cup) = Σ_ij E_ij X_ij. -/
noncomputable def loop (E X : Matrix (Fin n) (Fin n) ℂ) : ℂ := ∑ i, ∑ j, E i j * X i j

/-- The TL generator U = cup ∘ cap on V ⊗ V as a matrix: U((a,b),(c,d)) = X_ab E_cd. -/
def Umat (E X : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n × Fin n) (Fin n × Fin n) ℂ :=
  fun p r => X p.1 p.2 * E r.1 r.2

/-- T1: the cap determines the cup. -/
theorem cup_forced (E X Y : Matrix (Fin n) (Fin n) ℂ) (hXE : X * E = 1) (hEY : E * Y = 1) :
    X = Y := by
  calc X = X * (E * Y) := by rw [hEY, Matrix.mul_one]
    _ = (X * E) * Y := by rw [Matrix.mul_assoc]
    _ = Y := by rw [hXE, Matrix.one_mul]

/-- T2a: zigzags survive a change of basis. -/
theorem zigzag_gauge (E X P Q : Matrix (Fin n) (Fin n) ℂ) (hEX : E * X = 1) (hXE : X * E = 1)
    (hPQ : P * Q = 1) (hQP : Q * P = 1) :
    (Pᵀ * E * P) * (Q * X * Qᵀ) = 1 ∧ (Q * X * Qᵀ) * (Pᵀ * E * P) = 1 := by
  constructor
  · calc (Pᵀ * E * P) * (Q * X * Qᵀ) = Pᵀ * E * (P * Q) * X * Qᵀ := by
          simp only [Matrix.mul_assoc]
      _ = Pᵀ * (E * X) * Qᵀ := by rw [hPQ]; simp only [Matrix.mul_one, Matrix.mul_assoc]
      _ = (Q * P)ᵀ := by rw [hEX, Matrix.mul_one, Matrix.transpose_mul]
      _ = 1 := by rw [hQP, Matrix.transpose_one]
  · calc (Q * X * Qᵀ) * (Pᵀ * E * P) = Q * X * (P * Q)ᵀ * E * P := by
          rw [Matrix.transpose_mul]; simp only [Matrix.mul_assoc]
      _ = Q * (X * E) * P := by
          rw [hPQ, Matrix.transpose_one]; simp only [Matrix.mul_one, Matrix.mul_assoc]
      _ = 1 := by rw [hXE, Matrix.mul_one, hQP]

/-- T2b: the loop value is a congruence invariant. -/
theorem loop_gauge (E X P Q : Matrix (Fin n) (Fin n) ℂ) (hPQ : P * Q = 1) :
    loop (Pᵀ * E * P) (Q * X * Qᵀ) = loop E X := by
  -- loop E X = trace (Eᵀ * X)
  have key : ∀ A B : Matrix (Fin n) (Fin n) ℂ, loop A B = trace (Aᵀ * B) := by
    intro A B; simp only [loop, trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply]
    rw [Finset.sum_comm]
  rw [key, key]
  have hQP' : Pᵀᵀ = P := Matrix.transpose_transpose P
  calc trace ((Pᵀ * E * P)ᵀ * (Q * X * Qᵀ))
      = trace (Pᵀ * Eᵀ * (P * Q) * X * Qᵀ) := by
        rw [Matrix.transpose_mul, Matrix.transpose_mul, hQP']; simp only [Matrix.mul_assoc]
    _ = trace (Qᵀ * Pᵀ * (Eᵀ * X)) := by
        rw [hPQ, Matrix.mul_one, Matrix.trace_mul_comm]; simp only [Matrix.mul_assoc]
    _ = trace (Eᵀ * X) := by
        rw [← Matrix.transpose_mul, hPQ, Matrix.transpose_one, Matrix.one_mul]

/-- (Q ⊗ Q) applied to the cup tensor X gives the cup tensor Q X Qᵀ. -/
theorem kron_col (Q X : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) :
    ∑ s : Fin n × Fin n, (Q ⊗ₖ Q) (a, b) s * X s.1 s.2 = (Q * X * Qᵀ) a b := by
  simp only [Matrix.mul_apply, Matrix.kroneckerMap_apply, Matrix.transpose_apply,
    Fintype.sum_prod_type, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring

/-- The cap tensor E composed with P ⊗ P gives the cap tensor Pᵀ E P. -/
theorem kron_row (P E : Matrix (Fin n) (Fin n) ℂ) (c d : Fin n) :
    ∑ t : Fin n × Fin n, E t.1 t.2 * (P ⊗ₖ P) t (c, d) = (Pᵀ * E * P) c d := by
  simp only [Matrix.mul_apply, Matrix.kroneckerMap_apply, Matrix.transpose_apply,
    Fintype.sum_prod_type, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring

/-- T2c: the TL generator is conjugated by P ⊗ P (with Q = P⁻¹ on the left). -/
theorem U_gauge (E X P Q : Matrix (Fin n) (Fin n) ℂ) :
    Umat (Pᵀ * E * P) (Q * X * Qᵀ) = (Q ⊗ₖ Q) * Umat E X * (P ⊗ₖ P) := by
  ext ⟨a, b⟩ ⟨c, d⟩
  rw [Matrix.mul_apply]
  simp_rw [Matrix.mul_apply (M := Q ⊗ₖ Q), Umat]
  have : ∀ t : Fin n × Fin n,
      (∑ s : Fin n × Fin n, (Q ⊗ₖ Q) (a, b) s * (X s.1 s.2 * E t.1 t.2)) * (P ⊗ₖ P) t (c, d)
        = (∑ s : Fin n × Fin n, (Q ⊗ₖ Q) (a, b) s * X s.1 s.2) * (E t.1 t.2 * (P ⊗ₖ P) t (c, d)) := by
    intro t
    rw [Finset.sum_mul, Finset.sum_mul]
    exact Finset.sum_congr rfl fun s _ => by ring
  simp_rw [this, ← Finset.mul_sum, kron_col, kron_row]

/-- T3: scaling the cap and inverse-scaling the cup leaves U unchanged. -/
theorem U_scale (E X : Matrix (Fin n) (Fin n) ℂ) (t : ℂ) (ht : t ≠ 0) :
    Umat (t • E) (t⁻¹ • X) = Umat E X := by
  ext p r; simp only [Umat, Matrix.smul_apply, smul_eq_mul]; field_simp

theorem loop_scale (E X : Matrix (Fin n) (Fin n) ℂ) (t : ℂ) (ht : t ≠ 0) :
    loop (t • E) (t⁻¹ • X) = loop E X := by
  simp only [loop, Matrix.smul_apply, smul_eq_mul]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  field_simp

end F12nTL
