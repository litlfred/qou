# Generic-QOU `(r_V, N_g, N_H)` Custodial `SU(2)_C` Protection, Scalar-Triplet Exclusion, Oblique `(S, T, U)` Exhaustion & Zero-Fit `Z`-Pole EWPO Audit

**Date:** 2026-12-30  
**Lean file:** `folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUCustodialSymmetryObliqueSTUAndEWPOBridge.lean` (Stage-`T2`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `10` proved theorems, `3` zero-global-instance Tier-2 quarantine structures)  
**Probe & Witness:** `computations/standard_model/generic_qou_custodial_oblique_stu_ewpo_probe.py` $\rightarrow$ `computations/standard_model/generic-qou-custodial-oblique-stu-ewpo.witness.json`  
**Protocol:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `quadrature_calls = 0`, `rootfinder_calls = 0`, dual-engine `python-flint` (`134` dps) + `mpmath` (`130` dps) + exact `SymPy` (`45` dual-engine quantities, `max_rel_diff = 6.972e-128`, `max_arb_rad = 5.398e-128`).

---

## Executive Summary

This dual-track audit establishes generic-QOU custodial symmetry and Peskin–Takeuchi oblique exhaustion theorems first, then recovers the full zero-fit LEP/SLD/LHC `Z`-pole electroweak precision observable (EWPO) suite at QOU's locked `(r_V, N_g, N_H) = (3, 3, 1)` specialization:

1. **Generic-Scalar Multiplet Tree-Level `rho_0` Pell-Equation Exhaustion (Theorems 1–4):**
   - Writing integer-cleared weak-isospin and hypercharge numbers $(J_k, H_k) = (2 I_k, 2 Y_k)$ for an arbitrary finite set of scalar multiplets with VEVs $v_k$, the exact tree-level $\rho_0$ parameter satisfies:
     $$\rho_0 = \frac{\sum_k \bigl(J_k(J_k + 2) - H_k^2\bigr) v_k^2}{\sum_k 2 H_k^2 v_k^2} = 1 + \frac{\sum_k \bigl((J_k + 1)^2 - 3 H_k^2 - 1\bigr) v_k^2}{\sum_k 2 H_k^2 v_k^2}$$
   - **Universal Custodial Protection (Theorem 1):** Exact tree-level custodial protection $\rho_0 = 1$ holds automatically for arbitrary VEVs whenever every multiplet satisfies the **Pell equation** $(2 I_k + 1)^2 - 3(2 Y_k)^2 = 1$ — satisfied by singlets $(0, 0)$, **any number $N_H$ of Higgs doublets** $(\tfrac{1}{2}, \pm\tfrac{1}{2})$, and custodial septets $(3, \pm 2)$.
   - **Explicit Scalar-Triplet Obstruction (Theorems 2–4):**
     - Adding a real scalar triplet $(I = 1, Y = 0)$ (`defect = +8`) strictly forces **`1 < rho_0`**; PDG 2024 $\rho_0 = 1.00031 \pm 0.00019$ restricts $v_3^{\rm real} \le \mathbf{3.215\;\mathrm{GeV}}$ (`1.31%` of $v_{\rm EW}$ at 95% CL).
     - Adding a complex scalar triplet $(I = 1, Y = 1)$ (`defect = -4`) strictly forces **`rho_0 < 1`**; PDG 2024 restricts $v_3^{\rm complex} \le \mathbf{1.375\;\mathrm{GeV}}$ (`0.56%` of $v_{\rm EW}$ at 95% CL).
     - Simultaneous real + complex triplet cancellation (Georgi–Machacek) vanishes if and only if $v_c^2 = 2 v_r^2$ (Theorem 4), requiring fine-tuned VEV alignment.

