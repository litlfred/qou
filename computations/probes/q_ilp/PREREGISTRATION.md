# Preregistration: the reading-3 ILP as the crystal limit of a q-partition function

Date: 2026-12-04. Written and committed before `q_ilp_partition_probe.py` was run.
Owner question (2026-12-04): "should ILP be q-ILPs somehow? using correct metrics".
Owner ask (2026-11-29): "need to show ILP constraints stable on these successive iterations
so we can justify accuracy level".

## Object

Same state space, constraints and cost as `computations/probes/photon_pair_chain_hadic_probe.py`
(three-particle photon-pair chain, k_i in 1..6, m_j in 1..3, 1944 states,
cost(s) = 2(k0+k1+k2) + 4(m0+m1), feasibility = every reading-3 character polynomial
has sign >= 0 at q0, the proton pin as an exact rational).

q-partition function, exact in Z[q, q^-1]:

    Z(q) = sum over feasible s of q^(-cost(s)) = sum_c N(c) q^(-c),

N(c) = number of feasible states of cost c. Weight w_s = 1 (no further choice is made here).

## Checks fixed in advance

- **P1 (tautology, must pass).** The highest exponent of Z (the q -> infinity / crystal
  leading term) is -c_min, with c_min the ILP optimum of the existing probe, and N(c_min)
  equals the number of ILP optimal states.
- **P2 (dominance at q0).** Share of the ILP optimum in Z(q0): s_opt = N(c_min) q0^(-c_min) / Z(q0).
  Prediction: s_opt < 1/2, i.e. at q0 ~ 1.11 the ILP optimum does NOT dominate the
  q-partition function (cost steps of 2 give a factor q0^-2 ~ 0.81 only, and N(c) grows).
- **P3 (modal level).** The cost level c* maximising N(c) q0^(-c). Prediction: c* > c_min.
- **P4 (dominance threshold).** The least q_dom > 1 (exact rational bracket, arb root isolation)
  above which s_opt(q) >= 1/2. Reported, no prediction. If q_dom < q0, P2 fails.
- **P5 (chamber stability).** The feasible set, hence Z, is the same at q0 and at the simplest
  rational q* of q0's chamber (as in the existing probe). Must pass.

## What a result means

- P2 and P3 pass: at q0 the ILP picks the crystal-limit state, not the dominant one, so the
  ILP answer is a q -> infinity shadow and needs the q-weighting argued before it is used
  as the selection rule. Nothing in production changes; it is reported to the owner.
- P2 fails: the ILP optimum already dominates at q0, so the ILP is certified as the
  q-ILP's answer with margin s_opt.

No empirical value enters. Mathematics only; model units.

## Addendum (2026-12-04, after the weight-1 run, before the weighted run)

- **P6 (ring weight).** Weight w_s = tr_D(word_s) = Σ_λ y_λ χ_λ(word_s), convention D
  (SU(2) hook-content weights, Σ y_λ f^λ = 1), exact at q0. Report whether every feasible
  w_s > 0. If so, Z_w(q0) = Σ w_s q0^(-cost). Prediction: the ILP optimum's share stays < 1/2.

## Addendum 2 (2026-12-04, owner ruling "A, explore B as probe", before the run)

Ruling A: the ILP pick is the ground state; Z(q0) gives its spread. Probe B (labelled, not
production): average chain observables over Z(q0).

- **P7.** Observables O(s): the Markov trace tr_D(word_s) and the cost. Report O at the ILP
  optimum, the Z-average <O> and the Z-spread sqrt(<O²> − <O>²), for weight 1 and for the
  trace weight. Prediction: <cost> exceeds the ILP cost by more than one spread under weight 1.
  No prediction for tr_D.

## Addendum 3 (2026-12-04, Ehrhart reading; written after seeing the 40 feasible states, before the extended run)

Seen: the 40 feasible states are exactly {3,6}³ × D with D = {(1,2),(2,1),(2,2),(2,3),(3,2)}
(the lattice points of the diamond |m0−2| + |m1−2| ≤ 1). In the lattice 3ℤ³ × ℤ² they are the
lattice points of the polytope Q = [3,6]³ × ◇, and Z factorises:
Z(q) = q^-30 (1 + q^-6)³ (2 + q^-4 + 2 q^-8).

- **P8 (cone, not box).** Extending k to 1..12 and m to 1..4, the feasible set is
  {3,6,9,12}³ × D: the k-constraint is exactly k ≡ 0 (mod 3) (unbounded in k; the old box
  k ≤ 6 was the only upper bound), and D is unchanged.
- If P8 holds, Z_n(q) over k' = k/3 ∈ [1, n] equals q^-30 · (q^-6 [n]_{q^-6})³/q^-18 · (2 + q^-4 + 2q^-8)
  up to the stated normalisation, i.e. a polynomial in the q-integer [n]_{q^6}: Chapoton's
  q-Ehrhart form, with dilation n = the cap on the tower level k/3.
