import QOU.StandardModel.GaugeCommutantTensor
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

/-!
# Two-strand Jimbo commutant for `U_q(gl₂)` on `V ⊗ V`

Kernels on `Fin 2 × Fin 2` over a commutative domain with `q * qi = 1`, `q ≠ ±1`
and `q² ≠ -1`. Any kernel commuting with the weight operator `K₁ ⊗ K₁`
(`K₁ = diag(q, 1)`) and the coproduct `ΔE = E ⊗ K + 1 ⊗ E` is
`u • 1 + v • g`, where `g` is the explicit kernel `gl2G` with `g (0,1) (1,0) = 1`.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.GaugeCommutantTensor

variable {R : Type*} [CommRing R]

/-- Basis of `V ⊗ V`, `V = R²`. -/
abbrev VV := Fin 2 × Fin 2

/-- Weight of a basis tensor under `K₁ ⊗ K₁`, `K₁ = diag(q, 1)`. -/
def wt2 (q : R) (x : VV) : R := (if x.1 = 0 then q else 1) * (if x.2 = 0 then q else 1)

/-- The weight operator `K₁ ⊗ K₁` as a diagonal kernel. -/
def gl2T (q : R) : VV → VV → R := fun x y => if x = y then wt2 q x else 0

/-- `ΔE = E ⊗ K + 1 ⊗ E` (`E e₁ = e₀`, `K e₀ = q e₀`, `K e₁ = qi e₁`); entry `(j, k)` is the
coefficient of `e_j` in `ΔE e_k`. -/
def gl2E (q qi : R) : VV → VV → R := fun j k =>
  if j = (0, 0) ∧ k = (0, 1) then 1
  else if j = (0, 0) ∧ k = (1, 0) then q
  else if j = (0, 1) ∧ k = (1, 1) then qi
  else if j = (1, 0) ∧ k = (1, 1) then 1
  else 0

/-- The second commutant generator. -/
def gl2G (q qi : R) : VV → VV → R := fun j k =>
  if j = (0, 0) ∧ k = (0, 0) then qi
  else if j = (1, 1) ∧ k = (1, 1) then qi
  else if j = (0, 1) ∧ k = (0, 1) then -(q - qi)
  else if j = (0, 1) ∧ k = (1, 0) then 1
  else if j = (1, 0) ∧ k = (0, 1) then 1
  else 0

theorem gl2G_off (q qi : R) : gl2G q qi (0, 1) (1, 0) = 1 := by simp [gl2G]

omit [CommRing R] in
theorem cancel_left [CommRing R] [IsDomain R] {c m : R} (hc : c ≠ 0) (h : c * m = 0) : m = 0 :=
  (mul_eq_zero.mp h).resolve_left hc

theorem gl2_weight [IsDomain R] {q : R} (M : VV → VV → R)
    (hT : kmul M (gl2T q) = kmul (gl2T q) M) (i j : VV) :
    (wt2 q j - wt2 q i) * M i j = 0 := by
  have := congrFun (congrFun hT i) j
  simp only [kmul, gl2T, mul_ite, mul_zero, ite_mul, zero_mul, Finset.sum_ite_eq',
    Finset.sum_ite_eq, Finset.mem_univ, if_true] at this
  linear_combination this

theorem gl2_E_entry (q qi : R) (M : VV → VV → R)
    (hE : kmul M (gl2E q qi) = kmul (gl2E q qi) M) (i k : VV) :
    kmul M (gl2E q qi) i k = kmul (gl2E q qi) M i k := congrFun (congrFun hE i) k

