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

## Part 2: derive L_q, place the tower, check the shunts (owner 00:23Z *"Try derive L_q"*, 00:25Z *"Try. Check shunts"*)

Preregistration (pushed before the probe): `computations/probes/np_second_order/PREREGISTRATION-lq-shunt.md`, commit `680ccdb1d`.
Probe and output: `probe_lq_shunt.py`, `result_lq_shunt.json` (sympy exact; A4 carries π and is only evaluated). Shunts from PR #13152 (`m_k² = [k+1] − (k+1)`; sl₃ fundamental `(q − q⁻¹)²`). All predictions held.

`L_q` enters only through `λ_k = [k]²·ħ_q/L_q²`, so the tower step is `x = ħ_q³/L_q²`. Every length the corpus defines in the model's own units was scored:

| id | `L_q` | corpus source | m_n − m_p (MeV) | vs target |
|---|---|---|---|---|
| A1 | none (fibre operator, `ħ_q/L_q² = 1`; wired) | placement premise (P) | 1.276089 | −1.33 % |
| A2 | `1` (radian; Kelvin `L_q = L/2π`) | `kelvin-dispersion-derivation-steps` | 1.264792 | −2.21 % |
| A3 | `Ω_q = ħ_q⁻¹` (Reeb period) | `quantum-gap-collapse-proof` | 1.263574 | −2.30 % |
| A4 | `Ω_q/2π` | both | 1.264038 | −2.26 % |
| A5 | `h = q − q⁻¹` (two-sided q-step) | `def:q-step` | 1.292323 | −0.078 % |
| A6 | `q − 1` (one-sided step) | `def:q-step` | 1.374064 | +6.24 % |
| A7 | `L_q² = m₁²` (sl₂ shunt) | `prop:aether-shunt-forced` | 1.387408 | +7.27 % |
| S1 | shunt inside the tower, `x = ħ_q²(1 + m₁²)` | PR #13152 | 1.276227 | −1.32 % |
| S2 | overall `1 + m_k²`, k = 1, 2, 3 | PR #13152 | 1.289995 / 1.331862 / 1.416054 | −0.26 % / +2.98 % / +9.49 % |
| S3 | `L_q² =` sl₃ shunt `(q − q⁻¹)²` | PR #13152 | = A5 | −0.078 % |

**L_q is not derived, and A5 is excluded by order counting.** A5's step is exactly `x = (q − 1)/(q(q + 1)²)`, which is **first** order in `q − 1` (`x ≈ (q−1)/4`). Every other tower reading, the wired one included, has `x = O((q−1)²)`. The R2 structure audit showed the first order of the cell is already right (handedness `+2` against the data's `+1.97`) and the remainder is second order. A5 adds a first-order term of about `0.0275` at q₀ and is cancelled back down by higher orders; its closeness at q₀ is therefore a coincidence of one evaluation point, not a second-order correction. The two corpus rules for `L_q` also disagree (Kelvin sets it from the period, A2–A4; the q-step reading sets it from the lattice spacing, A5–A6), and no block derives one over the other. Every period-based reading moves the split the wrong way (−2.2 % to −2.3 %).

**Placement (H0) is settled by the corpus, as a reading.** `prop:jet-tower-convergence` puts the tower on `Δ⁽ⁿ⁾ = m⁽ⁿ⁾(free) − m⁽ⁿ⁾(atom)`, a binding difference. The nucleon sector masses are bound and both carry it, so it factors once out of their difference; the free electron's `Δ⁽ⁿ⁾` is zero and its class mass carries no tower. So H0 is excluded and the wired single tower is the corpus reading.

**The shunts do not supply the remainder.** Inside the tower the shunt moves the cell by 0.01 % (S1). As an overall factor only `1 + m₁²` comes near (−0.26 %, already scored on 2026-12-07), and it has no derivation as a factor on the n–p cell. That A5's `L_q² = h²` equals the sl₃ fundamental shunt (S3) was noticed after A5's value was known, and the order-counting argument above applies to it unchanged.

**Where this leaves the remainder.** With the tower placed and `L_q` either the wired fibre reading or excluded, the −1.33 % is not in the tower's length, its placement, the nucleon count, the electromagnetic part, or the shunts. What is left at second order are the two remaining pieces of the cell, `t/3` (the plain trace on `V³` over the classical count) and `[2]/2` (from the electron count over the rewrite class mass), and the tower's amplitude reading (every level populated with unit weight, `qou-y3bm`). Those are the next places to derive from.

## Part 3: the second-order budget, and the tower placement as a theorem (owner 00:35Z *"Derive what you can"*)

