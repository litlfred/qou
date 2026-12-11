# Weak couplings: σ_pred rows, the τ_n error budget, and where the second weight lives

**Date:** 2026-12-07 · **Bean:** `qou-wk5c` (epic, ACCURACY frontier #5) · **Related:** `qou-serz` (inner γW box), `qou-jbnv`, `qou-3l2l`
**Lean:** `folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonTwoSectorState.lean` (0 `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`)
**Compute:** `computations/master_atlas_jacobian_80dps.py` (eight new observables), `computations/probes/weak_couplings_error_budget_probe.py` (+ witness)

No content block changes in this audit. No measured value enters a model value, a Lean statement or a proof: the measured numbers below are comparison targets or labelled inputs of the standard rate law.

## 1. Result

1. **σ_pred for the weak rows.** The 80-dps atlas now carries `g_a_zero`, `g_a_shared_g`, `v_ud_cayley`, `v_us_cayley`, `mu_p_mu_n`, `tau_n_bare_s`, `tau_n_coulomb_s`, `tau_n_outer_s`, with the same Fréchet Jacobian in `m_e` and `q₀` (through CODATA `m_p/m_e`) as every other atlas row. Values reproduce the scorecard rows to every printed digit (`1.25450`, `0.97906`, `959.71 s`, `929.82 s`, `916.04 s`). No existing atlas number moved.

   | Row | Predicted | σ_pred | σ_pred / value |
   |---|---|---|---|
   | g_A^(0) | 1.25450352209 | 7.1e-14 | 5.7e-14 |
   | g_A shared-G | 1.26891479276 | 3.0e-13 | 2.4e-13 |
   | \|V_ud\| | 0.97905969605 | 3.2e-13 | 3.3e-13 |
   | \|V_us\| | 0.203573356728 | 1.5e-12 | 7.6e-12 |
   | μ_p/μ_n | −1.49292187071 | 1.1e-13 | 7.4e-14 |
   | τ_n bare | 959.711294 s | 1.7e-6 s | 1.7e-9 |
   | τ_n f_C | 929.817530 s | 3.0e-7 s | 3.2e-10 |
   | τ_n f_C + outer | 916.044741 s | 2.9e-7 s | 3.2e-10 |

   As for the other atlas rows, σ_pred is the propagated calibration uncertainty, not a model-error estimate. The τ_n rows hold `f_C = 1.6887` and `Δm_np` fixed (rate-law inputs); `W₀ = Δm_np/m_e` moves with `m_e`.

2. **The τ_n miss splits cleanly.** `τ_n^{f_C,out}` is `+4.29 %`. Multiplying out (witness `tau_n_budget`):
   - the inner radiative term `Δ_R^V = 0.02467` that the model does not yet produce (Czarnecki–Marciano–Sirlin 2018) takes it to `893.99 s`, `+1.77 %` (58 % of the log-miss);
   - the couplings carry the rest: `(1+3g_A²)` at `g_A^(0)` against PDG λ is `+2.77 %` on τ, the Cayley `|V_ud|²` is `−1.09 %`;
   - with PDG couplings in place of the model's, `879.43 s`, `+0.12 %` (the remaining 3 % of the log-miss: `f_C`, the outer form).
   - Lifting `g_A^(0)` by `δ_RC^λ` across the Cirigliano et al. band [1.4, 2.6] %, with both radiative terms and the model `|V_ud|`, overshoots (`−0.54 %` to `−2.46 %`), because the `|V_ud|` excess pulls the other way.
   So the open items under τ_n are exactly two, both already named: the inner box (`qou-serz`) and the coupling conjectures. No phase-space or `G_F` term is in play (`G_F` is at −29 ppb).

3. **The one-weight no-go: the state gives one weight, never two.** `NucleonTwoSectorState.lean` computes, from the three quark labels, the sector values of every flavour-diagonal one-body operator on the two occupation sectors of the spin-up proton (`u↑u↑d↓`, `u↑u↓d↑`): axial `3, −1`, spin `1, 1`, 3×charge moment `5, −1` (neutron `−4, 2`). Hence:
   - `twoSector_reads_one_G`: on **any** two-sector state (classical or from any `q`-Clebsch–Gordan coefficients) with charge-proportional magnetons, the moments are `muP 1 G`, `muN 1 G` at the same `G = 3P_a − P_b` the axial operator reads. Combined with `both_close_iff`, **no choice of state escapes the no-go.**
   - `Gstate_one_sub`: the magnetic row's `G(q) = 3 − 4/[3]_q` is the state `P_b = 1/[3]_q`; the axial `5/3` is the state `P_b = 1/3`. **The two corpus rows evaluate one operator on two different states.** The shared-G axial row is the one that uses the magnetic row's state.
   - `magneton_ratio_closes_iff`: with flavour magnetons `μ_u, μ_d` a ratio target is one linear condition on `μ_d/μ_u`, so the second weight can be the magneton ratio. `magneton_ratio_classical` checks `−3/2 ↔ μ_u = −2μ_d` at `P_a = 2P_b`. The witness reports, forward only, what each state gives with charge magnetons: magnetic-row state `μ_p/μ_n = −1.49292`, `g_A = 1.26891`; classical state `−3/2`, `1.25450`. (A "solve for the measured value" magneton ratio is deliberately not computed: it would be a measured inverse.)
   - The other route is an operator that is not flavour-diagonal and primitive (a `q`-tensor operator, as `conj:shared-spin-isospin-element` asks). This file does not construct it and is **not** an instance of `SharedSpinIsospinElement`: that conjecture's status is unchanged.

## 2. Literature first

- **Brodsky and Schlumpf** ([hep-ph/9402214](https://arxiv.org/pdf/hep-ph/9402214)): in the light-cone three-quark model both `g_A` and the anomalous moment are their SU(6) values times wavefunction averages of Melosh factors, `g_A = ⟨γ_A⟩·5/3`, `a_p = ⟨γ_V⟩·a_p^{NR}`, and the two averages differ. That is the second weight placed on the operator side, the same split item 3 proves is forced.
- **Gresnigt and Gillard** ([arXiv:1703.08499](https://arxiv.org/abs/1703.08499)): `U_q(su(3))` flavour-deformed octet moments, with `μ_u`, `μ_d` kept as separate magnetons; the undeformed proton moment is `(4μ_u − μ_d)/3`, which is `muPflav` at `P_a = 2/3`.
- **Dashen, Jenkins, Manohar** (large-N_c spin-flavour): isovector moments over `g_A` fixed only up to `O(1/N_c²)`; already cited by `conj:shared-g-within-large-nc-band`.
- **Czarnecki, Marciano, Sirlin 2018** (`Δ_R^V`), **Cirigliano et al. 2022** (`δ_RC^λ`): already cited by the τ_n probe; used here only as labelled diagnostics.

## 3. Still open under `qou-wk5c`

- Derive the second weight: a magneton ratio from the model (the `u/d` split is the `n − p` sector, which the model has conditionally), or the rank-one `q`-tensor operator. Neither is attempted here.
- The inner box `Δ_R^V` (`qou-serz`): 58 % of the τ_n miss.
- `conj:weak-axial-cabibbo-cayley` (the `|V_us|` miss, −9.2 %) and `conj:electroweak-vev-fixed-point` (−29 ppb): untouched.
- `qou-3l2l` remainder: the Form B additive premise `conj:alpha-em-two-loop-bloch-schwinger` is untouched; N40 is being relabelled a fit in PR #12869.

## 4. Decisions for the owner

- Which g_A row is primary: the `5/3` row (keeps the Cayley skein link to `|V_us|`, but uses a different state from the moment row) or the shared-G row (same state as the moment row). Accuracy does not select (both inside FLAG).
- Whether to relabel `g_a_zero` / `mu_p_mu_n` notes with `twoSector_reads_one_G` and `Gstate_one_sub`.
