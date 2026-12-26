/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.AltHomotopy
import MathlibExt.CuspChains.Alt

/-!
# Moving the vertices of a cycle does not change its class

Let `r : X → X` be a map that commutes with the action of a group `Γ`, and let `z` be a chain of tuples of `n + 1`
points of `X` whose boundary vanishes modulo `Γ`, orientation and tuples with a repeated point. Then `(n + 1)!` times
the difference of `r z` and `z` is a boundary modulo the same relations (`push_sub_mem_bd`).

**Why.** The prism between `c` and `r c` shows this when the boundary of `c` vanishes modulo `Γ` alone. The
antisymmetrisation of `z` is such a chain, and it is `(n + 1)! z` modulo the relations. No factorial is inverted.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains

variable {R : Type} [CommRing R] {X Γ : Type} [Group Γ] [MulAction Γ X]

theorem trans_le_rel (n : ℕ) : trans R X Γ n ≤ rel R Γ X n :=
  Submodule.span_le.2 fun _ ⟨s, g, h⟩ => h ▸ smul_mem_rel s g

/-- **Moving the vertices of a cycle by an equivariant map does not change its class**, up to a factorial. -/
theorem push_sub_mem_bd {r : X → X} (hr : ∀ (g : Γ) x, r (g • x) = g • r x) {n : ℕ} {z : C R X (n + 1)}
    (hz : d R X n z ∈ rel R Γ X n) :
    (n + 1).factorial • (push R r (n + 1) z - z) ∈ bd R Γ X (n + 1) := by
  have h1 : prism R r n (d R X n (alt R X (n + 1) z)) ∈ bd R Γ X (n + 1) := by
    refine rel_le_bd _ (trans_le_rel _ (prism_mem_trans hr ?_))
    rw [d_alt]
    exact nsmul_mem (alt_rel hz) _
  have h2 := d_prism r (alt R X (n + 1) z)
  rw [push_alt, ← map_sub] at h2
  have h3 := rel_le_bd _ (alt_sub_mem_rel (Γ := Γ) (push R r (n + 1) z - z))
  rw [← h2] at h3
  have h4 := Submodule.sub_mem _ (Submodule.add_mem _ (d_mem_bd (G := Γ) (prism R r (n + 1) (alt R X (n + 1) z))) h1) h3
  rwa [sub_sub_cancel] at h4

end MathlibExt.CuspChains