Preregistration: `PREREGISTRATION-budget.md`, commit `07cc2926e`. Probe `probe_budget.py`, output `result_budget.json`. Lean `QOU/Nuclear/NPSecondOrderBudget.lean` (lean-direct exit 0, no sorry, axioms ⊆ {propext, Classical.choice, Quot.sound}).

| id | result |
|---|---|
| B1 | **Holds, exactly.** `t = 3 − (q − q⁻¹)⁴·[3]`, i.e. `q⁶(t − 3) = −(q² − 1)⁴(q⁴ + q² + 1)` (Lean `negP_eq`, `trace_eq`). The nucleon trace over 3 is fourth order: `ln(t/3) = −16ℓ⁴ + O(ℓ⁶)`, `ℓ = ln q`. |
| B2 | **Holds.** `ln((m_n − m_p)/2m_e) = 2ℓ + (3/2)ℓ² − ℓ³ − 15ℓ⁴ + …`. The `3/2` is exactly `1/2` from `[2]/2` (the K2 count over `z_D = q²/[2]`) plus `1` from the tower. |
| B3 | Diagnostic only: as a pure `exp(Δc·ℓ²)`, the remainder needs `Δc = 1.2328`, so the data's second-order coefficient is about `2.733` against the model's `3/2`. No candidate is drawn from this. |
| B4 | **Proved** (Lean `dressed_unit_weight`, `dressed_free`, `split_one_tower`, `ratio_cancels_if_unit_dressed`): in the jet-tower form with unit level weight, a bound mass is `T·m⁽⁰⁾`, a free mass is `m⁽⁰⁾`, a bound difference carries `T` once, and a dressed unit would cancel it. That the electron is "free" (`Δ⁽ⁿ⁾ = 0`) is the reading of `prop:jet-tower-convergence`, stated in the file and not proved. |

**What it says.** The second order of the cell is fully accounted for by two pieces: the count ratio `[2]/2` (`ℓ²/2`) and the tower (`ℓ²`). The nucleon trace cannot hold the remainder; it starts at fourth order. So the missing `≈ 1.23 ℓ²` must come from a piece not yet in the cell, or from the count or the tower having a different second-order coefficient than the readings ruled so far.

## Part 4: vertex operators and the associator (owner 00:37Z *"Check vertex operators and associator"*)

Preregistration: `PREREGISTRATION-vertex-associator.md`, commit `f8a176043`. Probe `probe_vertex.py`, output `result_vertex.json`. Inputs: the braided charge insertion of PR #13044 (`BraidedChargeInsertion.lean`).

| id | result |
|---|---|
| V1 | **Holds.** Needed `+0.03374 m_e`. Single braided forms at q₀: `+6.1·10⁻⁴`, `−9.2·10⁻⁴`, `+7.5·10⁻⁴`, `−1.14·10⁻³ m_e` (30× to 56× short); the bar-symmetric average `−1.8·10⁻⁴ m_e` (192× short). |
| V2 | **Holds.** The singles are `O((q−1)³)`, the average `O((q−1)⁴)`; the remainder is `O((q−1)²)`. No coefficient can fix the order. |
| V3 | EM insertions; the literature sign of the EM part is negative, the remainder positive. |
| A1 | **Proved** (Lean `trace_twist_invariant`): `tr(J X J⁻¹) = tr X`. |
| A2 | **Reading.** The cell is built from strict Jimbo `R`-matrices. By Drinfeld–Kohno the KZ category with associator `Φ_KZ = 1 + O(ħ²)` is equivalent to it through a weight-zero twist `J`, which preserves the nucleon weight spaces. Every piece of the cell (the plain trace `t` on a weight space, `[2]`, the tower) is a trace or a scalar, so it is the same in both gauges. The associator's second-order term, though of the right order, contributes zero. |

**What it says.** Neither source supplies the remainder: the charge vertex is the wrong order (and sign), and the associator is gauge-trivial on traces. A nonzero associator effect would need a mass functional that is **not** a trace on a twist-invariant subspace, and none of the ruled functionals is of that kind.

## Status after parts 1–4

The −1.33 % is **not** in: the nucleon count or trace (fourth order, B1), the electromagnetic part or the charge vertex (sign, order), the tower's length `L_q`, placement or shunts (parts 1–2), or the associator (gauge-trivial). The cell's second order is exactly `3/2` from two derived pieces. The data asks for about `2.73`. The remainder is therefore a second-order piece that the cell does not contain yet; no candidate in the corpus supplies it.
