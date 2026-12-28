import Mathlib.Analysis.Real.Hyperreal

/-!
# A real sequence converges exactly when its values at all infinite indices agree

An infinite hypernatural index is the class, along the hyperfilter, of a map `g : ℕ → ℕ`
that tends to infinity along the hyperfilter. The value of a real sequence `a` at that index
is the hyperreal `ofSeq (a ∘ g)`. The index `ω` is the class of the identity map.

* `Hyperreal.tendsto_iff_forall_isSt`: `a` tends to `L` if and only if the value of `a` at
  every infinite index has standard part `L`.
* The value at the single index `ω` does not suffice: see `HyperrealSingleIndex`.

Archimedean step: T3 `Hyperreal.tendsto_iff_forall_isSt`
-/

open Filter Topology

namespace Hyperreal

/-- `x` has standard part `r`. This was `Hyperreal.IsSt` in Mathlib before Lean v4.35. -/
def IsSt (x : ℝ*) (r : ℝ) : Prop :=
  ∀ δ : ℝ, 0 < δ → (r - δ : ℝ*) < x ∧ x < r + δ

/-- `x` exceeds every real number. This was `Hyperreal.InfinitePos` in Mathlib before Lean
v4.35. -/
def InfinitePos (x : ℝ*) : Prop :=
  ∀ r : ℝ, (r : ℝ*) < x

/-- The value of `f` at `ω` has standard part `r` iff `f` tends to `r` along the
hyperfilter. -/
theorem isSt_ofSeq_iff_tendsto {f : ℕ → ℝ} {r : ℝ} :
    IsSt (ofSeq f) r ↔ Tendsto f (hyperfilter ℕ) (𝓝 r) := by
  rw [(nhds_basis_Ioo_pos r).tendsto_right_iff]
  refine forall₂_congr fun δ _ => ?_
  exact ((ofSeq_lt_ofSeq (f := fun _ => r - δ)).and (ofSeq_lt_ofSeq (g := fun _ => r + δ))).trans
    eventually_and.symm

/-- A sequence tends to `L` iff its value at every infinite index has standard part `L`. -/
theorem tendsto_iff_forall_isSt {a : ℕ → ℝ} {L : ℝ} :
    Tendsto a atTop (𝓝 L) ↔
      ∀ g : ℕ → ℕ, Tendsto g (hyperfilter ℕ) atTop → IsSt (ofSeq (a ∘ g)) L := by
  refine ⟨fun h g hg => isSt_ofSeq_iff_tendsto.2 (h.comp hg), fun h => ?_⟩
  by_contra hn
  obtain ⟨s, hs, hfr⟩ := not_tendsto_iff_exists_frequently_notMem.1 hn
  obtain ⟨g, hg, hgs⟩ := extraction_of_frequently_atTop hfr
  have ht := isSt_ofSeq_iff_tendsto.1
    (h g (hg.tendsto_atTop.mono_left Nat.hyperfilter_le_atTop))
  obtain ⟨n, hn⟩ := (ht.eventually hs).exists
  exact hgs n hn

end Hyperreal
