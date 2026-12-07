# The sector-share term as a symmetry energy, and the status of G2 (2026-12-07)

Scope (a), diagnostic, nothing wired, no measured value in any proof. Bean `qou-8d6i`, issue #12566. Owner card
2026-12-07 00:17Z, *"A: test sector-share term"*. Preregistration:
`computations/probes/sector_share_symmetry/PREREGISTRATION.md` (committed before the run, 989329518). Probe and witness:
`computations/probes/sector_share_symmetry/sector_share_probe.py`, `sector-share-symmetry.witness.json`.

## 1. G2 is executed (correction to bean qou-8d6i §2 item 3 and §8 lead 1)
The bean lists G2 as "NOT DONE". It was carried out on 2026-11-27 and 2026-12-05:
- `IsospinCasimirTwist.lean`: the full twist acts on block T by q^{2c}, with 4c = 4T(T+1) + n(n-4). So T(T+1) has
  coefficient 2 at every level. See `2026-11-27-isospin-casimir-twist-g2.md`.
- `IsospinTwistWrithe.lean`: under the block log-determinant, the coefficient of a word w is e(w)/(N(N-1)), where e is
  the writhe. It is 0 on γγ-built words, and on the chain it is about 1000 times too small. Block multiplicity gives
  -2T²/N. See `2026-11-27-isospin-twist-writhe-scaling.md`.
- After the Pauli ladder, no twist shape (C0, C1, C2) explains the remaining β step. See
  `2026-12-05-chirality-followup-vertex-g2-twist-mass.md` §2.

So the G2 entry of the ledger has been evaluated, and its result is the set of negatives above. What is still open is
G5, which asks whether the nucleus word contains the twist, together with the trace-to-energy scale.

## 2. The object tested
On V^{⊗n} with K = diag(q, 1/q), the sector with k down labels has Tr_s(K^{⊗n}) = C(n,k)·q^{n-2k}. The two
normalisations give:
- **Per state** (owner ruling 2026-12-05): q^{n-2k}. Its log is linear in k, which is the flavour step already in
  production.
- **Markov share**: dividing by [2]^n keeps ln C(n,k). That is the candidate term.

The energy is B = +α ln(share), with α = 8G·m_e, the corpus proxy convention. α is fixed, not fitted. The two readings
of n give, for one β⁻ step:
- S1, nucleon labels (n = A): dB = α ln(N/(Z+1)).
- S3, quark strands (n = 3A, with Z+2N down strands): dB = α ln((Z+2N)/(2Z+N+1)).

## 3. Results (1009 β⁻ rows; r0 = need − model, r1 = r0 − Pauli ladder)
| prediction | outcome |
|---|---|
| P1: S1 is the classical (N−Z)²/A step with a_eff = α/2 = 1.8722 MeV, within 5 % for A ≥ 40 | **held**: the ratio stays in [0.976, 1.017] |
| P2: S3/S1 in [0.28, 0.40] | **held**: [0.328, 0.338], i.e. the 1/3 that comes from n = 3A |
| P3: S1 removes < 20 % of r0's sum of squares | **failed**: it removes 32.1 % (S3 removes 11.6 %) |
| P4: S1 beats 95 % of within-A shuffles on r0 | **held**: it beats 100 % of 400 |
| P5: on r1, S1 does not beat the shuffle null | **failed**: it beats 100 %, but removes −57 % of r1's sum of squares (the term makes r1 worse, and the shuffles make it worse still) |
| secondary: the fitted scale is positive | held: 4.29α, i.e. a_eff = 8.025 MeV |

Post hoc (written after the graded outcome, not graded):
- The Pauli ladder (Conditional, ε_F at FCC density) removes 63.7 % of r0's sum of squares on its own.
- corr(S1, ladder) = 0.954.
- Band means of r1 are −1.6, −3.1, −2.9 and −4.3 MeV, so the ladder already overshoots.
- The through-origin fitted a_eff = 8.025 MeV lies close to the sphere-density a_kin = 8.0224 (PR 11877). This is one of
  several possible scales and was chosen after the fact. With an intercept, the best slope is different, so it is not
  evidence for either density.

