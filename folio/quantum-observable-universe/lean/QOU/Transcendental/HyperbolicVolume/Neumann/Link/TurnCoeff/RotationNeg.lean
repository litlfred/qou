import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff.EqOrNegOfSq

/-!
# `rotation_neg`

Archimedean step: T1 rotation_neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem rotation_neg {u v : Circle} (h : (u : ℂ) = -v) : rotation u = -rotation v := by
  obtain ⟨h1, h2, h3, h4⟩ := rotation_entries u
  obtain ⟨h1', h2', h3', h4'⟩ := rotation_entries v
  have hn : ∀ i j, (-rotation v) i j = -(rotation v i j) := fun i j => by simp
  apply Subtype.ext
  ext i j
  fin_cases i <;> fin_cases j
  · exact (h1.trans (h.trans (by rw [h1']))).trans (hn 0 0).symm
  · exact (h2.trans (by rw [h2', neg_zero])).trans (hn 0 1).symm
  · exact (h3.trans (by rw [h3', neg_zero])).trans (hn 1 0).symm
  · exact (h4.trans (by rw [h, h4', star_neg])).trans (hn 1 1).symm

end QOU.HyperbolicVolume.Neumann
