import QOU.Transcendental.SolovayKitaev.TangentLimit
import Mathlib.Topology.Algebra.Group.SubmonoidClosure

/-!
# An element of infinite order gives a tangent direction

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `exists_tangent_of_infinite_order`
-/

set_option autoImplicit false

open scoped BigOperators
open Filter Topology

namespace QOU.InformationTheory

section
variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [Nontrivial 𝓡] [FiniteDimensional ℝ 𝓡]

/-- **A closed group with an element of infinite order has a tangent direction.** -/
theorem exists_tangent_of_infinite_order {K : Subgroup (unitary 𝓡)}
    (hK : IsClosed (K : Set (unitary 𝓡))) {g : unitary 𝓡} (hg : g ∈ K)
    (hinf : ∀ n : ℕ, 0 < n → g ^ n ≠ 1) : ∃ X ∈ tangentSpace K, X ≠ 0 := by
  have : CompactSpace (unitary 𝓡) := isCompact_iff_compactSpace.1 isCompact_unitary
  have hc : Continuous fun u : unitary 𝓡 => ‖(u : 𝓡) - 1‖ := by fun_prop
  have hex : ∀ j : ℕ, ∃ k : ℕ, 0 < k ∧ ‖((g ^ k : unitary 𝓡) : 𝓡) - 1‖ < 1 / ((j : ℝ) + 1) := by
    intro j
    have h1 := (mapClusterPt_iff_frequently.1 (mapClusterPt_one_atTop_pow g))
      {u | ‖(u : 𝓡) - 1‖ < 1 / ((j : ℝ) + 1)}
      ((isOpen_lt hc continuous_const).mem_nhds (by simp; positivity))
    obtain ⟨k, hk, hk'⟩ := (h1.and_eventually (eventually_gt_atTop 0)).exists
    exact ⟨k, hk', hk⟩
  choose k hk0 hk using hex
  obtain ⟨X, -, hX, h1, -, -⟩ := exists_tangent_of_tendsto_one hK
    (y := fun j => g ^ k j) (fun j => K.pow_mem hg _) (fun j => hinf _ (hk0 j))
    (squeeze_zero (fun _ => norm_nonneg _) (fun j => (hk j).le)
      tendsto_one_div_add_atTop_nhds_zero_nat)
  exact ⟨X, hX, fun h => by simp [h] at h1⟩

end

end QOU.InformationTheory
