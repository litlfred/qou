# Preregistration: three symmetry-energy arms on production `arm_4` with one derived κ_W (2026-12-11)

Bean `qou-8d6i`. Owner cards 2026-12-11 (verbatim): *"Test all three as arms"*, *"Yes, derive κ_W then 3
arms (Recommended)"*, *"derive.  not fit"*. Edge-weight reading: *"Yes, that reading (Recommended)"*.
Committed on its own, before any producer change or run. `selected = "none"`. The results are
**Conditional** on the contact reading (edge weight = unpolarised mean over physical contact states,
applied to the whole nucleus).

## The one coefficient (derived; nothing fitted, tuned or chosen by data)

`prop:wigner-coefficient-from-channel-split` (`QOU/Nuclear/WignerCoefficientFromChannelSplit.lean`):

    κ_W = z Δ / 2,   12 Δ = 16 (w_pn − w_like),   so κ_W = (2z/3)(w_pn − w_like) = 8 (w_pn − w_like) at z = 12.

The inputs are the production edge-class pair weights at the proton-pinned `q₀`, as the producer
defines them: `w_pn = b_pair = m_e · q_m1_lin · b1_k2_markov` and `w_like = b_like = b_pair · w_like_over_pn`
(`compute_k2_slot1_invariants`). `z = 12` is the FCC coordination. The bond share and the port caps are
separate production readings (A1, A3) and are **not** applied to `w`; this is fixed now. κ_W is computed
once and used unchanged in all three arms.

## The arms

Base: `arm_4_strutinsky_2h_table_and_k4_quartet` of `PREREGISTRATION_surface_symmetry_skin_and_alpha_quartet.md`
(#13355), symmetry term `a_scr · [D² + D(D+4)] / A` with `a_scr = 2 a_kin^FCC / (1 + κ_ss A^{−1/3}) / 2`
(the `w8a5` lumped `2a_kin/(1+κ_ss A^{−1/3}) · D(D+2)/A`), `D = |N − Z|`, `T = D/2`.

Each arm keeps the kinetic half `a_scr D²/A` unchanged, replaces the linear-kink half `a_scr D(D+4)/A`
with the derived isovector interaction `κ_W · f(T) / A` (unscreened, volume), and changes nothing else:

| arm | `f(T)` | note |
|---|---|---|
| `arm_7_kappa_w_t_t_plus_1` | `T(T+1)` | the shape the derivation gives at leading order |
| `arm_8_kappa_w_4t_t_plus_2` | `4T(T+2)` (`= D(D+4)`) | production's kink shape at the derived κ_W |
| `arm_9_kappa_w_t_t_plus_4` | `T(T+4)` | the SU(4) Casimir of `(T,0,0)` |

The `S(S+1)` term of the derivation is left out of all three arms (fixed now). The same `eval_symmetry_energy`
enters bindings, the isobaric `Q_β⁻` step and the `Q_α` table difference, as in `arm_4`.

## Outputs (fixed now) and checks

- Per arm: median `|ΔB|/B` over the 2,548 bindings; composite `Q_β⁻` median and per class (odd-A,
  ee→oo, oo→ee) over 1,013; `Q_α` median over 1,051 and by band (150–179, 180–209, ≥ 210), with signed
  means. Side by side with `arm_4`, `selected = "none"`. Each arm becomes a "promote?" card question.
- `arm_0` … `arm_6` must reproduce the committed witness values exactly (no shared code path changes).
- `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1`, two-step SHA witness stamp. The value
  of κ_W (85 dps) is recorded in the witness.
