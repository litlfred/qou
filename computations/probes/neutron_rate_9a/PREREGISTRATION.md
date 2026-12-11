# Preregistration: does "rate = |amplitude|²" derive the doubled space? (pass 9A)

Written 2026-12-07, before any computation for this pass. Owner proposal: *"a decay rate is
|amplitude|², and a squared amplitude lives on W ⊗ W\*"*. Question: does that derive the doubled
space W ⊗ (V^{⊗3})\* of pass 8, and with which conjugate leg Y?

## Fixed setup

- V = σ₀σ₁⁻¹ = T₀T₁⁻¹ in H₃(q), T² = hT + 1, h = q − q⁻¹. qtr is the K-weighted trace on
  V^{⊗3} (C²)^{⊗3}, normalised so qtr(1₃) = [2]³ and qtr(V) = [2] (unknot). Computed exactly in
  sympy with the 8×8 R-matrix representation (eigenvalues q, −q⁻¹).
- Rate rule under test: rate = qtr_{W⊗(V^{⊗3})\*}(x ⊗ Y) / dim_cl, dim_cl = 3·2³ = 24.
  By multiplicativity qtr(x ⊗ Y) = Tr_s(x)·qtr₃(Y). With ε_share = Tr_s/[2]³ and the scored
  per-state cell ε_share·[2]³/3, the factor relative to the scored cell is
  **F_Y = q⁻²·qtr₃(Y)/8**. The q⁻² (Dirac X² weight = framing a, passes 3–4) is a common
  factor carried by every reading and is not under test here; F_Y without it is also reported.
- Comparison target F_req = (m_n − m_p − m_e)/Q_scored, computed as in
  `computations/probes/neutron_one_cause/probe.py`, q₀ = `qou_substrate.constants.q_at()`.
  F_req is a comparison number only and enters no Lean file.
- Exact arithmetic: sympy for all identities; mpmath at the project dps only to evaluate the
  exact expressions at q₀.

## Readings, fixed now

(a) Y = 1 (the classical, permutation return: perm(V³) = id). F_a = q⁻²([2]/2)³.
(b) Y = V³ in H₃(q) (the actual quantum return). qtr(V³) is the Borromean polynomial.
(c) Y = bar(V³), bar: q ↦ q⁻¹, T_i ↦ T_i⁻¹, i.e. (T₀⁻¹T₁)³. Also reported: Y = V⁻³ (the
    antipode/dual leg), and the scalar bar of qtr(V³).
(d) Genuinely quadratic: the amplitude is the scored per-state ε_ps = ε_share·[2]³/3, rate
    = |ε_ps|²·E₀ (equivalently qtr_{W⊗W\*}(x ⊗ x̄)/dim_cl(W⊗W\*) = |Tr_s|²/9, which is the same
    number). Factor relative to the linear scored cell: F_d = |ε_ps| (and q⁻²|ε_ps|).
(e) The owner's literal space W ⊗ W\* with Y = 1_{W\*}: the K-trace of 1 on the 3-dim weight
    sector W\* is 3q^{−w} (w = ±1, the sector weight), dim_cl = 9, so F_e = q⁻²·q^{∓1}.

## Disclosures (selection hygiene)

- Reading (a) is exactly pass 8's S2; its residual +0.0056 % is already known.
- The ratio qtr(V³)/[2]³ at q₀ = 0.998562 is ALREADY KNOWN (given in the task context), so the
  residual of (b) is predictable before running: ≈ (1.0000558)(0.998562) − 1 ≈ −0.138 %.
- The Borromean rings are amphichiral, so (c) is expected to equal (b) exactly.

## Predictions and thresholds

Pass = |residual vs F_req| ≤ 0.01 %. Near = ≤ 0.5 %. Fail otherwise.

- P-a: F_a residual +0.0056 % (pass). Known.
- P-b: F_b residual ≈ −0.14 % (near, not pass). qtr(V³) − [2]³ = O((q−1)⁴)·(...) exactly.
- P-c: qtr(bar V³) = qtr(V⁻³) = qtr(V³) exactly (bar-invariant Borromean polynomial), so (c) = (b).
- P-d: |ε_ps| ≪ 1 (ε is O(q−1)), so F_d misses by orders of magnitude (fail). Since the scored
  cell is LINEAR in ε, a |ε|² rate needs a compensating 1/|ε| from elsewhere; it cannot be the
  scored cell re-read.
- P-e: F_e = q⁻³ or q⁻¹, both fail (> 0.5 %).

## Verdict rule

"Rate = |amplitude|²" derives the pass-8 doubled space only if (i) the reading whose conjugate
leg follows from the rate definition with no further choice passes, and (ii) that leg is the one
in pass 8 (identity on (V^{⊗3})\*). If the passing leg is the identity while the honestly
quadratic leg (x̄ or V³) fails, the rate argument motivates a doubling but the leg remains a
choice, and the classification stays **conditional**.
