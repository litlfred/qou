/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.GenericConeDecomposition

/-!
# A rational cone is a disjoint union of half-open simplicial cones

`GenericConeDecomposition` treats vectors that span the space. Here the vectors `v` are arbitrary:
the decomposition is carried out in their span. The cone is the disjoint union, over a finite family
of linearly independent subsets `F`, of the cones on `F` with some walls removed; the walls are
chosen by one vector `u` in the interior of the cone.
-/

set_option autoImplicit false

namespace MathlibExt.ConeHalfOpenCover

open Finset LexMinimalCone GenericConeDecomposition

variable {n : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W]

/-- The condition on a coordinate: non-negative, and positive if the wall is removed. -/
def Kept (γ α : ℚ) : Prop := 0 ≤ α ∧ (α = 0 → 0 < γ)

instance (γ α : ℚ) : Decidable (Kept γ α) := by unfold Kept; infer_instance

/-- The vectors as elements of their span. -/
def restr (v : Fin n → W) (i : Fin n) : spanOn v univ :=
  ⟨v i, Pi.single i 1, fun j hj => absurd (mem_univ j) hj, by simp [comb, Pi.single_apply]⟩

theorem coe_comb_restr (v : Fin n → W) (a : Fin n → ℚ) :
    ((comb (restr v) a : spanOn v univ) : W) = comb v a := by
  simp [comb, restr]

theorem comb_restr_eq_iff (v : Fin n → W) (a : Fin n → ℚ) (x : spanOn v univ) :
    comb (restr v) a = x ↔ comb v a = x := by
  rw [← coe_comb_restr v a, Subtype.coe_inj]

/-- **The decomposition.** -/
theorem exists_cover (v : Fin n → W) : ∃ (c : Fin n → ℚ) (G : Finset (Finset (Fin n))),
    (∀ i, 0 < c i) ∧ (∀ F ∈ G, Good v F ∧ ∃ e, SuppIn F e ∧ comb v e = comb v c) ∧
      ∀ x, InCone v x ↔ ∃ F ∈ G, HalfOpenAt v F (comb v c) x := by
  have hspan : Spans (restr v) univ := by
    rintro ⟨x, a, ha, hax⟩
    exact ⟨a, ha, (comb_restr_eq_iff v a _).2 hax⟩
  obtain ⟨c, hc, hu⟩ := exists_generic hspan
  have hcc : ((comb (restr v) c : spanOn v univ) : W) = comb v c := coe_comb_restr v c
  have hhalf : ∀ F (x : spanOn v univ), HalfOpenAt (restr v) F (comb (restr v) c) x ↔
      HalfOpenAt v F (comb v c) x := fun F x => by
    simp only [HalfOpenAt, comb_restr_eq_iff, hcc]
  refine ⟨c, (Set.toFinite {F | GoodBasis (restr v) F}).toFinset, hc, fun F hF => ?_, fun x => ?_⟩
  · have hF : GoodBasis (restr v) F := by simpa using hF
    obtain ⟨e, he, hec⟩ := hF.2 (comb (restr v) c)
    refine ⟨fun m hm => hF.1 m ((comb_restr_eq_iff v m 0).2 hm), e, he, ?_⟩
    rw [comb_restr_eq_iff, hcc] at hec; exact hec
  · have hcone : InCone (restr v) (comb (restr v) c) := ⟨c, fun i => (hc i).le, rfl⟩
    constructor
    · rintro ⟨a, ha, rfl⟩
      have h1 : InCone (restr v) (comb (restr v) a) := ⟨a, ha, rfl⟩
      obtain ⟨F, hF, h2⟩ := (stays_iff hu).1 (stays_of_inCone hcone h1)
      rw [hhalf, coe_comb_restr] at h2
      exact ⟨F, by simpa using hF, h2⟩
    · rintro ⟨F, -, a, e, ha, -, hax, -, hpos⟩
      refine ⟨a, fun i => ?_, hax⟩
      by_cases hi : i ∈ F
      · exact (hpos i hi).1
      · rw [ha i hi]

end MathlibExt.ConeHalfOpenCover
