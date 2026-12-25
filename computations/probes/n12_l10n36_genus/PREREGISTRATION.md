# Preregistration: N12 L10n36 Seifert genus / Thurston norm probe

Written 2026-12-18 **before the first run** of `l10n36_genus_probe.py`. Exact arithmetic only
(integer braid data, integer Laurent polynomials, integer HFK ranks); no measured values.

Link: closure of the 4-strand braid w = σ₀²σ₁²σ₀σ₂⁻¹σ₁⁻³σ₂⁻¹ (snappy letters
`[1,1,2,2,1,-3,-2,-2,-2,-3]`), identified as L10n36 (lk 0, 2 components).

Orientations: O₊ = braid orientation (both strands upward); O₋ = one component reversed.
Up to global reversal and since L10n36 is invertible, these are the two oriented links. The
Thurston norm on H¹(exterior) is x(a,b) (a,b = coefficients on the meridian duals); O₊ ↔ (1,1),
O₋ ↔ (1,−1).

## Formulas used
- Seifert algorithm on a closed n-braid with c crossings, all generators used: χ = n − c.
- Ozsváth–Szabó (genus bounds, link version, no trivial components): the collapsed HFK̂ of an
  l-component oriented link has top Alexander grading s_top = (−χ_max + l)/2, so
  −χ_max = 2 s_top − l. (Calibrated on Hopf, T(2,4) both orientations, Whitehead.)
- Conway polynomial bound: max deg ∇ ≤ 1 − χ (so −χ ≥ deg∇ − 1).
- McMullen: Alexander norm ≤ Thurston norm (lower bound from the 2-variable Alexander polynomial
  Newton polygon), equality expected for this small hyperbolic link.

## Expected outputs (stated before the run)
1. `identify()` contains L10n36; lk = 0.
2. Braid Seifert bound for O₊: χ ≥ 4 − 10 = −6 (g ≤ 3).
3. Controls: Hopf −χ=0; T(2,4) parallel −χ=2, antiparallel −χ=0; Whitehead −χ=2 both.
4. L10n36: expect −χ_max ∈ {2, 4} for O₊ (genus 1 or 2, two-component surface χ = −2g),
   most likely −χ = 2 (genus 1) given the amphichiral, "clasp"-like structure; same value for O₋
   is expected by the mirror/reversal symmetry ℤ/2⊕ℤ/2 only if a symmetry swaps O₊ and O₋, which
   is not guaranteed, so O₋ is left open in {0, 2, 4}.
5. Sewing exponent D^{−χ}: expect D² (same as W = T(2,4)) if genus 1, D⁴ (same as Z) if genus 2.

Falsifier: any control failing its stated value invalidates the HFK formula reading.
