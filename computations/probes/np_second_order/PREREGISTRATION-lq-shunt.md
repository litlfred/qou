# Preregistration, part 2: derive L_q, place the tower, check the shunts (2026-12-08)

Owner, 00:23Z: *"Try derive L_q"*; 00:25Z: *"Try. Check shunts"*. Follows part 1 (commit 4723abf27, results a91fc6eb7). Nothing wired. CODATA values are comparison targets only.

## Where L_q enters

`λ_k = [k]²·ħ_q/L_q²` (`prop:discrete-vortex-spectrum`, Kelvin derivation): the fibre operator has the length-free eigenvalue `[k]²` (`TowerFibreLaplacian`), and `ħ_q/L_q²` restores units. The tower step is `x = ħ_q²λ₁ = ħ_q³/L_q²`. The wired tower is `x = ħ_q²`, i.e. `ħ_q/L_q² = 1`.
In a mass ratio (premise H, degree 0) every quantity is dimensionless, so a "derived" `L_q` must be a length the corpus already defines in the model's own units. The candidates are every such length found by a corpus grep before this file:

| id | `L_q` | where the corpus defines it | predicted vs target |
|---|---|---|---|
| A1 | none: the tower iterates the fibre operator, `ħ_q/L_q² = 1` (wired) | placement premise (P), `qou-y3bm` | −1.33 % |
| A2 | `1`: one radian, the Kelvin rule `L_q = L/2π` with the fibre angle of period `2π` | `kelvin-dispersion-derivation-steps` | −2.21 % |
| A3 | `Ω_q = ħ_q⁻¹`, the Reeb period, read as a length | `quantum-gap-collapse-proof` item 4 | −2.30 % |
| A4 | `Ω_q/2π` (Reeb period with the Kelvin rule) | same two blocks | −2.26 % |
| A5 | `h = q − q⁻¹`, the two-sided q-step, the denominator of `D_q` | `def:q-step` | −0.078 % |
| A6 | `q − 1`, the one-sided step | `def:q-step` (one-sided form) | +6.2 % |
| A7 | `L_q² = m² = [2] − 2`, the sl₂ shunt | `prop:aether-shunt-forced` | +7.3 % |

## Where the tower sits (H0, part 1)

`prop:jet-tower-convergence` writes `m = m⁽⁰⁾ + Σ_{n≥1} ħ_q^{2n} Δ⁽ⁿ⁾` with `Δ⁽ⁿ⁾ = m⁽ⁿ⁾(free) − m⁽ⁿ⁾(atom)`, a per-level **binding** difference. Prediction P-H: read with that block, the tower dresses the bound nucleon sector masses (both, so it factors out of their difference once) and not the free electron, whose `Δ⁽ⁿ⁾` is zero. Then H0 (one tower on the electron unit too, cancelling) is excluded and the wired single tower is the corpus reading. This is a reading of the block, stated as such, not a theorem.

## Shunts (PR #13152: shunt `m_k² = [k+1] − (k+1)` for every generator; sl₃ fundamental shunt `(q − q⁻¹)²`)

| id | change | predicted vs target |
|---|---|---|
| S1 | shunt inside the tower: `x = ħ_q²([1]² + m₁²)` (massive fibre Laplacian on the vacuum mode) | −1.32 % |
| S2 | overall `1 + m_k²` for k = 1, 2, 3 (the electron count's generator V₁ and its neighbours) | −0.26 %, +2.98 %, +9.5 % |
| S3 | `L_q² = ` sl₃ fundamental shunt `(q − q⁻¹)²` | identical to A5, −0.078 % |

Pass: within `σ_exp/100`. Lead: within 0.1 %. Predicted: no pass; A5 = S3 is the only lead.

## Disclosure

The predicted numbers were computed with a float scratch line from the formulas above before this file was written; part 1 already had A2 (= L1) and A5 (= L2). `1 + m₁²` was scored in the 2026-12-07 shunt addendum (−0.26 %). That A5's `L_q² = h²` equals the sl₃ fundamental shunt was noticed while listing the shunts, after A5's value was known.
