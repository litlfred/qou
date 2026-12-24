---
# qou-dsh3
$schema: bean/1.0.0
title: 'Derive deformed (β₂, β₄) shell & FCC Otsuka tensor terms from QOU without standard ansätze'
status: todo
type: task
priority: high
tags:
    - nuclear
    - derivation
    - q-alpha
    - anti-fit
created_at: 2026-12-15T19:48:00Z
updated_at: 2026-12-22T20:54:21Z
parent: qou-10v9
related:
    - qou-nt00
    - qou-swm2
    - qou-w5n3
---

Filed on owner directive 2026-12-15 (*"is ooption 2 was deriveable do it"*; *"same for option 3"*) together with the 2026-12-15 ruling in `docs/coordination/owner-rulings.md` line 19 (*"No standard nuclear-structure fix ... enters the α-step shell derivation unless QOU drives it. Owner, verbatim: 'I don't want a standard fixed unless we can drive it from qou.'"*).

## 1. Derivation Audit Verdict (`2026-12-15`)

- **Option 2 (`arm_2_brack_variational_floor`: `max(δB_shell(0), δB_shell(0) exp(-θ₂²) + ΔB_def)`): STRICTLY DERIVED (`0` new constants, `0` new N-table choices).** Directly enforces `DeformedShellQuadrupole.βstar_min` (`0 ∈ D ⟹ min_{β ∈ D} E(β) ≤ E(0)`) on the existing production `#13354 arm_4` functional; being wired into `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py` and `ACCURACY.md` now.
- **Option 3 (`arm_4_brack_floor_2h_otsuka` / `arm_5_brack_floor_2h_beta4_otsuka` in `computations/probes/nuclear_deformed_shell_beta2_beta4_plan_probe.py`): NOT YET DERIVED FROM QOU — HELD OUT OF PRODUCTION `ACCURACY.md`.**
  - **What IS proved over `[CommRing R]` (`QOU/Nuclear/HexadecapoleAndHeavyMonopoleQAlpha.lean` & `OtsukaMonopoleTensor.lean`):**
    1. Legendre $35 P_2^2 = 9 P_4 + 20 P_2 + 28$, Kramers polar-cap $x_F(1 - x_F^2)(7 x_F^2 - 3)$ sign flip, discrete Racah $(t_2, t_4)$ subshell orthogonality, and completing the square on $2 K_4 E_{\beta_4}$.
    2. Otsuka spin-orbit degeneracy sum rule $(2\ell + 2)\Delta V_{j_>} + 2\ell\,\Delta V_{j_<} = 0$ and chiral OPE vertex prefactor $V_0(q_0) = \bigl(g_A^{(0)}(q_0) / (2 f_\pi(q_0))\bigr)^2 m_\pi^3 / (12\pi)$.
  - **7 un-derived ansätze / selected constants blocking Option 3 from production until derived from QOU:**
    1. `k_skew = 4` skewness amplitude + Strutinsky–Magner periodic-orbit Gaussian damping `exp(-4 θ₂²)` on `sh_tbl_p2` (standard periodic-orbit ansatz, and `deformed_shell_not_spherical_damping_over_ring` proves deformed shell evaluation does not factor through spherical damping).
    2. Dipole form-factor cutoff $\eta_{\mathrm{reeb}} = q_0^{1/3}(\sqrt{3}/2)(m_p/m_\pi)$ (fractional $1/3$-power of $q_0$ + continuum dipole radial integral $J_2(\eta)$ rather than a discrete FCC lattice two-body matrix element).
    3. Dependence of `u_ots_ln_raw` on `N50` ($D_N = 11/500$, rounded literature fit) and `a_ref_ln = 150` (`docs/audits/2026-12-11-production-nuclear-constants.md`).
    4. Piecewise-linear baseline subtraction `uo_zm` across hardcoded magic `CLOSURES` (`nuclear_deformed_shell_beta2_beta4_plan_probe.py` lines 698–705).
    5. Phenomenological $(1/A)\exp(-\theta_2^2)$ volume-dilution and quadrupole-damping envelope on `d_ots_v` (line 1162).
    6. One-sided clamp `p4_tot = min(0, Φ_4(Z) + Φ_4(N))` discarding positive lower-shell $\beta_4 > 0$ driving by hand (line 1117).
    7. Ad-hoc rational Padé turn-on factor `θ₂² / (1 + θ₂²)` and textbook Bohr–Mottelson $\hbar\omega_0^{\mathrm{BM}}$ scale in `f4_eff` (lines 409, 1119–1121).

## 2. Derivation Plan to Close These 7 Gaps From QOU

