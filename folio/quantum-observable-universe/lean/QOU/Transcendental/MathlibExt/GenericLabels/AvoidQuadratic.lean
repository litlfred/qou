import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# A vector where countably many quadratic forms do not vanish

Archimedean step: T1 exists_quadratic_ne_zero
-/

set_option autoImplicit false

namespace MathlibExt.GenericLabels

open Set

variable {K : Type*} [NontriviallyNormedField K] [CompleteSpace K]

/-- **Countably many quadratic forms in two variables, none of them the zero form, have a common point in every nonempty open set where none
of them vanishes.** -/
theorem exists_quadratic_ne_zero {ι : Type*} [Countable ι] (q : ι → Fin 3 → K) (hq : ∀ i, q i ≠ 0) {O : Set (Fin 2 → K)} (hO : IsOpen O)
    (hne : O.Nonempty) : ∃ v ∈ O, ∀ i, q i 0 * v 0 ^ 2 + q i 1 * (v 0 * v 1) + q i 2 * v 1 ^ 2 ≠ 0 := by
  let F : ι → (Fin 2 → K) → K := fun i v => q i 0 * v 0 ^ 2 + q i 1 * (v 0 * v 1) + q i 2 * v 1 ^ 2
  have hF : ∀ i, Continuous (F i) := fun i => by fun_prop
  have hop : ∀ i, IsOpen {v | F i v ≠ 0} := fun i => isOpen_ne_fun (hF i) continuous_const
  have hw : ∀ i, ∃ w, F i w ≠ 0 := fun i => by
    by_contra h
    push_neg at h
    have h0 := h ![1, 0]
    have h1 := h ![0, 1]
    have h2 := h ![1, 1]
    simp only [F, Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1 h2
    refine hq i (funext fun j => ?_)
    fin_cases j
    · show q i 0 = 0; linear_combination h0
    · show q i 1 = 0; linear_combination h2 - h0 - h1
    · show q i 2 = 0; linear_combination h1
  have hd : ∀ i, Dense {v | F i v ≠ 0} := fun i => by
    obtain ⟨w, hw⟩ := hw i
    refine dense_iff_inter_open.2 fun U hU ⟨u, hu⟩ => ?_
    let b := 2 * q i 0 * (u 0 * w 0) + q i 1 * (u 0 * w 1 + u 1 * w 0) + 2 * q i 2 * (u 1 * w 1)
    let P : Polynomial K := Polynomial.C (F i w) * Polynomial.X ^ 2 + Polynomial.C b * Polynomial.X + Polynomial.C (F i u)
    have hP : P ≠ 0 := fun h => hw (by
      have := congrArg (fun p => Polynomial.coeff p 2) h
      simpa [P, Polynomial.coeff_X, Polynomial.coeff_C] using this)
    have hev : ∀ t : K, P.eval t = F i (u + t • w) := fun t => by
      simp only [P, F, b, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, Pi.add_apply,
        Pi.smul_apply, smul_eq_mul]
      ring
    have hc : Continuous fun t : K => u + t • w := by fun_prop
    have hn : (fun t : K => u + t • w) ⁻¹' U ∈ nhds (0 : K) := (hU.preimage hc).mem_nhds (by simpa using hu)
    have hinf : ((fun t : K => u + t • w) ⁻¹' U).Infinite := infinite_of_mem_nhds 0 hn
    obtain ⟨t, ht, ht'⟩ := hinf.exists_notMem_finite (Polynomial.finite_setOf_isRoot hP)
    refine ⟨u + t • w, ht, fun h => ht' ?_⟩
    show P.eval t = 0
    rw [hev]
    exact h
  have := dense_iInter_of_isOpen hop hd
  obtain ⟨v, hv, h⟩ := dense_iff_inter_open.1 this O hO hne
  exact ⟨v, hv, fun i => mem_iInter.1 h i⟩

end MathlibExt.GenericLabels
