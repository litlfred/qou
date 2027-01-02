import QOU.Transcendental.HyperbolicVolume.Neumann.ChernSimonsWellDefined
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.ComplexVolume
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.DomainOfTorsionFree
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEq

/-!
# The Chern–Simons invariant of a hyperbolic manifold of finite volume exists

`IsChernSimons Γ x` says that some special singular frame field on `ℍ³/Γ` gives the value `x`. Here such a frame field is constructed for every
discrete torsion-free group `Γ` of finite covolume, and its density is proved to be integrable. The value is unique modulo `π²` by
`IsChernSimons.exists_sub_eq`.

1. `exists_isFundamentalDomain_of_torsionFree`: the group is countable, acts freely and properly, and has a measurable fundamental domain
   (`finite_of_isolated`, `kleinian_of_torsionFree`, `exists_isFundamentalDomain_of_cover`).
2. `exists_cuspData`: there are finitely many cusps, with disjoint horoballs, and the orbit of a compact set covers the rest. An element that
   preserves a horoball is `±` a translation. The signs are a homomorphism from the lattice of the cusp to `±1`, and the coordinates are chosen so
   that it is trivial or is `(-1)ⁿ` on the translations by `m + n Y i` (`exists_cusp_reps`, `cusp_span`, `exists_cusp_normal`).
3. `CuspData.exists_cusp_field`: in a cusp with trivial signs the frame is the linear one. In the other cusps there is one closed curve in each
   horosphere, the frame turns once around it, and above the curve the linear frame is reached with the right sign (`exists_turn_function`,
   `exists_half_phase`, `exists_cusp_model`).
4. `CuspData.exists_cuspFrame`: these frames are carried to all horoballs by the group.
5. `CuspFrame.exists_section`: the frame extends over the compact part. A lift to a frame is a unitary matrix, which is given by its first
   column, a vector in `ℂ² ∖ 0`. An equivariant section with values in `ℂ²` exists by a partition of unity, and it can be moved off zero, since
   `ℂ²` has real dimension four and the space has dimension three (`exists_equivariant_ne_zero`, `exists_unitary_of_vector`).
6. `CuspFrame.exists_frameField`: together these are a special singular frame field.
7. `FrameField.exists_density`: the density has a finite integral. Near the curves it is a bounded density plus the divergence of a field whose
   integral is the torsion, and in the cusps it is the density of the linear frame.
8. `exists_isComplexVolume`, and `exists_isChernSimons` in this file.

`Surgery.exists_isChernSimons` is the result for the manifolds in Neumann's theorem, and `figureEight_exists_chernSimons` for the
figure-eight knot, where the value is zero.

Archimedean step: T3 exists_isChernSimons
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- **The Chern–Simons invariant exists.** Let `Γ` be a discrete torsion-free subgroup of `SL(2, ℂ)` of finite covolume. Then `ℍ³/Γ` has a
Chern–Simons invariant, and it is unique modulo `π²`. -/
theorem exists_isChernSimons {Γ : Subgroup SL2C} {ε : ℝ} (hε : 0 < ε) (hdisc : ∀ γ ∈ Γ, (∀ i j, ‖γ i j - (1 : SL2C) i j‖ < ε) → γ = 1)
    (htor : ∀ γ : Γ, IsOfFinOrder γ → γ = 1) (hvol : quotientVolume Γ ≠ ⊤) :
    ∃ x, IsChernSimons Γ x ∧ ∀ y, IsChernSimons Γ y → ∃ n : ℤ, y = x + n * Real.pi ^ 2 := by
  obtain ⟨hc, hfree, D, -, -, hD⟩ := exists_isFundamentalDomain_of_torsionFree hε hdisc htor
  obtain ⟨V, hV⟩ := exists_isComplexVolume hD (quotientVolume_eq Γ hD ▸ hvol) hfree
  refine ⟨V.im, ⟨V, hV, rfl⟩, fun y hy => ?_⟩
  obtain ⟨n, hn⟩ := hy.exists_sub_eq hfree hvol ⟨V, hV, rfl⟩
  exact ⟨n, by linarith⟩

end QOU.HyperbolicVolume.Neumann