## 4. Reading
1. With Markov-share normalisation, the binomial count of a sector is exactly the classical (N−Z)²/A symmetry step. Its
   coefficient is α/2 for nucleon labels and α/6 for quark strands. This is a derived 1/A with the right sign.
2. It has the same shape as the Pauli ladder (correlation 0.95) and, at the corpus scale α, about one sixth of its size.
   It is the same counting, read as a sector multiplicity instead of a level filling. Adding it to the ladder double
   counts, and P5's sign shows this.
3. So the per-state ruling of 2026-12-05 loses nothing that the ladder does not already carry. **No change to the
   ruling is proposed.** The open quantity is still a single scale: the ladder spacing, and with it the density choice
   (8.02 for a sphere against 11.67 for FCC), which is already flagged for the owner in bean qou-8d6i §3j.
4. This also explains why α-scaled readings keep coming out 5 to 40 times short (§4 of the writhe audit; this note):
   α = 8G·m_e is the q-CLT proxy's convention, and no derivation ties it to the kinetic scale of nucleon counting.

## 5. Lean
Nothing new is needed for the structural statements. The ratio C(n,k−1)/C(n,k) = k/(n−k+1) is Mathlib
(`Nat.choose_succ_right_eq`). The rank-1 statement for the per-state sector trace is `NucleusFlavourTerm`. No class
is added and nothing is wired.

## 6. Literature
The binomial or Fermi-gas origin of the (N−Z)²/A term is the textbook one (Weizsäcker 1935; Bethe–Bacher 1936, the
symmetry term as a statistical effect). It is cited here as context and was not used to choose anything.

## 7. Follow-up: which corpus density sets the ladder scale? (preregistered 548e9e635)
Probe `computations/probes/ladder_scale_density/` (witness `ladder-scale-density.witness.json`, 80 dps). Each candidate
is the ladder at the kinetic scale of a corpus density; none is fitted. Target r0 = need − model on 1009 β⁻ rows; null =
2000 log-uniform scales on [1, 30] MeV.

| candidate | a_kin (MeV) | SSE (all) | decoys worse | SSE (odd A) | decoys worse |
|---|---|---|---|---|---|
| K2 sphere, r0 = λ_π | 8.0224 | 11633 | **99.75 %** | 5309 | 98.95 % |
| K3 Coulomb cell, r0 = q0²λ_π | 5.2850 | 17007 | 77.9 % | 7539 | 79.6 % |
| K4 FCC lattice band (DOS mass 2.4366) | 4.7908 | 19077 | 74.1 % | 8488 | 75.1 % |
| K1 FCC continuum (ruled 2026-12-04) | 11.6732 | 20537 | 71.6 % | 10313 | 68.5 % |
| no ladder | 0 | 56599 | | 26348 | |

The diagnostic optimum is a* = 8.078 MeV on all rows and 7.844 on odd A. It is not proposed.

All four predictions Q1 to Q4 held. Q3 held only on its letter: K2 clears 99 % on all rows, but the other candidates sit
near 70 to 80 %, not below 50 %.

**Selection hazard, stated plainly.** The preregistration was written after §3's post-hoc fit had shown a_eff ≈ 8.025
on the same rows. So K2's win is not a blind test. There are 4 candidates, so a single pass at the 95th percentile has
about a 0.19 chance under the null.

**Reading (scope a).**
1. The data prefer the sphere density r0 = λ_π, the value used before the owner's FCC tap of 2026-12-04. The optimum
   lies within 0.7 % of it.
2. The ruled FCC continuum scale (11.67) is the worst of the four, which is the overshoot seen in r1.
3. Two derived corrections overcorrect to 4.8 to 5.3: the FCC band mass and the Coulomb cell. Neither combination is
   tested here.
