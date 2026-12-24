# Surface width σ from the strands: c(3) ≈ q₀² comes out as a prediction (bean `qou-fcct`)

**Date:** 2026-12-05 · **Bean:** `qou-fcct` · **Builds on:** PR #11789 (law H), PR #11336/#11342 (strand-pair bond range)
**Preregistration:** [`computations/probes/surface_width_from_strands/PREREGISTRATION.md`](../../computations/probes/surface_width_from_strands/PREREGISTRATION.md), committed alone first (`8777b5229`). Not blind: law H's anchor values and a rough rms-equivalent estimate were known and are disclosed there.
**Probe:** [`surface_width_probe.py`](../../computations/probes/surface_width_from_strands/surface_width_probe.py), witness `surface-width-from-strands.witness.json`. mpmath, proton pin.
**Nothing is wired.** No production number, content block or scorecard row changes. AME2020 is the comparison boundary only; no measured value is in any proof.

## 1. Literature first

| Source | What it gives |
|---|---|
| Krappe, Nix, Sierk, Phys. Rev. C 20 (1979) 992 | The nuclear surface is a sharp sphere folded with a Yukawa kernel e^{−r/a}/(4πa²r): the surface comes from the finite range. |
| Möller, Nix, Myers, Swiatecki, ADNDT 59 (1995) 185 (FRDM) | Charge density = sharp sphere (r₀ = 1.16 fm) folded with a Yukawa of range a_den = 0.70 fm; exact Coulomb correction B₃(R/a_den). |
| Helm 1956; Friedrich & Voegler 1982 | Gaussian-folded sphere, σ ≈ 0.8–1.0 fm. A Yukawa of range a has ⟨r²⟩ = 6a², Helm-equivalent σ = √2·a. |
| qou `StrandPairBondRange.lean` (PR #11342) | Under the owner-ruled premise `CrossingStrandBondRangeHypothesis`, a k-strand bond has range λ̄_π/k; production bonds are one strand pair, so k = 2 and the range is λ̄_π/2 = 0.707 fm. The shell thread uses the same range for the potential well (D12). |

FRDM's two empirical constants (r₀ = 1.16 fm, a_den = 0.70 fm) sit next to the corpus values c_fcc·λ̄_π = 1.172 fm and λ̄_π/2 = 0.707 fm. That is a comparison, not an input.

## 2. Model (no free parameter, no anchor)

Charge density = FCC core R₀ = c_fcc·λ̄_π·A^{1/3} (c_fcc = (3/(4π√2))^{1/3}·3/2) folded with the unit Yukawa kernel of range a = λ̄_π/k. Coulomb self-energy computed exactly from the folded density (form factor 3j₁(kR)/(kR)·1/(1+k²a²)), written as an effective coefficient c_eff(A). Law H fixed σ from c(3) = q₀²; here c(3) is not used.

## 3. Results

| k | range | c_eff(3) | vs q₀² = 1.2321 | mirror median |
|---|---:|---:|---:|---:|
| 1 | 1.414 fm | 1.944 | +57.8 % | 21.4 % |
| **2 (production)** | **0.707 fm** | **1.2423** | **+0.83 %** | **3.09 %** |
| 3 | 0.471 fm | 1.045 | −15.2 % | 16.9 % |

k = 2 rows (ΔE_C error against AME2020 split; law H in brackets):
³H/³He −0.07 % (+0.76), ⁷Li/⁷Be +16.8 % (+18.6), ¹¹B/¹¹C +5.0 % (+6.8), ¹³C/¹³N +11.6 % (+13.5), ¹⁵N/¹⁵O +6.9 % (+8.7), ²³Na/²³Mg +1.2 % (+2.9), ²⁷Al/²⁷Si −0.7 % (+1.0), ³⁹K/³⁹Ca +0.9 % (+2.4). Median 3.09 % against law H 4.85 % and L2 7.78 %.

All five predictions held (P1 k = 2 within 10 % of q₀²: +0.83 %; P2 k = 1 over +30 %, k = 3 under −5 %; P3 median < 7.8 %; P4 A ≥ 23 within ±5 %; P5 Helm-equivalent σ = 1.00 fm, top of the 0.8–1.0 fm range).
My preregistered estimate for P1 was +4 … +8 %; the exact energy pulled it further than I expected.

## 4. What this settles and what it does not

* **Settled (as a Reading):** with the production strand-pair range, the Coulomb cell at A = 3 is a prediction, c(3) = 1.2423, within 0.83 % of the ruled q₀². The surface width is no longer taken from c(3); law H's one choice is replaced by the bond-range premise the shell thread already uses. The A-dependence comes out better than law H.
* **Not settled:** why q₀² and the strand-pair fold agree. q₀² is pure q-geometry (`CellFibreSteps`, Conditional); the fold depends on λ̄_π and c_fcc only and has no q in it. A 0.8 % agreement could be a coincidence. Nothing here proves q₀² = c_eff(3).
* **Premises:** `CrossingStrandBondRangeHypothesis` (owner-ruled), the production p = 2 rule, and the choice that the charge density is folded with the same Yukawa as the bond (the FRDM shape). The density-as-squared-amplitude reading (e^{−2r/λ̄}/r²) was not tested; its rms-equivalent estimate gives c(3) ≈ 1.04, which would fail.
* **Misses kept:** ⁷Li (+16.8 %, cluster) and ¹³C (+11.6 %).
* **No new Lean.** The moment algebra is in `OneRadiusLawMoments.lean`; the Yukawa self-energy is a calculus fact (FRDM B₃). Wiring this as a Conditional row would need a Lean conjecture class "the charge surface is the strand-pair Yukawa fold" (no instance) and an owner decision.
* **Not touched:** α radii (still the half-density R₀), the surface *energy* (light-nucleus split, model surface 0.34 of real), and `qou-694w`.

## 5. Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/surface_width_from_strands/surface_width_probe.py
