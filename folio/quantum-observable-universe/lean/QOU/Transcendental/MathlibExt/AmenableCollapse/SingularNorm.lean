/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.AmenableCollapse.Collapse
import QOU.Transcendental.MathlibExt.AmenableCollapse.HahnBanach
import MathlibExt.CuspChains.Simplices

/-!
# The relative simplicial norm equals the norm on tuples of cusps

Let `M` be the quotient of `Y` by `Γ`, with horoballs that cover the complement of a set `K`
(`MathlibExt.CuspChains.Cusps.Quot`), and suppose that the cusps carry invariant means (`CuspMeans`). A chain
`y` of tuples of points of `Y`, whose boundary consists of translates and of tuples in one horoball,
gives a singular chain `str y` of `M` with boundary off `K`, and a chain `κ y` of tuples of cusps. Then the
following two sets have the same lower bounds (`isGLB_relative_iff`):

* the `ℓ¹` norms of the singular chains that differ from `str y` by a boundary and a chain off `K`; the
  infimum is the relative simplicial norm of the class of `str y` in `(M, M - K)`;
* the `ℓ¹` norms of the chains of tuples of cusps that differ from `κ y` by relations and boundaries.

**Why.** The cusps of the vertices of a lift turn a singular chain into a chain of tuples of cusps
(`Quot.exists_back`), which does not increase the norm. For the other direction, the norm of a class is
the value of a bounded cocycle (`exists_functional`), and this value is bounded by the norm on tuples
of cusps (`CuspMeans.abs_pairing_le`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AmenableCollapse

open Finsupp OrbitChains CuspChains GromovNorm Smearing LinearSimplices SingularSubdivision
  SingularAffine LocalHomology MayerVietorisChains ManifoldLocalHomology SingularNaturality

variable {Γ S Y M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ Y] [TopologicalSpace Y]
  [TopologicalSpace M] {H : Cusps Γ S Y} {st : Straight Γ Y} {p : C(Y, M)} {K : Set M} {U : S → Set Y}

/-- Boundaries and chains off `K`. -/
def relBd (K : Set M) (n : ℕ) : Submodule ℝ (SC (singular M) ℝ n) :=
  LinearMap.range (sbd (A := singular M) (k := ℝ) n) ⊔ (onSetCpx ℝ (inS Kᶜ)).N n

/-- **The relative simplicial norm is the norm on tuples of cusps.** -/
theorem isGLB_relative_iff (Q : H.Quot st p K U) (m : CuspMeans H) {n : ℕ} {y : C ℝ Y (n + 2)}
    (hy : d ℝ Y (n + 1) y ∈ trans ℝ Y Γ (n + 1) ⊔ H.on ℝ (n + 1)) {b : ℝ} :
    IsGLB (l1 '' {u : SC (singular M) ℝ (n + 1) | u - str ℝ st p (n + 1) y ∈ relBd K (n + 1)}) b ↔
      IsGLB (l1 '' {c : C ℝ S (n + 2) | c - push ℝ H.κ (n + 2) y ∈ bd ℝ Γ S (n + 2)}) b := by
  suffices h : lowerBounds (l1 '' {u : SC (singular M) ℝ (n + 1) |
      u - str ℝ st p (n + 1) y ∈ relBd K (n + 1)}) =
      lowerBounds (l1 '' {c : C ℝ S (n + 2) | c - push ℝ H.κ (n + 2) y ∈ bd ℝ Γ S (n + 2)}) by
    rw [IsGLB, IsGLB, h]
  refine Set.Subset.antisymm ?_ ?_
  · rintro b hb _ ⟨c, hc, rfl⟩
    have hc0 := l1_nonneg c
    rcases le_total b 0 with h0 | h0
    · exact h0.trans hc0
    obtain ⟨φ, hφW, hφ, hφb⟩ := exists_functional (relBd K (n + 1)) (str ℝ st p (n + 1) y) h0
      fun w hw => hb ⟨_, by rw [Set.mem_setOf_eq, add_sub_cancel_left]; exact hw, rfl⟩
    let f : (Fin (n + 2) → Y) → ℝ := fun s => φ (str ℝ st p (n + 1) (single s 1))
    have hf : IsCuspCocycle H f 1 :=
      { le := fun s => by
          refine (hφ _).trans_eq ?_
          rw [str_single, l1_single, abs_one]
        smul := fun g s => by
          have : p.comp (st.S (n + 1) (g • s)) = p.comp (st.S (n + 1) s) := ContinuousMap.ext fun t =>
            (congrArg p (st.smul (n + 1) g s t)).trans (Q.inv g _)
          simp only [f, str_single, this]
        face := fun s => by
          have h1 := hφW (str ℝ st p (n + 1) (dS ℝ s)) (Submodule.mem_sup_left
            ⟨str ℝ st p (n + 2) (single s 1), by rw [sbd_str, d_single]⟩)
          simpa only [dS, map_sum, map_smul, smul_eq_mul] using h1
        on := fun s hs => hφW _ (Submodule.mem_sup_right (Q.str_mem (Submodule.mem_sup_right
          (single_mem (P := {s | ∃ c, ∀ i, s i ∈ H.B c}) hs 1)))) }
    have h1 := m.abs_pairing_le hf hy hc
    have h2 : linearCombination ℝ f y = φ (str ℝ st p (n + 1) y) := by
      suffices h : linearCombination ℝ f = φ ∘ₗ str ℝ st p (n + 1) from LinearMap.congr_fun h y
      exact chain_ext fun s => by simp [f]
    rw [h2, one_mul] at h1
    exact hφb.trans ((le_abs_self _).trans h1)
  · rintro b hb _ ⟨u, hu, rfl⟩
    obtain ⟨v, h1, h2, h3⟩ := Q.exists_back ℝ n
    let bk : SC (singular M) ℝ (n + 1) →ₗ[ℝ] C ℝ S (n + 2) := lmapDomain ℝ ℝ v
    have h4 : relBd K (n + 1) ≤ (bd ℝ Γ S (n + 2)).comap bk :=
      sup_le (by rintro _ ⟨t, rfl⟩; exact h2 t) fun w hw => rel_le_bd _ (h3 w hw)
    have h5 : bk (u - str ℝ st p (n + 1) y) ∈ bd ℝ Γ S (n + 2) := h4 hu
    rw [map_sub] at h5
    have h6 : bk (str ℝ st p (n + 1) y) - push ℝ H.κ (n + 2) y ∈ bd ℝ Γ S (n + 2) :=
      rel_le_bd _ (h1 y)
    have h7 : bk u - push ℝ H.κ (n + 2) y ∈ bd ℝ Γ S (n + 2) := by
      have := Submodule.add_mem _ h5 h6
      rwa [sub_add_sub_cancel] at this
    exact (hb ⟨bk u, h7, rfl⟩).trans (l1_mapDomain_le v u)

end MathlibExt.AmenableCollapse
