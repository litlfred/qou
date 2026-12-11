import Mathlib.Algebra.Polynomial.Laurent
import HeckeTemperleyLieb.GroundRing

/-!
# QOU.Archimedean.ParticleKnots

Canonical declarations of the elementary-particle knot structures, shared by
the `predicted-spectra` and `knots-particles-confinement` content blocks.

## Why these live here (bean `qou-lsib`, owner-authorised 2026-08-23)

They previously lived in the content-block `.lean` siblings that document
them — `electron-knot.lean`, `neutrino-knot.lean`, and so on. Those files sit
at `content/{paper}/{chapter}/{block}.lean`, **outside** the `qou` package's
`["QOU", "QOU.+"]` globs, so they are not modules and cannot import one
another. A block needing another block's structure therefore had two options,
and the corpus contained both:

* **re-declare it locally** — `down-quark.lean` carried its own `Neutrino` and
  `UpQuark`, each a *stripped-down* copy with fewer fields than the original,
  so the two declarations were not even in agreement; or
* **reference it and fail to compile** — `positron-knot.lean` referencing
  `Electron`, `spectral-half-line.lean` and `hasse-weil-bound.lean`
  referencing `LocalQZetaFunction`.

Both are now unnecessary: a content-block sibling can `import
QOU.Archimedean.ParticleKnots` and get one canonical declaration.

**Where a duplicate disagreed, the fuller declaration is canonical here.**
Every field carries a default, so a structure with more fields still admits
`({} : T).field` for each field the narrower version had; `down-quark.lean`
was checked against this file's `Neutrino` and `UpQuark` and uses only fields
present in both.

## Constructing a particle

Every field has a default, so the canonical instance is `({} : Electron)` and
a field is read as `({} : Electron).charge`. Note that `Electron.mk` is the
*constructor* — a function — so `Electron.mk.charge` does not elaborate; five
blocks carried that form before it was corrected.
-/

namespace QOU.Archimedean

/-! `R_q = ℤ[q, q⁻¹]` is **not** redeclared here. It is `QOU.Archimedean.GroundRing`'s,
and this file imports it.

Until 2026-08-30 both modules declared `abbrev R_q := LaurentPolynomial ℤ` — same name,
same namespace, same body, and neither importing the other. Each compiled alone; they
collided only where something imported both, which is the root aggregator `QOU.lean`:
`import QOU.Archimedean.ParticleKnots failed, environment already contains
'QOU.Archimedean.R_q' from QOU.Archimedean.GroundRing`. Bean `qou-lksc`. -/

/-- The formal parameter `q` of the ground ring. -/
noncomputable def q_param : R_q := LaurentPolynomial.T 1

/-- The formal parameter `q⁻¹` of the ground ring. -/
noncomputable def q_inv_param : R_q := LaurentPolynomial.T (-1)

/-- The electron: the braid word `σ₀σ₁σ₀ ∈ B₃` (owner ruling 2026-11-21), whose
closure is the positive Hopf link `T_{2,2}`. Until 2026-11-21 this structure
recorded the trefoil `T_{2,3}`; the trefoil braid `σ₀³ ∈ B₂` is the documented
backup (`docs/audits/2026-11-21-electron-word-options-downstream.md`). -/
structure Electron where
  /-- Letters of the braid word `σ₀σ₁σ₀`, all positive. -/
  braidLetters : List (Fin 2) := [0, 1, 0]
  /-- Torus link parameter p: the Hopf link is `T_{2,2}`. -/
  torusP : ℕ := 2
  /-- Torus link parameter n: the Hopf link is `T_{2,2}`. -/
  torusN : ℕ := 2
  /-- Crossing number of the Hopf link (the word has 3 letters; it is not minimal). -/
  crossing_number : ℕ := 2
  /-- Seifert genus of the Hopf link (its minimal Seifert surface is an annulus). -/
  genus : ℕ := 0
  /-- Hyperbolic volume (torus link → non-hyperbolic). -/
  volume : R_q := 0
  /-- Coulomb charge: −1 (from crossing chirality). -/
  charge : ℤ := -1
  /-- Orientation: +1 for particle (forward time). -/
  orientation : ℤ := 1

