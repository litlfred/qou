import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# N44 pulled back: local configurations in a tetrahedral layer are counted by a smaller layer

Closed tetrahedral layers of the `D₃ ≅ A₃` lattice are dilates of one simplex. In barycentric
coordinates the `m`-th dilate is `{x : Fin 4 → ℤ | xᵢ ≥ 0, Σ xᵢ = m}`. A local configuration is
a finite set `C` of lattice differences (`Σ cᵢ = 0`, `0 ∈ C`), for instance the vertices of an
edge together with the tetrahedra and octahedra around it.

`translates_iff_smaller_dilate`: a translate `v + C` lies in the `m`-th dilate exactly when
`v − a` lies in the `(m − Σ aᵢ)`-th dilate, where `aᵢ = max_{c ∈ C} (−cᵢ)`. So the number of
placements of `C` in layer `m` is the number of lattice points of a smaller dilate, a cubic
polynomial in `m` (stars and bars, `C(m − Σa + 3, 3)`).

Consequence for N44: any edge-share rule whose weight depends only on the local occupancy class
`k = t_e + o_e` gives a cluster energy on the closed layers that is a cubic polynomial in the
layer index. The interpolant is therefore fixed on the layers by four coefficients
(`n³, n², n, 1`): bulk fixes the first, the `K₄` value fixes one more, and the choice reduces to
two numbers (the shares of the boundary classes), which is what the dihedral weighting fixes.

Integers and finite sets only (no field, no matrix); the audit classes it at T2 because of `ℤ`.
-/

namespace QOU.PreTranscription.T2SimplexDilateTranslates

open Finset

/-- The `m`-th dilate of the standard simplex in barycentric coordinates. -/
def InDilate (m : ℤ) (x : Fin 4 → ℤ) : Prop := (∀ i, 0 ≤ x i) ∧ ∑ i, x i = m

theorem translates_iff_smaller_dilate (C : Finset (Fin 4 → ℤ)) (a : Fin 4 → ℤ)
    (hC0 : (0 : Fin 4 → ℤ) ∈ C) (hCsum : ∀ c ∈ C, ∑ i, c i = 0)
    (ha_le : ∀ c ∈ C, ∀ i, -c i ≤ a i) (ha_att : ∀ i, ∃ c ∈ C, -c i = a i)
    (m : ℤ) (v : Fin 4 → ℤ) :
    (∀ c ∈ C, InDilate m (v + c)) ↔ InDilate (m - ∑ i, a i) (v - a) := by
  constructor
  · intro h
    have hv : ∑ i, v i = m := by simpa using (h 0 hC0).2
    refine ⟨fun i => ?_, ?_⟩
    · obtain ⟨c, hc, hci⟩ := ha_att i
      have := (h c hc).1 i
      simp only [Pi.add_apply] at this
      simp only [Pi.sub_apply]; linarith
    · simp only [Pi.sub_apply, sum_sub_distrib, hv]
  · rintro ⟨hpos, hsum⟩ c hc
    refine ⟨fun i => ?_, ?_⟩
    · have h1 := hpos i
      have h2 := ha_le c hc i
      simp only [Pi.sub_apply] at h1
      simp only [Pi.add_apply]; linarith
    · simp only [Pi.sub_apply, sum_sub_distrib] at hsum
      simp only [Pi.add_apply, sum_add_distrib, hCsum c hc]
      linarith

end QOU.PreTranscription.T2SimplexDilateTranslates
