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
updated_at: 2026-12-15T19:48:00Z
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
