# Continuum limits (SM rows 2, 3, 5-10, 33) and scale origins (rows 31, 32, 35)

**Date:** 2026-12-13. **Beans:** `qou-0qdl`, `qou-50aa` (epic `qou-4iop`, milestone `qou-htfv`). **Issue:** #14077. **Source:** SM term ledger, PR 14055 §4.
**Scope:** (a) for every numerical statement; the two Lean results are exact and Derived as stated (they are about lattice symbols, not about the SM rows themselves). Nothing is wired, no number in the paper moves, no content block is edited.
**Preregistration:** [`computations/probes/continuum_and_scales/PREREGISTRATION.md`](../../computations/probes/continuum_and_scales/PREREGISTRATION.md), committed alone first (`12bd94f4a`). Not blind.
**Probe:** `computations/probes/continuum_and_scales/probe.py`, output `probe.out.txt` (exact Fractions at q = 9/4, 7/3; mpmath at the proton pin string `1.1099785827513808`; measured values only in lines marked COMPARISON).
**Lean:** [`QOU/Units/NaiveLatticeContinuum.lean`](../../folio/quantum-observable-universe/lean/QOU/Units/NaiveLatticeContinuum.lean), imports Mathlib only, ring-first, no fractions. Lean-direct `lean -DautoImplicit=false -s 65536` exit 0, no `sorry`, `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound` for all ten theorems.

## Summary

1. **No a -> 0 limit exists inside the model.** With q0 fixed by CAL-2 the bare lattice theory is one point. A continuum limit at fixed physics needs a family of bare couplings approaching a critical point (Wilson 1974; for 4D Yang-Mills this is the open Jaffe-Witten problem). So the honest statement for rows 2, 3, 5-10 and 33 is a **long-wavelength effective action with a finite cutoff**, not a limit. Its error is the lattice artefact, and its cutoff in MeV is the units survey's single datum M1 = M3 = U-1 (PR 13891).
2. **Size of the artefact (Reading R-xi).** If q is the transfer-matrix ratio e^(a/xi), then xi/a = 1/ln q0 = **9.584**, and the nearest-neighbour Laplacian deviates from the continuum k^2 by (a/xi)^2/12 = **9.07e-4** at the correlation scale. The bulk quantum pressure |Q| = (q-1)^2/q of row 34 is exactly this lattice symbol at imaginary momentum: |Q| = 4 sinh^2(a/2xi), so |Q|/(a/xi)^2 = 1.000908 = 1 + (ln q0)^2/12 + ... (probe, 15 digits). The model is about ten sites per correlation length: inside the scaling window at the 0.1 % level, not deep in it.
3. **Rows 5-10: a naive lattice fermion kinetic term is excluded (Derived, Lean).** The naive Weyl symbol vanishes at all 2^d corners of the Brillouin torus, each corner's chirality is the product of its signs, and the signed sum is 0 for every d >= 1 (16 species in d = 4, eight of each chirality). This is the counting half of Nielsen-Ninomiya. A single SM Weyl field therefore needs a premise that breaks one of their hypotheses. No such premise is in the corpus (the 2026-12-06 Dirac binding test saw the doublers but did not lift them with any algebra-derived Wilson weight).
4. **Row 31: the scale is a selected integer, and Super-K is the wrong bound.** M_4C = M_Z (q0^2 - 1)^-7 = 2.517e6 GeV (with PDG M_Z, comparison; the corpus's own M_Z(q0) gives 2.513e6). The exponent 7 is the geometric mean of the k = 6 and k = 8 steps, chosen because that bracket contains m_b, m_c, m_s (selection against the target), and 14 for M_R has no derivation located. Row 31 proves Delta(3B) = 0, so this operator does not mediate proton decay; the relevant comparison class for SU(4) vector leptoquarks is K_L -> mu e (Valencia-Willenbrock 1994, order 10^3 TeV, mixing-dependent). M_4C ~ 2.5e3 TeV sits at that order, so the comparison is live, not trivially passed. Not computed here.
5. **Row 32: the scale is a range, not a value.** delta G_MEC(q0) is quoted as 0.00357 to 0.01170 (factor 3.3); no rule in the corpus picks a point. The three-nucleon energy scale itself is carried by the binding threads (E0, U-1).
6. **Row 35: no observable.** The four closed forms (hbar_q = 0.0990817, eta_q = 0.892074, chi_q = 0.819701, c_q = 9.09268) are dimensionless. The one dimensionless physical reading found is the KMS forward/backward ratio per Reeb step, exp(eps/T_q) = q0 (units survey U6), which has no measured consumer. Any dissipation rate needs the step time, i.e. the same M1 = U-1 datum.

## 1. Literature first

Named from memory: arxiv.org and api.crossref.org are blocked in this container (proxy 403), so no source was re-read and the DOIs below are unverified. None is in `library/`; `regge1961`, `jaffe2006`, `kogut-susskind1975` and `pati-salam1974` are in `folio/references/`.

- Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974) 2445: plaquette action; its classical expansion gives (a^4/2g^2) tr F^2 + O(a^6).
- Jaffe and Witten, *Quantum Yang-Mills theory* (Clay, 2006; held as `jaffe2006`): existence of the 4D quantum continuum limit with a mass gap is open.
- Nielsen and Ninomiya, Nucl. Phys. B 185 (1981) 20 and B 193 (1981) 173: no local, translation-invariant, hermitian, chirally symmetric lattice action has unequal numbers of left- and right-handed species.
- Ginsparg and Wilson, Phys. Rev. D 25 (1982) 2649; Luscher, Phys. Lett. B 428 (1998) 342: exact lattice chiral symmetry in modified form (overlap). Lattice chiral gauge theories: abelian case constructed (Luscher), non-abelian open in general.
- Regge 1961 (held); Cheeger, Muller and Schrader, Commun. Math. Phys. 92 (1984) 405: the Regge action converges to Einstein-Hilbert for sequences of fat triangulations with mesh -> 0.
- Pati and Salam 1974 (held); Valencia and Willenbrock, Phys. Rev. D 50 (1994) 6843: SU(4) leptoquark bounds from rare kaon decays.

