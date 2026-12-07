# F10k pre-registration: the level combination and the vacuum form of the provisional M_tower (no numbers)

Owner card "Reuse idle + F9 (Recommended)" (relayed by the lead, 2026-11-30). Epic `qou-mfx2`. Committed BEFORE any
computation. Builds on F12c (#10539: `upRun_eq_tauP`, `firstTurn`, `T_weight_eq`); it does not redo F12c.

Object: the provisional M(W) = Σ_{k≥0} w_k f(x_k(W)), w_k = τ(P_k) = [k+1]/[2]^k, x_k = 1/R̂_k, f = −Li₂^q(−·)
(def:mass-tower-colour-fidelity, unframed coloured traces). Verdicts per item: DERIVED / CHOSEN / REFUTED-(a|b).

## (2) Level combination

- **H2.1 (exact identity):** with N the length of the initial symmetric run of the Markov-trace walk (F12c),
  P(N ≥ k) = τ(P_k), so Σ_k τ(P_k) g_k = E[Σ_{k=0}^{N} g_k]. The provisional M IS the expected accumulated slot
  cost along the symmetric run. Test: Lean, finite truncation (Σ_{k≤K} P(N≥k) g_k = Σ_m P(N=m) Σ_{k≤min(m,K)} g_k).
- **H2.2 (derivation candidate):** three premises, each named:
  (A1) per-level additivity of the slot cost (owner-ruled "Use Σ f(R_k)", telescoping conditional-expectation ratios);
  (A2) the path measure is the def's own Markov trace (F12c T3);
  (A3) the colour-k slot is present only while the path is in the one-row (symmetric) sector through level k.
  These three together give the tail-sum. A1 and A2 are ruled or derived; A3 is the new premise.
  PASS/FAIL tests: (i) the normalised measure E_w[g] (w = T, F11c) and the top-block-only reading are checked
  against A1 (additivity over levels of a path). Prediction: both violate A1, because each counts one level per path.
  (ii) Whether A3 follows from the colour-k fidelity being defined through P_k (the JW projector = the symmetric
  run). Prediction: A3 is a reading of P_k, not a theorem, so the result is CHOSEN-given-A3 unless A3 is derivable.
- Expected verdict: DERIVED conditional on A3. The normalised and top-block alternatives are REFUTED-(a) under A1.

## (3) Vacuum form: F (unsubtracted) vs S (subtract M(1)) vs D (= −S)

- **H3.1 (piece-locality forces a zero vacuum):** owner-ruled piece-locality (f applied per prime piece and added;
  ruling "Piece by piece", 2026-11-30) together with the unknot being the identity for connected sum give
  M(A # U) = M(A) + M(U) = M(A), hence M(U) = 0. F has M(U) = Σ_k τ(P_k) f(1) = [2]² f(1) > 0 (the expected run
  cost of the empty word), so F is REFUTED-(a) under piece-locality; S and D both satisfy M(U) = 0.
  Test: Lean (abstract monoid lemma plus the values M_F(U), M_S(U), M_D(U)).
- **H3.2 (S vs D):** S = Σ w_k (f(x_k) − f(1)) ≤ 0 since x_k ≤ 1 and f is increasing; D = −S ≥ 0. Only a positivity
  principle separates them. The corpus positivity is mass_endomorphism_positive, conditional on MassPositivityHyp
  (F10i). Expected: D is CHOSEN-given-positivity; S vs D is not forced by the def.
- **H3.3 (stabilisation, a check on the whole chart):** is R̂_k invariant under Markov stabilisation W → W σ_n^{±1}
  (n → n+1)? (Wσ)†(Wσ) closes with σ², which is not a Markov move. Test at k = 1 (TL route, def unframing) on the
  p, n words and on ²H's R33² word. Prediction: NOT invariant. If so, no vacuum form makes M a braid-class invariant,
  which is reported as a constraint on the chart, not on the vacuum.

## Rules

Exact sympy or mpmath; no float64. Lean for each finite identity used. No paper change; a forced result returns as a
card. Coordinated with F12 (session_01EucfRqbTahMRmJVKhaFcEe) to avoid overlap with F12c.
