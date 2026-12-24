import QOU.Transcendental.Representations.SU2Irreducibles.EqBotOrTop
import QOU.Transcendental.Representations.SU2Irreducibles.ExistsIntertwiner

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `exists_iso_repV`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `exists_iso_repV`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)
variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

section Main

variable [IsTopologicalGroup G] [CompactSpace G]
  {W : Type*} [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (π : Representation ℂ G W)

/-- **The irreducible representations of `SU(2)`.** Every finite-dimensional irreducible continuous
complex representation of `SU(2)` is isomorphic to `V(n)` for exactly one `n`. The dimension of
`V(n)` is `n + 1`, so `n + 1 = dim W`. -/
theorem exists_iso_repV [Nontrivial W]
    (hπ : ∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun x => φ (π x w))
    (hirr : ∀ p : Submodule ℂ W, (∀ x, ∀ w ∈ p, π x w ∈ p) → p = ⊥ ∨ p = ⊤) :
    ∃! n, ∃ T : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] W, ∀ x v, T (repV n (q x) v) = π x (T v) := by
  obtain ⟨n, T, hT, hTe⟩ := h.exists_intertwiner π hπ
  have hker : LinearMap.ker T = ⊥ := (h.eq_bot_or_top _ fun x v hv => by
    rw [LinearMap.mem_ker] at hv ⊢; rw [hTe, hv, map_zero]).resolve_right fun e =>
      hT (LinearMap.ker_eq_top.1 e)
  have hran : LinearMap.range T = ⊤ := (hirr _ fun x w hw => by
    obtain ⟨v, rfl⟩ := hw; exact ⟨_, hTe x v⟩).resolve_left fun e =>
      hT (LinearMap.range_eq_bot.1 e)
  refine ⟨n, ⟨LinearEquiv.ofBijective T
    ⟨LinearMap.ker_eq_bot.1 hker, LinearMap.range_eq_top.1 hran⟩, hTe⟩, ?_⟩
  rintro m ⟨S, -⟩
  have h1 := S.finrank_eq
  have h2 := (LinearEquiv.ofBijective T
    ⟨LinearMap.ker_eq_bot.1 hker, LinearMap.range_eq_top.1 hran⟩).finrank_eq
  rw [Module.finrank_fin_fun] at h1 h2
  omega

end Main

end IsSU2

end QOU.SU2
