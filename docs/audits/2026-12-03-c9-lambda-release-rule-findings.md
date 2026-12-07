# C9-Λ round 6: the release rule (findings)

Date 2026-12-03. Preregistration:
[`2026-12-03-c9-lambda-release-rule-preregistration.md`](2026-12-03-c9-lambda-release-rule-preregistration.md).
Probe: `computations/qbeta/qbeta_c9_lambda_release_rule_probe.py`
(witness `qbeta-c9-lambda-release-rule.witness.json`). Lean:
`QOU/Nuclear/NineStrandReleaseRule.lean`. Scope (a) throughout.

## 1. Result

A single functional forces one of two rules, and both miss on the ruled unit
`Λ = m_e/(−ln τ_e) = 2.70728 m_e`:

| rule | forced by | release / Λ | Q_β error |
|---|---|---|---|
| R1 | a split-multiplicative trace (Wenzl 1988 eq. (3.1), every Markov trace) | 0.208681 | −63.10 % |
| R2 | one charge-resolved functional with K-insertion on every sector | 1.575103 | +178.53 % |
| needed | | 0.565508 | 0 |

Lean: `release_of_split_trace` proves R1 from the multiplicativity hypothesis
alone (generic commutative ring, sorry-free). R2 is
`uniform_release_eq_lepton_ratio` (already merged). `release_eq_iff_shift`
states that a rule hits a target `Λ·r` exactly when `L Z_L − L Z_Ω = r − 2 L q`.

Prediction P1 holds: no forced rule closes C9-Λ.

## 2. Unforced rules (all miss; P3 holds)

| rule | release / Λ | error |
|---|---|---|
| R3 mixed sector trace | 1.783784 | +215.43 % |
| R4a √R2 (amplitude) | 0.891892 | +57.72 % |
| R4b √R3 | 0.996233 | +76.17 % |
| R5 K_ρ half weight | 1.679444 | +196.98 % |
| R6 sector probability | 1.783784 | = R3 exactly (P2 holds) |
| R7 per weight-space dimension | 2.071466 | +266.30 % |
| R7q per q-binomial | 2.084054 | +268.53 % |

## 3. Independent check of the sector traces

The probe rebuilds `V0²V1` from the Jimbo R-matrix on `(C²)^{⊗6}` and traces each
weight space. The 2-up (and, by the up/down symmetry, 4-up) trace equals the
closed form `t_L = 1.80152…` and the 3-up trace equals `t_Ω = 0.37289…`, to 50
digits. The `K_{2ρ}` full trace equals `(q²+1)³(q⁴+1)/q⁸` (relative error 3e−51),
under either grading. So the inputs of the earlier rounds are confirmed, not reused.

## 4. Post hoc (P4), not proposed

The needed lepton shift is `α = 0.261140` of the R2 shift. It is not a simple
fraction (1/4 would give −2.7 %). Reported only so a later reader does not rediscover
it as a lead.

## 5. What this means

C9-Λ cannot be closed by choosing the lepton bookkeeping. The two natural
functionals bracket the target (−63 % and +179 %) and nothing forced sits between
them. The gap sits in the scale or in the core, not in the lepton weights:

- the scale: Λ on the ruled unit is fixed by CAL-1 (`cal1_unique`), so moving it
  needs a new anchor, which rounds 2–5 excluded for one temperature;
- the core: the `2 ln q` comes from the quark K-weight `kWeight_p_eq_sq_mul_n`.
  A different core weighting (for example a Markov trace on the core as well)
  changes the `2 ln q` term itself. Under a split Markov trace on all nine strands
  the core sectors share one word and the release is zero, so the charge has to be
  resolved somewhere; R2 is the consistent place.

Nothing is wired. The Q_β row stays as scored in round B (ruled unit, R1, −63.10 %).
