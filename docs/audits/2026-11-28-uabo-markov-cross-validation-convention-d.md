# 85-dps Convention-D Markov Cross-Validation & `prop:habiro-residue-sum-equivalence` Handoff (`qou-uabo`)

- **Date:** 2026-11-28
- **Beans:** `Refs: qou-uabo, qou-uir6`
- **Producer:** `computations/markov/markov_pipeline_cross_validator.py` (`WORK_DPS = 105`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `0` `float64`)
- **Witness:** `computations/markov/markov-pipeline-cross-validation.witness.json` (`18/18` assertions pass)
- **Target Content Block (ready for wiring once `mass-theory` sweep lands):**
  `folio/quantum-observable-universe/mass-theory/habiro-residue-sum-equivalence.{ts,md}` (`prop:habiro-residue-sum-equivalence`)

---

## 1. Two Defects Resolved in `markov_pipeline_cross_validator.py`

1. **Stale Pre-Convention-D Numbers Quoted in `prop:habiro-residue-sum-equivalence`:**
   - The prose table in `habiro-residue-sum-equivalence.md` still quotes `2.1225825095` (`p`), `1.5893934460` (`n`), and `0.1774369242` (`D`) from the deprecated Schur–Weyl-weighted pipeline (`s_λ(q, q^{-1}) / H_q(λ)`), while the `2026-08-16` note on `qou-uabo` pointed to `0.388` (Convention C).
   - Upstream `computations/habiro/habiro-coefficients-atomic.witness.json` and `computations/markov/markov-peel-atomic-tr-m.witness.json` have already been migrated to **Convention D** (`z_D = q_0^3 / (q_0^2 + 1)`, level $r = 2$ Temperley–Lieb / Wenzl bridge) across all five light nuclides (`p, n, D, T, 3He`).
2. **Tautological Comparison (`abs_diff == "0.0"`):**
   - Previously, `markov_pipeline_cross_validator.py` compared `markov_substrate_realizer.py`'s Horner evaluation of `p_in_u(u_0) / denom_in_u(u_0)` against `term6_full_pole_sum.py`'s `tr_M_at_q0_polynomial` — which evaluated the **exact same Horner quotient** `p_in_u(u_0) / denom_in_u(u_0)` from the same JSON file, testing neither the Habiro cyclotomic series nor the polar residue decomposition.

---

## 2. Three Independent 85-dps Convention-D Constructions Verified

At the 105-dps proton-pinned substrate parameter
$$q_0 = q_{\mathrm{at}}(105) = 1.109978582751380807591669095610768879874499121873578736072814240181798963574483021137,$$
$$u_0 = \sqrt{q_0} = 1.053555211059857464170468698670719182583882973170469125026245901613973026578032427656,$$
$$z_D = \frac{q_0^3}{q_0^2 + 1} = 0.6126880371464652515958298639458992480263083915450647597242866851041911482847875878482,$$
`markov_pipeline_cross_validator.py` evaluates three genuinely distinct mathematical constructions:

1. **Path 1 — Habiro Cyclotomic Series (`habiro_cyclotomic_85dps`):**
   $$\mathrm{tr}_M^{\mathrm{Habiro}}(q_0) = \frac{1}{D(u_0)} \sum_{m=0}^{M} a_m(u_0)\,(u_0; u_0)_m, \qquad a_m(u) \in \mathbb{Z}[u], \quad (u_0; u_0)_m = \prod_{k=1}^m (1 - u_0^k).$$
2. **Path 2 — Exact $\mathbb{Q}(u)$ Partial-Fraction / Mittag-Leffler Polar Residue Sum (`u_plane_polar_residue_sum_85dps`):**
   Exact symbolic partial-fraction decomposition (`sympy.apart` over $\mathbb{Q}(u)$, zero floating-point in the algebraic split)
   $$\mathrm{tr}_M(u^2) = E_{\mathrm{entire}}(u) + \mathrm{PP}_{u=0}(u) + \mathrm{PP}_{\mu_\infty \setminus \{0\}}(u),$$
   separating the polynomial part $E_{\mathrm{entire}}(u_0)$, the $q = 0$ Laurent part $\mathrm{PP}_{u=0}(u_0)$, and the non-zero cyclotomic root-of-unity principal-part sum $\mathrm{PP}_{\mu_\infty \setminus \{0\}}(u_0)$ (canonical Convention-D Term-6 polar part), summed in 105-dps `mpmath`.
3. **Path 3 — Direct Hecke / Hoefsmit Seminormal + Convention-D Wenzl Bridge (`hoefsmit_wenzl_conv_d_85dps`):**
   $$\mathrm{tr}_M^{\mathrm{Hoef}}(q_0) = \sum_{\lambda \vdash 3A,\;\ell(\lambda) \le 2} y_\lambda^{\mathrm{Wenzl}}(q_0)\,\mathrm{tr}\,\rho_\lambda\!\bigl(W_{\mathrm{atom}}(Z, N)\bigr),$$
   evaluated directly from `mass_at_3A_proper.atom_braid_word_3A(Z, N, q=q_0)`, Young's seminormal matrices, and `y_lambda_wenzl_bridge_numeric` without reading any Habiro or partial-fraction polynomial.

