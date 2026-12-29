import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.LintegralLastExceed
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MapReindexArrayLaw

/-!
# Sums over injections: the strong law

Archimedean step: T3 `maximal_inequality`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]
variable {F : (Edge I → ℝ) → ENNReal}

/-- **Maximal inequality for averages over injections.** -/
theorem maximal_inequality (hF : Measurable F) (l : ENNReal) (M : ℕ) :
    l * arrayLaw ν {y | ∃ N ≤ M, (injections I N).card ≠ 0 ∧ l * (injections I N).card ≤ injSum F N y}
      ≤ ∫⁻ z, F z ∂(Measure.pi fun _ : Edge I => ν) := by
  let n := Fintype.card I
  let g0 : I ↪ ℕ := (Fintype.equivFin I).toEmbedding.trans Fin.valEmbedding
  have hg0 {N : ℕ} (hN : (injections I N).card ≠ 0) : g0 ∈ injections I N := by
    have : n ≤ N := by
      by_contra h
      rw [card_injections] at hN
      exact hN (Nat.descFactorial_of_lt (not_le.1 h))
    exact mem_injections.2 fun i => lt_of_lt_of_le (Fintype.equivFin I i).2 this
  let Ns := (Finset.range (M + 1)).filter fun N => (injections I N).card ≠ 0
  have hsub : {y | ∃ N ≤ M, (injections I N).card ≠ 0 ∧ l * (injections I N).card ≤ injSum F N y}
      ⊆ ⋃ N ∈ Ns, lastExceed F l M N := by
    rintro y ⟨N, hN, h0, hy⟩
    let P : ℕ → Prop := fun N => N ≤ M ∧ l * (injections I N).card ≤ injSum F N y
    obtain ⟨N', hP, hmax⟩ : ∃ N', P N' ∧ N ≤ N' ∧ ∀ K, N' < K → ¬ P K := by
      by_contra hcon
      push_neg at hcon
      have : ∀ j, ∃ K, N + j ≤ K ∧ P K := by
        intro j
        induction j with
        | zero => exact ⟨N, le_rfl, hN, hy⟩
        | succ j ih =>
          obtain ⟨K, h1, h2⟩ := ih
          obtain ⟨K', h3, h4⟩ := hcon K h2 (by omega)
          exact ⟨K', by omega, h4⟩
      obtain ⟨K, h1, h2⟩ := this (M + 1)
      have := h2.1
      omega
    have hc : (injections I N').card ≠ 0 := by
      rw [card_injections] at h0 ⊢
      intro h
      exact h0 (Nat.descFactorial_of_lt (hmax.1.trans_lt (Nat.descFactorial_eq_zero_iff_lt.1 h)))
    refine Set.mem_iUnion₂.2 ⟨N', Finset.mem_filter.2 ⟨Finset.mem_range.2 (by have := hP.1; omega),
      hc⟩, hP.2, fun K hK hKM => ?_⟩
    exact not_le.1 fun h => hmax.2 K hK ⟨hKM, h⟩
  have hdisj : (Ns : Set ℕ).PairwiseDisjoint (lastExceed F l M) := by
    intro N hN N' hN' hne
    have key {N N' : ℕ} (hN' : N' ∈ Ns) (h : N < N') : Disjoint (lastExceed F l M N) (lastExceed F l M N') :=
      Set.disjoint_left.2 fun y h1 h2 => absurd h2.1 (not_le.2 (h1.2 N' h (by
        have := Finset.mem_range.1 (Finset.mem_filter.1 hN').1; omega)))
    rcases lt_or_gt_of_ne hne with h | h
    · exact key hN' h
    · exact (key hN h).symm
  have hone {N : ℕ} (hN : N ∈ Ns) :
      l * arrayLaw ν (lastExceed F l M N) ≤ ∫⁻ y in lastExceed F l M N, F (fun e => y (edgeLabel g0 e)) ∂(arrayLaw ν) := by
    have hc := (Finset.mem_filter.1 hN).2
    have hc' : ((injections I N).card : ENNReal) ≠ 0 := Nat.cast_ne_zero.2 hc
    have h1 : l * (injections I N).card * arrayLaw ν (lastExceed F l M N)
        ≤ ∫⁻ y in lastExceed F l M N, injSum F N y ∂(arrayLaw ν) := by
      rw [← setLIntegral_const]
      exact setLIntegral_mono (measurable_injSum hF N) fun y hy => hy.1
    have h2 : ∫⁻ y in lastExceed F l M N, injSum F N y ∂(arrayLaw ν)
        = (injections I N).card * ∫⁻ y in lastExceed F l M N, F (fun e => y (edgeLabel g0 e)) ∂(arrayLaw ν) := by
      unfold injSum
      rw [lintegral_finset_sum _ fun g _ => measurable_term hF g,
        Finset.sum_congr rfl fun g hg => lintegral_lastExceed ν hF l M N hg (hg0 hc),
        Finset.sum_const, nsmul_eq_mul]
    rw [h2, mul_comm l, mul_assoc] at h1
    exact (ENNReal.mul_le_mul_iff_right hc' (ENNReal.natCast_ne_top _)).1 h1
  calc l * arrayLaw ν {y | ∃ N ≤ M, (injections I N).card ≠ 0 ∧ l * (injections I N).card ≤ injSum F N y}
      ≤ l * arrayLaw ν (⋃ N ∈ Ns, lastExceed F l M N) := by gcongr
    _ ≤ l * ∑ N ∈ Ns, arrayLaw ν (lastExceed F l M N) := by gcongr; exact measure_biUnion_finset_le _ _
    _ = ∑ N ∈ Ns, l * arrayLaw ν (lastExceed F l M N) := Finset.mul_sum _ _ _
    _ ≤ ∑ N ∈ Ns, ∫⁻ y in lastExceed F l M N, F (fun e => y (edgeLabel g0 e)) ∂(arrayLaw ν) :=
        Finset.sum_le_sum fun N hN => hone hN
    _ = ∫⁻ y in ⋃ N ∈ Ns, lastExceed F l M N, F (fun e => y (edgeLabel g0 e)) ∂(arrayLaw ν) :=
        (lintegral_biUnion_finset hdisj (fun N _ => measurableSet_lastExceed hF l M N) _).symm
    _ ≤ ∫⁻ y, F (fun e => y (edgeLabel g0 e)) ∂(arrayLaw ν) := setLIntegral_le_lintegral _ _
    _ = ∫⁻ z, F z ∂(Measure.pi fun _ : Edge I => ν) := by
        rw [← map_reindex_arrayLaw ν (edgeLabel g0) (edgeLabel_injective g0), lintegral_map hF
          (Measurable.of_eval fun _ => measurable_pi_apply _)]

end InjectionStrongLaw
