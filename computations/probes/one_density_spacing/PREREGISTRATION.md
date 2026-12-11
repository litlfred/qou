# Preregistration: the site spacing d = (3/2)·λ̄_π (bean qou-mbfv, classes `SitePackedCharge`, `OneDensity`)

Written 2026-12-07 before any code in this directory ran. Thread "Derive the shell, Fermi and Coulomb classes".

## Question

`SitePackedCharge` (QOU/Nuclear/CoulombSiteSum.lean) assumes two lengths: the smearing range `a` with
`2a = λ̄_π` (owner-ruled `CrossingStrandBondRangeHypothesis` read at two strands) and the nearest-neighbour
spacing `d` with `2d = 3λ̄_π`. `d` is stated without derivation (`ℓ_bond = (3/2) r_π` in
`observations/alpha-decay-gamow-tunneling.md`). `OneDensity`'s core coefficient `c_fcc` is
`(3/(4π√2))^{1/3}·(3/2)`, the FCC ball at the same `d`. Is `d = 3a` forced by the density the site sum
already uses?

## Literature (first)

* Two independent points each distributed by the normalised Yukawa kernel `Y_a(r) = e^{−r/a}/(4πa²r)`:
  `Ŷ_a(k) = 1/(1 + a²k²)`, so the separation density is `Y_a * Y_a` with transform `1/(1 + a²k²)²`,
  whose inverse is the exponential `e^{−r/a}/(8πa³)` (standard Fourier pair; e.g. the Slater/hydrogen 1s density).
* For the 1s density `|ψ|² ∝ e^{−2r/a₀}`, `⟨r⟩ = (3/2)a₀` (textbook hydrogen). Same Gamma-function ratio
  `Γ(4)/Γ(3) = 3`.
* FCC nuclear models (Cook, Dallacasa) put nearest-neighbour nucleons at ≈ 2.0 fm. Comparison only, never an input.

## Tests (exact; sympy, no floats; Lean for T2)

* **T1** `Y_a * Y_a = e^{−r/a}/(8πa³)`, via the radial Fourier transform, symbolic in `a > 0`.
* **T2** Mean radius of `ρ₂ = e^{−r/a}/(8πa³)` on ℝ³ is exactly `3a`; `ρ₂` has unit mass.
* **T3** The Coulomb potential of `ρ₂` against a point charge is
  `(1/r)[1 − e^{−r/a}(1 + r/(2a))]`, the pair potential the production site sum already uses
  (audit 2026-12-05-coulomb-site-sum-heavy-drift §method). If T3 fails, the reading below is void.
* **T4** Other functionals of the same `ρ₂`, reported side by side, none chosen afterwards:
  mode, `⟨1/r⟩⁻¹`, rms, median (if closed form; otherwise stated as a root of an exact equation).

## Verdicts fixed now

* T1–T3 all hold → **reduction (scope a)**: `SitePackedCharge`'s two lengths become one premise beyond the
  owner-ruled range, "the spacing is the mean separation `⟨r⟩` of the pair-folded charge density the
  Coulomb pair potential is built from"; `2d = 3λ̄_π` then follows. The choice of `⟨r⟩` over the T4
  functionals is a Reading and is stated as such. No number moves (d stays (3/2)λ̄_π).
* Any of T1–T3 fails → no reduction; recorded as a negative.
* Not allowed afterwards: switching to the T4 functional nearest the data (`d ≈ 1.37–1.45 λ̄_π` wanted by
  the heavy mirror pairs) — that would be selection.
