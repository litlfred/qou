/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.PuncturedChains
import QOU.Transcendental.MathlibExt.StdSimplexCompact

/-!
# The Lebesgue number lemma for labelled simplices

Let `V` be a sieve of labelled simplices. If every point of `Δⁿ` has a neighbourhood such that the linear simplices in it
become `V`-small after composing with `σ`, then the linear simplices of small diameter do too. No continuity of `σ` is
needed, because the condition is on the open sets of `Δⁿ`.

Archimedean step: T3 exists_leb
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.PuncturedChains

open Set Metric Topology MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.LabelledSubdivision
  MathlibExt.SmallSingularChains

/-- The labelled simplices that are locally `V`-small. -/
def loc {X : Type} (V : Sieve (lab X)) : Sieve (lab X) where
  P {n} σ := ∀ t : Δ n, ∃ U ∈ 𝓝 t, ∀ (a : ℕ) (v : Fin (a + 1) → Δ n), range (lin v) ⊆ U → V.P ((lab X).act v σ)
  act_mem {m n} w σ h t := by
    obtain ⟨U, hU, hV⟩ := h (lin w t)
    refine ⟨lin w ⁻¹' U, (linC w).continuous.continuousAt hU, fun a v hv => ?_⟩
    rw [(lab X).act_act]
    refine hV a _ ?_
    rintro _ ⟨s, rfl⟩
    rw [← lin_lin]
    exact hv ⟨s, rfl⟩

/-- **A locally small labelled simplex satisfies the Lebesgue condition for some `r`.** -/
theorem exists_leb {X : Type} {V : Sieve (lab X)} {n : ℕ} (σ : (lab X).S n) (h : (loc V).P σ) : ∃ r, Leb V σ r := by
  choose U hU hV using h
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric (isCompact_univ_toTopObj n)
    (c := fun t => interior (U t)) (fun t => isOpen_interior)
    (fun t _ => mem_iUnion.2 ⟨t, mem_interior_iff_mem_nhds.2 (hU t)⟩)
  obtain ⟨r, hr⟩ := exists_pow_lt_of_lt_one hδ (q_lt_one n)
  refine ⟨r, fun a v hv => ?_⟩
  obtain ⟨t, ht⟩ := hball (v 0) (mem_univ _)
  refine hV t a v ?_
  rintro _ ⟨s, rfl⟩
  exact interior_subset (ht (mem_ball.2 ((dist_lin_le v s).trans_lt (hv.trans_lt hr))))

end MathlibExt.PuncturedChains

end
