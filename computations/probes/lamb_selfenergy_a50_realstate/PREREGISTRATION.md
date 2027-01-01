# Preregistration: the Lamb self-energy term at α(Zα)⁵ from real states only

Written 2026-12-26, before any probe code in this directory. Owner instruction,
project chat 12:41:31Z: *"Try the real estate route"* (recorded in
`docs/coordination/owner-rulings.md`, 2026-12-26). It extends the 2026-12-23
permission for a sum over real, on-shell particles from one Coulomb scattering
(the −3/8 term, `docs/audits/hydrogen-spectral-algebra/2026-12-23-lamb-inputs.md` §4)
to two.

## Target

For S states, the self-energy correction of order α(Zα)⁵ is

    ΔE = A₅₀ · α(Zα)⁵ m / (π n³) · (m_r/m)³,   A₅₀ = (139/32 − 2 ln 2) π,

that is `139/32 − 2 ln 2 = 2.957455638880…` in units of α(Zα)⁵ m/n³. It is worth
+6.886 MHz on the 2S₁/₂–2P₁/₂ Lamb shift and is the largest term missing from the
repo's derived value (1050.80 MHz with PR 19854, against 1057.845(9) MHz measured).

## Literature (read first)

- Karplus, Klein, Schwinger, Phys. Rev. 84, 597 (1951) and 86, 288 (1952);
  Baranger, Bethe, Feynman, Phys. Rev. 92, 482 (1953): first computation of the term.
- Eides, Grotch, Shelyuto, Phys. Rep. 342, 63 (2001), hep-ph/0002158, §VII,
  eqs. (66)–(67): the "skeleton integral" (two Coulomb exchanges at the nucleus,
  on-shell electron at rest) and the result `4(1 + 11/128 − ½ ln 2)`, which equals
  `139/32 − 2 ln 2`.
- Eides, Grotch, Shelyuto, hep-ph/9610443, eqs. (1)–(5): the electron factor `L(k)`
  in closed form, with `L(k→0) = (2/3) ln k² − 5/9` and
  `L(k→∞) = −(1/k²)((1/3) ln k² + 35/36)`.
- Kroll, Lamb, Phys. Rev. 75, 388 (1949); French, Weisskopf, Phys. Rev. 75, 1240
  (1949): the leading-order Lamb shift by a sum over intermediate states.
- Källén (1952), Lehmann (1954): spectral (dispersive) representation of a
  propagator as a sum over real intermediate states.

These are used as **targets and checks only**. No formula from them enters a
proof as an input.

## Check already made (scratch, not a proof input)

With `L(k)` transcribed from hep-ph/9610443 eq. (3), mpmath at 45 digits gives

    −(16/π²) ∫₀^∞ dk [L(k) − ((2/3) ln k² − 5/9)] / k²  =  2.9574554884…

against `139/32 − 2 ln 2 = 2.9574556389…` (relative gap 5·10⁻⁸, the quadrature's
accuracy). So the job reduces to deriving `L(k)` from real states, with the low-k
piece `(2/3) ln k² − 5/9` (the previous order, already counted) subtracted.

## The route

`L(k)` is the order-α correction to the forward amplitude of an electron at rest
that absorbs a Coulomb photon of momentum (0, **k**) and re-emits it. The internal
electron line carries p = (m, **k**), p² = m² − k² < m²: always below the e+γ
threshold. So every radiative insertion is an analytic function of p² with a cut
only at p² ≥ m², and its discontinuity on that cut is a phase-space sum over a
**real** electron and a **real** photon. The route writes each insertion as

    insertion(p²) = subtraction terms fixed at p² = m² + (1/π) ∫_{m²}^∞ ds Im(s)/(s − p²),

with `Im(s)` computed from on-shell two-body states only.

Premises (named, each a hypothesis the result is conditional on):

- **R-a (spectral representation).** Each insertion, as a function of p² for fixed
  on-shell external electron, is analytic off the cut p² ≥ m² and falls off fast
  enough for the subtracted dispersion relation to hold.
- **R-b (on-shell subtractions).** The subtraction constants are the mass and
  charge renormalisation conditions at p² = m² (physical mass, physical charge).
  These are statements about real particles, so they stay inside the route.
