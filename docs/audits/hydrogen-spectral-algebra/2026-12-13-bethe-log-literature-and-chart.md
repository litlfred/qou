# Bethe logarithm: literature status (period / transcendence) and the chart variable of its integrand

Date 2026-12-13. Owner card: "Literature: period, transcendence". Scope (a). Literature first; nothing here is a new claim about the value of ln k0.

## Literature (searched 2026-12-13)
- Jentschura & Mohr 2005, arXiv quant-ph/0504001 (owner upload): integral representation eq. 4–6, ln k0 = -(3/4) P.V. int_0^1 dt [rational + rational * Phi(n,t)] + elementary terms, Phi(n,t) = 2F1(1,-nt;1-nt;x^2), x = (1-t)/(1+t); and a spectral representation. 40-digit values. No closed form is claimed.
- Drake & Swainson 1990, Phys. Rev. A 41, 1243: values to n = 20 (paywalled; Windsor repository scholar.uwindsor.ca/physicspub/135).
- Eides, Grotch & Shelyuto 2001, hep-ph/0002158 (owner upload): review; Bethe log "formally defined as a normalized infinite sum", values tabulated, no closed form.
- CODATA 2022, held as library/revmodphys97025002pdf: table of ln k0(n,l), matching the values used in our probes.
- Lieber 1968, Phys. Rev. 174, 2037, "O(4) symmetry of the hydrogen atom and the Lamb shift": a group-theoretic (O(4)) route to the Bethe log. Not yet read; the most relevant source for a symmetry/braid reading.
- Corpus: folio/references/guillera-sondow2008-double-integrals-lerch.json (double integrals for Lerch values). Their period representations need a fixed Lerch parameter; here the parameter -nt varies with the integration variable.

**Status of "period / transcendental".** Two searches found no paper proving, or claiming, that ln k0 is or is not a period, or that it is transcendental. That is absence of evidence from a short search, not a finding. Lieber 1968 and the references of Jentschura–Mohr (Schwartz–Tiemann 1959, Huff 1969) are the next to read.

## Proved in Lean (sorry-free; algebra in QOU/Observations/BetheLogSpectralChart.lean, the analytic statements lerch_shift, cayley_arctan, chart_on_circle, bound_gap_log one per module under QOU/Transcendental/Observations/BetheLogSpectralChart/)
- hyp_one_coeff: the coefficients of 2F1(1,b;b+1;.) are b/(b+k) (Mathlib's ordinaryHypergeometricCoefficient), so Phi(n,t) is the Lerch series -nt * sum_k x^(2k)/(k-nt).
- lerch_stage / lerch_shift: L(z,a) = 1/a + z L(z,a+1), at every finite stage and for the sums. In Phi this is a shift nt -> nt - 1, i.e. n -> n - 1/t.
- chart_ratio, chart_one_sub_sq, chart_nrm: x = (1-t)/(1+t) is the tanh-chart coordinate of QOU.BringsSurface.TanhChart, with (1+x)/(1-x) = 1/t; the Pfaff factor 1 - x^2 = 4t/(1+t)^2, and the chart norm of (1-t, 1+t) is 4t.
- cayley_arctan, chart_on_circle: for imaginary t = i s (above threshold), x = exp(-2 i arctan s) lies on the unit circle: the circular (arctan) side of the same chart.
- bound_gap, bound_gap_log: Lyman gaps 1 - 1/m^2 = (m-1)(m+1)/m^2 and ln(1-1/m^2) = ln(1-1/m) + ln(1+1/m).

## Not proved (stated as reading or sketch)
- The Bethe-log integral itself lives at real t in (0,1) (below threshold), i.e. on the tanh side. That the continuum Coulomb density's arctan factor is the circular side of the same chart variable is a reading by analytic continuation across threshold, not checked against a source.
- Bound-state share of the measure (6.8% of mass, -0.077 of a log-moment of about 15.9), computed at 30 digits from the exact Lyman oscillator strengths; the f-formula is quoted, not derived.

## Phi and the corpus functional-equation infrastructure (owner pointer, 14:58Z)
- Phi(n,t)/(-nt) = L(x^2, -nt) with L(z,a) = sum_k z^k/(k+a) satisfies a holonomic pair: the shift L(z,a) = 1/a + z L(z,a+1) (lerch_stage, lerch_shift) and the Euler equation (z d/dz + a) L = 1/(1-z) (lerch_euler_stage, at every stage). These are the two commuting equations that QOU.ShiftCocycle (cocycle_of_solution) is written for, but the shift is affine (inhomogeneous), so the cocycle theorem there, stated for multiplicative equations f(sigma x) = A x * f x, does not apply as is; the matching form is the additive (digamma-type) telescoping g(a) - g(a+1) = z^a/a for g(a) = z^a L(z,a). Not formalised.
- At z = 1 the regularised series is the digamma function, sum_k (1/(k+a) - 1/(k+1)) = -psi(a) - gamma, whose shift psi(a+1) = psi(a) + 1/a is the same telescoping. The corpus Gamma located-cut layer (Core/GammaStep, Core/GammaAtlas, Zeta/* of PR 12569) is the natural home for that limit. Not connected here.
- The stage-wise statements match the corpus located-cut style (Transcendental/Bridges/Periods/Arctan): each finite stage is an exact identity over any field.

## Additive shift and the digamma stage (2026-12-19, sorry-free)
- harmonicStage_shift: for H_N(a) = sum_{k<N} 1/(k+a), H_N(a) - H_N(a+1) = 1/a - 1/(a+N) exactly, over any field, whenever no k + a vanishes. This is the z = 1 case of the Lerch shift in additive form; harmonicStage_succ reads it off lerch_stage directly.
- ascPochhammer_logDeriv: the formal derivative of the Pochhammer polynomial satisfies (a)_N' = (a)_N * H_N(a). The Gauss stage of Gamma in QOU.Core.GammaStep is N!/(a)_{N+1}, so -H_{N+1}(a) is its logarithmic derivative at every stage. This is the finite stage of the digamma function and of psi(a+1) - psi(a) = 1/a.
- Still not done: the ln N regularisation that turns H_N into psi(a) + gamma, and the cut-level statement against GammaStep. Both are analytic, so they belong behind the transcendental boundary. The multiplicative ShiftCocycle theorem still does not apply to the affine Lerch shift for general z.
- References added (reference entries only, no full text): jentschura-mohr2005-bethe-log-rydberg (quant-ph/0504001) and eides-grotch-shelyuto2001-light-hydrogenlike (hep-ph/0002158). references.bib was not regenerated: scripts/check-references-bib.ts stops on a missing entry that is already on main (dubois-violette2007-multilinear is in ORDER but has no JSON file).
