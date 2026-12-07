# Electrical-Network Collision Landscape, Augmented-Dirichlet Saddle, & Rebound Force Triage

- **Date:** 2026-12-01
- **Lean Modules (`0 sorry`, `0` custom axioms, `0` transcendental `ℝ`/`ℂ` imports):**
  - `folio/quantum-observable-universe/lean/ToricConicOpt/ElectricalCollisionSaddle.lean`
  - `folio/quantum-observable-universe/lean/ToricConicOpt/FusionResonance.lean`
  - Content-block formalisations:
    - `folio/quantum-observable-universe/quantum-networks-and-entanglement/electrical-collision-rewrite-bridge.lean`
    - `folio/quantum-observable-universe/knots-particles-confinement/collision-augmented-dirichlet-separation.lean`
    - `folio/quantum-observable-universe/knots-particles-confinement/collision-fusion-bond-gaps.lean`
- **Certified Probe, Witness, & Interactive Visualizer:**
  - `computations/probes/electrical_collision_network_probe.py` (60-dps `mpmath` + exact `fractions.Fraction`, proton pin `q₀`)
  - `computations/probes/electrical-collision-network-probe.witness.json`
  - `computations/probes/electrical_collision_visualizer.html`

---

## 1. Triage Matrix: Sound Mechanisms vs. Refuted Heuristics

| Claim / Mechanism | Verdict | Exact Mathematical / Certified Witness Finding |
|---|---|---|
| **Elastic `R3` (`σ_i σ_{i+1} σ_i ↔ σ_{i+1} σ_i σ_{i+1}`) = Kennelly `Y–Δ`** | **PROVED** (`kennelly_star_triangle_r3_exact`, `kron_r3_star_to_triangle_exact`) | Exact rational $\Delta R_{\mathrm{eff}} = 0$ across all 3 terminal pairs on 3 strands and all 28 terminal pairs on 6 strands; $|\Delta\chi_\lambda| \le 5.83 \times 10^{-61}$ at 60 dps in $H_6(q_0)$. |
| **Elastic `R2` (`σ_i σ_i⁻¹ ↔ 1`), conjugation, & writhe** | **PROVED** (`series_and_signed_parallel_r2_exact`, `conjugation_preserves_trace`, `writhe_invariant_r2_r3`) | Midpoint $(2c, 2c)$ elimination and signed $+\delta / -\delta$ cancellation preserve $R_{\mathrm{eff}}$ and $\Delta_N \varphi$; conjugation preserves $\mathrm{tr}(W)$; interior `R2`/`R3` preserve writhe $w$, whereas a single boundary `R1` twist shifts $w$ by $\pm 1 \ne 0$. |
| **Inelastic Hecke / Gröbner–Shirshov power moves (`k_i ± 1`, `m ± 1`)** | **PROVED** (`dirichlet_rank_one_edge_perturbation`) | Strictly nonzero Schur-complement jump ($\Delta R_{\mathrm{eff}} = \frac{662440029025421570}{15332563159010770383} \approx 0.0432048$ on benchmark 6-strand pocket; $|\Delta\chi_\lambda| = 8.42915$ on $m = 1 \to 2$ in $H_6(q_0)$). |
| **Thomson current localization on active inter-particle bridge** | **PROVED** (`thomson_edge_power_zero_iff_current_zero`, `dirichlet_rank_one_edge_perturbation`) | Rank-1 edge perturbation $\Delta(\frac{1}{2}\langle\varphi, \Delta\varphi\rangle) = \frac{1}{2}\delta c(\varphi_u - \varphi_v)^2$ vanishes identically on zero-current spectator subgraphs. On $W(3,3;m)$ in $H_6(q_0)$, bridge + contact turns carry **93.16%** ($m=1$), **95.43%** ($m=2$), and **96.57%** ($m=3$) of total Thomson dissipation, with Rayleigh drop $R_{\mathrm{eff}} = 1.11182 \to 0.74006 \to 0.55501$. |
| **Sequential step `average` or `sum` along a transition path** | **REFUTED (`Junk #1`)** (`sequential_gap_eq_max_and_avg_counterexample`) | Sequential transitions compose by `max` (`CollisionBarrier.reach_ultrametric`). On `[0, 10, 0]`, `avg = 5 < 10 = gap` (and idle padding dilutes `10/N → 0`); on `[0, 6, 2, 6, 0]`, `avg = 5/2 < 6 = gap < 10 = sum`; on $H_6$ `(3,3;1) → (6,6;1)`, `avg = 2.561 < true gap = 13.706 < sum = 15.369`. Simultaneous parallel cuts compose additively (`parallel_cut_cost_eq_sum`). |
| **Linear LP-dual height $L_{\mu^*}$ separates integer optima from fractional support** | **REFUTED (`Junk #2`) & CURED** (`complementary_slackness_ties_fractional_support`, `augmented_dirichlet_strictly_separates_confined`) | Complementary slackness forces every positive-weight state in an optimal LP mixture to tie at $L_{\mu^*}(s) = g^*$. Adding the quadratic Dirichlet penalty $\frac{\rho}{2}\|\mathrm{viol}(s)\|_2^2$ preserves all confined heights, lifts every unconfined state above $g^*$ for all $\rho > 0$ ($\rho_{\min} = 0$ on $A=2$), and lifts all $1{,}926$ unconfined states in $H_9$ strictly above `(3,3,3;1,2)` for $\rho > \rho_{\min}^{(A=3)} = 192.874900522530616957017933339$. |
| **Rebound forces from inward compliance saturation + deconfinement wall** | **PROVED** (`rebound_force_scalar_mode`, `rebound_force_from_cushion_saturation`, `restitution_regimes_from_unitarity`) | Internal compliance $D(y) = \frac{\alpha y}{1 + \beta y} < \frac{\alpha}{\beta} \le R(0)$ saturates ($1.03138 < 1.55895$ on the proton port). Combining $-\kappa D(y)$ with $\frac{\rho}{2}y^2$ gives grazing inward pull $U'_{\mathrm{eff}}(0) = -\kappa\alpha < 0$, universal strong convexity, and outward rebound $F_{\mathrm{rebound}}(y) > 0$ for all $y > \kappa\alpha/\rho$. Restitution separates pure DC Ohmic sticking ($e^2 = 0$), unitary elastic rebound below internal excitation ($e^2 = 1$), and unitary inelastic rebound ($0 < e^2 = 1 - \Delta H_{\mathrm{int}}/E_{\mathrm{cm}} < 1$). |
| **Scale-free fusion bond counts (`chainQ_two_two`, `tait_five_gap`, `tait_eight_gap`)** | **PROVED + BOUNDED** (`ToricConicOpt/FusionResonance.lean`) | Open-chain count gives $Q_{\mathrm{chain}} = 0$ on every $2 \to 2$ channel; proper 3-edge-colouring cap gives $n_{\mathrm{Tait}}(5) = 6 = n_{\mathrm{Tait}}(4) + n_{\mathrm{Tait}}(1)$ and $n_{\mathrm{Tait}}(8) = 12 = 2 n_{\mathrm{Tait}}(4)$, while uniform bond energy gives $Q = 0$ on $3+3 \to 4+1+1$ and places $A=12$ at $3\alpha$ degeneracy ($18 = 3 \times 6$). |

