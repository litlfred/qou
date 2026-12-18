/-
Copyright (c) 2026. All rights reserved.

# Why a braid word multiplies the proton and neutron sectors by one common factor

Observed in the γγ gluon-strand words (issue #8833): `ε_p / ε_n` is the same for every word.
The mechanism, in the steps this file proves:

* `jimboR_comm_coprodF` : the Jimbo R-operator on two strands commutes with
  `Δ(F) = F ⊗ K + 1 ⊗ F`, the coproduct of the `U_q(sl₂)` lowering operator. So every braid
  word commutes with `Δⁿ(F)`.
* `lowerQuark_det`, `lowerQuark_isUnit_det` : on three quark strands `Δ³(F)` maps the
  one-down weight space to the two-down weight space by a `3 × 3` operator of determinant
  `−(q² + 1) q⁻¹`, invertible when `q² + 1` is a unit.
* `trace_eq_of_intertwine` : if an invertible `F` intertwines `Y₁` and `Y₂`
  (`F * Y₁ = Y₂ * F`), the traces agree. So a weight-preserving operator that commutes with
  `Δ³(F)` has the same trace `t` on both sectors.
* `epsP_eq_q_sq_mul_epsN` : with `K`-weights `q` and `q⁻¹` on the two sectors, `ε_p = q² ε_n`.

* `ptr_intertwines` : the `K`-weighted partial trace over extra (gluon) strands of an operator
  commuting with `Δ(F) = F ⊗ K + 1 ⊗ F` commutes with `F` on the remaining (quark) strands.

Not formalised here: lifting `jimboR_comm_coprodF` from two strands to `Δⁿ(F)` on `n` strands
(each `Rᵢ` commutes with the terms of `Δⁿ(F)` away from strands `i, i+1` because it preserves
weight, and with the two terms on them by the two-strand lemma). Checked exactly, word by word,
in `computations/probes/qbeta_shared_factor`.

Generic commutative ring, no ordering, no empirical input.
-/
import Mathlib.Tactic

namespace QOU.QBeta.QuarkWeightTrace

variable {R : Type*} [CommRing R]

/-- Composition `(A * B)_{i,j} = ∑ k, A i k * B k j` of kernels on a finite index set. -/
def opMul {a : Type*} [Fintype a] (A B : a → a → R) : a → a → R :=
  fun i j => ∑ k, A i k * B k j

/-- Identity kernel `δ_{i,j}` on a finite index set. -/
def opId {a : Type*} [DecidableEq a] : a → a → R :=
  fun i j => if i = j then 1 else 0

/-- Pointwise sum of two kernels. -/
def opAdd {a : Type*} (A B : a → a → R) : a → a → R :=
  fun i j => A i j + B i j

/-- Trace `∑ i, A i i` of a kernel on a finite index set. -/
def opTrace {a : Type*} [Fintype a] (A : a → a → R) : R :=
  ∑ i, A i i

theorem opMul_assoc {a : Type*} [Fintype a] (A B C : a → a → R) :
    opMul (opMul A B) C = opMul A (opMul B C) := by
  funext i j
  simp only [opMul, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
  ring

theorem opMul_opId {a : Type*} [Fintype a] [DecidableEq a] (A : a → a → R) :
    opMul A opId = A := by
  funext i j
  simp [opMul, opId]

theorem opId_opMul {a : Type*} [Fintype a] [DecidableEq a] (A : a → a → R) :
    opMul opId A = A := by
  funext i j
  simp [opMul, opId]

theorem opTrace_opMul_comm {a : Type*} [Fintype a] (A B : a → a → R) :
    opTrace (opMul A B) = opTrace (opMul B A) := by
  simp only [opTrace, opMul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ring

/-- Jimbo R on two strands, basis `↑↑, ↑↓, ↓↑, ↓↓` (column = image of a basis vector). -/
def jimboR (q : Rˣ) : Fin 4 → Fin 4 → R
  | 0, 0 => (q : R)
  | 1, 2 => 1
  | 2, 1 => 1
  | 2, 2 => (q : R) - ((q⁻¹ : Rˣ) : R)
  | 3, 3 => (q : R)
  | _, _ => 0

/-- `Δ(F) = F ⊗ K + 1 ⊗ F`, with `F` lowering `↑ ↦ ↓` and `K = diag(q, q⁻¹)`. -/
def coprodF (q : Rˣ) : Fin 4 → Fin 4 → R
  | 1, 0 => 1
  | 2, 0 => (q : R)
  | 3, 1 => ((q⁻¹ : Rˣ) : R)
  | 3, 2 => 1
  | _, _ => 0

theorem jimboR_comm_coprodF (q : Rˣ) :
    opMul (jimboR q) (coprodF q) = opMul (coprodF q) (jimboR q) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext i j
  (fin_cases i <;> fin_cases j <;>
    simp [opMul, jimboR, coprodF, Fin.sum_univ_four, hq]);
    linear_combination -hq

/-- `Δ³(F)` from the one-down quark sector (`↑↑↓, ↑↓↑, ↓↑↑`) to the two-down sector
(`↑↓↓, ↓↑↓, ↓↓↑`). -/
def lowerQuark (q : Rˣ) : Fin 3 → Fin 3 → R
  | 0, 0 => ((q⁻¹ : Rˣ) : R)
  | 0, 1 => 1
  | 1, 0 => 1
  | 1, 2 => 1
  | 2, 1 => 1
  | 2, 2 => (q : R)
  | _, _ => 0

/-- Polynomial determinant of a `3 × 3` kernel `Fin 3 → Fin 3 → R`. -/
def det3 (M : Fin 3 → Fin 3 → R) : R :=
  M 0 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) -
  M 0 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0) +
  M 0 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0)

