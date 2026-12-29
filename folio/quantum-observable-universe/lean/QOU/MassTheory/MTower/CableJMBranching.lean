/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# The Jucys–Murphy branching step, ring-first

`CableJMSpectrumStep` gives the local facts about the intertwiner. This file packages them
as one step of the branching recursion, with Lagrange components in place of eigenspaces.

* `lagPoly r i = ∏_{j ≠ i} (r_i − r_j)⁻¹ (X − r_j)`, over any commutative ring whose node
  differences are units (`Ring.inverse`); `eval_lagPoly`, `sum_lagPoly` (`Σ ℓ_i = 1`).
* `eigen_lag`, `sum_lag`, `lag_mul_lag`: if `nodal(L) f = 0`, the components `ℓ_i(L) f` are
  `L`-eigenvectors with eigenvalue `r_i`, add up to `f`, and `ℓ_j(L)` acts on them by `δ_ij`.
* `step_nodal`: on the `α`-component `e = ℓ_a(L) f` of a corner `f` (commuting with `s`,
  `L`, `L'`), the next element `L' = s L s` is killed by the old nodes together with
  `q^{±2} α`.
* `step_diag_zero`: the component of `e` on which `L' = α` is zero.

So `e` splits by `L'` into components at the old nodes other than `α`, and at `q^{±2} α`.
For contents: the addable contents of the smaller shape other than `c`, and `c ± 1`.

Units are given as `x * y = 1` or `IsUnit`; no division, no matrices.

-- Ref: [okounkov-vershik1996] A. Okounkov, A. Vershik, Selecta Math. 2 (1996) 581–605.
-/
import QOU.MassTheory.MTower.CableJMSpectrumStep
import MathlibExt.LagrangeCoeffSum

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

namespace QOU.MassTheory.MTower.CableJMBranching
open Polynomial Finset QOU.MassTheory.MTower.CableJMSpectrumStep
open QOU.MassTheory.MTower.CableIntertwinerUnits

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]
variable (r : ι → R)

/-- The nodal polynomial `∏_j (X − r_j)`. -/
noncomputable def nodal : R[X] := ∏ j, (X - C (r j))

/-- The Lagrange basis polynomial at node `i`, division-free via `Ring.inverse`. -/
noncomputable def lagPoly (i : ι) : R[X] :=
  ∏ j ∈ univ.erase i, (C (Ring.inverse (r i - r j)) * (X - C (r j)))

variable {r} in
theorem natDegree_lagPoly_le (i : ι) : (lagPoly r i).natDegree ≤ Fintype.card ι - 1 := by
  unfold lagPoly
  refine (natDegree_prod_le (univ.erase i) _).trans ?_
  calc ∑ j ∈ univ.erase i, (C (Ring.inverse (r i - r j)) * (X - C (r j))).natDegree
      ≤ ∑ j ∈ univ.erase i, 1 := by
        refine Finset.sum_le_sum fun j _ => ?_
        exact (natDegree_C_mul_le (Ring.inverse (r i - r j)) (X - C (r j))).trans
          (natDegree_X_sub_C_le (r j))
    _ = Fintype.card ι - 1 := by
      rw [Finset.sum_const, smul_eq_mul, mul_one, Finset.card_erase_of_mem (mem_univ _), card_univ]

variable {r}
variable (hsep : ∀ i j, i ≠ j → IsUnit (r i - r j))
include hsep

theorem eval_lagPoly (i k : ι) : (lagPoly r i).eval (r k) = if k = i then 1 else 0 := by
  unfold lagPoly
  rw [eval_prod]
  split_ifs with hki
  · subst hki
    refine Finset.prod_eq_one fun j hj => ?_
    have hne : k ≠ j := fun h => (Finset.mem_erase.1 hj).1 (h.symm)
    simp [Ring.inverse_mul_cancel _ (hsep k j hne)]
  · refine Finset.prod_eq_zero (i := k) (Finset.mem_erase.2 ⟨hki, Finset.mem_univ _⟩) ?_
    simp

theorem sum_lagPoly [Nonempty ι] : ∑ i, lagPoly r i = 1 := by
  have hcard : 0 < Fintype.card ι := Fintype.card_pos
  have hdeg : (∑ i, lagPoly r i - 1).natDegree ≤ Fintype.card ι - 1 := by
    refine (natDegree_sub_le _ _).trans (max_le ?_ (by simp))
    exact natDegree_sum_le_of_forall_le _ _ fun i _ => natDegree_lagPoly_le i
  have h0 := LagrangeCoeffSum.eq_zero_of_eval_eq_zero_of_isUnit_sub (s := univ) (v := r)
    (fun i _ j _ hij => hsep i j hij) (f := ∑ i, lagPoly r i - 1) ?_ ?_
  · exact sub_eq_zero.1 h0
  · rw [card_univ]
    refine (degree_le_natDegree).trans_lt ?_
    exact_mod_cast (by omega : (∑ i, lagPoly r i - 1).natDegree < Fintype.card ι)
  · intro k _
    rw [eval_sub, eval_finset_sum, eval_one]
    simp [eval_lagPoly hsep]


