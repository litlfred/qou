/-
# The spin (Gamow–Teller) sector of the β vertex

Bean `qou-99qc`. Pre-registered in `computations/probes/qbeta_gt_spin/PREREGISTRATION.md`.

## Part A — factorised strand space: no axial current at any `q`
* `crossing_commutes_spin` : a crossing `X ⊗ P` commutes with `1 ⊗ B` whenever `B` commutes with `P`.
* `swap_commutes_sym` : the spin swap `P` commutes with the total-spin generator `X ⊗ 1 + 1 ⊗ X`.

## Part W — unfactorised `U_q(gl₄)` strand: the quark-level current is `h·P_spin`, `λ_q = 1`
* `beta_block_isoMajor` : if both `u` labels rank below both `d` labels, the β block equals `h · P_spin`.
* `beta_block_zero_of_lt` : if `r (d_s) < r (u_{s'})` that entry is `0`.
* `swap_fierz` : `P = ½(1 ⊗ 1 + σ_z ⊗ σ_z) + σ⁺ ⊗ σ⁻ + σ⁻ ⊗ σ⁺`, so `λ_q = 1`.

Base ring (§7c): generic `[CommRing K]` with `q : Kˣ` (and `[Invertible (2 : K)]` for `swap_fierz`).
No `Matrix`, no `ℝ`, no `sorry`.

-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-- Ref: [kassel1995] Quantum Groups, Springer GTM 155, §VIII
-/
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic

namespace QOU.QuarkState.GamowTellerSpin

variable {K : Type*} [CommRing K]

/-- Operator kernel composition on a finite index type `α`. -/
def opMul {α : Type*} [Fintype α] (A B : α → α → K) : α → α → K :=
  fun i k => ∑ j : α, A i j * B j k

/-- Identity operator kernel on `α`. -/
def opId {α : Type*} [DecidableEq α] : α → α → K :=
  fun i j => if i = j then 1 else 0

/-- Tensor-product (Kronecker) operator kernel on `α × β`. -/
def opKron {α β : Type*} (X : α → α → K) (Y : β → β → K) : (α × β) → (α × β) → K :=
  fun p q => X p.1 q.1 * Y p.2 q.2

theorem opMul_id {α : Type*} [Fintype α] [DecidableEq α] (A : α → α → K) :
    opMul A (opId : α → α → K) = A := by
  ext i k
  simp [opMul, opId]

theorem id_opMul {α : Type*} [Fintype α] [DecidableEq α] (A : α → α → K) :
    opMul (opId : α → α → K) A = A := by
  ext i k
  simp [opMul, opId]

theorem opMul_opKron {α β : Type*} [Fintype α] [Fintype β]
    (X1 X2 : α → α → K) (Y1 Y2 : β → β → K) :
    opMul (opKron X1 Y1) (opKron X2 Y2) = opKron (opMul X1 X2) (opMul Y1 Y2) := by
  funext ⟨i1, i2⟩ ⟨k1, k2⟩
  simp only [opMul, opKron, Fintype.sum_prod_type]
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j1 _
  apply Finset.sum_congr rfl
  intro j2 _
  ring

/-! ## Part A -/

/-- The spin swap `P` on `V_spin ⊗ V_spin`, indexed by `Fin 2 × Fin 2`. -/
def swapS : (Fin 2 × Fin 2) → (Fin 2 × Fin 2) → K :=
  fun i j => if i = (j.2, j.1) then 1 else 0

/-- **A crossing that braids spin by the swap commutes with every spin operator that commutes with
the swap.** -/
theorem crossing_commutes_spin {ι : Type*} [Fintype ι] [DecidableEq ι] (X : ι → ι → K)
    (B : (Fin 2 × Fin 2) → (Fin 2 × Fin 2) → K)
    (hB : opMul B swapS = opMul swapS B) :
    opMul (opKron X (swapS : (Fin 2 × Fin 2) → (Fin 2 × Fin 2) → K))
        (opKron (opId : ι → ι → K) B)
      = opMul (opKron (opId : ι → ι → K) B)
          (opKron X (swapS : (Fin 2 × Fin 2) → (Fin 2 × Fin 2) → K)) := by
  rw [opMul_opKron, opMul_opKron, opMul_id, id_opMul, hB]

