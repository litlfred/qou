# Preregistration: the sector-share (Markov-normalised) term as a symmetry energy (2026-12-07)

Written and committed before the probe is run. Scope (a), diagnostic, nothing wired. AME2020 enters only as the
comparison target, through `need` in `computations/probes/g2_twist_isospin_slope/per_row.json` (1009 beta- rows,
copied from `beta_isospin_step_probe.py`: need = [B_AME(d) - B_AME(p)] + [C(d) - C(p)]).
Owner card 2026-12-07 00:17Z: "A: test sector-share term". Bean qou-8d6i, issue #12566.

## Corpus and literature read first
- `docs/audits/2026-11-27-isospin-casimir-twist-g2.md` (G2 block scalar, coefficient 2, `IsospinCasimirTwist.lean`).
- `docs/audits/2026-11-27-isospin-twist-writhe-scaling.md` §4: block multiplicity ln d_T - ln d_0 = ln(2T+1) - 2T^2/N, not wired.
- `docs/audits/2026-12-05-chirality-followup-vertex-g2-twist-mass.md` §2: after the Pauli ladder no slope is left for twist shapes.
- Owner ruling 2026-12-05: sector masses are per-state expectations Tr_s(K^{(x)n} beta)/dim W_s; Markov share Tr_s/[2]^n is
  "forced only for the link trace".
- Literature: the binomial-entropy origin of a (N-Z)^2/A term is classical (Weizsaecker 1935; Bethe-Bacher 1936 §on the
  symmetry term as a statistical/Fermi-gas effect). Not re-derived from them; comparison only.

## The object
On V^{(x)n}, V = C^2 with K = diag(q, 1/q), the weight sector with k down-labels has Tr_s(K^{(x)n}) = C(n,k) q^{n-2k}
(exact, any q). Per-state normalisation divides by dim W_s = C(n,k): the result q^{n-2k} is linear in k in the log
(the flavour step, rank 1, already in production). Markov-share normalisation divides by [2]^n: the log keeps
ln C(n,k), whose second difference in k is nonzero. That binomial factor is the candidate term. Its linear (q-power)
part is dropped here because production already carries it (NucleusFlavourTerm).

Energy map: the q-CLT proxy log law, B = +alpha ln(share) for a binding (larger share binds more, the same sign rule
as `isospin_twist_term_probe.py`), alpha = 8 G m_e (G = Catalan), the corpus convention; NOT fitted.

Two readings of n (both fixed in advance):
- S1 (nucleon labels): n = A, k = N. beta- step (Z,N) -> (Z+1,N-1): dB_S1 = alpha ln(N/(Z+1)).
- S3 (quark strands): n = 3A, k = Z + 2N down strands. beta- step k -> k-1: dB_S3 = alpha ln(k/(3A-k+1)).
- P0 (per-state, the ruled normalisation): dB = 0 identically. Control.

## Targets
r0 = need - model (production strong step missing, before the Conditional Pauli ladder).
r1 = need - model - pauli (after the ladder). The ladder is the same counting physics, so r1 tests for double counting.

## Predictions (fixed scale alpha, no fit)
P1 (analytic, checked exactly): for A >= 40, dB_S1 / [(alpha/2)(4d-4)/A] lies in [0.95, 1.05] on every row, d = N - Z
of the parent; i.e. S1 is the classical (N-Z)^2/A step with a_eff = alpha/2.
P2: dB_S3 / dB_S1 lies in [0.28, 0.40] on every row with A >= 40 and d >= 3.
P3 (size): at fixed alpha, S1 removes less than 20 % of the sum of squares of r0 (expected: too small, a_eff = alpha/2
about 1.9 MeV against a_kin = 11.67 MeV of the ladder).
P4 (structure): the SSE reduction of r0 by S1 beats at least 95 % of 400 seeded within-A shuffles of the dB_S1 values
(shuffles keep magnitudes, destroy the N-Z structure).
P5 (double counting): on r1, S1 at fixed alpha does not beat the 95th percentile of the same shuffle null.
Secondary, diagnostic only, graded but never wired: a one-scale fit through the origin of S1 on r0 gives a positive scale.

## Falsifiers
Any prediction that fails is reported as failing. No scale from a fit is proposed; a scale needs a derivation.
Precision: mpmath at 80 dps; inputs are float64 rows from per_row.json (comparison target), which is stated in the witness.