omit hsep in
theorem lagPoly_mul_X_sub (i : ι) :
    (X - C (r i)) * lagPoly r i = C (∏ j ∈ univ.erase i, Ring.inverse (r i - r j)) * nodal r := by
  unfold lagPoly nodal
  rw [Finset.prod_mul_distrib, ← Finset.mul_prod_erase univ (fun j => X - C (r j)) (mem_univ i),
    map_prod]
  ring

theorem nodal_divByMonic_eval (i : ι) :
    IsUnit ((nodal r /ₘ (X - C (r i))).eval (r i)) := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact isUnit_of_subsingleton _
  have : nodal r /ₘ (X - C (r i)) = ∏ j ∈ univ.erase i, (X - C (r j)) := by
    unfold nodal
    rw [← Finset.mul_prod_erase univ (fun j => X - C (r j)) (mem_univ i)]
    exact mul_divByMonic_cancel_left _ (monic_X_sub_C _)
  rw [this, eval_prod]
  refine Finset.prod_induction _ IsUnit (fun a b ha hb => ha.mul hb) isUnit_one fun j hj => ?_
  simpa using hsep i j (fun h => (Finset.mem_erase.1 hj).1 h.symm)

section Split

variable {B : Type*} [Ring B] [Algebra R B] {L f : B} (hQ : aeval L (nodal r) * f = 0)
include hQ

omit hsep in
/-- The Lagrange components `P_i = ℓ_i(L) f`. -/
theorem eigen_lag (i : ι) : L * (aeval L (lagPoly r i) * f) = r i • (aeval L (lagPoly r i) * f) := by
  have h1 : (L - r i • 1) * (aeval L (lagPoly r i) * f) = 0 := by
    have := congrArg (fun p => aeval L p * f) (lagPoly_mul_X_sub (r := r) i)
    simp only [map_mul, map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one] at this
    rw [← mul_assoc, this, mul_assoc, smul_mul_assoc, one_mul, hQ, smul_zero]
  rw [sub_mul, smul_mul_assoc, one_mul, sub_eq_zero] at h1
  exact h1

omit hQ in
/-- The components add up to `f`. -/
theorem sum_lag [Nonempty ι] : ∑ i, aeval L (lagPoly r i) * f = f := by
  rw [← Finset.sum_mul, ← map_sum, sum_lagPoly hsep, map_one, one_mul]

/-- `ℓ_j(L)` acts on the component `P_i` by `δ_ij`. -/
theorem lag_mul_lag (i j : ι) :
    aeval L (lagPoly r j) * (aeval L (lagPoly r i) * f)
      = (if i = j then (1 : R) else 0) • (aeval L (lagPoly r i) * f) := by
  rw [aeval_mul_of_eigen (eigen_lag hQ i), eval_lagPoly hsep]

end Split


section Step

