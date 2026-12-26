import QOU.Transcendental.SpecialFunctions.QPolylog.TendstoTrunc
import QOU.Transcendental.SpecialFunctions.QPolylog.SummableQTerm

/-!
# The multiple polylogarithms converge for `‖q‖ < 1` and `‖zᵢ‖ < 1`

Each depth-one series converges absolutely, so the nested sum does.

Archimedean step: T3 exists_hasQLi
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- `Li_{n₁,…,n_m}(z₁,…,z_m; q)` converges for `‖q‖ < 1` and `‖zᵢ‖ < 1`. -/
theorem exists_hasQLi {q : A} (hq : ‖q‖ < 1) {m : ℕ} (n : Fin m → ℕ) (z : Fin m → A)
    (hz : ∀ i, ‖z i‖ < 1) : ∃ s, HasQLi q n z s := by
  obtain ⟨s, hs, _⟩ := tendsto_trunc (fun i => qTerm q (n i) (z i))
    fun i => summable_qTerm hq (hz i) (n i)
  exact ⟨s, (hasQLi_iff _ _ _ _).mpr hs⟩

end QOU.SpecialFunctions.QPolylog
