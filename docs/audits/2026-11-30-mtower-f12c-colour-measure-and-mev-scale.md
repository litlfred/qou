# M_tower F12c: is the colour measure forced (O2), and is the MeV multiplier derived (O7)?

2026-11-30. Lead task (owner, ~22:50Z: *"go on research and compute upgrades/chagnes"*;
*"keep researcing even though adopted... it is provisiional"*). Pre-registered in
`computations/probes/mtower/f12c_preregistration.md` before any computation.
Probe: `computations/probes/mtower/f12c_colour_measure_probe.py` (17/17 PASS; exact sympy
over ℚ(q) for O2, mpmath at the proton q₀ for O7). Lean:
`computations/probes/mtower/f12c_path_measure.lean` (lean-direct exit 0; standard axioms
only; no sorry).

Provisional production formula under test: M(W) = Σ_k τ(P_k)·f(1/R̂_k(W)), with
τ(P_k) = [k+1]/[2]^k the normalised Markov trace of the Jones–Wenzl projector.

## O2 verdict: NOT FORCED. Candidate (i) is REFUTED as stated; one exact interpretation found.

**T1 (candidate i, finite level): refuted, exact.** On TL_n, τ = Σ_k p_n(k)·(normalised
sector trace), where the weights are p_n(k) = b(n,k)[k+1]/[2]^n and b(n,k) counts ballot
paths. These weights sum to 1 at every n ≤ 6 (checked). They equal τ(P_k) only in the top
sector k = n. Smallest counterexample: at n = 2 the colour-0 weight is 1/[2]² and
τ(P_0) = 1 (Lean `level_two_refutes`). So τ(P_k) is the weight of the one-row block at
level k only. A sum over k of τ(P_k) mixes different levels n = k and is no level's
decomposition of τ.

**T2 (candidate i, infinite tower): refuted, cited.** For real q > 1 (index [2]² > 4),
the Markov trace's GNS closure is the hyperfinite II₁ factor (Jones 1983). An extremal
trace is the same thing as a factor trace (Wenzl 1988, set-up (i), p. 356, with [SV]).
So τ has no nontrivial decomposition into sector states. Corroborating number (not a
proof): the walk below has deterministic speed. p_up − p_down → h/[2] = 0.10396371005241
at q₀, so its boundary is a single point.

**T3 (path measure): the positive finding, proved.** τ induces a Markov chain on colours:
the walk on the Bratteli diagram with
p(k→k+1) = [k+2]/([2][k+1]) and p(k→k−1) = [k]/([2][k+1]).
This is the Doob transform of the simple walk by the harmonic function [k+1]; the
probabilities sum to 1 (`trans_sum`) and the first step is forced up (`up_zero`). Then:
- τ(P_k) = P(the path stays in the one-row, totally symmetric sector through level k)
  (`upRun_eq_tauP`).
- P(the first down step comes after exactly m up steps) = [m]/[2]^{m+1} (`firstTurn`).
  These sum to 1 − τ(P_{M+1}) up to M (`firstTurn_telescope`).
- So F11c's normalised measure T, w_k = [k+1]/[2]^{k+2}, is exactly the law of
  (length of the initial symmetric run) − 1 (`T_weight_eq`). Equivalently,
  w_k = P(N ≥ k)/E[N+1], the stationary forward-recurrence law of that run length.
  E[N] = [3] exactly, and Σ_k τ(P_k) = [2]² from the generating function
  1/(1 − [2]t + t²) at t = 1/[2].

This is an **interpretation, not a forcing**. It shows that T is a probability law that
the Markov trace itself produces, with no free parameter. It does not show that the mass
functional must be an expectation over this law. That would need a reason for the colour
k to be the depth of the symmetric run, and none is in hand. Two smaller points:
- An offset of one remains: colour k ↔ run length k+1.
- The bare (unnormalised) weights τ(P_k) are the tail probabilities P(N ≥ k), not a
  probability law. Σ_k τ(P_k) = [2]² ≠ 1. So the provisional formula, as written with
  unnormalised τ(P_k), weights the levels by tail probabilities.

**T4 (candidates ii, iii): no theorem fixes it.**
- (ii) At real q the boundary of τ is one point, so there is no sector-weight theorem
  of the q-Plancherel kind (this matches F10g).
- (iii) Wenzl 1987 / 1988 and Jones give τ(P_k) and the factor property. None of them
  states a sum over k.
- Library read: `wenzl1988` sections, plus the INDEX entries for Markov traces
  (arxiv-0911.4494, arxiv-1403.4021).
- jones1983 has a reference but is not ingested, so it is cited from its record and
  not read here.
- Goodman–de la Harpe–Jones is not held. I did not search export.arxiv.org for it, since
  it is a 1989 book with no arXiv version.

## O7 verdict: a SEPARATE CHOICE. The multiplier is the CAL-2 observable itself, and the corpus supplies no exact identity connecting it to the derived MeV unit.

`binding_3A_tower` computes B = E_0·(𝔪_free − 𝔪_atom) with
E_0 = `pyhecke.constants.Q_BETA_N_MEV` = 0.78233340931 MeV, which is the measured
neutron Q_β. The corpus has a *different* derived E_0 = m_e/(q₀(q₀−1)) = 4.18598136329 MeV
(`derived_masses.py`). Against it:

| scale | MeV | Q_β/scale |
|---|---|---|
| m_e (CAL-1 unit) | 0.51099895069 | 1.530988289 |
| derived E_0 = m_e/(q(q−1)) | 4.18598136329 | 0.1868936676 |
| Form A = \|h(h−2)/2\|·E_0^der (exact identity, probe) | 0.783645827375 | 0.9983252408 |
| z_D-ruled cell (AGENTS ruling 2026-09-08) | 0.4447004 | 1.759237026 |

- The only link is Form A. Q_β/E_0^der = 0.186894 against |Δ(net)| = |h(h−2)/2| = 0.187207,
  a 0.17% numerical cross-check. It is not an identity.
- Under convention D that functional is the retired z = 1 cell (AGENTS, 2026-09-05 scoping
  note), so it cannot be used as a derivation.
- The tower prefactor h = 1/qdim M(−1) is exact (geometric series, probe). It is
  dimensionless and carries no MeV content.

So the multiplier uses the CAL-2 datum directly as the binding unit. That datum already
pins q₀ (through its proxy and the proton precision substitution), so it enters twice,
and the two uses agree only to the Form-A residual. This is admissible as calibration,
because it is CAL-2 and not a fourth constant. But nothing derives *why* binding is
measured in units of the β-decay Q rather than m_e or E_0^der. Swapping in m_e would
rescale every binding by 1/1.531. Report only; no calibration change without an owner
card.

## What is not established

- That M(W) must be an expectation under T or any other law (O2 open; scope (a)).
- The M → ∞ limit τ(P_M) → 0 in Lean (true for q > 1; not formalised).
- Extremality of τ is cited, not proved.
