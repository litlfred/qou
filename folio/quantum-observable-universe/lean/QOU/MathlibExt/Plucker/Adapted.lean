import QOU.MathlibExt.Plucker.Local
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.Int.LeastGreatest

/-!
# Bases adapted to a place

Let `ν` be a normalised discrete valuation of `K ⊇ k`, trivial on `k`, with residue field `k`.
A finite-dimensional `k`-subspace `V ⊆ K` whose orders are bounded below has a basis of elements
of pairwise different orders, and these orders are all the orders of the nonzero elements of `V`
(`exists_adapted`): take an element of least order, and go on with the elements of larger order,
a subspace of codimension one.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace RiemannRoch

namespace IsNormVal

variable {k K : Type*} [Field k] [Field K] [Algebra k K] {ν : K → ℤ} (h : IsNormVal ν)

include h

theorem ord_smul (htriv : TrivialOn ν k) {c : k} (hc : c ≠ 0) {v : K} (hv : v ≠ 0) :
    ν (c • v) = ν v := by
  rw [Algebra.smul_def, h.mul _ _ ((map_ne_zero _).2 hc) hv, htriv c hc, zero_add]

/-- The elements of `V` of order larger than `m`. -/
def above (htriv : TrivialOn ν k) (V : Submodule k K) (m : ℤ) : Submodule k K where
  carrier := {v | v ∈ V ∧ (v = 0 ∨ m < ν v)}
  add_mem' {a b} ha hb := by
    refine ⟨V.add_mem ha.1 hb.1, ?_⟩
    by_cases ha0 : a = 0
    · rw [ha0, zero_add]; exact hb.2
    by_cases hb0 : b = 0
    · rw [hb0, add_zero]; exact ha.2
    by_cases hab : a + b = 0
    · exact Or.inl hab
    have := h.add a b ha0 hb0 hab
    have h1 := ha.2.resolve_left ha0
    have h2 := hb.2.resolve_left hb0
    exact Or.inr (by omega)
  zero_mem' := ⟨V.zero_mem, Or.inl rfl⟩
  smul_mem' c v hv := by
    refine ⟨V.smul_mem c hv.1, ?_⟩
    by_cases hc : c = 0
    · left; rw [hc, zero_smul]
    by_cases hv0 : v = 0
    · left; rw [hv0, smul_zero]
    right; rw [h.ord_smul htriv hc hv0]; exact hv.2.resolve_left hv0

theorem mem_above {htriv : TrivialOn ν k} {V : Submodule k K} {m : ℤ} {v : K} :
    v ∈ h.above htriv V m ↔ v ∈ V ∧ (v = 0 ∨ m < ν v) := Iff.rfl

