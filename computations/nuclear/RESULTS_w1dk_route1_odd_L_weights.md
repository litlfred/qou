# Results: odd-L strengths from the H₂ sector weights (bean qou-w1dk, route 1, step 2)

Preregistration `PREREGISTRATION_w1dk_route1_odd_L_weights_from_H2_sector.md` (40b5f69975). Probe `w1dk_route1_odd_L_weights_probe.py`, output `w1dk-route1-odd-L-weights.result.json`. Proton-pinned q₀ = 1.10997858275138…, 60 dps, `selected = "none"`. Run with `PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python`. The result JSON is **not** stamped by `WitnessBuilder` (no scriptHash/commit stamp), so it is not a production witness.

**Step 0 (exact, sympy):** y_sym = (q⁴+q²+1)/(q²+1)², y_anti = q²/(q²+1)², sum 1 at z_D. At q₀: r = y_anti/y_sym = 0.328547.

**Edge inputs (corpus, no data):** w_like/w_pn = 0.788097 (production slot-1 invariants), so V₁₀/V₀₁ = 1.358505. The overall scale cancels in the ratios below.

| case | c_S | c_T | c_G | c_T/c_G | change vs even-only |
|---|---|---|---|---|---|
| even only (s-wave) | −0.64683 | −1.21190 | −0.92937 | 1.30401 | 0 |
| R1: V₀₀ = rV₁₀, V₁₁ = rV₀₁ | −0.43432 | −0.99939 | −0.62403 | 1.60152 | **+22.8 %** |
| R2: V₀₀ = rV₀₁, V₁₁ = rV₁₀ | −0.24866 | −0.81374 | −0.62403 | 1.30401 | 0 (exact) |

**Findings.**
- **R2 is the even-only operator rescaled by (1−r), exactly.** Its odd contribution is −r times the even one channel by channel (c_T = (1−r)(−3/2 V₁₀ + 1/2 V₀₁), c_G = −(1−r)(V₁₀+V₀₁)/2), so c_T/c_G cannot move. Under R2 the odd-L extension changes the overall scale only, never the shape mix.
- **R1 moves the mix by +22.8 %** (c_T/c_G 1.304 → 1.602), more than the 10 % preregistered threshold. R1 and R2 differ by 22.8 % in c_T/c_G, so by the preregistered rule this is a **named owner decision**: which even channel an odd channel inherits from (same isospin or same spin) is a reading, not derived.

**Not established (scope a).** The proportionality "odd strength = sector fraction × even strength" is a reading; real P-wave suppression is a range effect and is not in the corpus. Nothing here says which T-dependence the nucleus has. Not scored, nothing wired. Whether either reading, evaluated on the lowest supermultiplet with the correct (T, C₄) values, reproduces a D(D+4) shape is the next step and has not been run.