- **R-c (infrared).** A photon mass λ regulates each insertion; the sum is finite
  as λ → 0 and the limit is taken at the end.
- **R-d (gauge).** Feynman gauge for the radiative photon; only the sum of the
  insertions is claimed gauge independent.

## Stages and predictions

1. **Self-energy insertion.** Spectral function of the electron propagator from the
   on-shell e+γ state (photon mass λ). Prediction P1: the dispersive form, once
   subtracted, equals the textbook one-loop renormalised self-energy at every
   p² < m² (checked symbolically or at ≥ 30 digits at several p²).
2. **Vertex insertions** (one at each Coulomb vertex) and the **spanning photon**
   (one photon across both vertices). Prediction P2: each is reconstructed from its
   e+γ cut in p² plus on-shell subtractions, with no further contribution.
3. **Assembly.** Prediction P3: the sum, projected on the electron at rest with
   γ⁰ Coulomb couplings and λ → 0, equals `L(k)` of hep-ph/9610443 eq. (3) at every
   test k (≥ 20 digits at k = 0.1, 0.5, 1, 2, 10), and reproduces both asymptotes.
4. **Final integral.** Prediction P4: inserting the real-state `L(k)` into the
   skeleton integral with the low-k subtraction gives `139/32 − 2 ln 2`. If a
   closed form is reached it goes to Lean as a conditional theorem on R-a…R-d.

## Falsifiers

- F1: an insertion needs a contribution that is not fixed by its e+γ cut and the
  on-shell conditions (for example a second cut that is not a real-state cut, or an
  unsubtractable polynomial). That would be a scope-(a) negative: real states
  alone, in this form, do not give the term.
- F2: P3 fails at any test k beyond the arithmetic's limit.
- F3: P4 fails.

A failure is reported as a failure, with which stage and by how much.

## Rules for this probe

- Exact arithmetic (sympy) wherever a closed form exists; mpmath at ≥ 40 digits for
  numerical checks; no float64 in committed scripts.
- No measured value enters any formal statement. The experimental Lamb shift is a
  comparison column only.
- No paper text in this tranche (2026-12-14 ruling); probe, findings, Lean, PR.
- Cost estimate: several sessions. Stage 1 is standard; stage 2 (Dirac traces with
  one off-shell leg) is the bulk.

## Addendum (2026-12-26, after stage 1, before any stage 2 code): normalisation of P3

With m = 1, the tree electron factor for the forward amplitude (electron at rest,
two γ⁰ Coulomb couplings, spin averaged, ū u = 2m) is `−4/k²`. Comparing EGS
eq. (66) (`−16(Zα)⁵/(πn³) ∫dk/k⁴` for the skeleton) with the target integral above
fixes the relation between the radiative insertions and `L(k)` with no free
constant:

    R(k) := (sum of radiative insertions in the electron factor) / (tree factor)
          = (α/π) k² L(k).

P3 is therefore stated as `R(k) = (α/π) k² L(k)` at each test k. No constant is
fitted at any k.

## Addendum 2 (2026-12-27, after stage 2a, before any code that computes the cut from real states): change of dispersion variable

Stage 2a showed that a dispersion in s = p² at fixed q² needs two constants per
insertion. At the level of the full amplitude this is structural: at zero energy
transfer the quantity wanted is (up to the unsubtracted T₂ part) the subtraction
function itself, so a dispersion in energy cannot supply it.

The route therefore changes variable. R is treated as an analytic function of the
Coulomb-photon virtuality x = k² = −q² at zero energy transfer. Its only cut is
x < 0 (timelike q²): the e+γ cut (s = 1 + q² above threshold) and, from q² = 4m²,
the e⁺e⁻ pair cut. Both are real two-particle states. Claim (premise R-e): R(x)
is fixed by that cut plus the single charge condition R(0) = 0, with no other
constant.

New predictions:
- P2b-i: with the literature R (check object only), the once-subtracted
  x-dispersion reproduces R at real x.
- P2b-ii: the cut computed from real e+γ and e⁺e⁻ states (Cutkosky, no literature
  formula) equals Im R on x < 0.
- P3, P4 as before.
Falsifier F1 now reads: P2b-i or P2b-ii fails.
