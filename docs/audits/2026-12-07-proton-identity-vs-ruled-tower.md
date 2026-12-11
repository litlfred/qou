# The proton identity is not the ruled mass tower's value, and the tower does not supply the −12 (2026-12-07)

Owner, 2026-12-07: "The scored proton mass comes from the identity m_p/m_e = 2·Vol/ħ²·F_Bor − 12, not from the tower. we havnet povent that... we should be able to get it fro tower."
Scope (b) for the bound (Lean), scope (a) for the correction test. Nothing is wired, no number in the paper moves, no Conditional row is added.
Preregistration: [`PREREGISTRATION.md`](../../computations/probes/proton_identity_vs_ruled_tower/PREREGISTRATION.md) (H0 and T1b, committed before each run).
Lean: [`QOU/MassTheory/MTower/ProtonTowerBound.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/ProtonTowerBound.lean), sorry-free, generic strict ordered commutative ring, no measured value (`lean-direct-cone.sh -j 1`, 17 modules, 0 errors).

## Literature and corpus first

The tower is `rem:mtower-assumed-principles` / `def:mass-tower-colour-fidelity`, producer `computations/mtower_colour_fidelity.py`. Bounds reused, not reproved: `ColourTailBound.partial_sum_eq` (`Σ_{k≤n} τ_k = [2]² − T(n)`), `tail_bounds` (`T(n) ≥ 0`), `tau_nonneg`, `dilogq_linear_majorant_le` (the `ln(1+y) ≤ y` majorant of `f(1)`). Earlier proton-12 audits (2026-11-21 origin, 2026-12-06 subgroup/average, 2026-12-06 term-derivation search) tested readings of the integer; none tested the tower. No outside literature treats this framework's identity.

## 1. Bound (H0, proved)

Under the ruled tower (vacuum form S, orientation `x_k = 1/R̂_k ∈ (0, 1]`, exclusion slot, `τ_k = [k+1]/[2]^k`, unit `U = m_e/f_U`):

- `tower_abs_le`: if each colour term is in `[−C, 0]`, `|Σ_{k=1}^{n} τ_k s_k| ≤ C([2]² − 1)` at every truncation `n`.
- `slot_one_majorant_le_one`: the majorant of `f(1)` is at most `1`; so `C = f(1) ≤ 1` and `|M_S(W)| ≤ [2]² − 1 = q² + 1 + q⁻²` for **every word and every `q > 1`** (`tower_abs_le_of_le_one`).
- `mass_ratio_le`: a rest mass `m = U·|M_S|` obeys `m·q²(q² − 1) ≤ m_e([2]² − 1)(q⁴ + 1)`.

## 2. Comparison with the identity (probe, `probe.out.txt`)

| at the proton pin q₀ | value |
|---|---|
| identity, in units of U | 208.486 |
| sharp tower bound `f(1)([2]² − 1)` | 2.5052 (= 11.27 MeV) |
| ratio R | **83.2** (68.5 against `[2]² − 1`) |

On a grid `q ∈ (1, 4]` the ratio exceeds 1 everywhere except two windows, `q ∈ [1.593, 1.642]` and `[1.676, 1.731]`, around the sign change of `tr_M(β_Bor)` in `q ∈ [1.6587, 1.6588]`, where the identity passes through `−12`. q₀ = 1.110 is far from them.

**Verdict.** The identity is not the tower's rest mass of one word. To make it one, a ruled principle has to change: the unit (item 6) by a factor ≥ 68 (that is a fit), or the orientation (item 10, `f(R̂_k)` is unbounded) or the vacuum form (item 9), under which the bound does not hold. Piece-locality would need ≥ 69 pieces of maximal mass.

**Muon (T1c, preregistered).** The bound holds for every word, so it also tests `conj:muon-lepton-relation`: `Vol(4₁)/ħ_q²` is 23.48 U at q₀, `R_μ = 9.37`. The muon relation is not a tower rest mass either.

## 3. The tower as the −12 correction (T1b, refuted)

The bound leaves room for the tower as the **correction**: `M_S ≤ 0` has the sign of `−12 m_e`, and `12 m_e = 6.132 MeV` is inside 11.27 MeV. Preregistered pass: `|U·M_S(β_Bor) + 12 m_e| ≤ 10⁻⁶·12 m_e`. Run `t1b_beta_bor_tower.py` (`t1b.out.txt`), K = 20; the script first reproduces the production piece `p` (`M_20 = −1.51254041766951920`, as in the witness):

| word, chart | M_S (units of U) | MeV (U = m_e/f_U) | miss vs −12 m_e |
|---|---|---|---|
| β_Bor, centre (production; = witness cell G) | −0.545366 | −2.454 | −60.0 % |
| β_Bor, herm (backup) | −0.884167 | −3.979 | −35.1 % |
| production proton piece `p` (seen before T1b, not a test) | −1.512540 | −6.875 | +12.1 % |

T1b fails in both charts. The 12 is not the tower's value on the Borromean word. Side observation: the production pieces give `M(n) − M(p) = −0.0896 U`, so a tower correction would make the neutron lighter than the proton (the direction the open-problems thread reports for the trace).

## 3b. Reversed orientation f(R̂) (T2, owner card 2026-12-07, refuted)

Preregistered as T2. Same engine, weights, vacuum form S and K = 20, with `x_k = R̂_k` instead of `1/R̂_k` (`t2_orientation_tower.py`, `t2.out.txt`). The sums converge in K (the weights `τ_k` decay geometrically and `f(R̂_k)` grows only polynomially in k), so lifting the bound does not make the tower unbounded on these words:

| word, chart | M_R (units of U) | in m_e | miss vs identity 1836.15 |
|---|---|---|---|
| β_Bor, centre (production chart) | 9.0169 | 79.41 | −95.7 % |
| β_Bor, herm (backup) | 37.498 | 330.24 | −82.0 % |
| production proton piece `p`, centre | 3.3038 | 29.10 | −98.4 % |

Partial sums at K = 15 and 20 differ by under 0.4 %, so truncation does not explain the miss. Without the −12 the misses are the same to three digits. T2 fails: the reversed orientation does not give the identity, nor the identity without its constant.

## 3c. Level by level in ħ (T3, owner 2026-12-07 07:57Z, preregistered)

Written out order by order as q → 1:

- **Identity.** `I = 2 Vol(4₁) F_Bor(q) ħ_q⁻² − 12`: a double pole, leading coefficient `2 Vol F_Bor(1) = 12 Vol = 24.359`.
- **Tower.** Colour level k carries `τ_k (f(x_k) − f(1))`, `τ_k → (k+1)/2^k`; slot level m carries `h ln(1 + x q^{-(2m+1)}) = O(h)`, so `f(x) → −Li₂(−x)`, finite for finite `x`. On `β_Bor` the fidelities `R̂_k → 1` (the word becomes a permutation), so every colour level vanishes.

`t3_hbar_order.py`, `t3.out.txt` (β_Bor, centre chart, K = 20):

| q | ħ²·I | M_S | M_R (f(R̂)) | ħ²·M_S | ħ²·M_R |
|---|---|---|---|---|---|
| 1.2 | 14.435 | −1.0946 | 13.435 | −0.0304 | 0.373 |
| 1.1 | 18.490 | −0.4210 | 5.839 | −0.00348 | 0.0483 |
| 1.05 | 21.105 | −0.07443 | 0.7498 | −1.7e−4 | 1.7e−3 |
| 1.02 | 22.966 | −0.001066 | 0.005060 | −4.1e−7 | 1.9e−6 |

`ħ²I → 12 Vol` while the tower itself → 0 in both orientations (between q = 1.05 and 1.02, `M_S` falls about 70-fold for a 2.4-fold drop in ħ, roughly `ħ^4.8`). So the two sides differ already at the leading order, by about seven powers of ħ: the identity is a classical-limit pole, the tower is a quantum correction that vanishes classically. No choice of unit, vacuum form or orientation changes an order in ħ. For the tower to produce `Vol/ħ²` its fugacities would have to grow like `exp(c/ħ)` (then `f(x) ≈ (ln x)²/2` gives an `ħ⁻²` term), the growth of a Kashaev-type invariant, which the colour-fidelity ratios on `β_Bor` do not have.

**Proved (owner, 2026-12-07: "can you try and prove?").** [`QOU/MassTheory/MTower/ProtonTowerPoleOrder.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/ProtonTowerPoleOrder.lean), sorry-free, axioms `propext, Classical.choice, Quot.sound` only, over any ordered commutative ring (`q⁻¹` and `tr_M(β_Bor)` carried as ring witnesses, no field operations, no limits), `Vol(4₁)` a free parameter `v > 0`. The explicit neighbourhood is `1 < q ≤ 21/20`, `20(q − 1) < v`:

- `fBor_at_one`: `F_Bor(1) = 6`, so `ħ_q² I(q) → 12 v`, a double pole;
- `no_double_pole`: the tower bound `m q²(q² − 1) ≤ m_e B` and `m ħ_q² ≥ c m_e` (`c > 0`) force `c q⁴(q + 1) ≤ B(q − 1)`: the tower allows at most a simple pole;
- `identity_exceeds_tower_bound`: for every `v > 0`, on a right neighbourhood of `q = 1`, `([2]² − 1)(q⁴ + 1) < I(q) q²(q² − 1)`;
- `identity_ne_tower_mass`: on that neighbourhood, `m_e I(q)` is not `U·|M|` for any word, truncation and colour data of the ruled tower.

This covers every word in the ruled orientation (item 10). The reversed orientation is only measured (T2, T3), not proved.

## 4. What would have to be true

For the identity to come from the tower, the tower must read the trace in the direction that grows (orientation `R̂_k`, not `1/R̂_k`), or carry an unbounded leading term that is not a slot value, and its constant `−12` must then be the tower's vacuum or framing term. Neither is in the ruled tower, and reversing item 10 alone (T2) falls short by 82 to 98 %. Changing the unit by the missing factor would be a fit.
