import BraidKnotOctonion.QuantumSl2Irreps

/-!
# `U_q(sl₂)` Clebsch–Gordan: the general CG matrix and the case `j = 2` (brute force)

Split from `QuantumSl2Irreps.lean` so the slow `j = 2` case split (≈ 25 min) does not rebuild with
the core file. The general-`j` proof is `QuantumSl2CGGeneral.lean`.

No `sorry`, no axiom.
-/

namespace QOU.Mass.QuantumSl2

open Matrix MathlibExt.Electrical.Ladder
open scoped Kronecker

variable {𝕜 : Type*} [Field 𝕜]

/-! ### S4 — the general Clebsch–Gordan intertwiner `V_{j+1} ⊕ V_{j−1} → V_j ⊗ V₁` (`j = n+1`)

Columns (derived from the `F`-strings, pre-registered): `v_m ↦ v_m⊗u₀ + q^{m−1−j} v_{m−1}⊗u₁`,
`v'_m ↦ [m+1] v_{m+1}⊗u₀ − q^{m+1}[j−m] v_m⊗u₁`. Intertwining is proved here for `j = 2`
(`cgj_intertwines_two`); `j = 1` is S2 (`cg11`, up to the sign of the singlet column). General `j`
(intertwining and invertibility) is OPEN: the case split grows with `j`, so a symbolic proof over
`Fin (n+2) × Fin 2` is the next step. -/

section S4

variable (q : 𝕜)

/-- The general CG matrix, `j = n + 1`. -/
noncomputable def cgj (n : ℕ) : Matrix (Fin (n + 2) × Fin 2) (Fin (n + 3) ⊕ Fin (n + 1)) 𝕜 :=
  fun p c =>
    match c with
    | Sum.inl m =>
        if p.2 = 0 then (if (p.1 : ℕ) = m then 1 else 0)
        else (if (p.1 : ℕ) + 1 = m then q⁻¹ ^ (n + 2 - (m : ℕ)) else 0)
    | Sum.inr m =>
        if p.2 = 0 then (if (p.1 : ℕ) = m + 1 then qIntBal q ((m : ℕ) + 1) else 0)
        else (if (p.1 : ℕ) = m then -(q ^ ((m : ℕ) + 1) * qIntBal q (n + 1 - m)) else 0)

variable (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0)

/-- Tensor and target for `j = n + 1`. -/
noncomputable abbrev Tj (n : ℕ) := Rep.tensor hq (irrep q hq hq1 (n + 1)) (irrep q hq hq1 1)
noncomputable abbrev Sj (n : ℕ) := Rep.dsum (irrep q hq hq1 (n + 2)) (irrep q hq hq1 n)

set_option maxHeartbeats 4000000 in
/-- **S4, `j = 2`.** `V₂ ⊗ V₁ ≅ V₃ ⊕ V₁` (intertwining of all four generators). -/
theorem cgj_intertwines_two :
    (Tj q hq hq1 1).E * cgj q 1 = cgj q 1 * (Sj q hq hq1 1).E ∧
    (Tj q hq hq1 1).F * cgj q 1 = cgj q 1 * (Sj q hq hq1 1).F ∧
    (Tj q hq hq1 1).Kp * cgj q 1 = cgj q 1 * (Sj q hq hq1 1).Kp ∧
    (Tj q hq hq1 1).Km * cgj q 1 = cgj q 1 * (Sj q hq hq1 1).Km := by
  have h1 : qIntBal q 1 = 1 := by simp [qIntBal, hq1]
  have h2 : qIntBal q 2 = q + q⁻¹ := qIntBal_two q hq hq1
  have h3 : qIntBal q 3 = (q + q⁻¹) * (q + q⁻¹) - 1 := by
    rw [qIntBal_three_term q hq hq1 1, h2, h1]; ring
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · ext ⟨a, b⟩ c
    rcases c with c | c <;> fin_cases a <;> fin_cases b <;> fin_cases c <;>
      simp [Rep.tensor, Rep.dsum, irrep, irrepE, irrepF, irrepKp, irrepKm, cgj, mul_apply,
        Fintype.sum_prod_type, Fin.sum_univ_succ, kroneckerMap_apply, diagonal_apply,
        one_apply, h1, h2, h3] <;> (try field_simp) <;> (try ring1) <;>
      (try simp [Finset.filter_singleton, Fin.ext_iff])

end S4

end QOU.Mass.QuantumSl2