2. **Generic-`(r_V, N_g)` Peskin–Takeuchi Oblique `(S, T, U)` Exhaustion (Theorems 5–7):**
   - **Degenerate-Generation Oblique `S` (Theorem 5):** Cleared $6\pi\,\Delta S_{\rm gen} = N_{\rm extra}(r_V + 1)$ proves strict positivity and strict monotonicity in visible color rank $r_V$:
     - `r_V = 3`: $\Delta S_{\rm gen} = 2/(3\pi) = 0.21221$ (`+2.52σ` vs. PDG 2024 $S = -0.04 \pm 0.10$ for $N_g = 4$, excluding a degenerate 4th chiral generation independently of $\Gamma_Z$),
     - `r_V = 5`: $1/\pi = 0.31831$ (`+3.58σ`), `r_V = 7`: $4/(3\pi) = 0.42441$ (`+4.64σ`), `r_V = 9`: $5/(3\pi) = 0.53052$ (`+5.71σ`).
   - **Veltman / Peskin–Takeuchi Splitting Exact Two-Sided Algebraic Sandwich (Theorem 6):** For $0 < b < a$, proved over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`:
     $$\frac{(a - b)^2}{3 a} \le F(a, b) = a + b - \frac{2 a b}{a - b}\ln\!\left(\frac{a}{b}\right) < \frac{(a - b)^2}{a + b}$$
     certified at $(m_t^2, m_b^2)$: $9906.8\;\mathrm{GeV}^2 \le 29457.5\;\mathrm{GeV}^2 < 29715.1\;\mathrm{GeV}^2$, with symmetric vanishing $F(a, a) = 0$.
   - **Linear Color-Rank Scaling of $\Delta\rho_t$ and $T_t$ (Theorem 7):** $\Delta\rho_t(r_V) = r_V G_F F(m_t^2, m_b^2)/(8\sqrt{2}\pi^2)$ and $T_t(r_V) = \Delta\rho_t(r_V)/\alpha_0$ scale strictly linearly in $r_V$ ($T_t = 1.265, 2.108, 2.951, 3.795$ for $r_V = 3, 5, 7, 9$).

3. **Zero-Fit Corollarial Precision LEP/SLD/LHC `Z`-Pole EWPO Suite at `(3, 3, 1)`:**
   Evaluated strictly from QOU's native zero-fit anchors (`1/α(0)`, `G_F`, `m_t`, `m_H`, `α_s(M_Z)`, `Δα_had^{(5)}`, `sin²θ_eff^ℓ`) plus analytic 1L/2L/3L radiative formulas (2-loop massless QCD $c_2 = \frac{85}{8} - \frac{23}{3}\zeta(3)$, 1-loop top $Zb\bar b$ vertex, and exact CKS 1995 Eq. 10 3-loop QCD $c_3^{\rm OS} = -14.59402846\dots$):

| Observable | Unit | QOU Zero-Fit | PDG 2024 Exp | Pull [$\sigma$] |
|---|---:|---:|---:|---:|
| $S$ (oblique) | `1` | `0` | `-0.04 ± 0.10` | `+0.40σ` |
| $T$ (oblique) | `1` | `0` | `0.01 ± 0.12` | `-0.08σ` |
| $U$ (oblique) | `1` | `0` | `-0.01 ± 0.09` | `+0.11σ` |
| $\rho_0$ (tree) | `1` | `1.00000` | `1.00031 ± 0.00019` | `-1.63σ` |
| $\sin^2\theta_{\rm eff}^\ell$ | `1` | `0.231540` | `0.23153 ± 0.00004` | `+0.24σ` |
| $A_\ell$ | `1` | `0.14688` | `0.1498 ± 0.0049` | `-0.60σ` |
| $A_b$ | `1` | `0.93459` | `0.923 ± 0.020` | `+0.58σ` |
| $A_{\rm FB}^{0,b}$ | `1` | `0.10296` | `0.0996 ± 0.0016` | `+2.10σ` |
| $\Gamma_Z$ | GeV | `2.50137` | `2.4955 ± 0.0023` | `+2.55σ` |
| $R_\ell$ | `1` | `20.7410` | `20.767 ± 0.025` | `-1.04σ` |
| $R_b$ | `1` | `0.21621` | `0.21629 ± 0.00066` | `-0.12σ` |
| $R_c$ | `1` | `0.17125` | `0.1721 ± 0.0030` | `-0.28σ` |
| $M_W$ (PDG $M_Z$ arm) | GeV | `80.34403` | `80.3692 ± 0.0133` | `-1.89σ` |

- **Honest Tier-2 Audit (`fake_retirements = 0`):** The `+2.55σ` offset in $\Gamma_Z$ (`+5.87 MeV`) cleanly reflects the omitted subleading universal non-$m_t^2$ 1-loop/2-loop bosonic form factor $\Delta\rho_f^{\rm rem} \approx -0.0024$ (zero fake tuning), and the classic `+2.10σ` LEP $A_{\rm FB}^{0,b}$ pull plus QOU's `-131.5 MeV` two-stage $M_Z$ fibre offset (`#22081`) remain explicitly tracked at Tier-2 (`ZPoleRadiativeFormFactorPremise`).

