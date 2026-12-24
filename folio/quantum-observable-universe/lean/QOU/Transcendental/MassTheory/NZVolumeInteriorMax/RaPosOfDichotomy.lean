import QOU.Transcendental.MassTheory.NZVolumeInteriorMax.RaBetaBorderFormulas
import QOU.Transcendental.MassTheory.NZVolumeCritical
import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsNzSolutionOfInteriorMax
import QOU.MassTheory.RaLAngleStructure
import QOU.MassTheory.TetraplecticNahmQuadraticClassification

/-!
# `NZVolumeInteriorMax`, step 4 of 7: `ra_pos_of_dichotomy`

Split from `QOU.Transcendental.MassTheory.NZVolumeInteriorMax` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ra_pos_of_dichotomy
-/

set_option autoImplicit false

namespace QOU.Archimedean.NZVolumeInteriorMax

open Real Filter Topology Set
open QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NZVolumeCritical
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.RaLSymplectic
open QOU.Archimedean.RaLDeterminant QOU.Archimedean.RaLAngleStructure
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator
open QOU.Archimedean.TetraplecticNahmQuadraticClassification
noncomputable section

/-- **Flat-Corner Exclusion on `RᵃL` (`a ≥ 3`).** Any point `p ∈ closedPolytope (raAE a) (raBE a)`
that satisfies `TetDichotomy (p.1 j) (p.2 j)` for every `j` and is not identically `(0, 0)`
lies strictly in the open polytope `Pos p.1 p.2`. -/
theorem ra_pos_of_dichotomy {a : ℕ} (h3 : 3 ≤ a)
    {p : (Fin (a + 1) → ℝ) × (Fin (a + 1) → ℝ)}
    (hp : p ∈ closedPolytope (raAE a) (raBE a))
    (hD : ∀ j, TetDichotomy (p.1 j) (p.2 j))
    (hne : ¬ ∀ j, p.1 j = 0 ∧ p.2 j = 0) :
    Pos p.1 p.2 := by
  set α := p.1
  set β := p.2
  obtain ⟨hR0, hR1, hR2, hRm⟩ := ra_glue_rows h3 hp.2
  obtain ⟨hBLast, hBPrev, hBSum⟩ := ra_beta_border_formulas h3 hp.2
  let i0 : Fin (a + 1) := ⟨0, by omega⟩
  let i1 : Fin (a + 1) := ⟨1, by omega⟩
  let ia2 : Fin (a + 1) := ⟨a - 2, by omega⟩
  let ia1 : Fin (a + 1) := ⟨a - 1, by omega⟩
  let ia : Fin (a + 1) := ⟨a, Nat.lt_succ_self a⟩
  have hB_le_pi : β ia1 + β ia ≤ π := by
    have hs0 : α i0 + β i0 ≤ π := (hp.1 i0).2.2
    have hsa2 : α ia2 + β ia2 ≤ π := (hp.1 ia2).2.2
    linarith [hR1]
  have hc_nonneg : ∀ j : Fin (a + 1),
      0 ≤ (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) * α j := fun j => by
    have hα0 := (hp.1 j).1
    split_ifs <;> positivity
  -- Step 1: No `(π, 0)` corner (`∀ j, α j < π`).
  have hα_lt_pi : ∀ j : Fin (a + 1), α j < π := by
    intro j
    have hle : α j ≤ π := by linarith [(hp.1 j).2.1, (hp.1 j).2.2]
    rcases lt_or_eq_of_le hle with hlt | hαeq
    · exact hlt
    exfalso
    have hβeq : β j = 0 := by linarith [(hp.1 j).2.1, (hp.1 j).2.2, hαeq]
    by_cases hjlt : (j : ℕ) < a - 1
    · have hsingle : (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) * α j ≤
          ∑ k : Fin (a + 1), (if (k : ℕ) < a - 1 then (2 : ℝ) else 1) * α k :=
        Finset.single_le_sum (fun k _ => hc_nonneg k) (Finset.mem_univ j)
      simp only [hjlt, if_true, hαeq] at hsingle
      linarith [hBSum, hB_le_pi, pi_pos]
    · have hj_cases : j = ia1 ∨ j = ia := by
        have := j.isLt
        rcases (by omega : (j : ℕ) = a - 1 ∨ (j : ℕ) = a) with h | h
        · left; ext; exact h
        · right; ext; exact h
      rcases hj_cases with rfl | rfl
      · -- `j = a - 1`: `α (a - 1) = π, β (a - 1) = 0`
        have hsingle : (if (ia1 : ℕ) < a - 1 then (2 : ℝ) else 1) * α ia1 ≤
            ∑ k : Fin (a + 1), (if (k : ℕ) < a - 1 then (2 : ℝ) else 1) * α k :=
          Finset.single_le_sum (fun k _ => hc_nonneg k) (Finset.mem_univ ia1)
        have hia1_nlt : ¬ (ia1 : ℕ) < a - 1 := by simp [ia1]
        simp only [hia1_nlt, if_false, one_mul, hαeq] at hsingle
        have hβa_pi : β ia = π := by linarith [hBSum, hB_le_pi, hβeq]
        have hαa_0 : α ia = 0 := by linarith [(hp.1 ia).1, (hp.1 ia).2.2, hβa_pi]
        have hs0_le : α i0 + β i0 ≤ π := (hp.1 i0).2.2
        linarith [hR0, pi_pos]
      · -- `j = a`: `α a = π, β a = 0`
        have hia1_mem : ia1 ∈ Finset.univ.erase ia := by
          rw [Finset.mem_erase]
          refine ⟨?_, Finset.mem_univ _⟩
          intro e; have := congrArg Fin.val e; simp [ia1, ia] at this; omega
        have hrest : (if (ia1 : ℕ) < a - 1 then (2 : ℝ) else 1) * α ia1 ≤
            ∑ k ∈ Finset.univ.erase ia, (if (k : ℕ) < a - 1 then (2 : ℝ) else 1) * α k :=
          Finset.single_le_sum (fun k _ => hc_nonneg k) hia1_mem
        have hsplit := (Finset.add_sum_erase Finset.univ
          (fun k : Fin (a + 1) => (if (k : ℕ) < a - 1 then (2 : ℝ) else 1) * α k)
          (Finset.mem_univ ia)).symm
        have h1n : ¬ (ia1 : ℕ) < a - 1 := by simp [ia1]
        have h2n : ¬ (ia : ℕ) < a - 1 := by simp [ia]
        simp only [h1n, if_false, one_mul] at hrest
        simp only [h2n, if_false, one_mul, hαeq] at hsplit
        have hα1_nonneg := (hp.1 ia1).1
        have hβ1_pi : β ia1 = π := by linarith [hBSum, hB_le_pi, hβeq, hsplit, hrest]
        have hα1_0 : α ia1 = 0 := by linarith [(hp.1 ia1).1, (hp.1 ia1).2.2, hβ1_pi]
        have hs0_0 : α i0 + β i0 = 0 := by linarith [hR0]
        have hsa2_le : α ia2 + β ia2 ≤ π := (hp.1 ia2).2.2
        linarith [hR1, pi_pos]
  -- Under `∀ j, α j < π`, `TetDichotomy` gives `(s j = π ↔ α j = 0 ∧ β j = π)` and `(β j = 0 → α j = 0)`.
  have hPi_iff : ∀ j : Fin (a + 1), α j + β j = π ↔ (α j = 0 ∧ β j = π) := by
    intro j
    constructor
    · intro hs
      rcases hD j with ⟨_, _, hlt⟩ | ⟨h1, _⟩ | h0pi | ⟨h1, h2⟩
      · exfalso; linarith
      · exfalso; linarith [hα_lt_pi j]
      · exact h0pi
      · exfalso; linarith [pi_pos]
    · rintro ⟨h1, h2⟩; linarith
  have hB0_imp : ∀ j : Fin (a + 1), β j = 0 → α j = 0 := by
    intro j hb0
    rcases hD j with ⟨_, hbpos, _⟩ | ⟨h1, _⟩ | ⟨_, hbpi⟩ | ⟨h1, _⟩
    · exfalso; linarith
    · exfalso; linarith [hα_lt_pi j]
    · exfalso; linarith [pi_pos]
    · exact h1
  -- Step 2: No `(0, π)` corner (`∀ j, α j + β j < π`).
  have hs_ia1_lt : α ia1 + β ia1 < π := by
    rcases lt_or_eq_of_le (hp.1 ia1).2.2 with hlt | heq
    · exact hlt
    exfalso
    obtain ⟨hα1, hβ1⟩ := (hPi_iff ia1).1 heq
    have hβa : β ia = 0 := by linarith [(hp.1 ia).2.1, hB_le_pi]
    have hαa : α ia = 0 := hB0_imp ia hβa
    have hs0 : α i0 + β i0 = π := by linarith [hR0]
    obtain ⟨_, hβ0⟩ := (hPi_iff i0).1 hs0
    have hs1_le : α i1 + β i1 ≤ π := (hp.1 i1).2.2
    linarith [hR2, pi_pos]
  have hs_ia_lt : α ia + β ia < π := by
    rcases lt_or_eq_of_le (hp.1 ia).2.2 with hlt | heq
    · exact hlt
    exfalso
    obtain ⟨hαa, hβa⟩ := (hPi_iff ia).1 heq
    have hβ1 : β ia1 = 0 := by linarith [(hp.1 ia1).2.1, hB_le_pi]
    have hα1 : α ia1 = 0 := hB0_imp ia1 hβ1
    have hs0 : α i0 + β i0 = π := by linarith [hR0]
    have hsa2 : α ia2 + β ia2 = π := by linarith [hR1]
    obtain ⟨_, hβa2⟩ := (hPi_iff ia2).1 hsa2
    have hRow_a := hRm (a - 2) (by omega) (le_refl _)
    have heq1 : (⟨a - 2 + 1, by omega⟩ : Fin (a + 1)) = ia1 := by ext; simp [ia1]; omega
    rw [heq1] at hRow_a
    have hsa3_le : α ⟨a - 2 - 1, by omega⟩ + β ⟨a - 2 - 1, by omega⟩ ≤ π :=
      (hp.1 ⟨a - 2 - 1, by omega⟩).2.2
    linarith [hRow_a, pi_pos]
  have hs_chain_lt : ∀ d : ℕ, d ≤ a - 2 →
      α ⟨a - 1 - d, by omega⟩ + β ⟨a - 1 - d, by omega⟩ < π := by
    intro d
    induction d with
    | zero =>
      intro _
      simpa [ia1] using hs_ia1_lt
    | succ d ih =>
      intro hd
      have ih_d := ih (by omega)
      set m : ℕ := a - 1 - (d + 1)
      have hm1 : 1 ≤ m := by omega
      have hma2 : m ≤ a - 2 := by omega
      have hRow := hRm m hm1 hma2
      have hm_succ : (⟨m + 1, by omega⟩ : Fin (a + 1)) = ⟨a - 1 - d, by omega⟩ := by
        ext; simp [m]; omega
      rw [hm_succ] at hRow
      have hprev_le : α ⟨m - 1, by omega⟩ + β ⟨m - 1, by omega⟩ ≤ π :=
        (hp.1 ⟨m - 1, by omega⟩).2.2
      have hβm_lt : β ⟨m, by omega⟩ < π := by linarith [hRow, ih_d, hprev_le]
      rcases lt_or_eq_of_le (hp.1 ⟨m, by omega⟩).2.2 with hlt | heq
      · exact hlt
      · obtain ⟨_, hβpi⟩ := (hPi_iff ⟨m, by omega⟩).1 heq
        exfalso; linarith
  have hs1_lt : α i1 + β i1 < π := by
    have h := hs_chain_lt (a - 2) (le_refl _)
    have heq : (⟨a - 1 - (a - 2), by omega⟩ : Fin (a + 1)) = i1 := by ext; simp [i1]; omega
    rwa [heq] at h
  have hs0_lt : α i0 + β i0 < π := by
    have hβ0_lt : β i0 < π := by linarith [hR2, hs1_lt, hs_ia_lt]
    rcases lt_or_eq_of_le (hp.1 i0).2.2 with hlt | heq
    · exact hlt
    · obtain ⟨_, hβpi⟩ := (hPi_iff i0).1 heq
      exfalso; linarith
  have hs_all_lt : ∀ j : Fin (a + 1), α j + β j < π := by
    intro j
    have hj := j.isLt
    by_cases h0 : (j : ℕ) = 0
    · have : j = i0 := by ext; exact h0
      rwa [this]
    · by_cases ha : (j : ℕ) = a
      · have : j = ia := by ext; exact ha
        rwa [this]
      · have h := hs_chain_lt (a - 1 - (j : ℕ)) (by omega)
        have heq : (⟨a - 1 - (a - 1 - (j : ℕ)), by omega⟩ : Fin (a + 1)) = j := by
          ext; simp; omega
        rwa [heq] at h
  -- Step 3: Every tetrahedron is now either strictly `Pos` or `(0, 0)`. Propagate `(0, 0)`.
  have hPos_or_zero : ∀ j : Fin (a + 1),
      (0 < α j ∧ 0 < β j ∧ α j + β j < π) ∨ (α j = 0 ∧ β j = 0) := by
    intro j
    rcases hD j with hpos | ⟨h1, _⟩ | ⟨h1, h2⟩ | h00
    · exact Or.inl hpos
    · exfalso; linarith [hα_lt_pi j]
    · exfalso; linarith [hs_all_lt j]
    · exact Or.inr h00
  have hα0_iff_β0 : ∀ j : Fin (a + 1), α j = 0 ↔ β j = 0 := by
    intro j
    rcases hPos_or_zero j with ⟨ha0, hb0, _⟩ | ⟨ha0, hb0⟩
    · exact ⟨fun e => absurd e ha0.ne', fun e => absurd e hb0.ne'⟩
    · exact ⟨fun _ => hb0, fun _ => ha0⟩
  -- Helper: if `α ia = 0` (`β ia = 0`), then all `(α, β) = (0, 0)`.
  have hall_of_ia_zero : α ia = 0 → ∀ j, α j = 0 ∧ β j = 0 := by
    intro hαa
    have hβa : β ia = 0 := (hα0_iff_β0 ia).1 hαa
    have hLast0 : ∑ j : Fin (a + 1), (vLast a j : ℝ) * α j = 0 := by
      have h0 : p.2 ⟨a, Nat.lt_succ_self a⟩ = 0 := hβa
      have hL := hBLast
      rw [h0, mul_zero] at hL
      exact hL.symm
    have hterm_nonneg : ∀ j ∈ Finset.univ.erase ia, 0 ≤ (vLast a j : ℝ) * α j := by
      intro j hj
      have hjne : (j : ℕ) ≠ a := by
        intro e; exact (Finset.mem_erase.1 hj).1 (by ext; exact e)
      have hjval : vLast a j = 2 * (j : ℕ) := by
        simp only [vLast, vLastFn]
        rw [if_neg (by exact_mod_cast hjne)]
      rw [hjval]; push_cast
      exact mul_nonneg (by positivity) (hp.1 j).1
    have herase : ∑ j ∈ Finset.univ.erase ia, (vLast a j : ℝ) * α j = 0 := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ ia)] at hLast0
      simp only [hαa, mul_zero, zero_add] at hLast0
      exact hLast0
    have hzero_erase := (Finset.sum_eq_zero_iff_of_nonneg hterm_nonneg).1 herase
    have hia1_mem : ia1 ∈ Finset.univ.erase ia := by
      rw [Finset.mem_erase]
      refine ⟨?_, Finset.mem_univ _⟩
      intro e; have := congrArg Fin.val e; simp [ia1, ia] at this; omega
    have hia1_prod := hzero_erase ia1 hia1_mem
    have hv_ia1 : (vLast a ia1 : ℝ) ≠ 0 := by
      have hval : vLast a ia1 = 2 * ((a - 1 : ℕ) : ℤ) := by
        simp only [vLast, vLastFn, ia1]
        rw [if_neg (by omega)]
      rw [hval]
      exact_mod_cast (by omega : (2 * ((a - 1 : ℕ) : ℤ)) ≠ 0)
    have hα1 : α ia1 = 0 := (mul_eq_zero.1 hia1_prod).resolve_left hv_ia1
    have hβ1 : β ia1 = 0 := (hα0_iff_β0 ia1).1 hα1
    have hSum0 : ∑ j : Fin (a + 1), (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) * α j = 0 := by
      linarith [hBSum, hβ1, hβa]
    have hall_prod := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hc_nonneg j).1 hSum0
    intro j
    have hjprod := hall_prod j (Finset.mem_univ j)
    have hc_ne : (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) ≠ 0 := by split_ifs <;> norm_num
    have hαj : α j = 0 := (mul_eq_zero.1 hjprod).resolve_left hc_ne
    exact ⟨hαj, (hα0_iff_β0 j).1 hαj⟩
  -- Prove `Pos α β` by ruling out `(0, 0)` at any `j`.
  intro j
  rcases hPos_or_zero j with hpos | ⟨hαj, hβj⟩
  · exact hpos
  exfalso
  apply hne
  have hj := j.isLt
  by_cases hja : (j : ℕ) = a
  · have : j = ia := by ext; exact hja
    rw [this] at hαj
    exact hall_of_ia_zero hαj
  · by_cases hja1 : (j : ℕ) = a - 1
    · have hj_eq : j = ia1 := by ext; exact hja1
      rw [hj_eq] at hαj hβj
      have hPrev0 : ∑ k : Fin (a + 1), (vPrev a k : ℝ) * α k = 0 := by
        have h0 : p.2 ⟨a - 1, by omega⟩ = 0 := hβj
        have hP := hBPrev
        rw [h0, mul_zero] at hP
        exact hP.symm
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ ia1)] at hPrev0
      simp only [hαj, mul_zero, zero_add] at hPrev0
      have hterm_nonneg : ∀ k ∈ Finset.univ.erase ia1, 0 ≤ (vPrev a k : ℝ) * α k := by
        intro k hk
        have hkne : (k : ℕ) ≠ a - 1 := by
          intro e; exact (Finset.mem_erase.1 hk).1 (by ext; exact e)
        have hklt := k.isLt
        have hv_nonneg : (0 : ℤ) ≤ vPrev a k := by
          simp only [vPrev, vPrevFn]
          split_ifs <;> omega
        exact mul_nonneg (by exact_mod_cast hv_nonneg) (hp.1 k).1
      have hzero_erase := (Finset.sum_eq_zero_iff_of_nonneg hterm_nonneg).1 hPrev0
      have hia_mem : ia ∈ Finset.univ.erase ia1 := by
        rw [Finset.mem_erase]
        refine ⟨?_, Finset.mem_univ _⟩
        intro e; have := congrArg Fin.val e; simp [ia, ia1] at this; omega
      have hia_prod := hzero_erase ia hia_mem
      have hv_ia : (vPrev a ia : ℝ) ≠ 0 := by
        have hval : vPrev a ia = 2 * (a : ℤ) - 2 := by simp [vPrev, vPrevFn, ia]
        rw [hval]
        exact_mod_cast (by omega : 2 * (a : ℤ) - 2 ≠ 0)
      exact hall_of_ia_zero ((mul_eq_zero.1 hia_prod).resolve_left hv_ia)
    · -- `(j : ℕ) ≤ a - 2`: downward propagation to `i0`, then Row 2 gives `α ia + β ia = 0`.
      have hdown : ∀ (m : ℕ) (_ : m ≤ a - 2), α ⟨m, by omega⟩ = 0 → α i0 = 0 := by
        intro m
        induction m with
        | zero =>
          intro _ hm0
          exact hm0
        | succ m ih =>
          intro hm hms
          have hβms : β ⟨m + 1, by omega⟩ = 0 := (hα0_iff_β0 ⟨m + 1, by omega⟩).1 hms
          have hRow := hRm (m + 1) (by omega) hm
          have hsm_nonneg : 0 ≤ α ⟨m, by omega⟩ + β ⟨m, by omega⟩ :=
            add_nonneg (hp.1 _).1 (hp.1 _).2.1
          have hsm2_nonneg : 0 ≤ α ⟨m + 2, by omega⟩ + β ⟨m + 2, by omega⟩ :=
            add_nonneg (hp.1 _).1 (hp.1 _).2.1
          have hαm_nonneg := (hp.1 ⟨m, by omega⟩).1
          have hβm_nonneg := (hp.1 ⟨m, by omega⟩).2.1
          have heq1 : (⟨m + 1 - 1, by omega⟩ : Fin (a + 1)) = ⟨m, by omega⟩ := by ext; simp
          have heq2 : (⟨m + 1 + 1, by omega⟩ : Fin (a + 1)) = ⟨m + 2, by omega⟩ := rfl
          rw [heq1, heq2] at hRow
          have hαm0 : α ⟨m, by omega⟩ = 0 := by linarith
          exact ih (by omega) hαm0
      have hα0 : α i0 = 0 := hdown (j : ℕ) (by omega) hαj
      have hβ0 : β i0 = 0 := (hα0_iff_β0 i0).1 hα0
      have hs1_nonneg : 0 ≤ α i1 + β i1 := add_nonneg (hp.1 i1).1 (hp.1 i1).2.1
      have hαa_nonneg := (hp.1 ia).1
      have hβa_nonneg := (hp.1 ia).2.1
      have hαa0 : α ia = 0 := by linarith [hR2]
      exact hall_of_ia_zero hαa0

/-! ## 3. Unconditional Volume Maximizer, Upper-Half-Plane Solution, & Bloch Non-Vanishing -/


end

end QOU.Archimedean.NZVolumeInteriorMax