1. **Direct FCC Lattice Two-Body Tensor Matrix Element:** Evaluate the pion-range spin-isospin tensor operator $S_{12}(\hat r_{ij}) Y_2(\mu_\pi r_{ij})$ directly on the discrete FCC nucleon sites (`pts_ball` / `fcc_pts` at derived $d_{\mathrm{FCC}}(q_0, m_\pi)$), replacing continuum $J_2(\eta)$ + $q_0^{1/3}$ + $(1/A)\exp(-\theta_2^2)$ + `uo_zm` subtraction with an exact site-sum expectation value.
2. **Direct Deformed $(\beta_2, \beta_4)$ Level-Sum Evaluation (`2026-12-14-deformed-shell-energy-plan.md` Step 2):** Derive the deformed single-particle splitting directly from the FCC missing-bond / Wulff boundary operator (`#14599` / `#14965`) rather than damping `sh_tbl_p1`/`sh_tbl_p2` by $\exp(-k^2 \theta_2^2)$ or clamping `min(0, Φ_4)` with `θ₂²/(1+θ₂²)`.
3. **Pair with FCC Bulk/Coulomb Heavy-Overbinding Closure:** Re-score once the derived deformed functional and FCC tensor sum are free of all 7 ansätze, verifying both `1,051` $Q_\alpha$ and `2,548` $B$ improve simultaneously without inflating `scripts/named-choices-baseline.json`.

## 3. Preregistered Pure-QOU 85-dps 13-Arm Measurement (`2026-12-15T20:56Z`)

- **Branch (`0` production / `ACCURACY.md` edits):** `origin/claude/derive-fcc-otsuka-deformed-shell-2026-12-15 @ 82eb98cc370d98fc317bf223e0966fd85a5ebb41` (preregistered in `72de7c6cb8b`).
- **Artifacts:**
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/FccLatticeOtsukaAndTwoSidedBeta4.lean` (`[CommRing R]`, `0 sorry`, `0 ℝ/ℂ`, `0 Matrix`, `0 [Field]`, `0 classical`, `0` half-powers).
  - `computations/probes/fcc_derived_otsuka_beta4/{PREREGISTRATION.md,probe.py,fcc-derived-otsuka-beta4.witness.json,RESULTS.md}` (`95/85-dps` `mpmath`, `atomic_write_json`, `0` clamps/gates, `0` `named-choices` growth).
- **Verdict (`0 / 10` pure-QOU Option-3 arms pass all 4 global `P2` clauses simultaneously on `#13354`'s bulk base -> Option 3 held out of `ACCURACY.md`; Option 2 wired in `#15040`):**
  1. **Un-derived clamps/gates refuted:** Removing `k_skew = 4` (`B1s`: `Qa1051` `17.912% -> 20.150%`, `208Pb` `+0.2598 -> -2.5905 MeV`) and removing `min(0, Φ_4)` + `θ₂²/(1+θ₂²)` on polar-cap `Φ_4` (`B3`: `Qa1051` `17.912% -> 18.887%`, `Pb 108..122` `-1.839 -> -2.220 MeV`) both fail, confirming `#15027`'s diagnostic `arm_4`/`arm_5` gains depended on those clamps and `uo_zm` subtraction.
  2. **Charge-symmetric second-order FCC spin-flip variance (`A5`, `+(1/2) V_0^{OPE} \overline{Y}_2 (\widehat{u}(Z) - \widehat{u}(N))^2`):** Cuts `1,051` $Q_\alpha$ median `17.912% -> 17.395%` (`-0.517 pp`), cuts 6-emitter WKB `1.353 -> 1.091 dex` (`-0.262 dex`), lifts $^{208}\mathrm{Pb}$ $Q_\alpha$ `+0.2598 -> +0.3554 MeV` (vs AME `+0.5167 MeV`), improves $\mathrm{Po}$ $N=126$ cliff `3.683 -> 3.618 MeV` (vs `3.547 MeV`), and improves `2,548` $B$ `0.5571% -> 0.5561%`; misses `P2` C2/C4 (`150..209` `23.01% -> 23.31%`; `Qb1013` `9.616% -> 9.951%` from integer step-function subshell fillings $\widehat{u}(M)$ without BCS pairing occupation smoothing).
  3. **Unclamped geometric FCC cluster 2D `(\beta_2, \beta_4)` (`B2`):** Passes `P2` C1 & C2 (`Qa1051` `17.912% -> 17.710%`, `150..209` `23.014% -> 22.779%`, `>=210` `8.807% -> 8.741%`, 6-WKB `1.353 -> 1.304 dex`) with `0` clamps/gates; misses C3 & C4 (`B2548` `0.5571% -> 0.5936%`, `Qb1013` `9.616% -> 10.328%`) because positive two-sided hexadecapole binding stacks onto `#13354`'s pre-existing `+7.58..+30.14 MeV` heavy bulk/ball-Coulomb overbinding (whereas `#14965`'s derived `WXL` bulk base underbinds heavies by `-9.2..-10.0 MeV`, flipping `B2` into the improving direction).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22 (thread "Clear stalled milestone items, part 1", session_01Qmmkt7PMZNBmBucEeLrTrE): looked at for a first self-contained piece and not picked. What is left needs modelling decisions from the owner before anything can be computed, and the earlier arms recorded here failed. No status change.
