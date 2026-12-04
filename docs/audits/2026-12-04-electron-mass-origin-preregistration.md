# Electron mass origin: preregistration (2026-12-04)

Thread: "Research where electron mass comes from". Written and committed
**before** the probe `computations/probes/electron_mass_origin_probe.py` is run.

## Question

What can the corpus say about the electron mass $m_e$ without using CAL-1?
$m_e$ is the CAL-1 unit, so only **dimensionless** ratios that contain $m_e$ can be
model output. This probe lists them and tests two of them.

## Predictions (fixed before running)

**P1 (dependent identity, a Reading).** Define
$y_e^{\mathrm{QOU}} := \sqrt2 / \bigl((m_p/m_e)\,N_v(q_0)\bigr)$, where
$N_v = v/m_p$ is the conditional Bring–Schwinger fixed point
(`electroweak-bring-schwinger-bridge.witness.json`). This is the tree-level Standard Model
relation $y_e = \sqrt2\,m_e/v$ evaluated on the corpus $v$. The prediction is that it equals the
Standard Model value from the measured $v$ (the witness `N_v_exp_v_over_mp`, which comes from $G_F$)
with relative error $-(\text{error of } N_v) \approx +29.37$ ppb, within 0.01 ppb.
It is a dependent row, not a test, and the corpus has no Higgs–electron vertex.

**P2 (hierarchy, negative expected).** For each corpus electron weight
$W \in \{\tau_e = q^3(q^4+1)/(q^2+1)^2,\ q(q-1),\ 1/(q(q-1)),\ \mathrm{Li}_2(q^{-2})/\hbar_q^2\}$
and the algebraic Planck mass $m_P^{\mathrm{alg}} = (q-1)^2/q^{3/2}$ (`g-q-closed-form`),
the ratio $W/m_P^{\mathrm{alg}}$ at $q_0$ lies in $[10^{-6}, 10^{6}]$. The measured
$m_e/M_{\mathrm{Pl}} \approx 4.19\times10^{-23}$ is then out of reach of every corpus object by
more than 16 orders of magnitude. This is a scope-(a) negative: no current object, alone. The
corpus does not identify its algebraic units with physical units (`g-q-closed-form`, and the
E₀ thread found the $q$-Planck reading dimensionally inconsistent), so P2 is a diagnostic only.

**P3 (required size, report only).** Report $N^* = \ln(M_{\mathrm{Pl}}/m_e)/\ln q_0$ and the
e-fold count $\ln(M_{\mathrm{Pl}}/m_e)$. **Commitment:** no search is made for an expression that
matches $N^*$. Any match noticed afterwards is reported as post hoc and is not proposed.

**P4 (sanity).** $\tau_e(q_0) = 0.6912$ to 4 digits (figure in the 2026-11-27 electron-weight audit).

## Inputs

- $q_0$: proton pin from `q0Value` of the Bring–Schwinger witness.
- $m_e/M_{\mathrm{Pl}}$: CODATA 2022 $m_e$ and $M_{\mathrm{Pl}} = \sqrt{\hbar c/G}$. These are
  comparison data only and enter no formal statement.
- Arithmetic: mpmath at 60 dps. No float64.
