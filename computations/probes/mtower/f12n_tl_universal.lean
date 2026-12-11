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
import Mathlib.Tactic.LinearCombination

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

/-! ## §2 The finite core of P-TL at small n (standard rank-2 form)

U_q(sl₂) on V₁ = 𝕜²: K = diag(q, q⁻¹), E = e₁₂, F = e₂₁, with Δ(K) = K⊗K, Δ(E) = E⊗K + 1⊗E,
Δ(F) = F⊗1 + K⁻¹⊗F. The cap is E_std = antidiag(1, −q⁻¹), the cup X_std = E_std⁻¹.
* `cap_invariant`, `cup_invariant`: the cap and cup are U_q-invariant, so U = cup·cap commutes
  with Δ(K), Δ(E), Δ(F) (`rank_one_commutes`); TL_n maps INTO End_{U_q}(V^{⊗n}).
* `TL3_faithful`: 1, U₁, U₂, U₁U₂, U₂U₁ are linearly independent on V^{⊗3} for q ≠ 0
  (a 5×5 minor with determinant q⁴). With dim TL₃ = 5 = Catalan(3) = dim End_{U_q}(V^{⊗3})
  (V^{⊗3} = V_{3/2} ⊕ 2V_{1/2}, so 1² + 2²; Clebsch–Gordan, cited), TL₃ ≅ End_{U_q}(V^{⊗3}).
At n = 2: 1, U are independent (U is not scalar), and dim End_{U_q}(V^{⊗2}) = 1 + 1 = 2.
For general n: the kernel of TL → Rep U_q(sl₂) is a tensor ideal, and at generic parameter the
TL category has no proper tensor ideal (Goodman–Wenzl, arXiv math/0206301, Thm 1), so the
functor is faithful; fullness is the Catalan dimension count (quantum Schur–Weyl duality,
Jimbo 1986; Turaev Ch. XII.8). Those stay cited.
-/

section SmallN

variable {𝕜 : Type*} [Field 𝕜]

/-- If row·M = ε·row and M·col = ε·col, the rank-one operator col·row commutes with M. -/
theorem rank_one_commutes {ι : Type*} [Fintype ι] [DecidableEq ι] (col row : ι → 𝕜)
    (M : Matrix ι ι 𝕜) (ε : 𝕜) (hr : Matrix.vecMul row M = ε • row)
    (hc : M.mulVec col = ε • col) :
    Matrix.vecMulVec col row * M = M * Matrix.vecMulVec col row := by
  ext i j
  have h1 := congrFun hr j
  have h2 := congrFun hc i
  simp only [Matrix.vecMul, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at h1 h2
  simp only [Matrix.mul_apply, Matrix.vecMulVec_apply]
  calc ∑ x, col i * row x * M x j = col i * ∑ x, row x * M x j := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun x _ => by ring
    _ = col i * (ε * row j) := by rw [h1]
    _ = (∑ x, M i x * col x) * row j := by rw [h2]; ring
    _ = ∑ x, M i x * (col x * row j) := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun x _ => by ring

def Kq (q : 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜 := !![q, 0; 0, q⁻¹]
def Eg : Matrix (Fin 2) (Fin 2) 𝕜 := !![0, 1; 0, 0]
def Fg : Matrix (Fin 2) (Fin 2) 𝕜 := !![0, 0; 1, 0]

def dK (q : 𝕜) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) 𝕜 := Kq q ⊗ₖ Kq q
def dE (q : 𝕜) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) 𝕜 := Eg ⊗ₖ Kq q + 1 ⊗ₖ Eg
def dF (q : 𝕜) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) 𝕜 := Fg ⊗ₖ 1 + (Kq q⁻¹) ⊗ₖ Fg

/-- cap_std(a,b) = E_std a b, E_std = antidiag(1, −q⁻¹). -/
def capStd (q : 𝕜) : Fin 2 × Fin 2 → 𝕜 := fun p => (!![0, 1; -q⁻¹, 0] : Matrix (Fin 2) (Fin 2) 𝕜) p.1 p.2
/-- cup_std(a,b) = X_std a b, X_std = E_std⁻¹ = antidiag(−q, 1). -/
def cupStd (q : 𝕜) : Fin 2 × Fin 2 → 𝕜 := fun p => (!![0, -q; 1, 0] : Matrix (Fin 2) (Fin 2) 𝕜) p.1 p.2

theorem cap_invariant (q : 𝕜) (hq : q ≠ 0) :
    Matrix.vecMul (capStd q) (dK q) = (1 : 𝕜) • capStd q ∧
    Matrix.vecMul (capStd q) (dE q) = (0 : 𝕜) • capStd q ∧
    Matrix.vecMul (capStd q) (dF q) = (0 : 𝕜) • capStd q := by
  refine ⟨?_, ?_, ?_⟩ <;> ext ⟨a, b⟩ <;> fin_cases a <;> fin_cases b <;>
    simp [Matrix.vecMul, dotProduct, Fintype.sum_prod_type, capStd, dK, dE, dF, Kq, Eg, Fg,
      Matrix.kroneckerMap_apply, Matrix.one_apply, hq]

