# Is the needed Q_beta multiplier exactly sqrt(5)? Premise test (2026-12-06). Written before the run.
Scope (a), probe only, nothing wired, no Derived row. Thread "Derive Q_beta factor 2.2360". Comparison values (AME/CODATA)
enter only as the target; no formal proof uses them.
Literature first: held papers Edie-Michell-Morrison 1710.07362 and CMS 1004.0665 (read in the S5 audit Part N). Morrison thesis
0704.1503 is NOT in library/ and arxiv.org returns 403 here (agent proxy), so its skein convention is not checked (stated gap).
Corpus first: 2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md (M=2.2360116, nearest sqrt(20)/2, chance 0.0035),
s5-five-fold audit Part O (Galois-odd part exactly 0; sqrt[5]_q = 2.2848 nearest, 0.049 off).
Tests and bars (fixed now):
- T1 (uncertainty). Propagate the target's published uncertainty (m_n-m_p 1.29333251(5) MeV; pin spread CODATA 2018/2022 for q0)
  into M. PASS ("M is not sqrt5 to measurement") iff |M-sqrt5|/sigma_M > 5.
- T2 (definition family). M for the preregistered grid E0 in {canonical, class unit, order-zero, tower-summed, electron log unit} x
  eps in {Markov V^3 flavour, per-state}. Report each distance to sqrt5. PASS ("coincidence is specific to one cell") iff exactly
  one cell is within 1e-3 of sqrt5.
- T3 (where sqrt5 would sit in q). Shift needed for M(q)=sqrt5 (first order from d ln M/d ln q, verified by direct evaluation, no root-finder). PASS ("exact sqrt5 needs a different q0")
  iff the solution q* differs from the pinned q0 by more than 10 x the pin spread (proton vs muon pin, 1.2e-8 relative).
- T4 (ladder size). (M/sqrt5-1)/u^2 with u=b*hbar_q^2 from the ladder; compare with corpus rung coefficients c2=-1, c3=-2.
  PASS ("no single rung closes it") iff |ratio - c_k u^(k-2)| > 10% of the gap for k=2,3.
- T5 (q->1 behaviour). Tabulate M(q) for q in {1.001,1.01,1.05,q0}. If M(q) is not constant, "structural sqrt5" (q-independent)
  is excluded, and only a q-dependent object equal to sqrt5 at q0 within 2.5e-5 is admissible (needs derivation before looking).
Classification: any PASS set gives scope-(a) negative for "M = sqrt5 exactly"; it constrains magnitudes, not ingredients.
