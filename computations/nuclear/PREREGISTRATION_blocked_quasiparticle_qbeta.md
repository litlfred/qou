# Preregistration: blocked-quasiparticle odd-species cost in composite Q_β⁻ (bean `qou-ik28`)

Written 2026-12-13 before the probe `blocked_quasiparticle_qbeta_probe.py` first ran. Scope (a). Zero fit, `selected = "none"`.

## Question

The best merged composite Q_β⁻ model (#13354, `arm_1_lipkin_nogami_number_projection_y1`) charges every odd species the same smooth pairing cost `pu = 3 w_tet / √A`, using the four-parity convention: ee `+pu`, odd-A `0`, oo `−pu`. Which orbital the odd nucleon blocks is never chosen. Bean `qou-ik28` asks whether choosing it from the model's own level ordering reduces the odd-A and ee→oo residuals. The choice must be the lowest blocked quasiparticle, never the measured ground-state spin.

## Literature (comparison only; no coefficient is taken from it)

- Nilsson 1955 (`nilsson1955`): deformed single-particle levels.
- Gallagher and Moszkowski 1958 (`gallagher-moszkowski1958`): odd–odd coupling. The model already carries this as `gm_signed_nordheim_shift`, which this probe leaves unchanged.
- Möller, Nix, Myers and Swiatecki 1995 (`moller1995`): the FRDM uses Lipkin–Nogami pairing with the odd nucleon blocking its lowest quasiparticle level.
- Satuła, Dobaczewski and Nazarewicz 1998 (`satula-dobaczewski-nazarewicz1998`): the three-point staggering Δ⁽³⁾ centred on an odd particle number measures pairing. Centred on an even number, it also carries the single-particle spacing.
- Ring and Schuck, *The Nuclear Many-Body Problem*, §6.3.5: BCS with blocking.

## Construction (fixed now)

For an odd species count M at mass A:

1. **Levels.** The model's 98 Kramers doublets (`unit_doublets_98`, the `(1, C_K(q₀), 11/500)` Mayer–Jensen spectrum) are scaled by `ħω(A) = hw_bm_pref · A^(−1/3)`. In the deformed arm each level gets its own trace-zero Nilsson splitting `β₂ · q_split`. Here β₂ is the model's `beta2_eff` for that nucleus; in Q_β it is the shared-core midpoint `b2_mid`. The levels are then sorted.
2. **Pairing strength.** G is the model's own `get_ln_sph(M−1, A)["g_pair"]`. No new strength is introduced.
3. **Window.** The window is 10 levels below and 10 above the half-filled level `jf = (M−1)/2`. The same window is used for M−1, M and M+1, so the core cancels.
4. **Energies.** For even systems, `E(M±1)` is the constant-G BCS energy `Σ 2e v² − Δ²/G`; if the gap collapses, it is the sharp filling instead. For the odd system, `E_odd(M) = min over the 4 levels nearest jf of [e_k + E_BCS(window without k, (M−1)/2 pairs)]`. That minimising k is the blocked level, chosen by energy only.
5. **Staggering.** `Δ⁽³⁾(M) = E_odd(M) − ½(E(M−1) + E(M+1))`.
6. **Correction.** Each odd species replaces its smooth cost `pu` (or `pu_par`/`pu_dau` under LN) by `Δ⁽³⁾`, so the binding changes by `pu − Δ⁽³⁾`. The correction is applied to both the 2,548 bindings and the 1,009/1,013 Q_β⁻ difference operator. Even species are unchanged.

## Arms (all three are reported; none is selected)

| Arm | Odd-species cost |
|---|---|
| `arm_B0_control_ln_smooth_odd_cost` | smooth `pu`; reproduces #13354 arm_1 |
| `arm_B1_blocked_bcs_spherical` | `Δ⁽³⁾` on the spherical spectrum (β₂ = 0) |
| `arm_B2_blocked_bcs_deformed_nilsson` | `Δ⁽³⁾` on the Nilsson-split spectrum at the model's β₂ |

## Criteria (fixed now)

- **P1 (primary):** the median |ΔQ| over the 1,009 canonical transitions is below the control's value for this same run.
- **P2:** the odd-A and ee→oo class medians (keV) both fall.
- **Target (from the bean):** the median |ΔQ| is below 200 keV.
- **No collateral:** the median binding error over 2,548 nuclei rises by no more than 0.05 percentage points.

A blocking arm that fails P1 is a scope-(a) negative for this construction alone. That result says nothing about blocking as an ingredient, because the Δ⁽³⁾ here rests on a constant-G window BCS, while the even-system pairing stays smooth.

## Inherited choices (named, not derived here)

- The level spectrum uses `D_N = 11/500` (named choice N50, relabelled a fit).
- `G` and `pu` come from the LN table built at `A_ref = 150` (N52).
- The four-level candidate set and the ±10 window are fixed here and are not varied after the run.
