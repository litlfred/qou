import QOU.Transcendental.HyperbolicVolume.Neumann.ChernSimonsWellDefined
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.ComplexVolume
import QOU.Transcendental.HyperbolicVolume.Neumann.Statement

/-!
# The Chern–Simons invariant of a manifold in Neumann's theorem exists

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`. The ideal tetrahedra are a fundamental domain, and their volumes
are finite.

Archimedean step: T3 Surgery.exists_isChernSimons
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.ThurstonVolumeAdditivity

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} {B : Cusps h ι}

/-- **The invariant exists** for the complete manifold of an ideal triangulation and for every hyperbolic Dehn filling, and it is unique modulo `π²`. -/
theorem Surgery.exists_isChernSimons (M : Surgery B) :
    ∃ x, IsChernSimons M.Γ x ∧ ∀ y, IsChernSimons M.Γ y → ∃ n : ℤ, y = x + n * Real.pi ^ 2 := by
  haveI := M.countable
  have hD := M.tiling.isFundamentalDomain
  have hvol : quotientVolume M.Γ ≠ ⊤ := by rw [quotientVolume_eq_sum_D M.Γ M.tiling]; exact ENNReal.ofReal_ne_top
  obtain ⟨V, hV⟩ := exists_isComplexVolume hD (quotientVolume_eq M.Γ hD ▸ hvol) M.free
  refine ⟨V.im, ⟨V, hV, rfl⟩, fun y hy => ?_⟩
  obtain ⟨n, hn⟩ := hy.exists_sub_eq M.free hvol ⟨V, hV, rfl⟩
  exact ⟨n, by linarith⟩

end QOU.HyperbolicVolume.Neumann
