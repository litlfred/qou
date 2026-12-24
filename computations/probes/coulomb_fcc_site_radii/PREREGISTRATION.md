# Preregistration: Coulomb energy and charge radius on the FCC cluster sites, with c dropped as a primitive

**Date:** 2026-12-14. Written and pushed before any code for this probe.
**Gap:** gap 3 ("the Coulomb cell coefficient c in R_A = c·λ̄_π·A^(1/3)") of the structural-gaps analysis.
**Follows:** `coulomb_lattice_strand_sum` (PR #11819), `coulomb_fcc_lgf_site_sum`, `coulomb_site_sum_all_mirror`
(issue #12608), and PR #14257 (T5, T10: production's c = 1 is held by compensation).
**Named choices used:** N47 (d = (3/2)λ̄_π, strand-pair range a = λ̄_π/2), N46/N48 (FCC placement). CAL-3 (λ̄_π).

## Question

Production's Coulomb term is a folded uniform ball of radius R = c·λ̄_π·A^(1/3) with c a primitive (c = 1 in
production; c = q₀² ruled; c_fcc = 0.829 from one nucleon per FCC cell). Drop c. Put the charge on the actual
FCC cluster sites and compute, with no free coefficient:

1. the Coulomb energy E_C(Z, A) as a site sum, and the effective c it implies;
2. the rms charge radius of the same cluster;

and compare (2) with measured charge radii, which no binding or Coulomb fit in the corpus uses. Then report how
production's compensating terms move when the site sum replaces the ball (PR #14257, T5 format and T10 gap).

## Model (fixed now)

* **Sites.** The first A sites of the site-centred FCC ball, nearest-neighbour spacing d, the same ordering as
  #11819 and #12608 (FCC points sorted by squared distance, then lexicographically).
* **Spacing.** Main arm **D2**: d = (3/2)λ̄_π (N47). Arms **D1** d = λ̄_π and **D3** d = q₀²λ̄_π are reported as
  labelled sensitivity arms. None is selected after the run.
* **Charge placement.** Isospin average: every site carries charge Z/A. So E_C = Z(Z−1)/(A(A−1))·S(A),
  S(A) = Σ_{i<j} V(r_ij), and the point-proton distribution is the site distribution.
* **Point radius.** R²_pt(A) = (1/A)·Σ_i |x_i − x̄|², about the site centroid x̄. It depends on A only.
* **The proton's own charge spread is a premise, not derived.** It is named here and enters both the Coulomb
  kernel and the radius, the same way in each:
  * **Y½ (main):** the nucleon charge is a normalised Yukawa of range a = λ̄_π/2, form factor 1/(1 + k²a²). This
    reads the N47 strand-pair range as the nucleon charge spread (the premise used by the S½ site sum in #12608).
    Then r_p² = 6a², and V(r) = (αħc/r)·[1 − e^{−r/a}(1 + r/(2a))].
  * **Y4:** the same Yukawa shape with r_p = 4ƛ_p, ƛ_p = ħc/m_p, i.e. a = 4ƛ_p/√6. This is the identification
    r_p(q₀) = 4ƛ_p stated in `nuclear-interactions/few-body-tensor-hall-post-comparison`; it is not derived and is
    labelled as such.
  * **Y0:** point charges, r_p = 0.
  * Charge radius: R²_ch = R²_pt + r_p². The neutron's charge spread and the Darwin–Foldy term are omitted and
    stated as omitted; no measured r_n² or r_p enters.
* **Effective c (output, not input).** c_E(A): the c at which the uniform point ball (3/5)Z(Z−1)αħc/(c·λ̄_π·A^(1/3))
  equals the site-sum E_C (independent of Z under isospin averaging). c_R(A): R_ch,model/(√(3/5)·λ̄_π·A^(1/3)).
* **Constants.** λ̄_π = ħc/m_π±, α from Form B at the proton pin, m_p predicted where the producer uses it;
  mpmath at ≥ 30 dps for the site sums. No nuclear measurement enters a model number.

## Comparison data (boundary only)

* **Charge radii:** Angeli and Marinova, ADNDT 99 (2013) 69, ground-state `radius_val`, every entry with Z ≥ 2.
  The file is read from a local copy whose SHA-256 is recorded in the witness; its source is recorded with it.
  Bands: A ≤ 4 (reported separately, excluded from R1–R5), 5–39, 40–99, 100–199, ≥ 200.
* **Mirror splits:** the #12608 pair set (AME2020 T = ½ pairs, A ≥ 5, neither mass estimated).
  **Nolen–Schiffer caveat:** a correct pure direct-Coulomb model should fall *short* of measured mirror splits by
  roughly 5–10 % (Nolen and Schiffer 1969; Auerbach 1983). So agreement near 0 % reads as a direct Coulomb that
  is too strong, not as a success, and mirror splits are never the only test.
* **Binding, Q_α, Q_β:** AME2020, only inside the production-compensation arm below, as in T5.

## Production-compensation arm (comparison only, nothing wired)

Run the production producer (`lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, arm_4) with its Coulomb energy
`ec_single_yukawa(Z, A, r0)` replaced by the site-sum E_C(Z, A) (arms **X½** = Y½·D2 and **X4** = Y4·D2) in every
place arm_4 uses it, all other terms held. Report in the T5 format (binding median over 2,548, signed ΔB in
A 57–150, 151–208, > 208, Q_α 1,051, Q_β 1,009 and 1,013, κ_C and κ_S from the isobar refit) and the T10 gap
(g_v, g_s over measured bulk A ≥ 57). The producer's witness is not written. The κ and g regressions are
diagnostics of the residual, not model fits; nothing they return goes back into the model.

## Predictions (written before any code)

* **R1.** Y½·D2: median *signed* relative error of R_ch over A ≥ 40 is positive and in [+1 %, +6 %]
  (r_p = √6·λ̄_π/2 ≈ 1.73 fm is about twice the size of a proton).
* **R2.** Y4·D2: median |relative error| of R_ch over A ≥ 40 is below 3 %.
* **R3.** Y4·D2: |Spearman ρ(signed error, A)| over A ≥ 40 is below 0.4 (no drift with A, unlike a fixed c).
* **R4.** For every spread arm at D2, the median |error| over A 5–39 exceeds that over A ≥ 40.
* **R5.** Along isotope chains (Z with ≥ 5 measured isotopes), the model's dR_ch/dA is more than 1.5× the median
  measured isotopic slope (isotope shifts are known to be smaller than an A^(1/3) law gives). Reported either way.
* **R6.** c_E at A = 208 under Y½·D2 lies in [0.84, 0.90] (the smearing lowers E_C below the point site sum,
  which tends to c_fcc ≈ 0.83–0.84).
* **R7.** X½: binding median above 4 %, signed ΔB for A > 208 negative, κ_C below production's 0.135, and T10's
  g_v negative. That is: the site sum behaves like a c below 1, and production's other terms compensate c = 1.
* **R8.** Mirror splits under Y4·D2: median |error| over A ≥ 7 lies between the S½ (1.78 %) and S0 (4.22 %) values
  of #12608, with median signed error positive. Under the caveat above, that reads as direct Coulomb too strong.

## Reading rules

* No spacing, spread or c is tuned against any measured value. A "d needed" or "r_p needed" may be printed as a
  measured inverse for comparison only and is labelled so.
* The main arm stays Y½·D2 whatever the scores; choosing a closer arm after the run would be selection.
* Nothing is wired. Any change to production goes to the owner on a decision card first.
* No measured value enters any Lean statement or proof.