/-- **The swap commutes with the two-strand total of any one-strand spin operator.** -/
theorem swap_commutes_sym (X : Fin 2 → Fin 2 → K) :
    opMul (opKron X (opId : Fin 2 → Fin 2 → K) + opKron (opId : Fin 2 → Fin 2 → K) X) swapS
      = opMul swapS (opKron X (opId : Fin 2 → Fin 2 → K) + opKron (opId : Fin 2 → Fin 2 → K) X) := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [swapS, opMul, opKron, opId, Fintype.sum_prod_type, Fin.sum_univ_two] <;> ring

/-! ## Part W -/

/-- Label of a strand: `isospin` (`0 = u`, `1 = d`) and `spin` (`0 = ↑`, `1 = ↓`), index `2·iso + spin`. -/
def lab (iso s : Fin 2) : Fin 4 := ⟨2 * iso.val + s.val, by omega⟩

/-- Coefficient of strand-tracked output `(c, d)` from input `(a, b)` in `P·Ř` (Jimbo, `U_q(gl₄)`),
ordering given by a rank `r`. -/
def jstrand (r : Fin 4 → ℕ) (q : Kˣ) (a b c d : Fin 4) : K :=
  if a = b then (if c = a ∧ d = b then (q : K) else 0)
  else (if c = a ∧ d = b then 1 else 0)
    + (if r b < r a ∧ c = b ∧ d = a then (q : K) - (↑q⁻¹ : K) else 0)

/-- The `2 × 2`-spin β block: quark `d_s` and lepton `ν_{s'} = u_{s'}` in, quark `u_t` and lepton
`e_{t'} = d_{t'}` out. -/
def betaBlock (r : Fin 4 → ℕ) (q : Kˣ) (t t' s s' : Fin 2) : K :=
  jstrand r q (lab 1 s) (lab 0 s') (lab 0 t) (lab 1 t')

/-- The spin swap, entrywise. -/
def swapE (t t' s s' : Fin 2) : K := if t = s' ∧ t' = s then 1 else 0

/-- **Iso-major ordering: the quark-level β block is `h · P_spin`.** -/
theorem beta_block_isoMajor (r : Fin 4 → ℕ) (q : Kˣ)
    (hr : ∀ s s' : Fin 2, r (lab 0 s') < r (lab 1 s)) (t t' s s' : Fin 2) :
    betaBlock r q t t' s s' = ((q : K) - (↑q⁻¹ : K)) * swapE t t' s s' := by
  have h := hr s s'
  fin_cases t <;> fin_cases t' <;> fin_cases s <;> fin_cases s' <;>
    simp_all [betaBlock, jstrand, swapE, lab, Fin.ext_iff]

/-- **Chirality:** an exchange whose `d` label ranks below the `u` label is absent from `σ`. -/
theorem beta_block_zero_of_lt (r : Fin 4 → ℕ) (q : Kˣ) (t t' s s' : Fin 2)
    (h : r (lab 1 s) < r (lab 0 s')) : betaBlock r q t t' s s' = 0 := by
  have h' : ¬ r (lab 0 s') < r (lab 1 s) := by omega
  fin_cases t <;> fin_cases t' <;> fin_cases s <;> fin_cases s' <;>
    simp_all [betaBlock, jstrand, lab, Fin.ext_iff]

/-- `σ_z`, `σ⁺`, `σ⁻` on one spin, without coordinate-grid literals. -/
def sz : Fin 2 → Fin 2 → K
  | 0, 0 => 1
  | 1, 1 => -1
  | _, _ => 0

def sp' : Fin 2 → Fin 2 → K
  | 0, 1 => 1
  | _, _ => 0

def sm : Fin 2 → Fin 2 → K
  | 1, 0 => 1
  | _, _ => 0

/-- **Fierz:** `P = ½(1 ⊗ 1 + σ_z ⊗ σ_z) + σ⁺ ⊗ σ⁻ + σ⁻ ⊗ σ⁺` over any `[CommRing K]
[Invertible (2 : K)]`. -/
theorem swap_fierz [Invertible (2 : K)] :
    (swapS : (Fin 2 × Fin 2) → (Fin 2 × Fin 2) → K)
      = ⅟(2 : K) • (opKron (opId : Fin 2 → Fin 2 → K) (opId : Fin 2 → Fin 2 → K) + opKron sz sz)
        + opKron sp' sm + opKron sm sp' := by
  have h2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self (2 : K)
  funext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    (simp [swapS, sz, sp', sm, opKron, opId, Pi.add_apply, Pi.smul_apply, smul_eq_mul];
     try linear_combination -h2)

end QOU.QuarkState.GamowTellerSpin
