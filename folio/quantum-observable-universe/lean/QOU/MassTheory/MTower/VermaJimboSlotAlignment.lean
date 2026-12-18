import QOU.MassTheory.MTower.SlotExclusionLevels

/-!
# QOU.MassTheory.MTower.VermaJimboSlotAlignment

**N20, identification I1 repaired at the level of weights** (2026-12-13).

The 2026-12-05 attack read the slot levels as the weight vectors `v_m` of the Verma module
`M(−ρ)`, with `K`-weight `q^{−(2m+1)}`, and found that `v_m ⊗ v_m` is an eigenvector of the Verma
`R`-matrix only at `m = 0`, so the cited exclusion principle could not be applied to slot levels.

This file splits the two roles that reading gave the Verma module:

* the **weights** `d m` (for the slot, `d m = q^{−(2m+1)}`, the `K`-weights of `M(−ρ)`) act on a
  pair state as the diagonal grading `(D ⊗ D) f k l = d k · d l · f k l`;
* the **braiding** is Jimbo's braiding `HeckeSignChannelIsFermi.braid` on the level labels
  `Fin n` (the `gl_n` fundamental, in which equal labels have eigenvalue `q` only).

`braid_gradePair`: the grading commutes with the braiding, for **any** weights `d`, over any
commutative ring. So `gradePair_isSign` / `gradePair_isSym`: the grading preserves both channels.
With `sign_channel_same_level_vanishes`, no two strands share a level in the `−q⁻¹` channel, and
the graded count of the allowed occupations is `exclusion_product_eq_sum_subsets` with
`K m = d m`. `vermaWeight` instantiates `d` with the `M(−ρ)` weights.

What this does not show: that the slot levels **are** a weight basis of a matter strand's own
space (that identification is the remaining choice), and anything about the Verma module's own
`R`-matrix or its `E`, `F` action; only its `K`-weights are used. Finitely many levels `n`; the
infinite slot is the `t`-adic limit (not formalised here).

Generic commutative ring, no `sorry`, no axiom, no measured input.
-/

set_option autoImplicit false

namespace QOU.MTower.VermaJimboSlotAlignment

open QOU.EightfoldWay.HeckeSignChannelIsFermi

variable {K : Type*} [CommRing K] {n : ℕ}

/-- The diagonal weight grading `D ⊗ D` on pair states. -/
def gradePair (d : Fin n → K) (f : Fin n → Fin n → K) (k l : Fin n) : K :=
  d k * d l * f k l

/-- **The weight grading commutes with Jimbo's braiding**, for any weights. -/
theorem braid_gradePair (q : K) (d : Fin n → K) (f : Fin n → Fin n → K) :
    braid q (gradePair d f) = gradePair d (braid q f) := by
  funext k l
  by_cases hkl : k = l
  · subst hkl; simp [braid, gradePair]; ring
  · by_cases hlt : k < l
    · simp [braid, gradePair, hkl, hlt]; ring
    · simp [braid, gradePair, hkl, hlt]; ring

/-- The grading preserves the `−q⁻¹` channel. -/
theorem gradePair_isSign {q : K} (d : Fin n → K) {f : Fin n → Fin n → K}
    (hf : IsSignState q f) : IsSignState q (gradePair d f) := by
  intro k l
  have h := congrFun (congrFun (braid_gradePair q d f) k) l
  rw [h]
  unfold gradePair
  rw [hf k l]
  ring

/-- The grading preserves the `q` channel. -/
theorem gradePair_isSym {q : K} (d : Fin n → K) {f : Fin n → Fin n → K}
    (hf : IsSymState q f) : IsSymState q (gradePair d f) := by
  intro k l
  have h := congrFun (congrFun (braid_gradePair q d f) k) l
  rw [h]
  unfold gradePair
  rw [hf k l]
  ring

/-- The `K`-weights of the Verma module `M(−ρ)`: level `m` has weight `q^{−(2m+1)}`. -/
noncomputable def vermaWeight (q : K) (m : Fin n) : K :=
  Ring.inverse q ^ (2 * (m : ℕ) + 1)

/-- With the Verma weights as grading and Jimbo's braiding on the levels, a graded pair state in
the `−q⁻¹` channel has no two strands on one level (the exclusion slot), for `q`, `q² + 1` units. -/
theorem verma_graded_sign_same_level_vanishes {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    {f : Fin n → Fin n → K} (hf : IsSignState q f) (k : Fin n) :
    gradePair (vermaWeight q) f k k = 0 :=
  QOU.MTower.SlotExclusionLevels.sign_channel_same_level_vanishes hq h2
    (gradePair_isSign (vermaWeight q) hf) k

/-- The graded count of exclusion occupations over the first `L` levels is the exclusion slot
product with the Verma weights. -/
theorem verma_exclusion_slot (q x : K) (L : ℕ) :
    ∏ m ∈ Finset.range L, (1 + x * Ring.inverse q ^ (2 * m + 1))
      = ∑ s ∈ (Finset.range L).powerset, x ^ s.card * ∏ m ∈ s, Ring.inverse q ^ (2 * m + 1) :=
  QOU.MTower.SlotExclusionLevels.exclusion_product_eq_sum_subsets
    (fun m => Ring.inverse q ^ (2 * m + 1)) x L

end QOU.MTower.VermaJimboSlotAlignment
