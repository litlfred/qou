# Preregistration: one radius law, two moments of one density (bean qou-fcct)

**Date:** 2026-12-05. Committed alone, before the probe is written.
**Not blind.** Both end points (c(3) = q₀², c(∞) = c_fcc) and the mirror table of PR #11341 were
known. A head estimate of the mirror errors was made before this file (disclosed below).

## Literature first

- Helm, Phys. Rev. 104 (1956) 1466: charge density = uniform ball (radius R₀) folded with a
  Gaussian of width σ. Exactly ⟨r²⟩ = (3/5)R₀² + 3σ². Electron-scattering fits give σ ≈ 0.8–1.0 fm,
  nearly constant over the table (Friedrich & Voegler, Nucl. Phys. A373 (1982) 192).
- Süssmann / Myers, Nucl. Phys. A204 (1973) 465 ("leptodermous distributions"): a diffuse
  distribution has several radii. The half-density (central) radius C ≈ R₀ − σ²/R₀; the
  rms-equivalent sharp radius Q² = (5/3)⟨r²⟩ = R₀² + 5σ². To first order in (σ/R₀)² the Coulomb
  self-energy is (3/5)Z²e²/Q (Myers–Swiatecki: E_C = (3/5)Z²e²/R₀·[1 − (5/2)(σ/R₀)²]).
- α-decay touching radii are half-density (nuclear-surface) radii, not charge-equivalent radii.

So the literature already says: **the α radius and the Coulomb radius are two different moments
of one density.** The open question in qou-fcct is then not "which coefficient" but "what is the
A-independent surface term".

## Law H (the one law)

One density per nucleus: an FCC-packed core of radius R₀ = c_fcc·λ̄_π·A^{1/3}, folded with one
A-independent surface profile of second moment 3σ².

- α touching radius: the half-density radius, ≈ R₀, so coefficient c_fcc. (This is what
  Table 3.5a already uses; unchanged.)
- Coulomb (mirror) radius: Q(A)² = R₀² + 5σ², i.e. c_eq(A)² = c_fcc² + 5(σ/λ̄_π)²·A^{−2/3}.
- σ is fixed by the corpus end point c_eq(3) = q₀² (bean statement; CellFibreSteps comparison
  was at A = 3): 5(σ/λ̄_π)² = 3^{2/3}(q₀⁴ − c_fcc²). No other input. No measured value enters.

Difference from the three laws already scored in #11341: L2 adds a skin **linearly** (wrong
moment); T3 adds in quadrature but anchors the surface at A = 1 (σ five times too small in
5σ²); neither separates the α radius from the Coulomb radius, which is why both failed one
sector. Law H keeps α on R₀ by construction of the moments, not by choice.

## Disclosed head estimate (made before this file, from #11341's "c each pair needs" column)

Mirror ΔE_C errors: ³H 0 (anchor), ⁷Li ≈ +18 %, ¹¹B ≈ +6 %, ¹³C ≈ +13 %, ¹⁵N ≈ +8 %,
²³Na ≈ +2.5 %, ²⁷Al ≈ +1 %, ³⁹K ≈ +2 %. Median ≈ 4–5 %.

## Checks (pass/fail fixed now)

- **H1** mirror median |ΔE_C error| below L2's 7.8 %.
- **H2** ²³Na, ²⁷Al, ³⁹K each within ±3 %.
- **H3** heavy α WKB dex identical to the c_fcc column of Table 3.5a (structural: law H does not
  move it).
- **H4** first-order equivalence holds numerically: exact Coulomb self-energy of ball⊗Gaussian
  (Fourier quadrature, mpmath) against (3/5)/Q, relative difference below 0.5 % for every A ≥ 11,
  and reported (no threshold) at A = 3, 7.
- **H5** (comparison only, no pass/fail) σ in fm against Helm-fit σ ≈ 0.8–1.0 fm. Head value
  0.84 fm.

Expected misses: ⁷Li (cluster nucleus, needs c above the ³H value) and ¹³C (shell). A miss there
is recorded, not repaired.

## Consequence to report (not a check)

The Fermi-gas degeneracy term of #11262 needs a density. Under law H the bulk density is the
core's (c_fcc), not the Coulomb-equivalent one. Using q₀² instead would scale a_kin by
(c_fcc/q₀²)² = 0.45. So law H removes that choice; it does not introduce ħ_q.
