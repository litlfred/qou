/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.AmenableCollapse.ProbPowers
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Commutative groups are amenable

Every commutative group has an invariant mean (`exists_invariant_mean_of_comm`).

**Why.** Averages over powers of finitely many elements are almost invariant under these elements
(`abs_pair_translate_le`). A limit of such averages along an ultrafilter is invariant.

-- Ref: Day, Amenable semigroups (1957).

Archimedean step: T3 exists_invariant_mean_of_comm
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AmenableCollapse

open Filter Topology

/-- **Commutative groups are amenable:** a commutative group has an invariant mean, and this mean is a limit of
averages over products of powers of finitely many elements. -/
theorem exists_invariant_mean_of_comm {G : Type*} [CommGroup G] :
    ∃ μ : Mean G, (∀ (s : G) (f : G → ℝ), Bdd f → μ.toFun (fun g => f (s * g)) = μ.toFun f) ∧
      ∃ U : Ultrafilter (Finset G × ℕ), ∀ f, Bdd f →
        Tendsto (fun i : Finset G × ℕ => pair f (∏ t ∈ i.1, pows i.2 t)) U (𝓝 (μ.toFun f)) := by
  haveI : IsDirected (Finset G × ℕ) (· ≤ ·) := ⟨fun a b => by
    obtain ⟨c, h1, h2⟩ := exists_ge_ge a.1 b.1
    exact ⟨(c, max a.2 b.2), ⟨h1, le_max_left _ _⟩, h2, le_max_right _ _⟩⟩
  let U : Ultrafilter (Finset G × ℕ) := Ultrafilter.of atTop
  have hU : (U : Filter (Finset G × ℕ)) ≤ atTop := Ultrafilter.of_le _
  let A : Finset G × ℕ → (G → ℝ) → ℝ := fun i f => pair f (∏ t ∈ i.1, pows i.2 t)
  have hA : ∀ i : Finset G × ℕ, Prob (∏ t ∈ i.1, pows i.2 t) := fun i =>
    Prob.prod _ fun t _ => prob_pows i.2 t
  have hlim : ∀ f, Bdd f → ∃ l, Tendsto (fun i => A i f) U (𝓝 l) := fun f ⟨C, hC⟩ => by
    obtain ⟨l, -, hl⟩ := (isCompact_Icc (a := -C) (b := C)).ultrafilter_le_nhds
      (U.map fun i => A i f) (le_principal_iff.2 (mem_map.2 (univ_mem' fun i =>
        Set.mem_Icc.2 (abs_le.1 ((hA i).abs_le hC)))))
    exact ⟨l, hl⟩
  let μ : Mean G :=
    { toFun := fun f => limUnder U fun i => A i f
      add := fun {f g} hf hg => by
        have h := (tendsto_nhds_limUnder (hlim f hf)).add (tendsto_nhds_limUnder (hlim g hg))
        exact (h.congr fun i => (pair_add f g _).symm).limUnder_eq
      smul := fun r {f} hf => by
        have h := (tendsto_nhds_limUnder (hlim f hf)).const_mul r
        exact (h.congr fun i => (pair_smul r f _).symm).limUnder_eq
      nonneg := fun {f} hf h =>
        ge_of_tendsto' (tendsto_nhds_limUnder (hlim f hf)) fun i => (hA i).nonneg f h
      one := (tendsto_const_nhds.congr fun i => ((hA i).one).symm).limUnder_eq }
  refine ⟨μ, fun s f hf => ?_, U, fun f hf => tendsto_nhds_limUnder (hlim f hf)⟩
  obtain ⟨C, hC⟩ := hf
  have h1 := tendsto_nhds_limUnder (hlim f ⟨C, hC⟩)
  have h2 := tendsto_nhds_limUnder (hlim (fun g => f (s * g)) ⟨C, fun g => hC _⟩)
  refine sub_eq_zero.1 (tendsto_nhds_unique (h2.sub h1) ?_)
  have h3 : Tendsto (fun i : Finset G × ℕ => 2 * C / ((i.2 : ℝ) + 1)) U (𝓝 0) := by
    refine Tendsto.mono_left ?_ hU
    have : Tendsto (fun n : ℕ => 2 * C / ((n : ℝ) + 1)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    rw [← prod_atTop_atTop_eq]
    exact this.comp tendsto_snd
  refine squeeze_zero_norm' ?_ h3
  filter_upwards [hU (Ici_mem_atTop ({s}, 0))] with i hi
  exact abs_pair_translate_le (hi.1 (Finset.mem_singleton_self s)) i.2 hC

end MathlibExt.AmenableCollapse