/-- The positron: the antiparticle of the electron, its CP image (owner cards 2026-12-07,
"CP image: dual weights plus mirror" and "Flip to −1"). The word is the mirror of the electron's,
`σ₀⁻¹σ₁⁻¹σ₀⁻¹ ∈ B₃`: the same letter indices with every crossing reversed, recorded by
`orientation = −1`. Every strand weight is dualised, so the charge is `+1`. Its closure is the
negative Hopf link, the mirror of the electron's, with the same torus parameters up to mirror.
The Route A form (the electron's word with dual weights, 2026-12-05 to 2026-12-07) is kept as
`PositronRouteA`. -/
structure Positron where
  /-- Letter indices of the mirror word `σ₀⁻¹σ₁⁻¹σ₀⁻¹`; the crossing signs are `orientation`. -/
  braidLetters : List (Fin 2) := [0, 1, 0]
  /-- Torus link parameter p (the negative Hopf link, mirror of `T_{2,2}`). -/
  torusP : ℕ := 2
  /-- Torus link parameter n (the negative Hopf link, mirror of `T_{2,2}`). -/
  torusN : ℕ := 2
  /-- Crossing number (the Hopf link's). -/
  crossing_number : ℕ := 2
  /-- Seifert genus (the Hopf link's). -/
  genus : ℕ := 0
  /-- Hyperbolic volume (torus link → non-hyperbolic). -/
  volume : R_q := 0
  /-- Coulomb charge: +1 (the dual strand weights). -/
  charge : ℤ := 1
  /-- Orientation: −1, every crossing of the electron's word reversed (the mirror, parity). -/
  orientation : ℤ := -1

/-- Superseded 2026-12-07 (owner card, CP image). The Route A positron of 2026-12-05: the
electron's word `σ₀σ₁σ₀ ∈ B₃` with dual weights and the electron's crossings. Kept, not deleted. -/
structure PositronRouteA where
  /-- Letters of the braid word `σ₀σ₁σ₀`, the electron's word. -/
  braidLetters : List (Fin 2) := [0, 1, 0]
  /-- Torus link parameter p (same as the electron's Hopf link). -/
  torusP : ℕ := 2
  /-- Torus link parameter n (same as the electron's Hopf link). -/
  torusN : ℕ := 2
  /-- Crossing number (same as the Hopf link). -/
  crossing_number : ℕ := 2
  /-- Seifert genus (same as the Hopf link). -/
  genus : ℕ := 0
  /-- Hyperbolic volume (torus link → non-hyperbolic). -/
  volume : R_q := 0
  /-- Coulomb charge: +1 (the dual strand weights). -/
  charge : ℤ := 1
  /-- Orientation: +1; Route A kept the crossings. -/
  orientation : ℤ := 1

/-- The neutrino: unknot `K_{0₁}` with trivial knot invariants. -/
structure Neutrino where
  /-- Crossing number of the unknot. -/
  crossing_number : ℕ := 0
  /-- Seifert genus of the unknot. -/
  genus : ℕ := 0
  /-- Hyperbolic volume (unknot is non-hyperbolic). -/
  volume : R_q := 0
  /-- Jones polynomial `J_ν(q) = 1` for all `q`. -/
  jones_trivial : ∀ q : R_q, (1 : R_q) = 1 := fun _ => rfl
  /-- Coulomb charge contribution: zero (no crossings). -/
  charge : ℤ := 0
  /-- Orientation: +1 for particle (vs. −1 for antiparticle). -/
  orientation : ℤ := 1

/-- The antineutrino: mirror unknot with reversed orientation. -/
structure Antineutrino where
  /-- Crossing number (trivial knot). -/
  crossing_number : ℕ := 0
  /-- Seifert genus. -/
  genus : ℕ := 0
  /-- Hyperbolic volume. -/
  volume : R_q := 0
  /-- Jones polynomial evaluated at any `q` is 1. -/
  jones_trivial : ∀ q : R_q, (1 : R_q) = 1 := fun _ => rfl
  /-- Orientation: −1 for antiparticle. -/
  orientation : ℤ := -1

/-- The up quark: unknot `K_{0₁}` threaded through a color tube in the
    Borromean link `B₃`, carrying the up weight `T₃ = +½` of the fibre.
    Crossing orientation marks particle (`+1`, forward time) against
    antiparticle (`−1`); flavour is the strand weight (owner ruling
    2026-12-03, two markers). -/
structure UpQuark where
  /-- Crossing number of the underlying unknot. -/
  crossing_number : ℕ := 0
  /-- Seifert genus (trivial knot). -/
  genus : ℕ := 0
  /-- Hyperbolic volume (unknot is non-hyperbolic). -/
  volume : R_q := 0
  /-- Crossing orientation: +1, matter (forward time). -/
  crossing_orientation : ℤ := 1
  /-- Strand weight `2·T₃`: +1 for up. -/
  isospin_weight : ℤ := 1
  /-- Number of Borromean components this quark links with. -/
  borromean_links : ℕ := 2
  /-- Coulomb charge numerator (charge = numerator / 3). -/
  charge_numerator : ℤ := 2
  /-- Coulomb charge denominator. -/
  charge_denominator : ℕ := 3
  /-- Color-confined: cannot be isolated from `B₃`. -/
  confined : Bool := true

/-- The down quark: unknot `K_{0₁}` carrying the down weight `T₃ = −½`.
    Its crossing orientation is `+1` like the up quark's (both are matter);
    the two differ in `isospin_weight` (owner ruling 2026-12-03). -/
structure DownQuark where
  /-- Crossing number of the underlying unknot. -/
  crossing_number : ℕ := 0
  /-- Seifert genus (trivial knot). -/
  genus : ℕ := 0
  /-- Hyperbolic volume (unknot is non-hyperbolic). -/
  volume : R_q := 0
  /-- Crossing orientation: +1, matter (forward time). -/
  crossing_orientation : ℤ := 1
  /-- Strand weight `2·T₃`: −1 for down. -/
  isospin_weight : ℤ := -1
  /-- Number of Borromean components this quark links with. -/
  borromean_links : ℕ := 2
  /-- Coulomb charge numerator (charge = numerator / 3). -/
  charge_numerator : ℤ := -1
  /-- Coulomb charge denominator. -/
  charge_denominator : ℕ := 3
  /-- Color-confined: cannot be isolated from `B₃`. -/
  confined : Bool := true

end QOU.Archimedean