variable {B : Type*} [Ring B] [Algebra R B]
variable {q qi : R} (hq : q * qi = 1) {s L L' f : B}
variable (hquad : s * s = (q - qi) • s + 1) (hL' : L' = s * L * s) (hc : L * L' = L' * L)
variable (hsf : s * f = f * s) (hLf : L * f = f * L) (hL'f : L' * f = f * L')
variable (hQ : aeval L (nodal r) * f = 0)

omit hsep in
theorem commute_aeval {X a : B} (h : X * a = a * X) (P : R[X]) : X * aeval a P = aeval a P * X :=
  intertwine_aeval h P

/-- The extended node family: the old nodes and `q^{±2} α`. -/
noncomputable def ext (r : ι → R) (q qi α : R) : ι ⊕ Fin 2 → R :=
  Sum.elim r ![q ^ 2 * α, qi ^ 2 * α]

omit [DecidableEq ι] hsep in
theorem nodal_ext (α : R) :
    nodal (ext r q qi α) = nodal r * ((X - C (q ^ 2 * α)) * (X - C (qi ^ 2 * α))) := by
  unfold nodal ext
  rw [Fintype.prod_sum_type]
  simp [Fin.prod_univ_two]

include hq hquad hL' hc hsf hLf hL'f hQ

omit hsep in
/-- **One branching step.** On the `α`-component `e = ℓ_a(L) f` of the corner, the next
Jucys–Murphy element `L'` is killed by the nodal polynomial of the old nodes together with
`q^{±2} α`. -/
theorem step_nodal (a : ι) :
    aeval L' (nodal (ext r q qi (r a))) * (aeval L (lagPoly r a) * f) = 0 := by
  set α := r a
  set e := aeval L (lagPoly r a) * f
  set ℓ := aeval L (lagPoly r a)
  have hLe : L * e = α • e := eigen_lag hQ a
  have hℓL' : ℓ * L' = L' * ℓ := (commute_aeval hc.symm _).symm
  have hℓQ : ℓ * aeval L' (nodal r) = aeval L' (nodal r) * ℓ := by
    have := commute_aeval (X := ℓ) (a := L') hℓL' (nodal r); exact this
  have hΦf : f * phi (q - qi) s L L' = phi (q - qi) s L L' * f := by
    unfold phi
    simp only [mul_add, add_mul, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, ← mul_assoc,
      ← hsf]
    simp only [mul_assoc, hLf, hL'f]
  have hsb := spectrum_bound hq hquad hL' hc hΦf hQ
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have hLL'e : L * (L' * e) = α • (L' * e) := by rw [← mul_assoc, hc, mul_assoc, hLe, mul_smul_comm]
  have hD : (L - q ^ 2 • L') * (L - qi ^ 2 • L') * e
      = (L' - (q ^ 2 * α) • 1) * (L' - (qi ^ 2 * α) • 1) * e := by
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_assoc, one_mul, mul_one,
      hLe, smul_smul, hc, smul_sub]
    match_scalars <;> first | ring1 | linear_combination hq2 | linear_combination -hq2 | linear_combination α * hq2 | linear_combination (-α) * hq2 | linear_combination α ^ 2 * hq2 | linear_combination (-α ^ 2) * hq2
  have cL : Commute ℓ L := (commute_aeval (X := L) (a := L) rfl _).symm
  have cL' : Commute ℓ L' := hℓL'
  have cD : Commute ℓ ((L - q ^ 2 • L') * (L - qi ^ 2 • L')) :=
    (cL.sub_right (cL'.smul_right _)).mul_right (cL.sub_right (cL'.smul_right _))
  rw [nodal_ext, map_mul, map_mul, map_sub, map_sub, aeval_X, aeval_C, aeval_C,
    Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, mul_assoc, ← hD]
  calc aeval L' (nodal r) * ((L - q ^ 2 • L') * (L - qi ^ 2 • L') * e)
      = aeval L' (nodal r) * (((L - q ^ 2 • L') * (L - qi ^ 2 • L')) * ℓ) * f := by
        simp only [e, ℓ, mul_assoc]
    _ = ℓ * (aeval L' (nodal r) * ((L - q ^ 2 • L') * (L - qi ^ 2 • L')) * f) := by
        rw [← cD.eq, ← mul_assoc, ← hℓQ]; simp only [mul_assoc]
    _ = 0 := by rw [hsb, mul_zero]

omit [DecidableEq ι] hsep hq hquad hL' hc hsf hLf hL'f hQ in
theorem nodal_isRoot (a : ι) : (nodal r).IsRoot (r a) := by
  unfold nodal
  rw [IsRoot, eval_prod]
  exact Finset.prod_eq_zero (mem_univ a) (by simp)

/-- **The diagonal node drops in the branching step.** With `f` idempotent and `α`, `q − q⁻¹`
units, the component of `ℓ_a(L) f` on which `L' = α` is zero. -/
theorem step_diag_zero (hff : f * f = f) (a : ι)
    {ai hi : R} (hai : r a * ai = 1) (hhi : (q - qi) * hi = 1) :
    aeval L' (lagPoly (ext r q qi (r a)) (Sum.inl a)) * (aeval L (lagPoly r a) * f) = 0 := by
  set e := aeval L (lagPoly r a) * f
  set ε := aeval L' (lagPoly (ext r q qi (r a)) (Sum.inl a)) * e
  have hQ' := step_nodal hq hquad hL' hc hsf hLf hL'f hQ a
  have hα' : L' * ε = r a • ε := by
    have := eigen_lag hQ' (Sum.inl a); simpa [ext, ε, e] using this
  have hLe : L * e = r a • e := eigen_lag hQ a
  have hα : L * ε = r a • ε := by
    have hcm := commute_aeval (X := L) (a := L') hc (lagPoly (ext r q qi (r a)) (Sum.inl a))
    simp only [ε]; rw [← mul_assoc, hcm, mul_assoc, hLe, mul_smul_comm]
  have hfe : f * e = e := by
    have hcm := commute_aeval (X := f) (a := L) hLf.symm (lagPoly r a)
    simp only [e]; rw [← mul_assoc, hcm, mul_assoc, hff]
  have hfε : f * ε = ε := by
    have hcm := commute_aeval (X := f) (a := L') hL'f.symm (lagPoly (ext r q qi (r a)) (Sum.inl a))
    simp only [ε]; rw [← mul_assoc, hcm, mul_assoc, hfe]
  obtain ⟨u, hu⟩ := (nodal_divByMonic_eval hsep a).exists_right_inv
  exact eq_zero_of_diag hquad hL' hsf hfε hQ (nodal_isRoot a) hu hα hα' hai hhi

end Step

end QOU.MassTheory.MTower.CableJMBranching
