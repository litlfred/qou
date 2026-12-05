# One radius law: one density, two moments (bean `qou-fcct`); q₀ pin factor not advanced (bean `qou-694w`)

**Date:** 2026-12-05 · **Beans:** `qou-fcct` (one radius law), `qou-694w` (q₀ pin factor) · **Builds on:** PR #11341
**Preregistration:** [`computations/probes/one_radius_law/PREREGISTRATION.md`](../../computations/probes/one_radius_law/PREREGISTRATION.md), committed alone first (`e52dd754a`). Not blind: both end points and the #11341 table were known; the head estimate is disclosed there.
**Probe:** [`one_radius_law_probe.py`](../../computations/probes/one_radius_law/one_radius_law_probe.py), witness `one-radius-law.witness.json`. mpmath 50 dps, proton pin.
**Lean:** [`QOU/Nuclear/OneRadiusLawMoments.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/OneRadiusLawMoments.lean).
**Nothing is wired.** No production number, content block or scorecard row changes. AME2020 / NUBASE2020 are the comparison boundary only; no measured value is in any proof.

## 1. Literature first

| Source | What it says that matters here |
|---|---|
| Helm, Phys. Rev. 104 (1956) 1466 | Charge density = uniform ball (R₀) folded with a Gaussian (σ). Exactly ⟨r²⟩ = (3/5)R₀² + 3σ². |
| Friedrich & Voegler, Nucl. Phys. A373 (1982) 192 | Helm fits to electron scattering: σ ≈ 0.8–1.0 fm, nearly constant over the table. |
| Myers, Nucl. Phys. A204 (1973) 465 (leptodermous distributions); Süssmann | A diffuse density has several radii: half-density (central) C ≈ R₀ − σ²/R₀; rms-equivalent sharp Q² = (5/3)⟨r²⟩ = R₀² + 5σ²; Coulomb energy (3/5)Z²e²/R₀·[1 − (5/2)(σ/R₀)² + …]. |
| Gamow–Condon–Gurney fits (Buck, Merchant, Perez 1990) | α touching radii are nuclear-surface (half-density) radii, r₀ ≈ 1.2 fm. |

So the literature already resolves the "tension": **the α radius and the Coulomb radius are two different moments of one density.** What qou-fcct called two lengths (c_fcc = 0.829 and q₀² = 1.232) are the half-density coefficient and the A = 3 rms-equivalent coefficient. The open object becomes one A-independent surface term.

## 2. Law H

One density per nucleus: FCC-packed core R₀ = c_fcc·λ̄_π·A^{1/3}, folded with one A-independent surface profile.

* α touching radius = half-density radius ≈ R₀ → coefficient c_fcc (what Table 3.5a already uses).
* Coulomb radius = Q, with c_eq(A)² = c_fcc² + 5(σ/λ̄_π)²·A^{−2/3}.
* σ from the corpus end point c_eq(3) = q₀²: 5σ²/λ̄_π² = 3^{2/3}(q₀⁴ − c_fcc²) = 1.72794. So σ = 0.5879 λ̄_π = **0.831 fm**.

No other input. c(3) = q₀² and c(∞) = c_fcc hold by construction (Lean `coeffSq_one`, `coeffSq_zero`).

Why it differs from the laws #11341 scored: L2 added a skin **linearly** to the radius (wrong moment); T3 added in quadrature but put the surface on one nucleon (A = 1), five times too little; and none separated the α radius from the Coulomb radius, which is why each failed one sector.

## 3. Results

| pair | c_H | ΔE_C err, law H | L2 (best before) | c = q₀² everywhere |
|---|---:|---:|---:|---:|
| ³H/³He (anchor) | 1.232 | +0.76 % | +12.0 % | +0.76 % |
| ⁷Li/⁷Be | 1.077 | +18.6 % | +22.9 % | +3.7 % |
| ¹¹B/¹¹C | 1.018 | +6.8 % | +7.6 % | −11.8 % |
| ¹³C/¹³N | 1.000 | +13.5 % | +13.5 % | −7.9 % |
| ¹⁵N/¹⁵O | 0.986 | +8.7 % | +8.0 % | −13.0 % |
| ²³Na/²³Mg | 0.949 | +2.9 % | +0.7 % | −20.7 % |
| ²⁷Al/²⁷Si | 0.938 | +1.0 % | −1.7 % | −23.2 % |
| ³⁹K/³⁹Ca | 0.915 | +2.4 % | −1.1 % | −23.9 % |
| **median abs** | | **4.85 %** | 7.78 % | 12.4 % |

Heavy α WKB (dex, half-density radius R₀): ²¹²Po −0.35, ²¹⁴Po −0.14, ²²²Rn +0.14, ²¹⁰Po −1.26, ²²⁶Ra +0.19, ²³⁸U +0.41. Identical to the c_fcc column of Table 3.5a, as it must be.

Checks:

* **H1 held:** median 4.85 % < 7.8 %.
* **H2 held:** A = 23, 27, 39 within ±3 % (+2.9, +1.0, +2.4).
* **H3 held:** α unchanged (structural).
* **H4 failed.** I predicted the rms-equivalent radius reproduces the exact Coulomb energy of the folded density to better than 0.5 % for A ≥ 11. The exact energy (Fourier quadrature) is higher by 1.1–2.4 % (A = 39 … 11), 3.8 % at A = 3. Measured scaling: the residual is O((σ/R₀)³), coefficient ≈ 2.4 at small σ/R₀, not O((σ/R₀)⁴). The Myers first-order formula is first order only, and the next term is not small here.
* **H5 (comparison):** σ = 0.83 fm against Helm fits 0.8–1.0 fm.

**Post-hoc variant, not preregistered.** Use the exact folded energy for Coulomb and put the A = 3 anchor on it. Then σ = **0.891 fm** (closer to the middle of the Helm range) and the mirror median is 4.92 %; every row moves by under 0.2 points. So H4's failure changes which σ is right, not the result.

Expected misses stand: ⁷Li (+18.6 %, a cluster nucleus that needs a larger coefficient than ³H) and ¹³C (+13.5 %). Not repaired.

## 4. What this does and does not settle

* **Settled (one formulation):** the two corpus lengths are two moments of one density. α keeps c_fcc; the Coulomb cell q₀² is the A = 3 value of the rms-equivalent coefficient, and the coefficient falls to c_fcc with exactly the A^{−2/3} quadrature that a fixed surface gives. No crossover is chosen from the tables.
* **Not settled (still one choice):** the size of the surface term. Law H takes it from c(3) = q₀², which is itself Conditional (`CellFibreSteps`, no instance). A derivation of σ from the strand picture (for example the bond-range class "each crossing strand decays as e^{−r/λ̄_π}" pending in the shell thread) would remove the anchor; then c(3) ≈ q₀² becomes a prediction. Not attempted here.
* **Label:** law H is a **Reading** built on two Conditional end points. Wiring it would need a Lean conjecture class carrying "one A-independent surface profile" and an owner decision.

## 5. Consequence for the Fermi-gas degeneracy term (quantum-pressure stability)

Correction to my preregistration: there I said #11262 used the FCC density. It did not. Its a_kin = (9π/8)^{2/3}m_π²/(6m_N) = 8.03 MeV is the Fermi gas at r₀ = λ̄_π, i.e. c = 1 (the old production cell).

Law H says the bulk density is the core's, c_fcc. That gives a_kin = 8.03/c_fcc² = **11.68 MeV**, which is the textbook value for r₀ ≈ 1.2 fm (c_fcc·λ̄_π = 1.172 fm). So:

* The radius law removes the choice of density for the degeneracy term (stability audit §"What would make the unstable piece stable", item 2). The term now has one value.
* It does **not** bring in ħ_q: c_fcc is pure geometry, so the term still does not switch off at q = 1.
* The value it picks is λ = 1/c_fcc² = 1.455 in the stability scan, between the λ = 1 and λ = 1.5 columns there: Q_β⁻ median error falls (70.5 % at λ = 1, 44.0 % at 1.5) and the isobar curvature overshoots (+0.28 at λ = 1, −3.74 at 1.5). Neither is a reason to pick λ; λ is now fixed by the law. Not re-run here; it needs its own preregistered run.

## 6. q₀ pin factor (bean `qou-694w`): not advanced

Literature and corpus read: `2026-12-04-gg-gap-q0-pin.md`, `2026-11-21-proton-minus-twelve-origin.md`, `2026-11-21-proton-two-twelve-count-survey.md`. Seven preregistered counts on β_Bor fail to give 12; the 2 has several unrelated sources and no map selecting one; k = −3 is asserted (bar-invariant Schur normaliser gives k = 0). The −12 is recorded as fitted (owner card 2026-12-04, PR #11576). There is no literature for this pin equation; it is model-internal. I found no new route this session and ran nothing. The bean stays open; any derived replacement that moves q₀ needs the owner's own tap.

## 7. Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/one_radius_law/one_radius_law_probe.py
