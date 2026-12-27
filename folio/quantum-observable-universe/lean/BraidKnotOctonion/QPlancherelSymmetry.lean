import BraidKnotOctonion.QPlancherelProcess
import BraidKnotOctonion.MolienBalancedForm
import HeckeTemperleyLieb.PlancherelWeightBar
import HeckeTemperleyLieb.SeminormalCharacterConnector

/-!
# The q-Plancherel measure: conjugation symmetry and the balanced form

Let `R` be a commutative ring, `q` a unit of `R`, and let every `{n}_q = 1 + q + ⋯ + q^{n-1}`, `n ≥ 1`,
be a unit. For a Young diagram `λ` with `n` boxes let `M_{n,q}(λ) = q^{b(λ)} dim λ / ∏_{□ ∈ λ} {h(□)}_q`
be the q-Plancherel measure (`QOU.QPlancherelProcess.qPlancherel`).

* `qPlancherel_inv_transpose`: `M_{n,q⁻¹}(λ') = M_{n,q}(λ)`, `λ'` the conjugate diagram.
* `qPlancherel_sq_mul`: `M_{n,q²}(λ) · ∏ [h(□)]_q = dim λ · q^{-κ(λ)}`, where `κ(λ)` is the sum of
  the contents `j - i` and `[k]_q = q^{k-1} + q^{k-3} + ⋯ + q^{1-k}`.
* `qPlancherel_sq_mul_qFact`: with `dim_q λ = [n]_q! / ∏ [h(□)]_q`, this reads
  `[n]_q! · M_{n,q²}(λ) = dim λ · q^{-κ(λ)} · dim_q λ`: the measure is the fake-degree weight.

Both come from two facts about hooks, valid for every diagram: conjugation preserves hook lengths, and
`∑ h(□) = b(λ) + b(λ') + n` (`sum_hookLength_eq`), with `κ(λ) = b(λ') - b(λ)`.
-/

set_option autoImplicit false

namespace QOU.QPlancherelSymmetry

open Finset QOU.SchurWeyl QOU.QPlancherelProcess QOU.Mathlib
open QOU.QBeta.WenzlWeight (nPart content)

/-! ### Conjugate diagrams -/

theorem nPart_transpose (μ : YoungDiagram) : nPart μ.transpose = ∑ x ∈ μ.cells, x.2 := by
  refine Finset.sum_nbij' Prod.swap Prod.swap ?_ ?_ (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)
  all_goals
    intro c hc
    simpa [YoungDiagram.mem_cells, YoungDiagram.mem_transpose] using hc

/-- `κ(λ) = b(λ') - b(λ)`. -/
theorem contentSum_eq (μ : YoungDiagram) :
    molienContentSum μ = (nPart μ.transpose : ℤ) - nPart μ := by
  rw [nPart_transpose, molienContentSum, nPart]
  simp only [content, Finset.sum_sub_distrib, Nat.cast_sum]

/-- `∑ h(□) = b(λ) + b(λ') + n`. -/
theorem sum_hookLength_eq (μ : YoungDiagram) :
    ∑ x ∈ μ.cells, hookLength μ x = nPart μ + nPart μ.transpose + μ.cells.card := by
  have h := sum_hook_eq μ
  rw [contentSum_eq, ← Finset.sum_congr rfl fun x hx => hookLength_eq_hook hx] at h
  omega

/-- Conjugate diagrams have the same number of standard tableaux. -/
theorem numStandardYoungTableaux_transpose (μ : YoungDiagram) :
    numStandardYoungTableaux μ.transpose = numStandardYoungTableaux μ := by
  have key : ∀ ν : YoungDiagram,
      numStandardYoungTableaux ν ≤ numStandardYoungTableaux ν.transpose := fun ν => by
    rw [numStandardYoungTableaux_eq_natCard, numStandardYoungTableaux_eq_natCard]
    refine Nat.card_le_card_of_injective QOU.BraidKnot.SeminormalCharacterConnector.transpose fun S T h => ?_
    refine StandardYoungTableau.encode_injective (funext fun c => Fin.ext ?_)
    exact congrArg (fun U => StandardYoungTableau.entry U c.1.2 c.1.1) h
  refine le_antisymm ?_ (key μ)
  simpa using key μ.transpose

