# Preregistration: self-energy of a closed-loop strand (quark, neutrino)

Date: 2026-12-03. Issue #10974. Owner question, verbatim: *"For things like cork or neutrinos
that are closed loops, what are we calculating for their self energy? There is some vorticity
there and can we use that mapping from vortices to braids to get an energy? Self-energy"*.
"cork" is read as **quark**.

Committed before the probe script exists. No measured value enters any check except E7, which
only restates the comparison numbers quoted in PR #10962 and fits nothing.

**Honesty note.** E3, E6 and E7 were worked by hand while writing this file (they are short).
They are locked here as checks, not offered as discoveries. E1, E4 and E5 were not computed before
this commit.

## Objects (corpus words, rulings of 2026-11-20 / 2026-11-29)

| object | word | strands |
|---|---|---|
| neutrino | `1` (unknot) | 1 |
| nucleon core (three quark loops) | `β_Bor = (σ₀σ₁⁻¹)³` | 3 |
| electron | `σ₀σ₁σ₀` (Hopf link closure) | 3 |
| muon | `σ₀⁴σ₁⁻¹` | 3 |
| tau | `σ₀⁶` | 2 |

## Expectations

- **E1 (blackboard framing of each closed component).** Closure components, the self-writhe
  `f_i` (signed crossings of a component with itself) and pairwise linking numbers are:
  neutrino: one component, `f = 0`. `β_Bor`: three components, every `f_i = 0`, every pairwise
  `lk = 0` (every crossing is between different components). Electron: components of sizes 2 and 1,
  `f = (+1, 0)`, `lk = 1`. Muon: sizes 1 and 2, `f = (0, −1)`, `lk = 2`. Tau: two components,
  `f = (0, 0)`, `lk = 3`.
- **E2 (no probe; cited).** Under `def:mass-identity` the framing-corrected trace is unchanged by a
  curl of either sign (`QOU/Nuclear/NucleonCurlFramingCancels.lean`, PR #9628). So the framing /
  ribbon-twist part of a loop's self-energy is zero in the corpus mass by definition.
- **E3 (Möbius energy is finite and scale-free).** The O'Hara / Freedman–He–Wang energy
  `E(γ) = ∮∮ (|γ(s)−γ(t)|⁻² − D(s,t)⁻²) ds dt` (`D` = arc-length distance) of a round circle of
  any radius `R` equals exactly `4`, with no cutoff, and `E(λγ) = E(γ)` for every `λ > 0`.
- **E4 (Coulomb and Biot–Savart self-energies are not).** For a round loop of radius `R` with
  uniform line charge (kernel `1/r`) or uniform circulation (kernel `t·t'/r`), excising chords
  shorter than a core `a`, `R·E` is a function of `a/R` only, and diverges like `ln(R/a)` as
  `a → 0`. The two leading coefficients agree. So a vortex or Coulomb self-energy needs a core
  length: that length is an empirical input unless something derives it.
- **E5 (corpus search).** No content block defines the q-deformed core radius `a_q` or length
  `L_q` used in `prop:kelvin-dispersion-derivation` / `rem:vortex-intensity-modes` as a function
  of `q` alone.
- **E6 (charge algebra, generic).** For strand charges `a` (u) and `b` (d), uud versus udd:
  `ΣQᵢ²(udd) − ΣQᵢ²(uud) = Σ_{i<j}QᵢQⱼ(udd) − Σ_{i<j}QᵢQⱼ(uud) = b² − a²` for all `a, b`
  (sympy, symbolic). At `(2/3, −1/3)` both are `−1/3`. For an abelian twist `θ_Q = x^{Q²}`, the
  balancing axiom `θ_{a⊗b} = M_{ab} θ_a θ_b` gives `M_{ab} = x^{2ab}`, so the self coefficient per
  `Q²` is half the pair coefficient per `QᵢQⱼ`: ratio `r = 1/2`.
- **E7 (what a self term would have to be, no fit).** If a self term carries the charge factor of
  E6 with ratio `r` to the pair term, the n−p EM energy becomes `(1 + r)·E_pair`. With PR #10962's
  `E_pair = −0.367` MeV and band `[−1.30, −0.58]` MeV, the band needs `r ∈ [0.580, 2.542]`
  (exact Fractions from the quoted numbers). `r = 1/2` gives `−0.5505`, outside the band.
  This is a window, not a selection: no `r` is adopted.

## Disqualifiers

- Any float in a computed result (mpmath ≥ 50 dps or sympy only).
- Any change to a content block, witness used by production, or dashboard row.