Corpus: units survey (PR 13891, open), E0 U-1 Reading (PRs 11269, 11276), Kron and the chain Green function (PR 13813, merged), mixed-degree Dirac binding test (2026-12-06), `StandardModelCompletenessAndObstructions.lean` (rows 31-35), `ElectroweakSweedlerScaleAndRGThresholds.lean`, `heavy-quark-pendleton-ross-georgi-jarlskog-comparison.md`, `intro-sm-completeness-synopsis.md` rows 30-35, `lattice-layout.md` (says the q-propagator correlation length is "pending"). No corpus text derives a continuum limit for any of these rows.

## 2. Results by test (preregistered predictions in brackets)

**T1, rows 5-10 [holds]: held.** Lean `naiveSymbol_eq_zero_iff_corner` (zeros are z = +1, -1 over a domain), `chiralWeight_at_zero`, `jacobian_at_corner` (the cleared Jacobian prod (z_mu + z_mu^-1) is 2^d prod z_mu at a corner), `corner_count` (2^d), `corner_chirality_sum_zero` (signed sum 0 for d + 1 >= 1), `corners_d4_positive` (8 of 16 positive). The probe repeats the count exactly for d = 1..6.

**T2, rows 2, 3, 5-10, 33 [holds]: held.** Lean `laplacianSymbol_eq` (2 - z - z^-1 = -(z - 1)^2 z^-1), `laplacianSymbol_long_wavelength` ((1 + w)(2 - z - z^-1) = -w^2 at z = 1 + w, so the symbol is the continuum k^2 times a unit), `laplacianSymbol_at_q` (q (2 - q - q^-1) = -(q - 1)^2, the row-34 |Q|). Numbers under Reading R-xi as in the summary. The structural prediction (one bare point, no limit) holds by inspection: nothing in the model varies q0.

**T3, row 33 [same reduction plus fatness]: held as a reduction.** The Cheeger-Muller-Schrader theorem needs both mesh -> 0 and a uniform fatness bound. The first is unavailable for the reason in T2; the second is a property of the QOU cell complex that no corpus block states.

**T4, row 31 [k selected; Super-K wrong]: held.** Values in the summary. Corpus grep for a derivation of k = 14 (M_R) or of the geometric-mean rule: none found in `folio/` `.md` or the two Lean files named; `heavy-quark-pendleton-ross-georgi-jarlskog-comparison.md` says the k in [6, 8] bracket "strictly brackets all three measured masses simultaneously".

**T5, row 32 [reduces to E0 times an underived coefficient]: partly.** The row's quoted scale is the dimensionless delta G_MEC range, not an energy; I did not locate a three-nucleon energy coefficient for this row.

**T6, row 35 [no observable]: held.**

## 3. What each row reduces to (candidate N-table entries, not added)