/-! ### Balanced and unbalanced q-integers -/

variable {R : Type*} [CommRing R]

/-- `u^{k-1} [k] = {k}_{q}`, for `q = u²` and `v = u⁻¹`. -/
theorem pow_mul_qInt {u v : R} (h : u * v = 1) (k : ℕ) :
    u ^ (k - 1) * PlancherelWeightBar.qInt u v k = qnum (u ^ 2) k := by
  rw [PlancherelWeightBar.qInt, qnum, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le (Nat.le_sub_one_of_lt (mem_range.mp hi))
  rw [hm, Nat.add_sub_cancel_left, pow_add]
  calc u ^ i * u ^ m * (u ^ i * v ^ m) = u ^ i * u ^ i * (u * v) ^ m := by rw [mul_pow]; ring
    _ = (u ^ 2) ^ i := by rw [h, one_pow, mul_one, ← pow_add, ← pow_mul]; congr 1; omega

/-- `q^{k-1} {k}_{q⁻¹} = {k}_q`. -/
theorem pow_mul_qnum_inv {q p : R} (h : q * p = 1) (k : ℕ) :
    q ^ (k - 1) * qnum p k = qnum q k := by
  rw [qnum, qnum, mul_sum, ← sum_range_reflect]
  refine sum_congr rfl fun i hi => ?_
  have hk : k - 1 = i + (k - 1 - i) := by have := mem_range.mp hi; omega
  calc q ^ (k - 1) * p ^ (k - 1 - i) = q ^ i * (q * p) ^ (k - 1 - i) := by
        rw [mul_pow, ← mul_assoc, ← pow_add, ← hk]
    _ = q ^ i := by rw [h, one_pow, mul_one]

/-- `∏ u^{h(□)-1} = u^{b(λ) + b(λ')}`. -/
theorem prod_pow_hook (u : R) (μ : YoungDiagram) :
    ∏ c ∈ μ.cells, u ^ (hookLength μ c - 1) = u ^ (nPart μ + nPart μ.transpose) := by
  rw [prod_pow_eq_pow_sum]
  congr 1
  have h1 := sum_hookLength_eq μ
  have h2 : ∑ x ∈ μ.cells, (hookLength μ x - 1) + μ.cells.card = ∑ x ∈ μ.cells, hookLength μ x := by
    rw [card_eq_sum_ones, ← sum_add_distrib]
    exact sum_congr rfl fun x hx => Nat.sub_add_cancel (hookLength_pos hx)
  omega

theorem hookProd_sq {u v : R} (h : u * v = 1) (μ : YoungDiagram) :
    u ^ (nPart μ + nPart μ.transpose) * PlancherelWeightBar.hookProd u v μ
      = hookProd (u ^ 2) μ := by
  rw [← prod_pow_hook, PlancherelWeightBar.hookProd, hookProd, ← prod_mul_distrib]
  exact prod_congr rfl fun c _ => pow_mul_qInt h _

theorem hookProd_transpose (q : R) (μ : YoungDiagram) :
    hookProd q μ.transpose = hookProd q μ := by
  refine Finset.prod_nbij' Prod.swap Prod.swap ?_ ?_ (fun _ _ => rfl) (fun _ _ => rfl) ?_
  · intro c hc; simpa [YoungDiagram.mem_cells, YoungDiagram.mem_transpose] using hc
  · intro c hc; simpa [YoungDiagram.mem_cells, YoungDiagram.mem_transpose] using hc
  · intro c hc
    have hc' : c.swap ∈ μ := by
      simpa [YoungDiagram.mem_cells, YoungDiagram.mem_transpose] using hc
    rw [← hookLength_transpose μ c.swap hc', Prod.swap_swap]

theorem hookProd_inv {q p : R} (h : q * p = 1) (μ : YoungDiagram) :
    q ^ (nPart μ + nPart μ.transpose) * hookProd p μ = hookProd q μ := by
  rw [← prod_pow_hook, hookProd, hookProd, ← prod_mul_distrib]
  exact prod_congr rfl fun c _ => pow_mul_qnum_inv h _

/-! ### The two identities -/

/-- **Conjugation symmetry**: `M_{n,q⁻¹}(λ') = M_{n,q}(λ)`. -/
theorem qPlancherel_inv_transpose (q : Rˣ) (hq : ∀ n, 0 < n → IsUnit (qnum (q : R) n))
    (μ : YoungDiagram) :
    qPlancherel ((q⁻¹ : Rˣ) : R) μ.transpose = qPlancherel (q : R) μ := by
  have hi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hq' : ∀ n, 0 < n → IsUnit (qnum ((q⁻¹ : Rˣ) : R) n) := fun n hn =>
    isUnit_of_mul_isUnit_right (pow_mul_qnum_inv hi n ▸ hq n hn)
  rw [qPlancherel_eq hq', qPlancherel_eq hq, numStandardYoungTableaux_transpose,
    hookProd_transpose]
  have e1 := Ring.mul_inverse_cancel _ (isUnit_hookProd hq' μ)
  have e2 := Ring.mul_inverse_cancel _ (isUnit_hookProd hq μ)
  have e3 := hookProd_inv hi μ
  have e4 : (q : R) ^ nPart μ.transpose * ((q⁻¹ : Rˣ) : R) ^ nPart μ.transpose = 1 := by
    rw [← mul_pow, hi, one_pow]
  congr 1
  refine (isUnit_hookProd hq μ).mul_left_cancel ?_
  calc _ = (q : R) ^ nPart μ * ((q : R) ^ nPart μ.transpose * ((q⁻¹ : Rˣ) : R) ^ nPart μ.transpose)
        * (hookProd ((q⁻¹ : Rˣ) : R) μ * Ring.inverse (hookProd ((q⁻¹ : Rˣ) : R) μ)) := by
        rw [← e3, pow_add]; ring
    _ = _ := by rw [e4, e1]; linear_combination (-(q : R) ^ nPart μ) * e2

/-- **The balanced form**: `M_{n,q²}(λ) · ∏ [h(□)]_q = dim λ · q^{-κ(λ)}`. -/
theorem qPlancherel_sq_mul (q : Rˣ) (hq : ∀ n, 0 < n → IsUnit (qnum ((q : R) ^ 2) n))
    (μ : YoungDiagram) :
    qPlancherel ((q : R) ^ 2) μ * PlancherelWeightBar.hookProd (q : R) ((q⁻¹ : Rˣ) : R) μ
      = (numStandardYoungTableaux μ : R) * ((q ^ (-molienContentSum μ) : Rˣ) : R) := by
  have hi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have e2 := Ring.mul_inverse_cancel _ (isUnit_hookProd hq μ)
  have e3 := hookProd_sq hi μ
  have e5 : (q : R) ^ (nPart μ + nPart μ.transpose) * ((q ^ (-molienContentSum μ) : Rˣ) : R)
      = ((q : R) ^ 2) ^ nPart μ := by
    rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add, contentSum_eq,
      ← pow_mul, ← Units.val_pow_eq_pow_val, ← zpow_natCast]
    congr 2; push_cast; ring
  rw [qPlancherel_eq hq]
  refine ((q ^ (nPart μ + nPart μ.transpose)).isUnit).mul_left_cancel ?_
  rw [Units.val_pow_eq_pow_val]
  linear_combination ((q : R) ^ 2) ^ nPart μ * Ring.inverse (hookProd ((q : R) ^ 2) μ)
      * (numStandardYoungTableaux μ : R) * e3 + ((q : R) ^ 2) ^ nPart μ
      * (numStandardYoungTableaux μ : R) * e2 - (numStandardYoungTableaux μ : R) * e5

/-- **The q-Plancherel measure is the fake-degree weight**: if `[n]_q! = dim_q λ · ∏ [h(□)]_q`, then
`[n]_q! · M_{n,q²}(λ) = dim λ · q^{-κ(λ)} · dim_q λ`. -/
theorem qPlancherel_sq_mul_qFact (q : Rˣ) (hq : ∀ n, 0 < n → IsUnit (qnum ((q : R) ^ 2) n))
    (μ : YoungDiagram) (dimq : R)
    (hd : PlancherelWeightBar.qFact (q : R) ((q⁻¹ : Rˣ) : R) μ.cells.card
      = dimq * PlancherelWeightBar.hookProd (q : R) ((q⁻¹ : Rˣ) : R) μ) :
    PlancherelWeightBar.qFact (q : R) ((q⁻¹ : Rˣ) : R) μ.cells.card * qPlancherel ((q : R) ^ 2) μ
      = (numStandardYoungTableaux μ : R) * ((q ^ (-molienContentSum μ) : Rˣ) : R) * dimq := by
  rw [hd]
  linear_combination dimq * qPlancherel_sq_mul q hq μ

/-- **The q-Plancherel measure: conjugation, fake-degree form, total mass.** For a unit `q`:

1. if every `{k}_q` is a unit, then `M_{n,q⁻¹}(λ') = M_{n,q}(λ)`;
2. if every `{k}_{q²}` is a unit, then `[n]_q! · M_{n,q²}(λ) = dim λ · q^{-κ(λ)} · dim_q λ`, with
   `dim_q λ = [n]_q! / ∏ [h(□)]_q`;
3. if every `{k}_q` is a unit, then `∑_{λ ⊢ n} M_{n,q}(λ) = 1`. -/
theorem qPlancherel_identities (q : Rˣ) :
    ((∀ k, 0 < k → IsUnit (qnum (q : R) k)) → ∀ μ : YoungDiagram,
      qPlancherel ((q⁻¹ : Rˣ) : R) μ.transpose = qPlancherel (q : R) μ) ∧
    ((∀ k, 0 < k → IsUnit (qnum ((q : R) ^ 2) k)) → ∀ μ : YoungDiagram,
      IsUnit (PlancherelWeightBar.hookProd (q : R) ((q⁻¹ : Rˣ) : R) μ) ∧
      PlancherelWeightBar.qFact (q : R) ((q⁻¹ : Rˣ) : R) μ.cells.card * qPlancherel ((q : R) ^ 2) μ
        = (numStandardYoungTableaux μ : R) * ((q ^ (-molienContentSum μ) : Rˣ) : R)
          * (PlancherelWeightBar.qFact (q : R) ((q⁻¹ : Rˣ) : R) μ.cells.card
            * Ring.inverse (PlancherelWeightBar.hookProd (q : R) ((q⁻¹ : Rˣ) : R) μ))) ∧
    ((∀ k, 0 < k → IsUnit (qnum (q : R) k)) → ∀ n : ℕ,
      ∑ μ : Level n, qPlancherel (q : R) μ.1 = 1) := by
  refine ⟨fun hq μ => qPlancherel_inv_transpose q hq μ, fun hq μ => ?_,
    fun hq n => (feray_meliot_proposition_2_1 hq n).2.2⟩
  have hu : IsUnit (PlancherelWeightBar.hookProd (q : R) ((q⁻¹ : Rˣ) : R) μ) :=
    isUnit_of_mul_isUnit_right (hookProd_sq q.mul_inv μ ▸ isUnit_hookProd hq μ)
  refine ⟨hu, qPlancherel_sq_mul_qFact q hq μ _ ?_⟩
  rw [mul_assoc, Ring.inverse_mul_cancel _ hu, mul_one]

end QOU.QPlancherelSymmetry