/-- **Two-strand Jimbo commutant, `gl₂`.** -/
theorem gl2_commutant [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0)
    (h2 : q + 1 ≠ 0) (h3 : q ^ 2 + 1 ≠ 0) (M : VV → VV → R)
    (hT : kmul M (gl2T q) = kmul (gl2T q) M) (hE : kmul M (gl2E q qi) = kmul (gl2E q qi) M) :
    ∃ u v : R, M = u • kone + v • gl2G q qi := by
  have hq0 : q ≠ 0 := by rintro rfl; simp at hq
  have w := gl2_weight M hT
  have e := gl2_E_entry q qi M hE
  have z : ∀ i j, wt2 q j - wt2 q i ≠ 0 → M i j = 0 := fun i j hc => cancel_left hc (w i j)
  have dqq : q * q - q ≠ 0 := by
    have : q * q - q = q * (q - 1) := by ring
    rw [this]; exact mul_ne_zero hq0 h1
  have dq2 : q * q - 1 ≠ 0 := by
    have : q * q - 1 = (q - 1) * (q + 1) := by ring
    rw [this]; exact mul_ne_zero h1 h2
  have dq1 : q - 1 ≠ 0 := h1
  have E1 := e (0, 0) (0, 1)
  have E2 := e (0, 0) (1, 0)
  have E3 := e (0, 1) (1, 1)
  have E4 := e (1, 0) (1, 1)
  simp [kmul, gl2E, Fintype.sum_prod_type, Fin.sum_univ_two] at E1 E2 E3 E4
  -- off-weight entries vanish
  have nz : ∀ i j, wt2 q i ≠ wt2 q j → M i j = 0 := fun i j h =>
    z i j (sub_ne_zero.mpr (Ne.symm h))
  have w00 : wt2 q (0, 0) = q * q := by simp [wt2]
  have w01 : wt2 q (0, 1) = q := by simp [wt2]
  have w10 : wt2 q (1, 0) = q := by simp [wt2]
  have w11 : wt2 q (1, 1) = 1 := by simp [wt2]
  have a01 : q * q ≠ q := fun h => dqq (by rw [h]; ring)
  have a11 : q * q ≠ 1 := fun h => dq2 (by rw [h]; ring)
  have b11 : q ≠ 1 := fun h => dq1 (by rw [h]; ring)
  have hqi : q + qi ≠ 0 := by
    intro h; apply h3; linear_combination q * h - hq
  have hx : M (0, 1) (0, 1) = M (1, 0) (1, 0) - (q - qi) * M (1, 0) (0, 1) := by
    have : (q + qi) * (M (0, 1) (0, 1) - M (1, 0) (1, 0) + (q - qi) * M (1, 0) (0, 1)) = 0 := by
      linear_combination -q * E1 + E2 + E3 - qi * E4
    have := cancel_left hqi this
    linear_combination this
  refine ⟨M (1, 0) (1, 0), M (1, 0) (0, 1), ?_⟩
  funext x y
  obtain ⟨x1, x2⟩ := x
  obtain ⟨y1, y2⟩ := y
  fin_cases x1 <;> fin_cases x2 <;> fin_cases y1 <;> fin_cases y2 <;>
    simp [kone, gl2G, nz, w00, w01, w10, w11, a01, a11, b11, a01.symm, a11.symm,
      b11.symm] <;>
    first
    | linear_combination E1 + hx
    | linear_combination hx
    | linear_combination -E2 + q * E1 + q * hx + M (1, 0) (0, 1) * hq
    | linear_combination -E4

/-- The commutant really is two-dimensional: `gl2G` commutes with `K₁ ⊗ K₁` and `ΔE`. -/
theorem gl2G_commutes {q qi : R} (hq : q * qi = 1) :
    kmul (gl2G q qi) (gl2T q) = kmul (gl2T q) (gl2G q qi) ∧
      kmul (gl2G q qi) (gl2E q qi) = kmul (gl2E q qi) (gl2G q qi) := by
  constructor <;>
  · funext x y
    obtain ⟨x1, x2⟩ := x
    obtain ⟨y1, y2⟩ := y
    fin_cases x1 <;> fin_cases x2 <;> fin_cases y1 <;> fin_cases y2 <;>
      simp [kmul, gl2G, gl2T, gl2E, wt2, Fintype.sum_prod_type, Fin.sum_univ_two] <;>
      first | linear_combination (0 : R) * hq | linear_combination hq | linear_combination -hq

end QOU.StandardModel.GaugeCommutantTensor