theorem lowerQuark_det (q : Rˣ) :
    det3 (lowerQuark q) = -((q : R) ^ 2 + 1) * ((q⁻¹ : Rˣ) : R) := by
  dsimp only [det3, lowerQuark]
  linear_combination (q : R) * q.mul_inv

theorem lowerQuark_isUnit_det (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    IsUnit (det3 (lowerQuark q)) := by
  rw [lowerQuark_det]
  exact h2.neg.mul (q⁻¹).isUnit

/-- Explicit symmetric adjugate of `lowerQuark q`. -/
def lowerQuarkAdj (q : Rˣ) : Fin 3 → Fin 3 → R
  | 0, 0 => -1
  | 0, 1 => -(q : R)
  | 0, 2 => 1
  | 1, 0 => -(q : R)
  | 1, 1 => 1
  | 1, 2 => -((q⁻¹ : Rˣ) : R)
  | 2, 0 => 1
  | 2, 1 => -((q⁻¹ : Rˣ) : R)
  | 2, 2 => -1

/-- Explicit two-sided inverse of `lowerQuark q` given a unit `u` witnessing `u = q² + 1`. -/
def lowerQuarkInv (q u : Rˣ) : Fin 3 → Fin 3 → R :=
  fun i j => (-(q : R) * ((u⁻¹ : Rˣ) : R)) * lowerQuarkAdj q i j

theorem lowerQuark_mul_adj (q : Rˣ) :
    opMul (lowerQuark q) (lowerQuarkAdj q) =
      fun i j => if i = j then -((q⁻¹ : Rˣ) : R) - (q : R) else 0 := by
  funext i j
  (fin_cases i <;> fin_cases j <;>
    simp [opMul, lowerQuark, lowerQuarkAdj, Fin.sum_univ_three, q.mul_inv, q.inv_mul]);
    all_goals ring

theorem lowerQuark_adj_mul (q : Rˣ) :
    opMul (lowerQuarkAdj q) (lowerQuark q) =
      fun i j => if i = j then -((q⁻¹ : Rˣ) : R) - (q : R) else 0 := by
  funext i j
  (fin_cases i <;> fin_cases j <;>
    simp [opMul, lowerQuark, lowerQuarkAdj, Fin.sum_univ_three, q.mul_inv, q.inv_mul]);
    all_goals ring

theorem lowerQuark_mul_inv (q u : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    opMul (lowerQuark q) (lowerQuarkInv q u) = opId := by
  have hdiag : (-(q : R) * ((u⁻¹ : Rˣ) : R)) * (-((q⁻¹ : Rˣ) : R) - (q : R)) = 1 := by
    calc (-(q : R) * ((u⁻¹ : Rˣ) : R)) * (-((q⁻¹ : Rˣ) : R) - (q : R))
        = ((u⁻¹ : Rˣ) : R) * ((q : R) * ((q⁻¹ : Rˣ) : R) + (q : R) ^ 2) := by ring
      _ = ((u⁻¹ : Rˣ) : R) * (1 + (q : R) ^ 2) := by rw [q.mul_inv]
      _ = (u : R) * ((u⁻¹ : Rˣ) : R) := by rw [hu]; ring
      _ = 1 := u.mul_inv
  have hscale : opMul (lowerQuark q) (lowerQuarkInv q u) =
      fun i j => (-(q : R) * ((u⁻¹ : Rˣ) : R)) * opMul (lowerQuark q) (lowerQuarkAdj q) i j := by
    funext i j
    simp only [opMul, lowerQuarkInv, Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring
  rw [hscale, lowerQuark_mul_adj]
  funext i j
  by_cases hij : i = j
  · simp only [opId, hij, ↓reduceIte]; exact hdiag
  · simp only [opId, hij, ↓reduceIte, mul_zero]

theorem lowerQuark_inv_mul (q u : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    opMul (lowerQuarkInv q u) (lowerQuark q) = opId := by
  have hdiag : (-(q : R) * ((u⁻¹ : Rˣ) : R)) * (-((q⁻¹ : Rˣ) : R) - (q : R)) = 1 := by
    calc (-(q : R) * ((u⁻¹ : Rˣ) : R)) * (-((q⁻¹ : Rˣ) : R) - (q : R))
        = ((u⁻¹ : Rˣ) : R) * ((q : R) * ((q⁻¹ : Rˣ) : R) + (q : R) ^ 2) := by ring
      _ = ((u⁻¹ : Rˣ) : R) * (1 + (q : R) ^ 2) := by rw [q.mul_inv]
      _ = (u : R) * ((u⁻¹ : Rˣ) : R) := by rw [hu]; ring
      _ = 1 := u.mul_inv
  have hscale : opMul (lowerQuarkInv q u) (lowerQuark q) =
      fun i j => (-(q : R) * ((u⁻¹ : Rˣ) : R)) * opMul (lowerQuarkAdj q) (lowerQuark q) i j := by
    funext i j
    simp only [opMul, lowerQuarkInv, Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring
  rw [hscale, lowerQuark_adj_mul]
  funext i j
  by_cases hij : i = j
  · simp only [opId, hij, ↓reduceIte]; exact hdiag
  · simp only [opId, hij, ↓reduceIte, mul_zero]

/-- An invertible intertwiner preserves the trace. -/
theorem trace_eq_of_intertwine {n : Type*} [Fintype n] [DecidableEq n]
    (F Finv Y₁ Y₂ : n → n → R) (hR : opMul F Finv = opId) (hL : opMul Finv F = opId)
    (h : opMul F Y₁ = opMul Y₂ F) :
    opTrace Y₁ = opTrace Y₂ := by
  have hY₂ : Y₂ = opMul (opMul F Y₁) Finv := by
    rw [h, opMul_assoc, hR, opMul_opId]
  rw [hY₂, opTrace_opMul_comm, ← opMul_assoc, hL, opId_opMul]

/-- Proton sector: `K`-weight `q`, trace `t`, normalisation unit `D`. -/
def epsP (q : Rˣ) (t : R) (D : Rˣ) : R := (q : R) * t * ((D⁻¹ : Rˣ) : R)

/-- Neutron sector: `K`-weight `q⁻¹`, the same trace `t`, the same normalisation `D`. -/
def epsN (q : Rˣ) (t : R) (D : Rˣ) : R := ((q⁻¹ : Rˣ) : R) * t * ((D⁻¹ : Rˣ) : R)

theorem epsP_eq_q_sq_mul_epsN (q : Rˣ) (t : R) (D : Rˣ) :
    epsP q t D = (q : R) ^ 2 * epsN q t D := by
  unfold epsP epsN
  calc (q : R) * t * ((D⁻¹ : Rˣ) : R)
      = (q : R) * ((q : R) * ((q⁻¹ : Rˣ) : R)) * t * ((D⁻¹ : Rˣ) : R) := by
        rw [q.mul_inv]; ring
    _ = (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) * t * ((D⁻¹ : Rˣ) : R)) := by ring

/-- The whole chain on three quark strands: a weight-preserving operator whose sector blocks
are intertwined by `Δ³(F)` gives `ε_p = q² ε_n`. -/
theorem epsP_eq_q_sq_mul_epsN_of_intertwine (q D : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1))
    (Y₁ Y₂ : Fin 3 → Fin 3 → R)
    (h : opMul (lowerQuark q) Y₁ = opMul Y₂ (lowerQuark q)) :
    epsP q (opTrace Y₁) D = (q : R) ^ 2 * epsN q (opTrace Y₂) D := by
  obtain ⟨u, hu⟩ := h2
  have htr : opTrace Y₁ = opTrace Y₂ :=
    trace_eq_of_intertwine (lowerQuark q) (lowerQuarkInv q u) Y₁ Y₂
      (lowerQuark_mul_inv q u hu) (lowerQuark_inv_mul q u hu) h
  rw [← htr]
  exact epsP_eq_q_sq_mul_epsN q (opTrace Y₁) D

/-! ## Partial trace over extra strands -/

section PartialTrace

variable {a b : Type*} [Fintype a] [Fintype b] [DecidableEq a]

/-- Partial trace over the second factor. -/
def ptr (N : (a × b) → (a × b) → R) : a → a → R := fun i j => ∑ β, N (i, β) (j, β)

/-- `B` acting on the second factor only (`1 ⊗ B`). -/
def onW (B : b → b → R) : (a × b) → (a × b) → R :=
  fun x y => if x.1 = y.1 then B x.2 y.2 else 0

/-- `A ⊗ B`. -/
def kr (A : a → a → R) (B : b → b → R) : (a × b) → (a × b) → R :=
  fun x y => A x.1 y.1 * B x.2 y.2

theorem onW_mul_apply (B : b → b → R) (M : (a × b) → (a × b) → R) (x y : a × b) :
    opMul (onW B) M x y = ∑ γ, B x.2 γ * M (x.1, γ) y := by
  simp only [onW, opMul, Fintype.sum_prod_type, ite_mul, zero_mul]
  rw [Finset.sum_comm]
  simp

theorem mul_onW_apply (B : b → b → R) (M : (a × b) → (a × b) → R) (x y : a × b) :
    opMul M (onW B) x y = ∑ γ, M x (y.1, γ) * B γ y.2 := by
  simp only [onW, opMul, Fintype.sum_prod_type, mul_ite, mul_zero]
  rw [Finset.sum_comm]
  simp

theorem ptr_onW_mul_apply (B : b → b → R) (M : (a × b) → (a × b) → R) (i j : a) :
    ptr (opMul (onW B) M) i j = ∑ β, ∑ γ, B β γ * M (i, γ) (j, β) := by
  simp only [ptr, onW_mul_apply]

theorem ptr_kr_mul (A : a → a → R) (B : b → b → R) (M : (a × b) → (a × b) → R) :
    ptr (opMul (kr A B) M) = opMul A (ptr (opMul (onW B) M)) := by
  funext i j
  have hL : ptr (opMul (kr A B) M) i j =
      ∑ β : b, ∑ α : a, ∑ γ : b, (A i α * B β γ) * M (α, γ) (j, β) := by
    simp only [ptr, opMul, kr, Fintype.sum_prod_type]
  have hR : opMul A (ptr (opMul (onW B) M)) i j =
      ∑ α : a, ∑ β : b, ∑ γ : b, A i α * (B β γ * M (α, γ) (j, β)) := by
    simp only [opMul, ptr_onW_mul_apply]
    refine Finset.sum_congr rfl fun α _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun β _ => Finset.mul_sum _ _ _
  rw [hL, hR, Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
    Finset.sum_congr rfl fun _ _ => by ring

theorem ptr_mul_kr (A : a → a → R) (B : b → b → R) (M : (a × b) → (a × b) → R) :
    ptr (opMul M (kr A B)) = opMul (ptr (opMul (onW B) M)) A := by
  funext i j
  have hL : ptr (opMul M (kr A B)) i j =
      ∑ β : b, ∑ α : a, ∑ γ : b, M (i, β) (α, γ) * (A α j * B γ β) := by
    simp only [ptr, opMul, kr, Fintype.sum_prod_type]
  have hR : opMul (ptr (opMul (onW B) M)) A i j =
      ∑ α : a, ∑ γ : b, ∑ β : b, (B γ β * M (i, β) (α, γ)) * A α j := by
    simp only [opMul, ptr_onW_mul_apply]
    refine Finset.sum_congr rfl fun α _ => ?_
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun γ _ => Finset.sum_mul _ _ _
  rw [hL, hR, Finset.sum_comm]
  refine Finset.sum_congr rfl fun _ _ => ?_
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem ptr_onW_comm (B : b → b → R) (M : (a × b) → (a × b) → R) :
    ptr (opMul (onW B) M) = ptr (opMul M (onW B)) := by
  funext i j
  simp only [ptr, onW_mul_apply, mul_onW_apply]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- **A partial trace of an intertwiner is an intertwiner.** If `M` on `V ⊗ W` commutes with
`Δ(F) = F_V ⊗ K_W + 1 ⊗ F_W`, then `Y = Tr_W((1 ⊗ K_W) M)` commutes with `F_V`. -/
theorem ptr_intertwines (FV : a → a → R) (KW FW : b → b → R)
    (M : (a × b) → (a × b) → R)
    (h : opMul (opAdd (kr FV KW) (onW FW)) M = opMul M (opAdd (kr FV KW) (onW FW))) :
    opMul FV (ptr (opMul (onW KW) M)) = opMul (ptr (opMul (onW KW) M)) FV := by
  have h2 := congrArg ptr h
  have hadd_mul : ∀ X Y Z : (a × b) → (a × b) → R,
      opMul (opAdd X Y) Z = opAdd (opMul X Z) (opMul Y Z) := by
    intro X Y Z; funext x y; simp [opMul, opAdd, add_mul, Finset.sum_add_distrib]
  have hmul_add : ∀ X Y Z : (a × b) → (a × b) → R,
      opMul X (opAdd Y Z) = opAdd (opMul X Y) (opMul X Z) := by
    intro X Y Z; funext x y; simp [opMul, opAdd, mul_add, Finset.sum_add_distrib]
  have hptr_add : ∀ N P : (a × b) → (a × b) → R,
      ptr (opAdd N P) = opAdd (ptr N) (ptr P) := by
    intro N P; funext i j; simp [ptr, opAdd, Finset.sum_add_distrib]
  rw [hadd_mul, hmul_add, hptr_add, hptr_add, ptr_kr_mul, ptr_mul_kr, ptr_onW_comm FW M] at h2
  funext i j
  have hij := congrFun (congrFun h2 i) j
  dsimp only [opAdd] at hij
  exact add_right_cancel hij

end PartialTrace

end QOU.QBeta.QuarkWeightTrace
