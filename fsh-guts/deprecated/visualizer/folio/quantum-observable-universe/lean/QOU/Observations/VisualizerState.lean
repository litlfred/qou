import Mathlib.Data.Nat.Basic
import Mathlib.Data.Int.Cast.Basic
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.VisualizerState — typed viewport schemas for QOU interactive visualizers

Ring-polymorphic data structures and conservation identities for the Rust + WebAssembly
visualizers in `folio/visualizer/overview/viz-double-slit.{ts,md,lean}` and
`folio/visualizer/overview/viz-particle-network.{ts,md,lean}`:

- `DoubleSlitVisualizerState` (`def:viz-double-slit`) — SI-meter aperture geometry,
  piezoelectric movable mask coordinate `maskU`, scattering regime selector, and
  secondary Huygens wavelet toggle over an arbitrary scalar carrier `R`.
- `ParticleNetworkVisualizerState` (`def:viz-particle-network`) — symplectic evolving
  particle, vortex-filament, and Huygens cycloid tautochrone network state over `R`,
  together with the exact categorical helicity redistribution identity across anti-parallel
  vortex strand surgery (`helicity_conserved_of_twist_compensation`).

## References

- [bach2013] R. Bach, D. Pope, S.-H. Liou, H. Batelaan, *Controlled double-slit
  electron diffraction*, New J. Phys. 15 (2013), 033018.
- [enciso2017] A. Enciso, D. Peralta-Salas, *Existence of knotted vortex tubes in
  steady Euler flows*, Acta Math. 214 / Navier-Stokes reconnection, 2017.
- [scheeler2014] M. W. Scheeler et al., *Helicity conservation by flow across scales
  in reconnecting vortex links and knots*, PNAS 111 (2014), 15356–15361.
-/

set_option autoImplicit false

namespace QOU.Observations

/-- Propagation mode selector for the QOU Double-Slit Visualizer (`def:viz-double-slit`). -/
inductive DoubleSlitRegime where
  | massiveLocalVacuum
  | massiveUniformAether
  | massiveJacksonQBessel
  | photonicGoldenJulia
  deriving DecidableEq, Repr

/-- Typed SI-meter viewport configuration for `def:viz-double-slit`, polymorphic in the scalar type `R`. -/
structure DoubleSlitVisualizerState (R : Type*) where
  /-- Propagation regime (`MassiveLocalVacuum`, `MassiveUniformAether`, `MassiveJacksonQBessel`, `PhotonicGoldenJulia`). -/
  regime           : DoubleSlitRegime
  /-- Individual slit width `a` in SI meters. -/
  slitWidthM       : R
  /-- Center-to-center slit separation `d` in SI meters. -/
  slitSeparationM  : R
  /-- Relativistic de Broglie or photon wavelength `λ` in SI meters. -/
  wavelengthM      : R
  /-- Continuous piezoelectric movable mask coordinate `maskU` (`P₁ → P₁₂ → P₂`). -/
  maskU            : R
  /-- Active or exploratory aether modulus `q`. -/
  aetherQ          : R
  /-- Spin-core Reeb coupling ratio `r_ξ`. -/
  reebCoupling     : R
  /-- Whether secondary Huygens wavelet rings are overlaid. -/
  showHuygensRings : Bool

/-- Preset selector for the Evolving Particle & Vortex Network Visualizer (`def:viz-particle-network`). -/
inductive ParticleNetworkPreset where
  | slitLatticeTransit
  | leptonLinkCluster
  | tetrahedralAlphaK4
  | vortexFilamentReconnection
  | huygensTautochroneRace
  deriving DecidableEq, Repr

/-- Typed viewport and topological state for `def:viz-particle-network`, polymorphic in the scalar type `R`. -/
structure ParticleNetworkVisualizerState (R : Type*) where
  /-- Active dynamical network preset. -/
  preset             : ParticleNetworkPreset
  /-- Core proton-pinned or exploratory aether modulus `q₀`. -/
  coreAetherQ        : R
  /-- Yukawa screening range `ℓ` in femtometers. -/
  screeningLengthFm  : R
  /-- Symplectic Velocity-Verlet time step `Δt` in `fm / c`. -/
  stepDtFmOverC      : R
  /-- Number of active dynamical particle or filament nodes. -/
  nodeCount          : ℕ
  /-- Pairwise Gauss linking sum `∑_{a < b} lk(γ_a, γ_b)` of active vortex loops. -/
  totalLinkingNumber : ℤ

/-- Normalized categorical vortex helicity `Wr + Tw + 2 · lk` over any commutative ring `R`. -/
def normalizedFilamentHelicity {R : Type*} [CommRing R] (writhe twist : R) (linking : ℤ) : R :=
  writhe + twist + 2 * (linking : R)

/-- Across anti-parallel strand surgery changing `(writhe, linking)` to `(writhe', linking')`,
    assigning the post-surgery framing twist `twist' = writhe + twist + 2 * (linking - linking') - writhe'`
    preserves normalized categorical helicity identically (`scheeler2014`). -/
theorem helicity_conserved_of_twist_compensation
    {R : Type*} [CommRing R] (writhe twist writhe' : R) (linking linking' : ℤ) :
    normalizedFilamentHelicity writhe'
      (writhe + twist + 2 * ((linking : R) - (linking' : R)) - writhe') linking' =
      normalizedFilamentHelicity writhe twist linking := by
  unfold normalizedFilamentHelicity
  ring

/-- Along Huygens's inverted cycloid of generating radius `R₀`, the free tangent thread length
    `4 R₀ cos(φ/2)` from the evolute cheek contact point to the bob plus the wrapped cheek arc
    `4 R₀ (1 - cos(φ/2))` equals the constant pendulum string length `4 R₀` over any commutative ring. -/
theorem huygens_evolute_thread_sum_eq_four_radius {R : Type*} [CommRing R] (radiusR cosHalfPhi : R) :
    (4 * radiusR * cosHalfPhi) + (4 * radiusR * (1 - cosHalfPhi)) = 4 * radiusR := by
  ring

end QOU.Observations