---

## 2. Certified Quantitative Summary (`q₀` Proton Pin, 60-dps `mpmath`)

### 2.1 Two-Particle ($H_6$, 108 States) & Three-Particle ($H_9$, 1,944 States) Augmented-Dirichlet Separation

- **$A = 2$ ($H_6$, 108 states, 9 confined):**
  - Certified LP dual $g^* = 11.08806185354257660124766\dots$ (`duality_gap < 10^{-58}`).
  - At $\rho = 0$, unconfined active states `(1,1;1)`, `(1,3;1)`, `(3,1;1)` tie exactly with `(3,3;1)` at $g^*$.
  - Because $L_{\mu^*}((3,3;1)) = g^*$, $\rho_{\min}((3,3;1)) = 0$: **every** $\rho > 0$ lifts all 99 unconfined states strictly above `(3,3;1)`.
- **$A = 3$ ($H_9$, 1,944 states, 18 confined):**
  - Certified LP dual $g^* = 18.52463809544066611132908\dots$ (`duality_gap < 10^{-58}`).
  - At $\rho = 0$, the cost-30 integer optima `(3,3,3;1,2)` and `(3,3,3;2,1)` sit at $L_{\mu^*} = 19.29687853651696845510618 > g^*$ and fail to be metastable (27 of 35 strict local minima are unconfined).
  - Exact critical threshold:
    $$\rho_{\min}^{(A=3)} \;=\; \frac{2\bigl(L_{\mu^*}(3,3,3;1,2) - L_{\mu^*}(3,3,3;1,1)\bigr)}{\|\mathrm{viol}(3,3,3;1,1)\|_2^2} \;=\; 192.874900522530616957017933339.$$
    Above $\rho_{\min}^{(A=3)}$ (verified at $\rho = 243$), all $1{,}926$ unconfined states lie strictly above `(3,3,3;1,2)` and `(3,3,3;2,1)`, restoring metastability of the confined 3-nucleon states.

### 2.2 Inward Compliance Saturation & Rebound Potential on the 3-Strand Proton Network

- Grounded 3-strand proton network $V^3 = (\sigma_0 \sigma_1^{-1})^3$ with crossing conductances $(q_0, q_0^{-1})$:
  - Free port resistance $R(0) = 1.558949567473881742236247$.
  - Sherman–Morrison parameters: $\alpha = 1.954987931061382510861783$, $\beta = 1.895499375165572604152501$.
  - Finite inward compliance ceiling: $D_\infty = \alpha/\beta = 1.031384107362532661517899 < R(0)$.
  - At $\rho = 30, \kappa = 1$: grazing inward force $F_{\mathrm{rebound}}(0) = -1.95498793 < 0$, skin pocket minimum at $y_{\mathrm{eq}} = 0.053684578$ ($U_{\mathrm{eff}}(y_{\mathrm{eq}}) = -0.052028703$), guaranteed outward rebound above $y_{\mathrm{sat}} = \kappa\alpha/\rho = 0.065166264$, and $F_{\mathrm{rebound}}(2 y_{\mathrm{sat}}) = +2.65284736 > 0$.
