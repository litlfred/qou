# The second-order n–p remainder (2026-12-08)

Issue #13022. Follows `2026-12-07-np-count-four.md` and the K2 wiring (owner card 2026-12-07 21:02Z, *"Wire K2, quantum [2]2"*).
Scope (a): diagnostic, nothing wired, no scored row moves, no content block changes.
Preregistration (pushed before the probe): `computations/probes/np_second_order/PREREGISTRATION.md`, commit `4723abf27`.
Probe and output: `computations/probes/np_second_order/{probe.py,result.json}` (sympy exact; `set_compute_dps()`; proton pin q₀ = 1.10997858275138).
CODATA `m_n − m_p = 1.29333205 MeV` is the comparison target only. No Lean in this step.

## Literature and corpus first

* External. The measured split is a strong part (about +2.5 MeV) plus an electromagnetic part of opposite sign (about −1.0 MeV): Borsanyi et al., *Science* 347 (2015) 1452; Gasser–Leutwyler, *Phys. Rep.* 87 (1982) 77. Cited, not held in `library/`; their numbers enter nothing here. An electromagnetic term would move the model further from the target, so it is not a candidate for a positive remainder.
* Corpus. Bean `qou-y3bm` (the tower `1/(1 − ħ_q²)`: derived given the full-tower reading, `TowerFactorStructure.lean`, `TowerGeneratorUniqueness.lean`; its ratio `λ₁ = 1` rests on the placement premise (P); the `L_q` table of 2026-09-12). `QOU.Nuclear.TowerDissipativeReadings` (backups A and B, owner 2026-12-03 "Keep the ruled 1/(1−x)"). Premise H (owner 2026-12-07 20:15Z). The R2 structure audit (T2: bar-invariant corrections are second order; T4: a fully pivotal per-state split is zero).

## The remainder

`(m_n − m_p)/m_e = [2]² · (t/3) · q²/[2] · T`, `T = q²/(2q − 1)`. Scored 1.276089 MeV, −1.333 %; `F_need = 1.013512`.
The first order (handedness `+2`) is already right; the remainder is second order, `ln F_need = 1.11 (q₀ − 1)²`.
The second-order pieces of the cell are `t/3` (−0.19 %), `[2]/2` (+0.54 %) and the tower (+0.99 %). The tower is the only one that is "derived given a reading", so it is where an open second-order choice lives.

## Results (all seven predictions held)

| id | change | m_n − m_p (MeV) | vs target |
|---|---|---|---|
| — | wired K2 | 1.276089 | −1.333 % |
| L1 | tower, `L_q = 1` | 1.264792 | −2.21 % |
| **L2** | tower, `L_q = h` | 1.292323 | **−0.078 %** |
| L3 | tower, `L_q = ħ_q` | 1.402527 | +8.44 % |
| D1 | dissipative A | 1.275846 | −1.35 % |
| D2 | dissipative B | 1.251278 | −3.25 % |
| H0 | no tower (premise H cancels a universal factor) | 1.263562 | −2.30 % |
| N3 | nucleon count `3 → [3]` | 1.257765 | −2.75 % |

Every candidate keeps the classical value 2. None passes `σ_exp/100`. L2 is the only one within 0.1 %.

## What this says

1. **The remainder is not in the nucleon count or the electromagnetic part.** Both move the wrong way (N3; the literature sign).
2. **The tower is where it sits, and the tower's open premise decides it.** The six tower readings span −3.3 % to +8.4 %; the wired reading (`L_q = √ħ_q`, `λ₁ = 1`) is one of them. The closest recorded reading, `L_q = h`, leaves −0.078 %, still about 2000× `σ_exp/100`. It was recorded on 2026-09-12 for `E₀`, before R2, but adopting it because it lands near the target would be selection against the target (`qou-y3bm`). It is a diagnostic, not a fix.
3. **A consistency question the wiring raises (H0).** Under premise H a mass ratio is a ratio of class masses. If the tower is universal (it "belongs to the aether parameter", `TowerGeneratorUniqueness`), it multiplies the electron's class mass too and cancels in the ratio: the cell drops to −2.30 %. The wired cell keeps one tower. So either the tower is not universal (it dresses the nucleon cell and not the electron unit, and that needs a reason), or the cell should not carry it. This is a question about the derivation, not about the number, and it comes before any tuning of `L_q`.

## Next step that would be a derivation

Settle where the tower sits in a degree-0 ratio: derive, from the jet-tower structure, whether the electron's class mass carries the tower (H0) or not. Only then is the tower's second-order coefficient in the n–p cell fixed, and only then does the `L_q` placement premise (P) become the single open input.
