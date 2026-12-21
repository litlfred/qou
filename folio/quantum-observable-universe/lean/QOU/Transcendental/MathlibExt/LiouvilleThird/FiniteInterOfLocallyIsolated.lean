import QOU.Transcendental.MathlibExt.EllipticDivisorDegree
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `LiouvilleThird`, step 1 of 4: `finite_inter_of_locally_isolated`

Split from `QOU.Transcendental.MathlibExt.LiouvilleThird` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 finite_inter_of_locally_isolated
-/

open Filter Topology Complex Metric

namespace LiouvilleThird

/-- A set that is locally isolated near every point of a compact set meets that
compact set in finitely many points. -/
theorem finite_inter_of_locally_isolated {B K : Set ℂ} (hK : IsCompact K)
    (hloc : ∀ x ∈ K, ∀ᶠ z in 𝓝[≠] x, z ∉ B) : (K ∩ B).Finite := by
  have hU : ∀ x ∈ K, {z | z ≠ x → z ∉ B} ∈ 𝓝 x := by
    intro x hx
    have := hloc x hx
    rw [eventually_nhdsWithin_iff] at this
    exact this
  obtain ⟨t, -, hcov⟩ := hK.elim_nhds_subcover (fun x => {z | z ≠ x → z ∉ B}) hU
  refine (t.finite_toSet).subset ?_
  rintro b ⟨hbK, hbB⟩
  obtain ⟨x, hx, hbx⟩ := Set.mem_iUnion₂.mp (hcov hbK)
  by_contra hbt
  have hne : b ≠ x := fun h => hbt (h ▸ hx)
  exact hbx hne hbB
end LiouvilleThird
