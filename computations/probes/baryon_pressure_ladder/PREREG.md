# Preregistration: baryon emergence, a baryon-number oscillation scale, BAO / sound horizon, and LRDs

- Date: 2026-12-15, written before the probe `bao_lrd_probe.py` first runs.
- Thread: "Explore q phase transitions for BAO and little red dots".
- Owner ask (verbatim): "qou accounts for baryonnic accoustic flucaions in CMB --- look at q phase transitions for when q-IDP / q-pressue allows baryon to emerge. related calculations for JSWT little red dots", then "and the sound horizon".
- Rules: no fitting, no free parameter, no measured value in any statement. Observations appear only in the comparison section, after the derived values are fixed. Ruled direction of q (2026-11-28): bang q → ∞, heat death q → 1⁺.

## Corpus state found before computing

- No block or audit derives BAO, the sound horizon, or a baryon–photon sound speed. BAO appears only as a data source (`observations/topological-defects-data.md`).
- "q-IDP" does not occur anywhere in the repo. "q-pressure" occurs only as the Lean quantum-pressure factor `qPressureBulkL = 2 − (q + q⁻¹)` (`TransferChannelAndQuantumPressureCalculus.lean`). Working reading: P := −Q_bulk = q + q⁻¹ − 2 = (q − 1)²/q.
- Proved baryon thresholds (`GammaGammaNucleonThreshold.lean`, `GammaGammaStageLadderAlg.lean`, audit `docs/audits/2026-11-28-nucleon-threshold-and-pair-window.md`): with x = h² = (q − q⁻¹)², V³ confined iff x ≤ √3 − 1 (q_N); only even powers confined iff x ≥ 1 (q = φ); V^k confined iff C_k(−1 − x) ≥ 0 (`vertexPow_feasible_iff_chebyshev`).
- LRD blocks: `predicted-spectra/jwst-aeon-initiations-intro`, `three-phase-balmer-cutoff` (q_local = q₀(1 + u), throat u ~ 1e-4 to 1e-3, conditional).

## Planned derivations (exact, ring-level where possible)

D1. Pressure form. Check x = P(P + 4) in ℤ[q, q⁻¹]. Restate the thresholds φ, q_N, q_D, √φ as algebraic values of P.
D2. Baryon-number recurrence. With W = V³ on the (2,1) block, W² = c·W − 1 with c = χ₃ = 2 − 3x² − x³. So χ_{3(m+1)} = c·χ_{3m} − χ_{3(m−1)}. Check that c ∈ (−2, 2) iff 0 < x < 1, i.e. W is elliptic (oscillates in baryon number m) exactly on 1 < q < φ.
D3. Baryon coherence count. With cos 3δ = c/2, V^{3m} is confined iff cos(3mδ) ≥ 0. Define N_B(q) = the number of consecutive m ≥ 1 with V^{3m} confined, = ⌊π/(6δ)⌋, and the baryon-number wavelength Λ_B(q) = 2π/(3δ). Check N_B against the first non-nucleon knot onset (kδ = π/6) and evaluate at q_D, √φ and q₀ (production muon pin).
D4. Small-x slope dδ/dx at x = 0. I noticed before writing this file that it is 1/√3 (from sin 2π/3). It is recorded here as noticed, not as a prediction.
D5. LRD throat: for q_local = q₀(1 + u), the u at which each threshold is crossed (each knot onset k ≤ 30, N_B decrement, q_D, q_N, φ). Check whether the corpus throat range u ∈ [1e-4, 1e-3] crosses any.

## Preregistered success / failure criteria

- D1–D3 succeed if the identities hold symbolically (sympy) and N_B matches the direct sign test of C_{3m}(−1 − x) for m ≤ 200 at each evaluated q (mpmath, 60 digits).
- BAO / sound horizon: a derived comoving length needs q(t) and a(t). Neither is in the corpus. Prediction: no length can be derived; this run will not produce a Mpc number, and will not compare N_B or Λ_B with r_s ≈ 147 Mpc or any other measured BAO quantity. Any numerical closeness found later is not evidence.
- D5 succeeds as a calculation either way; the preregistered expectation (from the audit's onset table) is that u ≤ 1e-3 crosses no confinement threshold.
