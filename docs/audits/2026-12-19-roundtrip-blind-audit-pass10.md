# Round-trip blind audit, pass 10 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 9](2026-12-19-roundtrip-blind-audit-pass9.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

The 10 blocks left from the offset-150 draw plus `scripts/roundtrip-blind-sample.py
30 --offset 180` (population 849, sampler with the PR #16054 fixes), minus the
187 labels audited in passes 1 to 9: the first **20** (P01 to P20). No packet
defect was seen. Cumulative: 207 of 849.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. Both screens came back clean: no photon uses
σ₀σ₁ (the words named L₊ = σ₀σ₁ in P01 are nucleon crossings, and
(σ₀σ₁⁻¹)³ in P01, P15, P18 is the γγ core), and every z that appears is
q³/(q²+1).

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 18 | all others |
| A | 0 | — |
| T | 1 | P13 |
| W | 1 | P12 |

No `sorry`, `axiom` or `native_decide` in any packet. `decide` appears only on
small closed facts (P17).

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:neutron-qvalue-symbolic | G | The `.md` statement writes model and comparison numbers with `=` (𝔔_β = 0.7823772 MeV, c(q₀) = 0.82499) and mixes scorecard and CODATA comparison into the statement (verified). Conditional banner names only the Borromean quark conjecture; symbol γ is undefined in the statement and collides with γ = photon; the typed-crossing rule is an input, as the block itself says (agent). |
| P02 | prop:beta-eq-ln-q-dictionary | G | Near-tautology: follows from `hexp_log` with expMap/logMap arbitrary (agent). |
| P03 | prop:borromean-h4-categorical-derivation | G | Narrative reads y₂₁(1) = 1/4 off the closed form, then "derives" −3/4 from it; the boxed (−3)·(1/4) factorisation is an attribution (agent). |
| P04 | prop:q-zero-complex-extension | G | Symmetry part is `mul_comm`; the bar involution does not transfer verbatim to ℂ at fixed q (agent). |
| P05 | prop:generation-twist-trace | G | Sound; unbound type variables from an outer `variable` block (agent). |
| P06 | prop:demand-stability | G | `PeriodicTableDemandConjecture` in context is never used; demand inequality may fail if |dem| counts channels (agent). |
| P07 | lem:topological-mass-cat-transient | G | Generic decomposition uniqueness; idempotence of τ̂ₙ needed but not assumed in the `.md` (agent). |
| P08 | prop:coxeter-geometric-representation | G | Standard Coxeter facts; "opposite signs" wording should be the α_i coefficient −1 against +1 (agent). |
| P09 | prop:categorical-jet-prolongation | G | Concludes `False`: a no-go under its hypotheses; cite as "these hypotheses are inconsistent" (agent). |
| P10 | prop:euler-char-stability | G | Rank additivity; idempotent splitting unstated (agent). |
| P11 | prop:quantum-ideal-gas-law | G | `freeEnergyExt T N c x = −T(N log x + c)`, so c is an additive constant and drops out; the result is −x·F′ = N·T and the `AnomalyCorrectedScaling` (1 + c) class in the file is never reached (verified). The `.md` also states a ħ²/[2] correction that is not derived (agent). |
| P12 | prop:qbeta-delta-tau-canonical-conditional-q2-minus-1-factor | W | Concludes `∃ P : ℝ, δ(q) = (q² − 1)·P` for `0 < q`; over ℝ this holds for any δ whenever q ≠ 1, so its only content is δ(1) = 0, which is not stated as such (verified). Depends on `[CanonicalMarkovWeightsH3]` (agent). |
| P13 | thm:aether-parameter-unique | T | Proves `0 < q ↔ ¬ 0 < −q⁻¹` and "the positive member of {q, −q⁻¹} is q" (verified). True, but nothing about the parameter is derived; the name says more than the statement. |
| P14 | prop:flavor-split-aether | G | Re-expresses one Δm formula, including its 1/3 factor, as another; needs 3 invertible; stray `@[deprecated] alias` line in the extracted proof (agent). |
| P15 | prop:canonical-nuclear-word-components | G | Counts orbits of one hard-coded 11-letter word (agent). |
| P16 | prop:habiro-tail-star-identity | G | Lifts its one-step hypothesis `hend` along `Conn`; C_n(a) undefined in the `.md` and the k(n−k) exponent bookkeeping does not close as written (agent). |
| P17 | thm:bring-genus-adams-cabling-three-generations | G | {3, 5, 7} comes from a chosen genus-4 cutoff plus a primitivity filter, so "three generations" is selected; "satellite" mislabels a cyclotomic factorisation (agent). |
| P18 | prop:proton-muon-stokes-ahat-and-factor-two | G | Takes `mmuExp` and `mpRatio` as variables with `kReq` fixed by `2·mmuExp·fBor q − kReq = mpRatio` (verified): the muon residual conjuncts rearrange `hp`/`hreq`. Comparison ratios enter the formal statement as premises; offset k_sub = 12 is selected; conjuncts `2·4 = 8 ∧ 2·6 = 12` are padding (agent). |
| P19 | prop:braiding-eigenvalue-extraction | G | `hnorm` assumes the Hecke normalisation it then uses (agent). |
| P20 | prop:full-pole-structure-mass-trace | G | Habiro conjunct near-vacuous (X a unit); the remark after the proof is unproved; "poles only at ±i" may miss q = 0 (agent). |

## 4. Owner decisions surfaced

1. **P12**: restate as `δ(1) = 0` (or as divisibility in ℚ[q]) so the claim has content, or keep and disclose.
2. **P13**: rename, or keep with a note that uniqueness is root selection.
3. **P11**: the anomaly class is unreached; either prove the (1 + c) scaling or drop the "anomaly-corrected" reading.
4. **P01**: move comparison numbers out of the statement into a remark and use ≈.
5. **P18, P17**: both carry selection-against-target flags (k_sub = 12; genus cutoff 4); per the no-fitting rule these need a derivation or a "selected" label.