theorem cup_invariant (q : 𝕜) (hq : q ≠ 0) :
    (dK q).mulVec (cupStd q) = (1 : 𝕜) • cupStd q ∧
    (dE q).mulVec (cupStd q) = (0 : 𝕜) • cupStd q ∧
    (dF q).mulVec (cupStd q) = (0 : 𝕜) • cupStd q := by
  refine ⟨?_, ?_, ?_⟩ <;> ext ⟨a, b⟩ <;> fin_cases a <;> fin_cases b <;>
    simp [Matrix.mulVec, dotProduct, Fintype.sum_prod_type, cupStd, dK, dE, dF, Kq, Eg, Fg,
      Matrix.kroneckerMap_apply, Matrix.one_apply, hq]

/-- U = cup·cap commutes with the U_q(sl₂) action on V ⊗ V. -/
theorem U_std_commutes (q : 𝕜) (hq : q ≠ 0) :
    let U := Matrix.vecMulVec (cupStd q) (capStd q)
    U * dK q = dK q * U ∧ U * dE q = dE q * U ∧ U * dF q = dF q * U := by
  intro U
  obtain ⟨r1, r2, r3⟩ := cap_invariant q hq
  obtain ⟨c1, c2, c3⟩ := cup_invariant q hq
  exact ⟨rank_one_commutes _ _ _ _ r1 c1, rank_one_commutes _ _ _ _ r2 c2,
    rank_one_commutes _ _ _ _ r3 c3⟩

/-- Operators on V^{⊗3} as functions of (a,b,c) and (a',b',c'). -/
abbrev Op3 (𝕜 : Type*) := Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → 𝕜

def dl (i j : Fin 2) : 𝕜 := if i = j then 1 else 0

def Xs (q : 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜 := !![0, -q; 1, 0]
def Es (q : 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜 := !![0, 1; -q⁻¹, 0]

def id3 : Op3 𝕜 := fun a b c a' b' c' => dl a a' * dl b b' * dl c c'
def U1s (q : 𝕜) : Op3 𝕜 := fun a b c a' b' c' => Xs q a b * Es q a' b' * dl c c'
def U2s (q : 𝕜) : Op3 𝕜 := fun a b c a' b' c' => dl a a' * (Xs q b c * Es q b' c')
def comp3 (M N : Op3 𝕜) : Op3 𝕜 :=
  fun a b c a' b' c' => ∑ x, ∑ y, ∑ z, M a b c x y z * N x y z a' b' c'

/-- **TL₃ acts faithfully** on V^{⊗3}: the five TL₃ words are linearly independent (q ≠ 0). -/
theorem TL3_faithful (q : 𝕜) (hq : q ≠ 0) (c0 c1 c2 c3 c4 : 𝕜)
    (h : ∀ a b c a' b' c', c0 * id3 a b c a' b' c' + c1 * U1s q a b c a' b' c'
      + c2 * U2s q a b c a' b' c' + c3 * comp3 (U1s q) (U2s q) a b c a' b' c'
      + c4 * comp3 (U2s q) (U1s q) a b c a' b' c' = 0) :
    c0 = 0 ∧ c1 = 0 ∧ c2 = 0 ∧ c3 = 0 ∧ c4 = 0 := by
  have e1 := h 0 0 0 0 0 0
  have e2 := h 0 0 1 0 0 1
  have e3 := h 0 0 1 0 1 0
  have e4 := h 0 1 0 0 0 1
  have e5 := h 0 1 0 0 1 0
  simp [id3, U1s, U2s, comp3, dl, Xs, Es, Fin.sum_univ_two, mul_inv_cancel₀ hq,
    inv_mul_cancel₀ hq] at e1 e2 e3 e4 e5
  have h0 : c0 = 0 := by linear_combination e1
  have h2 : c2 = 0 := by
    have : q * c2 = 0 := by linear_combination -e2 + e1
    exact (mul_eq_zero.1 this).resolve_left hq
  have h4 : c4 = 0 := by
    have : q * c4 = 0 := by linear_combination -e3 + h2
    exact (mul_eq_zero.1 this).resolve_left hq
  have h3 : c3 = 0 := by
    have : q * c3 = 0 := by linear_combination -e4 + h2
    exact (mul_eq_zero.1 this).resolve_left hq
  have h1 : c1 = 0 := by
    have : q * c1 = 0 := by
      linear_combination -e5 + h0 - q⁻¹ * h2 + h3 + h4
    exact (mul_eq_zero.1 this).resolve_left hq
  exact ⟨h0, h1, h2, h3, h4⟩

end SmallN

end F12nTL
