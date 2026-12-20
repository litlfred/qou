# Round-trip blind audit, pass 4 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Earlier passes:
[pass 1](2026-11-20-roundtrip-blind-audit-pass1.md),
[pass 2](2026-11-21-roundtrip-blind-audit-pass2.md),
[pass 3](2026-11-22-roundtrip-blind-audit-pass3.md).

This pass **records findings and fixes no block.** Every restatement, kind
change or disclosure listed in §4 is an owner decision (AGENTS.md, "ask the
owner before changing things").

## 1. Method

Sampler: `scripts/roundtrip-blind-sample.py 60`, population **849** eligible
provable blocks on `main`, ordered by sha256(label). The 71 labels audited in
passes 1 to 3 were dropped and the first 20 remaining packets were taken
(P01 to P20 below).

Four blind legs, each a separate agent that saw only its own packet file:

| Leg | Sees | Returns |
|---|---|---|
| A | Lean statement | English statement and shape flags |
| B | Lean proof | class G (genuine), A (conditional on a named hypothesis), T (projection or tautology), W (weaker than claimed) |
| C | `.md` proof only | the statement it seems to prove, and gaps |
| D | `.md` statement only | proof obligations and flags |

Adjudication against the real files is by this session and is **not** blind.
Each finding below is marked **verified** (checked against the files) or
**agent** (a blind-leg finding not yet checked by hand).

### Packet limitations (sampler defects to fix)

- **P20:** the dotted declaration `CategoricalHodgeStar.unique_of_nondegenerate`
  was not renamed in the packet, so the Lean name leaked to legs A and B.
- **P11, P16, P17:** the Lean statement split ran into the proof body, so leg A
  saw part of the proof. Their leg-A rows are weaker evidence.

## 2. Lean proof class (leg B)

| Class | Blocks |
|---|---|
| G | P01, P03, P04, P06, P07, P09, P10, P11, P12, P13, P15, P18, P20 |
| A | P02 (`hstat`), P19 (`hN`) |
| T | P14, P16 |
| W | P05, P08, P17 |

P04, P06 and P09 are G on the strength of lemmas the packet did not show.
P07 and P10 carry a conjecture class in context that the proof never uses.

## 3. Per-block findings

| # | Label | Lean | Text findings |
|---|---|---|---|
| P01 | prop:electrical-braid-relation | G | Uniqueness remark in the `.md` is not proved (agent). |
| P02 | prop:gram-inverse-active-pairing-under-stationarity | A | Stationarity is an explicit hypothesis in both `.md` and Lean (`hstat`): an honest conditional result (verified). |
| P03 | prop:q-exp-entire | G | No finding. |
| P04 | prop:first-step-causal-glide-and-spiroid-opening | G | Hidden hypothesis `0 ≤ s` used but not stated (agent). |
| P05 | prop:phase-boundary-variety | W | The Lean definition excludes identical ties, which the `.md` statement does not; `.md` writes `y_λ = u_λ`, Lean works with generic `P`, `D` (verified). |
| P06 | prop:braid-closure-geometry | G | Seifert circles and connectivity left unstated; the genus claim holds for the canonical surface only (agent). |
| P07 | prop:weak-spectral-completeness | G | Induction on `a_m` not shown in the narrative proof (agent). |
| P08 | thm:weinberg-dim5-rg-and-chiral-ckm-alpha | W | Lean is ring identities under physics names, bundled. Leg C's "missing `2 ≤ S`" is a **false positive**: both `.md` and Lean state it (verified). |
| P09 | prop:lepton-connector-monodromy | G | Notation mismatch, word written LLLR in one place and R³L in another (agent). |
| P10 | prop:kirchhoff-tellegen-ckm-light-binding | G | Matrices used in the statement are not defined (agent). |
| P11 | prop:collision-gap-threshold | G | Least element needs a finiteness argument that is not given (agent). |
| P12 | prop:loop-parameter-lift | G | No finding. |
| P13 | prop:color-su3-from-g2 | G | The S₄ irreducibility step is asserted, not shown (agent). |
| P14 | prop:phi-b-unitary-bar-odd | T | The algebra matches; the Interpretation section claims analytic and physical facts about Faddeev Φ_b that neither the proof nor the Lean covers (verified). |
| P15 | prop:pivotal-structures-torsor | G | Steps compressed (agent). |
| P16 | prop:murphy-basis | T | Lean reads `.linearIndependent` and `.span_eq` off a basis already built in `murphyBasisT`; the narrative cites Mathas loosely (verified). |
| P17 | prop:high-energy-impact-folding-rebound | W | Tautological conjuncts, five bundled families, undefined terms, an inconsistent ¼ factor (agent). |
| P18 | thm:markov-moves-trace-identities | G | Tensor multiplicativity needs a spherical structure the statement does not name (agent). |
| P19 | prop:strange-ratio-from-kaon-pion-core | A | GMOR hypotheses and "core is the QCD mass ratio" are declared external assumptions; Lean takes `hN` as a hypothesis: honest conditional (verified). |
| P20 | prop:categorical-hodge-star-unique | G | Proves uniqueness only; the type of `∫_A` is ambiguous in the `.md` (agent). |

## 4. Owner decisions raised (not applied)

1. **W blocks P05, P08, P17:** restate the Lean to match the `.md`, or narrow
   the `.md` to what the Lean proves, or demote. P08 and P17 bundle several
   claims and are candidates for splitting.
2. **T blocks P14, P16:** P14's Interpretation section makes claims beyond the
   proof (move to a remark?). P16 is a projection of an existing construction
   (cite it as such?).
3. **Unstated hypotheses P04, P18:** add `0 ≤ s` and the spherical structure to
   the statements.

## 5. Running total

Passes 1 to 4 have audited **91** of 849 eligible blocks. The next pass starts
after these 20 in the same sha256 order.