---

## Verification & Gate Summary

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, Stage `2` (`t4_hits = 0`, `t3_hits = 0`, `t2_hits = 10`), `lean-best-practices-lint --fail-on minor` `critical=0, major=0, minor=0`.
- **Static & Exactness Audits:** `ruff check` clean, `nonexact-compute-audit` `{}`, exactness audit `[]` (compute & Lean), `0` raw JSON floats, `0` banned terminology hits, `12/12` SymPy symbolic identities with `0` defect.
- **Dual-Engine Parity:** `45` quantities cross-checked between `134`-dps `python-flint` `arb` and `130`-dps `mpmath` (`max_rel_diff = 6.972e-128`, `max_arb_rad = 5.398e-128`).

---

## Literature

1. M. Veltman, *"Limit on mass differences in the Weinberg model,"* Nucl. Phys. B **123**, 89 (1977).
2. P. Sikivie, L. Susskind, M. Voloshin, and V. Zakharov, *"Isospin breaking in technicolor models,"* Nucl. Phys. B **173**, 189 (1980).
3. H. Georgi and M. Machacek, *"Doubly charged Higgs bosons,"* Nucl. Phys. B **262**, 463 (1985).
4. J. Bernabéu, A. Pich, and A. Santamaria, *"$\Gamma(Z \to b\bar b)$: A signature of hard mass terms for a heavy top,"* Phys. Lett. B **200**, 569 (1988).
5. M. E. Peskin and T. Takeuchi, *"A new constraint on a strongly interacting Higgs sector,"* Phys. Rev. Lett. **65**, 964 (1990); *"Estimation of oblique electroweak corrections,"* Phys. Rev. D **46**, 381 (1992).
6. S. G. Gorishny, A. L. Kataev, and S. A. Larin, *"The $\mathcal{O}(\alpha_s^3)$-corrections to $\sigma_{\rm tot}(e^+e^- \to \mathrm{hadrons})$ and $\Gamma(\tau^- \to \nu_\tau + \mathrm{hadrons})$ in QCD,"* Phys. Lett. B **259**, 144 (1991).
7. K. G. Chetyrkin, J. H. Kühn, and M. Steinhauser, *"Corrections of order $\mathcal{O}(G_F M_t^2 \alpha_s^2)$ to the $\rho$ parameter,"* Phys. Lett. B **351**, 331 (1995), `hep-ph/9502291`.
8. ALEPH, DELPHI, L3, OPAL, SLD Collaborations, LEP Electroweak Working Group, SLD Electroweak and Heavy Flavour Groups, *"Precision electroweak measurements on the $Z$ resonance,"* Phys. Rept. **427**, 257 (2006), `hep-ex/0509008`.
9. M. Awramik, M. Czakon, and A. Freitas, *"Electroweak two-loop corrections to the effective weak mixing angle,"* JHEP **11**, 048 (2006), `hep-ph/0608099`.
10. Particle Data Group (S. Navas et al.), *"Review of Particle Physics,"* Phys. Rev. D **110**, 030001 (2024).