---

## 3. Ready-to-Wire 85-dps Agreement Table for `prop:habiro-residue-sum-equivalence`

| Atom | $(Z, N)$ | Habiro Cyclotomic Path (`85` dps, truncated to 18 digits) | $u$-Plane Polar Residue Sum (`entire + PP_0 + PP_roots`) | Direct Hoefsmit + Wenzl Conv-D | $|\mathrm{rel\ diff}|$ (Habiro vs Polar) | $|\mathrm{rel\ diff}|$ (Habiro vs Hoefsmit) |
|---|---:|---:|---:|---:|---:|---:|
| $\mathfrak{p}$ (`proton`, $A=1$) | $(1, 0)$ | `0.629328402202921918` | `0.629328402202921918` | `0.629328402202921918` | $1.04 \times 10^{-105}$ | $2.60 \times 10^{-105}$ |
| $\mathfrak{n}$ (`neutron`, $A=1$) | $(0, 1)$ | `0.475133517155682213` | `0.475133517155682213` | `0.475133517155682213` | $1.03 \times 10^{-105}$ | $3.21 \times 10^{-105}$ |
| $\mathrm{D}$ (`deuteron`, $A=2$) | $(1, 1)$ | `0.151968339204231608` | `0.151968339204231608` | `0.151968339204231608` | $2.33 \times 10^{-102}$ | $5.74 \times 10^{-105}$ |
| $\mathrm{T}$ (`tritium`, $A=3$) | $(1, 2)$ | `0.0291440423609720654` | `0.0291440423609720654` | `0.0291440423609720654` | $3.72 \times 10^{-100}$ | $1.08 \times 10^{-104}$ |
| ${}^3\mathrm{He}$ (`helium-3`, $A=3$) | $(2, 1)$ | `0.0585962536544363802` | `0.0585962536544363802` | `0.0585962536544363802` | $1.81 \times 10^{-99}$ | $8.95 \times 10^{-105}$ |

### Polar Decomposition Breakdown at $u_0 = \sqrt{q_0}$ (`Path 2`)

| Atom | $E_{\mathrm{entire}}(u_0)$ | $\mathrm{PP}_{u=0}(u_0)$ | $\mathrm{PP}_{\mathrm{cyclotomic}}(u_0)$ (Term-6 Polar Sum) | Sum $= \mathrm{tr}_M(q_0)$ |
|---|---:|---:|---:|---:|
| $\mathfrak{p}$ ($A=1$) | `+13.729408065149345` | `-12.350427196567846` | `-0.749652466378577` | `0.629328402202922` |
| $\mathfrak{n}$ ($A=1$) | `+1.292843963010305` | `-0.817710445854623` | `0.0` *(exact: $D(u)=4u^{18}$)* | `0.475133517155682` |
| $\mathrm{D}$ ($A=2$) | `-503.6901599603455` | `-500.3488869931506` | `+1004.1910152927003` | `0.151968339204232` |
| $\mathrm{T}$ ($A=3$) | `+10409.17960522696` | `-28412.51843184432` | `+18003.36797065972` | `0.029144042360972` |
| ${}^3\mathrm{He}$ ($A=3$) | `+230331.3304507818` | `-69778.77602829280` | `-160552.4958262353` | `0.058596253654436` |

> **Structural observation:** Under Convention D, the neutron denominator $D_{\mathfrak{n}}(u) = 4u^{18}$ carries **zero** cyclotomic root-of-unity poles ($\mathrm{PP}_{\mathrm{cyclotomic}} \equiv 0$), whereas the proton denominator $D_{\mathfrak{p}}(u) = 4u^{18}(u^4 + 1)^2$ carries double poles at $q = u^2 = \pm i$ ($u^4 + 1 = 0$) contributing $\mathrm{PP}_{\mathrm{cyclotomic}}(u_0) = -0.749652466378577\ldots$, cancelling against $E_{\mathrm{entire}}(u_0) + \mathrm{PP}_{u=0}(u_0) = +1.378980868581499\ldots$ to 105 digits.

---

## 4. Follow-Up Wiring Snippet for `habiro-residue-sum-equivalence.ts`

Once `main-base`'s `mass-theory/` sweep lands, attach the live witness to `habiro-residue-sum-equivalence.ts` and replace the 3-row Schur–Weyl table in `habiro-residue-sum-equivalence.md` with the 5-row Convention-D table above:

```ts
computation: {
  script: "computations/markov/markov_pipeline_cross_validator.py",
  witness: "computations/markov/markov-pipeline-cross-validation.witness.json",
},
```
