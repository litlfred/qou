# Preregistration: the three Wigner arms again, at the corrected κ_W (2026-12-23)

Owner card 2026-12-23 (verbatim): *"Fix both, report the miss"*. Committed on its own, before any
producer change or run. `selected = "none"`. **Conditional** on the same contact reading as
`PREREGISTRATION_wigner_kappa_w_three_arms.md` (edge weight = unpolarised mean over physical contact
states, applied to the whole nucleus).

## Why a new arm

The RT-3 audit (pass 35) found that `prop:wigner-coefficient-from-channel-split` had the wrong factor.
The corrected statement, proved in `QOU/Nuclear/WignerCoefficientFromChannelSplit.lean`
(`kappa_W_from_edge_weights`), is

    3 κ_W = 2 z Δ,   12 Δ = 16 (w_pn − w_like),   so 36 κ_W = 32 z (w_pn − w_like),
    κ_W = (8z/9)(w_pn − w_like) = (32/3)(w_pn − w_like) at z = 12.

The 2026-12-11 arms used `κ_W = 8 (w_pn − w_like)`, which is `3/4` of the corrected value. Those arms and
their results stay as they were run; they are not edited.

## The one coefficient (derived; nothing fitted, tuned or chosen by data)

`κ_W^corr = (32/3)(w_pn − w_like)` with the same inputs as before: `w_pn = b_pair`, `w_like = b_like`
(`compute_k2_slot1_invariants`, proton-pinned `q₀`), `z = 12`. Computed once, used unchanged in all three
new arms, recorded in the witness at 85 dps. It is exactly `4/3` of the old `κ_W`.

## The arms

Exactly the arms 7–9 of `PREREGISTRATION_wigner_kappa_w_three_arms.md` (same base `arm_4`, same kinetic
half kept, same shapes, the `S(S+1)` term left out), with `κ_W^corr` in place of the old `κ_W`:

| arm | `f(T)` |
|---|---|
| `arm_10_kappa_w_corr_t_t_plus_1` | `T(T+1)` |
| `arm_11_kappa_w_corr_4t_t_plus_2` | `4T(T+2)` (`= D(D+4)`) |
| `arm_12_kappa_w_corr_t_t_plus_4` | `T(T+4)` |

## Outputs (fixed now) and checks

- The same outputs as the 2026-12-11 arms: per arm, median `|ΔB|/B` over the 2,548 bindings; composite
  `Q_β⁻` median and per class (odd-A, ee→oo, oo→ee) over 1,013; `Q_α` median over 1,051 and by band
  (150–179, 180–209, ≥ 210), with signed means. Side by side with `arm_4` and arms 7–9.
- `arm_0` … `arm_9` must reproduce the committed witness values exactly.
- `κ_W^corr / κ_W = 4/3` is checked exactly.
- `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1`, two-step SHA witness stamp.
- No arm is promoted by this run; any promotion is a separate owner card.
