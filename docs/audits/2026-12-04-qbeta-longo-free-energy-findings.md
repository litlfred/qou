# Q_β: Longo's sector free energy as the release rule (findings)

Date 2026-12-04. Issue #11183. Preregistration:
[`2026-12-04-qbeta-longo-free-energy-preregistration.md`](2026-12-04-qbeta-longo-free-energy-preregistration.md)
(commit `abff7cd59`, pushed before computing). Probe
`computations/qbeta/qbeta_longo_free_energy_probe.py` (4/4, proton pin, 50 digits). Lean
`QOU/Confinement/QBetaLongoDimensionState.lean` (lean-direct exit 0, sorry-free). Readings only;
nothing wired; no ACCURACY.md number changes. Beans `qou-99qc`, `qou-8t9i`, issue #10846 stay open.

## 1. Result: P0 and Y1 hold

Release `Q_β = T·ln(D_L/D_Ω)` (Longo eq. (0.5); `n`, `p` both `d = [2]` and cancel).

| dimensions | `ln D` | `T = m_e` | `T` = ruled unit | `T = E₀` | `T` needed |
|---|---|---|---|---|---|
| D1 `[2]²` (particle doublets) | 1.3972 | −8.74 % | +147.1 % | +647.6 % | 1.0958 m_e |
| D2 `[3]` (lowest strand spin) | 1.1131 | −27.30 % | +96.8 % | +495.6 % | 1.3755 m_e |
| D3 `1` (strand count) | 0 | −100 % | −100 % | −100 % | none |
| D1² `[2]⁴` (control, index) | 2.7943 | +82.5 % | +394.1 % | +1395 % | 0.5479 m_e |
| D2² `[3]²` (control, index) | 2.2262 | +45.4 % | +293.7 % | +1091 % | 0.6877 m_e |

0 of 12 nonzero cells are within 1 % (**P0 holds**), 1 within 10 % (D1 with `T = m_e`,
−8.74 %, one of the two cells seen while preregistering). The chance of a ±1 % hit by luck,
log-uniform over the cells' spread, is 7.7 %.

**Y1 holds (Lean).** Longo's dimension-weighted state on `V^{⊗3}` has weights
`[4]/[2]³ = (q⁴+1)/(q²+1)² = y_D` and `[2]/[2]³`, is normalised, and takes the value
`z_D = q³/(q²+1)` on a generator (`longo_y3_eq_yD`, `longo_normalised`, `longo_markov_zD`).
It is the convention-D Markov trace. So Longo gives the ε route no new `y₃`; it stays at −43.16 %.

## 2. What Longo settles and what it does not

* **The scale is a supplied temperature, not something to derive.** Longo's `β = 2π/a` is
  geometric. Every reading needs one energy, and the only calibrated energy in the corpus is
  `m_e` (CAL-1). The ruled unit and `E₀` overshoot by 2× to 8× in every reading. That is a
  literature reason to stop looking for a forcing principle for Λ inside the algebra (rounds
  1–11) and to treat C9-Λ as a calibration question.
* **The release is a log of a ratio of dimensions.** This is the R2 shape `ln(t_L/t_Ω)`, with
  statistical dimensions in place of word traces. R1's `2 ln q` has no Longo counterpart.
* **With `T = m_e` no dimension reading closes the gap.** D1 needs `T = 1.0958 m_e`, D2 needs
  `1.3755 m_e`. The index readings (`d²`, ruled out by Longo's `log d`) bracket the target from
  above. No rule between them is proposed; choosing one would be a fit.
* **y₃ is untouched.** Longo's state is convention D (§1). Together with PR #11185, the ε gap
  cannot be closed by any positive state the literature names on `H₃`; it must come from `E₀`
  or from a functional that is not a state.

## 3. Status

* Derived: Y1 (Lean). Negative: P0 (no Longo reading within 1 %).
* Best cell D1 / `m_e` at −8.74 % is a reading, partly seen before preregistration, and not
  proposed. The 8G backup (−0.12 %) and the ruled unit (−63.10 %) are unchanged.
* Open: which sector dimensions the 9-strand saddle really carries (D1 vs D2 needs the corpus to
  assign weak isospin or strand spin to `Ω` and `L`). That assignment is the one remaining
  degree of freedom in Longo's rule.
