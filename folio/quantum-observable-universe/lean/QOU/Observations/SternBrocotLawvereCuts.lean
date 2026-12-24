import QOU.Core.SternBrocotCut

/-!
# Stern–Brocot words and their located Lawvere cuts, as one statement

Formalisation of `prop:stern-brocot-lawvere-cuts`, assembled from the sorry-free lemmas of
`QOU.Core.SternBrocotCut`: the matrix identities over any commutative ring (items 1–3) and,
over `ℚ`, unimodularity, monotone brackets, the Farey width bound and locatedness of the
limit cut.
-/

namespace QOU.AppendixSurreals.SternBrocotLawvereCuts

open QOU.Core.SternBrocotCut QOU.Core.LawvereCut QOU.Core.StagedSurrealLawvereCut

universe u

/-- **`prop:stern-brocot-lawvere-cuts`.** Over every commutative ring `R` and `q ∈ R`:
`R L⁻¹ R = L⁻¹ R L⁻¹`, `R L ≠ L R` (nontrivial `R`), `J² = 1`, `J L J = R`,
`R_q L_q^♮ R_q = L_q^♮ R_q L_q^♮`, `L_q L_q^♮ = q · 1`. For an infinite word `w`, the stage-`N`
node `!![a,b;c,d]` has `a d = b c + 1`, lower brackets `b/d` increase, upper brackets `a/c`
decrease, `a/c − b/d = 1/(c d) ≤ 1/(N + 1)`, and the limit cut is located. -/
theorem stern_brocot_lawvere_cuts :
    (∀ {R : Type u} [CommRing R] (q : R),
      (matR : Matrix (Fin 2) (Fin 2) R) * matLinv * matR = matLinv * matR * matLinv ∧
      (Nontrivial R → (matR : Matrix (Fin 2) (Fin 2) R) * matL ≠ matL * matR) ∧
      (matJ : Matrix (Fin 2) (Fin 2) R) * matJ = 1 ∧
      (matJ : Matrix (Fin 2) (Fin 2) R) * matL * matJ = matR ∧
      matRq q * matLqAdj q * matRq q = matLqAdj q * matRq q * matLqAdj q ∧
      matLq q * matLqAdj q = q • (1 : Matrix (Fin 2) (Fin 2) R)) ∧
    (∀ (w : ℕ → Bool) (N : ℕ),
      (nodeAt w N).a * (nodeAt w N).d = (nodeAt w N).b * (nodeAt w N).c + 1 ∧
      (nodeAt w N).lo ≤ (nodeAt w (N + 1)).lo ∧
      (nodeAt w (N + 1)).hi ≤ (nodeAt w N).hi ∧
      (nodeAt w N).hi - (nodeAt w N).lo = 1 / (((nodeAt w N).c : ℚ) * (nodeAt w N).d) ∧
      (nodeAt w N).hi - (nodeAt w N).lo ≤ 1 / ((N : ℚ) + 1)) ∧
    (∀ w : ℕ → Bool, (limitCut w).Located) := by
  refine ⟨fun q => ⟨braid_relation, fun _ => matR_mul_matL_ne, matJ_mul_matJ, matJ_conj_matL,
      q_braid_relation q, ?_⟩, fun w N => ⟨(nodeAt_good w N).1,
      Node.lo_le_step_lo (nodeAt_good w N) (w N), Node.step_hi_le_hi (nodeAt_good w N) (w N),
      Node.hi_sub_lo (nodeAt_good w N), ?_⟩, limitCut_located⟩
  · rw [matLq_mul_matLqAdj]
    ext i j; fin_cases i <;> fin_cases j <;> simp
  · rw [Node.hi_sub_lo (nodeAt_good w N)]
    have h' : ((N : ℚ) + 1) ≤ ((nodeAt w N).c : ℚ) * (nodeAt w N).d := by
      exact_mod_cast nodeAt_cd_prod w N
    exact one_div_le_one_div_of_le (by positivity) h'

end QOU.AppendixSurreals.SternBrocotLawvereCuts