/-- **Adapted bases.** -/
theorem exists_adapted (htriv : TrivialOn ν k) (hres : ResidueIs ν k) :
    ∀ (d : ℕ) (V : Submodule k K), FiniteDimensional k V → Module.finrank k V = d →
      (∃ N : ℤ, ∀ v ∈ V, v ≠ 0 → N ≤ ν v) →
      ∃ f : Fin d → K, LinearIndependent k f ∧ (∀ j, f j ∈ V) ∧ (∀ j, f j ≠ 0) ∧
        (∀ i j, i ≠ j → ν (f i) ≠ ν (f j)) ∧ (∀ v ∈ V, v ≠ 0 → ∃ j, ν v = ν (f j))
  | 0, V, _, hd, _ => by
    refine ⟨Fin.elim0, linearIndependent_empty_type, fun j => j.elim0, fun j => j.elim0,
      fun i => i.elim0, fun v hv hv0 => ?_⟩
    rw [Submodule.finrank_eq_zero] at hd
    rw [hd, Submodule.mem_bot] at hv
    exact (hv0 hv).elim
  | d + 1, V, hV, hd, ⟨N, hN⟩ => by
    have hne : V ≠ ⊥ := by
      intro h0; rw [h0, finrank_bot] at hd; omega
    obtain ⟨v₁, hv₁, hv₁0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
    obtain ⟨m, ⟨f₀, hf₀V, hf₀0, hf₀m⟩, hmin⟩ := Int.exists_least_of_bdd
      (P := fun z => ∃ v ∈ V, v ≠ 0 ∧ ν v = z)
      ⟨N, fun z ⟨v, hv, hv0, hz⟩ => hz ▸ hN v hv hv0⟩ ⟨_, v₁, hv₁, hv₁0, rfl⟩
    set V' := h.above htriv V m
    have hV'le : V' ≤ V := fun v hv => hv.1
    haveI : FiniteDimensional k V' := Submodule.finiteDimensional_of_le hV'le
    have hf₀V' : f₀ ∉ V' := fun hm => by
      rcases hm.2 with h0 | h0
      · exact hf₀0 h0
      · omega
    have hsup : V' ⊔ Submodule.span k {f₀} = V := by
      refine le_antisymm (sup_le hV'le ((Submodule.span_singleton_le_iff_mem _ _).2 hf₀V))
        fun v hv => ?_
      by_cases hv0 : v = 0
      · rw [hv0]; exact Submodule.zero_mem _
      have hνv : m ≤ ν v := hmin _ ⟨v, hv, hv0, rfl⟩
      have hq : v / f₀ = 0 ∨ 0 ≤ ν (v / f₀) := by
        right
        rw [div_eq_mul_inv, h.mul _ _ hv0 (inv_ne_zero hf₀0), h.inv hf₀0, hf₀m]; omega
      obtain ⟨c, hc⟩ := hres _ hq
      have hdec : v = (v - c • f₀) + c • f₀ := by abel
      rw [hdec]
      refine Submodule.add_mem_sup ⟨V.sub_mem hv (V.smul_mem c hf₀V), ?_⟩
        (Submodule.smul_mem _ c (Submodule.mem_span_singleton_self f₀))
      have he : v - c • f₀ = f₀ * (v / f₀ - algebraMap k K c) := by
        rw [Algebra.smul_def, div_eq_mul_inv]; linear_combination (-v) * mul_inv_cancel₀ hf₀0
      rcases hc with hc | hc
      · left; rw [he, hc, mul_zero]
      · by_cases h0 : v - c • f₀ = 0
        · exact Or.inl h0
        right
        have hq0 : v / f₀ - algebraMap k K c ≠ 0 := by
          intro h1; rw [he, h1, mul_zero] at h0; exact h0 rfl
        rw [he, h.mul _ _ hf₀0 hq0, hf₀m]; omega
    have hinf : V' ⊓ Submodule.span k {f₀} = ⊥ := by
      rw [eq_bot_iff]
      rintro v ⟨hv, hv'⟩
      obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hv'
      rw [Submodule.mem_bot]
      by_cases hc : c = 0
      · rw [hc, zero_smul]
      exfalso
      rcases hv.2 with h0 | h0
      · exact smul_ne_zero hc hf₀0 h0
      · rw [h.ord_smul htriv hc hf₀0] at h0; omega
    have hdim : Module.finrank k V' = d := by
      have := Submodule.finrank_sup_add_finrank_inf_eq V' (Submodule.span k {f₀})
      rw [hsup, hinf, finrank_bot, finrank_span_singleton hf₀0, hd] at this
      omega
    obtain ⟨f', hli, hV', hf'0, hd', hcov⟩ := exists_adapted htriv hres d V' inferInstance hdim
      ⟨N, fun v hv hv0 => hN v hv.1 hv0⟩
    have hf'm : ∀ j, m < ν (f' j) := fun j => ((hV' j).2).resolve_left (hf'0 j)
    refine ⟨Fin.cons f₀ f', linearIndependent_fin_cons.2 ⟨hli, fun hm => hf₀V' ?_⟩, ?_, ?_, ?_, ?_⟩
    · exact Submodule.span_le.2 (by rintro _ ⟨j, rfl⟩; exact hV' j) hm
    · intro j
      refine Fin.cases ?_ (fun j => ?_) j
      · exact hf₀V
      · rw [Fin.cons_succ]; exact (hV' j).1
    · intro j
      refine Fin.cases ?_ (fun j => ?_) j
      · exact hf₀0
      · rw [Fin.cons_succ]; exact hf'0 j
    · intro i j hij
      induction i using Fin.cases with
      | zero =>
        induction j using Fin.cases with
        | zero => exact (hij rfl).elim
        | succ j => rw [Fin.cons_zero, Fin.cons_succ, hf₀m]; have := hf'm j; omega
      | succ i =>
        induction j using Fin.cases with
        | zero => rw [Fin.cons_zero, Fin.cons_succ, hf₀m]; have := hf'm i; omega
        | succ j =>
          rw [Fin.cons_succ, Fin.cons_succ]
          exact hd' i j (fun h' => hij (by rw [h']))
    · intro v hv hv0
      have hνv : m ≤ ν v := hmin _ ⟨v, hv, hv0, rfl⟩
      rcases eq_or_lt_of_le hνv with he | hlt
      · exact ⟨0, by rw [Fin.cons_zero, hf₀m, he]⟩
      · obtain ⟨j, hj⟩ := hcov v ⟨hv, Or.inr hlt⟩ hv0
        exact ⟨j.succ, by rw [Fin.cons_succ, hj]⟩

end IsNormVal

end RiemannRoch
