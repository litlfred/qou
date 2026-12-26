import QOU.Core.HyperbolicVolume.SL2Entries
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# The topology of `SL₂(ℂ)`

Archimedean step: T3 isClosed_range_entries

`SL₂(ℂ)` carries the topology of its four entries, for which it is a closed subset of `ℂ⁴`. It is a
locally compact, second countable topological group, with its Borel sets.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Topology

instance : TopologicalSpace SL2 := .induced (entries (R := ℂ)) inferInstance

instance : MeasurableSpace SL2 := borel SL2

instance : BorelSpace SL2 := ⟨rfl⟩

/-- **`SL₂(ℂ)` is a closed subset of `ℂ⁴`.** -/
theorem isClosed_range_entries : IsClosed (Set.range (entries (R := ℂ))) := by
  rw [range_entries]
  exact isClosed_eq (by fun_prop) continuous_const

instance : LocallyCompactSpace SL2 :=
  (IsClosedEmbedding.mk ⟨⟨rfl⟩, entries_injective⟩ isClosed_range_entries).locallyCompactSpace

instance : SecondCountableTopology SL2 :=
  (IsEmbedding.mk ⟨rfl⟩ entries_injective).secondCountableTopology

instance : T2Space SL2 := (IsEmbedding.mk ⟨rfl⟩ entries_injective).t2Space

instance : IsTopologicalGroup SL2 where
  continuous_mul := by
    refine continuous_induced_rng.2 ?_
    have h0 : Continuous (entries (R := ℂ)) := continuous_induced_dom
    have h1 : Continuous fun x : (ℂ × ℂ × ℂ × ℂ) × (ℂ × ℂ × ℂ × ℂ) =>
        (x.1.1 * x.2.1 + x.1.2.1 * x.2.2.2.1, x.1.1 * x.2.2.1 + x.1.2.1 * x.2.2.2.2,
          x.1.2.2.1 * x.2.1 + x.1.2.2.2 * x.2.2.2.1, x.1.2.2.1 * x.2.2.1 + x.1.2.2.2 * x.2.2.2.2) := by
      fun_prop
    exact (h1.comp ((h0.comp continuous_fst).prodMk (h0.comp continuous_snd))).congr
      fun x => (entries_mul x.1 x.2).symm
  continuous_inv := by
    refine continuous_induced_rng.2 ?_
    have h1 : Continuous fun x : ℂ × ℂ × ℂ × ℂ => (x.2.2.2, -x.2.1, -x.2.2.1, x.1) := by fun_prop
    exact (h1.comp continuous_induced_dom).congr fun g => (entries_inv g).symm

end QOU.HyperbolicVolume
