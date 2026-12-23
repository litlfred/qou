import QOU.Core.HyperbolicVolume.SL2
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# The topology of `SL₂(ℂ)`

Archimedean step: T3 isClosedEmbedding_entries

`SL₂(ℂ)` carries the topology of its four entries, for which it is a closed subset of `ℂ⁴`. It is a
locally compact, second countable topological group, with its Borel sets.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Topology

/-- The four entries of an element of `SL₂(ℂ)`. -/
def entries (g : SL2) : ℂ × ℂ × ℂ × ℂ := (e00 (ent g), e01 (ent g), e10 (ent g), e11 (ent g))

instance : TopologicalSpace SL2 := .induced entries inferInstance

instance : MeasurableSpace SL2 := borel SL2

instance : BorelSpace SL2 := ⟨rfl⟩

/-- **`SL₂(ℂ)` is a closed subset of `ℂ⁴`.** -/
theorem isClosedEmbedding_entries : IsClosedEmbedding entries := by
  refine ⟨⟨⟨rfl⟩, fun g h e => ?_⟩, ?_⟩
  · simp only [entries, Prod.mk.injEq] at e
    exact SL_ext e.1 e.2.1 e.2.2.1 e.2.2.2
  · have : Set.range entries = {x : ℂ × ℂ × ℂ × ℂ | x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} := by
      ext x
      constructor
      · rintro ⟨g, rfl⟩; exact det_SL g
      · intro hx
        exact ⟨mkSL _ _ _ _ hx, by simp [entries, ent_mkSL]⟩
    rw [this]
    exact isClosed_eq (by fun_prop) continuous_const

instance : LocallyCompactSpace SL2 := isClosedEmbedding_entries.locallyCompactSpace

instance : SecondCountableTopology SL2 := isClosedEmbedding_entries.isEmbedding.secondCountableTopology

instance : T2Space SL2 := isClosedEmbedding_entries.isEmbedding.t2Space

instance : IsTopologicalGroup SL2 where
  continuous_mul := by
    refine continuous_induced_rng.2 ?_
    have h0 : Continuous entries := isClosedEmbedding_entries.continuous
    have h1 : Continuous fun x : (ℂ × ℂ × ℂ × ℂ) × (ℂ × ℂ × ℂ × ℂ) =>
        (x.1.1 * x.2.1 + x.1.2.1 * x.2.2.2.1, x.1.1 * x.2.2.1 + x.1.2.1 * x.2.2.2.2,
          x.1.2.2.1 * x.2.1 + x.1.2.2.2 * x.2.2.2.1, x.1.2.2.1 * x.2.2.1 + x.1.2.2.2 * x.2.2.2.2) := by
      fun_prop
    have e : (entries ∘ fun x : SL2 × SL2 => x.1 * x.2) = fun x =>
        ((entries x.1).1 * (entries x.2).1 + (entries x.1).2.1 * (entries x.2).2.2.1,
          (entries x.1).1 * (entries x.2).2.1 + (entries x.1).2.1 * (entries x.2).2.2.2,
          (entries x.1).2.2.1 * (entries x.2).1 + (entries x.1).2.2.2 * (entries x.2).2.2.1,
          (entries x.1).2.2.1 * (entries x.2).2.1 + (entries x.1).2.2.2 * (entries x.2).2.2.2) :=
      funext fun x => by simp [entries, ent_mul, e00_mul, e01_mul, e10_mul, e11_mul]
    rw [e]
    exact h1.comp ((h0.comp continuous_fst).prodMk (h0.comp continuous_snd))
  continuous_inv := by
    refine continuous_induced_rng.2 ?_
    have h1 : Continuous fun x : ℂ × ℂ × ℂ × ℂ => (x.2.2.2, -x.2.1, -x.2.2.1, x.1) := by fun_prop
    have e : (entries ∘ fun g : SL2 => g⁻¹) = fun g =>
        ((entries g).2.2.2, -(entries g).2.1, -(entries g).2.2.1, (entries g).1) := funext fun g => by
      have hi : g⁻¹ = mkSL (e11 (ent g)) (-e01 (ent g)) (-e10 (ent g)) (e00 (ent g))
          (by linear_combination det_SL g) := inv_eq_of_mul_eq_one_right (by
        have hd := det_SL g
        refine SL_ext ?_ ?_ ?_ ?_ <;>
          simp only [ent_mul, ent_mkSL, ent_one, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
            e10_ofE, e11_ofE, e00_one, e01_one, e10_one, e11_one]
        · linear_combination hd
        · ring
        · ring
        · linear_combination hd)
      show entries g⁻¹ = _
      rw [hi]; simp [entries, ent_mkSL]
    rw [e]
    exact h1.comp isClosedEmbedding_entries.continuous

end QOU.HyperbolicVolume