4. The corpus now uses three different nuclear densities: Coulomb at q0²λ_π, the ladder at the FCC network, and the data
   optimum at λ_π. Deriving one density shared by the Coulomb term and the ladder is the open step. Nothing is wired. A
   change of the ruled density goes to the owner on a card, with this hazard stated.

## 8. The ladder scale from the Law H density (owner card 00:50Z, "A: record + derive shared density"; preregistered 039717745)
Probe `computations/probes/ladder_scale_law_h/` (witness `law-h-ladder.witness.json`; g(A) by certified ball integration, python-flint `acb.integral` at 280 bits, radius below 1e-80; scoring at 80 dps).

The density is the one Law H already uses for the Coulomb term (`2026-12-05-one-radius-law-two-moments.md`): the FCC
core R0 = c_fcc λ_π A^(1/3) folded with a Gaussian of width σ = 0.58787 λ_π, fixed by the corpus anchor c_eq(3) = q0².
The Coulomb radius is its rms moment, and the ladder's FCC density is its core. The kinetic symmetry energy is taken in
local density: a_eff(A) = 11.6732·g(A), with g(A) = (1/A)∫ρ(ρ/ρ_core)^(2/3). Nothing is fitted. The normalisation
∫ρ = A is checked to 4e-45.

| A | 6 | 16 | 28 | 40 | 65 | 120 | 200 | 250 |
|---|---|---|---|---|---|---|---|---|
| g(A) | 0.519 | 0.642 | 0.700 | 0.733 | 0.772 | 0.814 | 0.843 | 0.854 |

| ladder | SSE on r0 | decoys worse |
|---|---|---|
| none | 56599 | |
| K1 FCC continuum (ruled) | 20537 | 71.6 % |
| **L_H, Law H local density** | **13880** | 85.6 % |
| K2 sphere r0 = λ_π (post-hoc winner) | 11633 | 99.75 % |

H1 to H4 held: g lies in (0,1) and increases with A, the mean a_eff is 9.27 MeV, L_H beats K1, and it does not beat K2.
H5 failed: 85.6 % of decoys are worse, below the 95 % bar.

**Reading (scope a).**
1. With no new parameter, the density the Coulomb thread already uses moves the ladder from 11.67 toward the data. It
   closes 75 % of the SSE gap between the ruled FCC scale and the sphere optimum, (20537 − 13880)/(20537 − 11633).
   So the surface of the one Law H density accounts for most of why the ruled FCC continuum overshoots.
2. What is left is a shape difference. g(A) rises with A (0.70 at A = 28, 0.84 at A = 200), whereas the data prefer
   an A-flat 8.0. The heavy end is therefore still about 4 % too large in a_eff, and the light end is a little too
   small. Two pieces are not included: the lattice band mass (§7, K4) and the potential part of the symmetry energy
   (the like/pn edges, already in `model`).
3. Coordination: the Coulomb thread reports that mirror pairs with A ≥ 7 sit on the FCC (3/2)λ_π site lattice
   (PR 11819). That is the same core density as here. So one density, the FCC core plus the Law H surface, now serves
   Coulomb (point-charge sites) and the ladder (local density) with no fitted number. Nothing is wired. A Conditional
   row would need a Lean class for the local-density reading, and that is the owner's call.
4. Related, from the extensivity thread (PR #12656): a bond sum of braid conjugates of T_1 averages over the isospin-T
   multiplet to |E|[(q−q⁻¹)/2 + (q+q⁻¹)/2 · C(λ)/binom(A,2)]. Bounded coordination therefore gives a T²/A term with no
   inserted normalisation (`bond_average`, `bounded_of_coordination`). Surface bonds reduce it by the factor
   1 − 2s(A)/(zA). That has the same form as g(A) here: both are surface reductions of a bulk coefficient.
