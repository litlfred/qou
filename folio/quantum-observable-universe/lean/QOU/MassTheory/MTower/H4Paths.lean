import QOU.MassTheory.MTower.HeckeH4Model

/-!
# `P₃ ⊗ 1 = P₄ + Q₄`: the two GT paths through `(3)` in `H₄`

Front F8m. This closes the `k = 3` gap of `JonesWenzlPaths` (#10595), in the `H₄` model
`QOU.Machinery.H4`, over a field with `q ≠ 0` and the symmetriser denominators nonzero.

* `P₄ = Σ_w q^{ℓ(w)} T_w / N₄`, with `N₄ = (1+q²)(1+q²+q⁴)(1+q²+q⁴+q⁶)`, is a two-sided
  `q`-eigenvector of every `σᵢ` (`P4_right`, `P4_left`).
* `P₃` is the `S₃` symmetriser `Σ_{w ∈ S₃} q^{ℓ(w)} T_w / N₃`, and `Q₄ = P₃ − P₄`.
* Absorption: `P₄² = P₄`, `P₄P₃ = P₃P₄ = P₄`, `P₃² = P₃`. Hence `Q₄² = Q₄`, `Q₄P₄ = P₄Q₄ = 0`,
  and `P₃ = P₄ + Q₄` (`Q4_idem`, `Q4_P4`, `P4_Q4`, `P3_split`).
* Jucys–Murphy eigenvalues, right multiplication by `L₂ = σ₀²`, `L₃ = σ₁σ₀²σ₁`,
  `L₄ = σ₂σ₁σ₀²σ₁σ₂`: on `P₄` they are `(q², q⁴, q⁶)`, on `Q₄` they are `(q², q⁴, q⁻²)`
  (`jm_P4`, `jm_Q4_*`). These are the contents `(1, 2, 3)` and `(1, 2, −1)` of the last box of the
  tableaux `(1)(2)(3)(4)` and `(1)(2)(3)(3,1)`, so `P₃ ⊗ 1 = P₄ + Q₄` is the sum of the two GT path
  idempotents through `(3)`.

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.H4Paths

open QOU.Machinery.H4

variable {K : Type*} [Field K] (q : K)

/-- `h = q − q⁻¹`. -/
noncomputable def hh : K := q - q⁻¹

def N3 : K := (1 + q ^ 2) * (1 + q ^ 2 + q ^ 4)
def N4 : K := (1 + q ^ 2) * (1 + q ^ 2 + q ^ 4) * (1 + q ^ 2 + q ^ 4 + q ^ 6)

/-- `X₄ = Σ_w q^{ℓ(w)} T_w` (integral). -/
def X4 : Fin 24 → K := fun j => q ^ len j
/-- `X₃ = Σ_{w ∈ S₃} q^{ℓ(w)} T_w` (support `{0, 1, 2, 4, 6, 9}`, the words in `σ₀, σ₁`). -/
def X3 : Fin 24 → K :=
  ![1, q, q, 0, q ^ 2, 0, q ^ 2, 0, 0, q ^ 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
/-- The `S₄` symmetriser `P₄ = X₄ / N₄`. -/
noncomputable def P4 : Fin 24 → K := (N4 q)⁻¹ • X4 q
/-- The `S₃` symmetriser `P₃ = X₃ / N₃`. -/
noncomputable def P3 : Fin 24 → K := (N3 q)⁻¹ • X3 q
/-- The exit path `(1)(2)(3)(3,1)`. -/
noncomputable def Q4 : Fin 24 → K := P3 q - P4 q

/-- The `S₃` support. -/
def S3set : Finset (Fin 24) := {0, 1, 2, 4, 6, 9}

theorem word01 : ∀ j ∈ S3set, ∀ i ∈ word j, i ≠ 2 := by decide

variable (hq : q ≠ 0)

include hq in
theorem X4_right (i : Fin 3) : ms (hh q) i (X4 q) = q • X4 q := by
  fin_cases i <;> funext k <;> fin_cases k <;>
    simp [ms, ms0, ms1, ms2, X4, len, hh] <;> field_simp <;> ring

include hq in
theorem X4_left (i : Fin 3) : ml (hh q) i (X4 q) = q • X4 q := by
  fin_cases i <;> funext k <;> fin_cases k <;>
    simp [ml, ml0, ml1, ml2, X4, len, hh] <;> field_simp <;> ring

include hq in
theorem X3_right0 : ms (hh q) 0 (X3 q) = q • X3 q := by
  funext k; fin_cases k <;> simp [ms, ms0, X3, hh] <;> field_simp <;> ring

include hq in
theorem X3_right1 : ms (hh q) 1 (X3 q) = q • X3 q := by
  funext k; fin_cases k <;> simp [ms, ms1, X3, hh] <;> field_simp <;> ring

include hq in
theorem P4_right (i : Fin 3) : ms (hh q) i (P4 q) = q • P4 q := by
  rw [P4, ms_smul, X4_right q hq, smul_comm]

include hq in
theorem P4_left (i : Fin 3) : ml (hh q) i (P4 q) = q • P4 q := by
  rw [P4, ml_smul, X4_left q hq, smul_comm]

include hq in
theorem P3_right0 : ms (hh q) 0 (P3 q) = q • P3 q := by
  rw [P3, ms_smul, X3_right0 q hq, smul_comm]

include hq in
theorem P3_right1 : ms (hh q) 1 (P3 q) = q • P3 q := by
  rw [P3, ms_smul, X3_right1 q hq, smul_comm]

/-- Right action along a word in `σ₀, σ₁` only, on a right eigenvector of both. -/
theorem act_eigen01 (u : Fin 24 → K) (hu0 : ms (hh q) 0 u = q • u) (hu1 : ms (hh q) 1 u = q • u) :
    ∀ l : List (Fin 3), (∀ i ∈ l, i ≠ 2) → act (hh q) u l = q ^ l.length • u := by
  intro l
  induction l generalizing u with
  | nil => intro _; simp [act]
  | cons i l ih =>
    intro hl
    have hi : i = 0 ∨ i = 1 := by
      have := hl i (by simp); fin_cases i <;> simp_all
    have hl' : ∀ j ∈ l, j ≠ 2 := fun j hj => hl j (by simp [hj])
    simp only [act, List.length_cons]
    rcases hi with rfl | rfl
    · rw [hu0, act_smul, ih u hu0 hu1 hl', smul_smul, pow_succ, mul_comm]
    · rw [hu1, act_smul, ih u hu0 hu1 hl', smul_smul, pow_succ, mul_comm]

/-- The restricted eigen lemma: `u · v = (Σ_j v_j q^{ℓ_j}) u` when `v` lives on `S₃` and `u` is a
right eigenvector of `σ₀, σ₁`. -/
theorem mulNF_eigen01 (u v : Fin 24 → K) (hu0 : ms (hh q) 0 u = q • u)
    (hu1 : ms (hh q) 1 u = q • u) (hv : ∀ j, j ∉ S3set → v j = 0) :
    mulNF (hh q) u v = (∑ j, v j * q ^ len j) • u := by
  unfold mulNF
  rw [Finset.sum_smul]
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases hj : j ∈ S3set
  · rw [act_eigen01 q u hu0 hu1 _ (word01 j hj), word_length, smul_smul]
  · rw [hv j hj, zero_smul, zero_mul, zero_smul]

variable (h2 : 1 + q ^ 2 ≠ 0) (h3 : 1 + q ^ 2 + q ^ 4 ≠ 0) (h4 : 1 + q ^ 2 + q ^ 4 + q ^ 6 ≠ 0)
include hq h2 h3 h4

theorem P4_idem : mulNF (hh q) (P4 q) (P4 q) = P4 q := by
  rw [mulNF_eigen (hh q) q _ _ (P4_right q hq)]
  conv_rhs => rw [← one_smul K (P4 q)]
  congr 1
  simp [P4, X4, N4, len, Fin.sum_univ_succ]
  field_simp; ring

omit h4 in
theorem P4_P3 : mulNF (hh q) (P4 q) (P3 q) = P4 q := by
  rw [mulNF_eigen (hh q) q _ _ (P4_right q hq)]
  conv_rhs => rw [← one_smul K (P4 q)]
  congr 1
  simp [P3, X3, N3, len, Fin.sum_univ_succ]
  field_simp; ring

omit h4 in
theorem P3_P4 : mulNF (hh q) (P3 q) (P4 q) = P4 q := by
  rw [mulNF_left_eigen (hh q) q _ _ (P4_left q hq)]
  conv_rhs => rw [← one_smul K (P4 q)]
  congr 1
  simp [P3, X3, N3, len, Fin.sum_univ_succ]
  field_simp; ring

omit h4 in
theorem P3_idem : mulNF (hh q) (P3 q) (P3 q) = P3 q := by
  have hv : ∀ j, j ∉ S3set → P3 q j = 0 := by
    intro j hj; fin_cases j <;> simp_all [S3set, P3, X3]
  rw [mulNF_eigen01 q _ _ (P3_right0 q hq) (P3_right1 q hq) hv]
  conv_rhs => rw [← one_smul K (P3 q)]
  congr 1
  simp [P3, X3, N3, len, Fin.sum_univ_succ]
  field_simp; ring

theorem Q4_idem : mulNF (hh q) (Q4 q) (Q4 q) = Q4 q := by
  unfold Q4
  rw [mulNF_sub_left, mulNF_sub_right, mulNF_sub_right, P3_idem q hq h2 h3 h4,
    P3_P4 q hq h2 h3 h4, P4_P3 q hq h2 h3 h4, P4_idem q hq h2 h3 h4]
  abel

theorem Q4_P4 : mulNF (hh q) (Q4 q) (P4 q) = 0 := by
  unfold Q4
  rw [mulNF_sub_left, P3_P4 q hq h2 h3 h4, P4_idem q hq h2 h3 h4, sub_self]

theorem P4_Q4 : mulNF (hh q) (P4 q) (Q4 q) = 0 := by
  unfold Q4
  rw [mulNF_sub_right, P4_P3 q hq h2 h3 h4, P4_idem q hq h2 h3 h4, sub_self]

omit hq h2 h3 h4 in
/-- `P₃ ⊗ 1 = P₄ + Q₄`. -/
theorem P3_split : P3 q = P4 q + Q4 q := by
  unfold Q4; abel

/-! ## Jucys–Murphy eigenvalues -/

/-- `L₂ = σ₀²`, `L₃ = σ₁σ₀²σ₁`, `L₄ = σ₂σ₁σ₀²σ₁σ₂` (palindromes; right multiplication). -/
def L2 : List (Fin 3) := [0, 0]
def L3 : List (Fin 3) := [1, 0, 0, 1]
def L4 : List (Fin 3) := [2, 1, 0, 0, 1, 2]

omit h2 h3 h4 in
theorem jm_P4 : act (hh q) (P4 q) L2 = q ^ 2 • P4 q ∧ act (hh q) (P4 q) L3 = q ^ 4 • P4 q ∧
    act (hh q) (P4 q) L4 = q ^ 6 • P4 q := by
  have e := act_eigen (hh q) q (P4 q) (P4_right q hq)
  exact ⟨e L2, e L3, e L4⟩

omit h2 h3 h4 in
theorem jm_Q4_L2 : act (hh q) (Q4 q) L2 = q ^ 2 • Q4 q := by
  unfold Q4
  rw [act_sub, act_eigen (hh q) q (P4 q) (P4_right q hq),
    act_eigen01 q (P3 q) (P3_right0 q hq) (P3_right1 q hq) L2 (by decide),
    smul_sub]
  rfl

omit h2 h3 h4 in
theorem jm_Q4_L3 : act (hh q) (Q4 q) L3 = q ^ 4 • Q4 q := by
  unfold Q4
  rw [act_sub, act_eigen (hh q) q (P4 q) (P4_right q hq),
    act_eigen01 q (P3 q) (P3_right0 q hq) (P3_right1 q hq) L3 (by decide),
    smul_sub]
  rfl

set_option maxHeartbeats 4000000 in
/-- The one computation: `X₃ L₄ = q⁻² X₃ + (q⁶ − q⁻²)(N₃/N₄) X₄`. -/
theorem X3_L4 : act (hh q) (X3 q) L4 =
    (q⁻¹) ^ 2 • X3 q + ((q ^ 6 - (q⁻¹) ^ 2) * N3 q / N4 q) • X4 q := by
  funext k
  fin_cases k <;>
    simp [L4, act, ms, ms0, ms1, ms2, X3, X4, N3, N4, len, hh] <;> field_simp <;> ring

/-- `L₄` acts by `q⁻²` on the exit path `(1)(2)(3)(3,1)` (content `−1`). -/
theorem jm_Q4_L4 : act (hh q) (Q4 q) L4 = (q⁻¹) ^ 2 • Q4 q := by
  have hN3 : N3 q ≠ 0 := mul_ne_zero h2 h3
  have hN4 : N4 q ≠ 0 := mul_ne_zero (mul_ne_zero h2 h3) h4
  unfold Q4 P3 P4
  rw [act_sub, act_smul, act_smul, X3_L4 q hq h2 h3 h4, act_eigen (hh q) q (X4 q) (X4_right q hq)]
  funext k
  simp only [Pi.sub_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul]
  field_simp
  ring

end QOU.MTower.H4Paths