| Row(s) | Reduces to | Kind |
|---|---|---|
| 2, 3, 33 | (P-eff) the continuum action is the long-wavelength effective action of the fixed-q0 lattice, artefact O((a/xi)^2); plus the cutoff in MeV (M1 = M3 = U-1, already recorded) | named premise; the a -> 0 limit is not available in the model |
| 2, 3, 33 | (R-xi) q0 = e^(a/xi) | Reading; gives xi/a = 9.584 |
| 5-10 | (P-chiral) one premise breaking a Nielsen-Ninomiya hypothesis (Wilson term, Ginsparg-Wilson/overlap, domain wall, non-locality) | named premise; the naive term is excluded (Lean) |
| 33 | (P-fat) uniform fatness of the cell complex | named premise |
| 31 | k_4C = 7 (and k_R = 14) | free integers, selected against m_b, m_c, m_s; M_Z an input |
| 32 | delta G_MEC point in [0.00357, 0.01170] | free value |
| 35 | step time (M1 = U-1) for any rate; no observable | existing datum; no new premise |

Adding these to the N register edits `intro-named-choices` (paper content), so it waits for the owner.

## 4. Not done

- No continuum action was constructed for any row; no Wilson-plaquette expansion was formalised.
- The K_L -> mu e rate for M_4C was not computed; the literature bound is quoted from memory.
- The ledger's claim "fibre rank 2 Derived" for row 2 was not re-checked.

## 5. Addendum: K_L -> mu e at the row-31 scale (comparison, scope (a))

Not preregistered as a separate test; it carries out T4's "not computed here". Probe `kl_mue_probe.py`, output `kl_mue_probe.out.txt`. Every measured number is a comparison input (PDG 2024; BNL E871 limit BR < 4.7e-12 at 90 % CL).

Method, leading order: vector-like SU(4) current, Fierz to the chirally enhanced pseudoscalar operator (coefficient 1) plus the axial one (1/2, relative sign not fixed, both reported), g_4 = g_s(M) at one loop, pseudoscalar coefficient run to 2 GeV with the one-loop quark-mass factor (2.465), natural generation assignment (d with e, s with mu, no lepton-quark mixing).

| k | M (GeV) | BR(K_L -> mu e) | vs limit |
|---|---|---|---|
| 6 | 5.84e5 | 1.23e-9 | excluded, 260x over |
| 7 | 2.517e6 | 3.2e-12 to 3.3e-12 | allowed, 0.68 to 0.70 of the limit |
| 8 | 1.08e7 | 9.0e-15 | allowed |

Lower bound on M at this order: 2.29e6 to 2.31e6 GeV, consistent in order with the literature figure (Valencia-Willenbrock, order 10^3 TeV, from memory).

Reading: k = 6, the lower end of the corpus's quark-mass bracket, is excluded by K_L -> mu e; k = 7 passes with a factor 1.4 to spare and predicts a rate just below the present limit. This is a test independent of the quark masses that selected k, so it is a genuine comparison, but at leading order: the QCD running, the unknown lepton-quark mixing (which can suppress the rate) and the axial sign each move the rate at the factor-2 level, so "just below the limit" means within a factor of a few. Nothing is wired; k stays a selected integer.

## 6. Addendum: can the long-distance step be exact? (T7, owner question 2026-12-13)

**Result.** Along one lattice axis, yes. In four dimensions, the isotropy part cannot be exact; on the D4 root lattice it fails first at order k^6.

- **T7a (exact, sympy).** 2 − e^{ika} − e^{−ika} = 4 sin²(ka/2) = Σ_{n≥1} (−1)^{n+1} 2(ka)^{2n}/(2n)!, checked symbolically through k^10.
  - In the q-picture the shift is e^{λθ}, with θ the dilation operator and λ = ln q. The symbol is then 4 sinh²(λθ/2), an entire function whose leading term is the local kinetic term.
  - By the sampling theorem, lattice fields are the samples of band-limited fields. On those fields the lattice action equals a continuum action with this entire dispersion. So the 1D statement is an identity, not an approximation.
- **T7b (exact, sympy).** Isotropy order of the nearest-neighbour symbol Σ_v (1 − cos k·v):

| lattice | vectors | k² | k⁴ | k⁶ |
|---|---|---|---|---|
| cubic Z³ | 6 | isotropic | anisotropic | anisotropic |
| hypercubic Z⁴ | 8 | isotropic | anisotropic | anisotropic |
| FCC A₃ | 12 | isotropic | anisotropic | anisotropic |
| D₄ roots (24-cell) | 24 | isotropic | **isotropic** | anisotropic |

All four outcomes match the preregistered prediction. No periodic symbol can be exactly rotation invariant, so N64 stays a premise. What T7 changes is the reading of N64:
- the dispersion along each axis is exact;
- the premise is only about rotation invariance;
- its error starts at order a²k⁴ on the hypercubic and FCC lattices, and at a⁴k⁶ on D₄.

Which lattice the strands live on is not fixed by the braid relations; that is recorded here, not adopted. Probe: `computations/probes/continuum_and_scales/isotropy_probe.py` (+ `.out.txt`).
