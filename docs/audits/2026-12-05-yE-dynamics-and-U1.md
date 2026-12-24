# Energy dependence Y(E) and the scale U-1: result (2026-12-05)

Issue #11870. Preregistration (committed before the run): [`2026-12-05-yE-dynamics-preregistration.md`](2026-12-05-yE-dynamics-preregistration.md).
Probe: `computations/qbeta/ye_dynamics_scale_probe.py` (output beside it). Builds on #11850 §7a-7d, #11861, and the E0 audit
[`2026-12-04-e0-scale-derivation.md`](2026-12-04-e0-scale-derivation.md).

## Result (documented negative, scope-(a); one structural positive)

**The corpus's discrete dynamics fixes the shape of a response up to one unit, and that unit is U-1 again. It cannot supply
the scale.** No pole was tuned and no datum was read. Nothing was compared to 20.21 MeV.

| item | finding | label |
|---|---|---|
| Transfer-matrix step (`shell-eigenvalue-properties`: tr = q-q^-1, det = -1) | eigenvalues exactly q and -1/q (P2 held). One step z = e^{-i w tau}: evanescent pole w tau = -i ln q = -0.10434 i; damped Nyquist mode w tau = pi + i ln q. **No real-frequency resonance** (|lambda| != 1). Width/energy of the Nyquist mode = ln q / pi = 0.033213 (pure number) | Derived at the level of the step; its reading as a physical resonance is a Reading |
| Scale covariance (P1) | every pole ratio is unchanged under tau -> lambda tau, so the dynamics supplies shape only | structural (near-tautological, stated as such) |
| Thermal step sigma_q = phi_{q^-2} (`def:reeb-thermal-circle`, `QOU.Core.ReebStepReadings`) | KMS at "unit inverse temperature": the unit is a convention of the parameter. The Lean file already records that the grading does not supply the step unit u | Reading |
| Gyrator two-port (`suq2-kirchhoff-gyrator-right-hand-rule`) | L_eff = gamma(q)^2 C, w0^2 = 1/(gamma^2 C1 C2), gamma = (1+1/q)/2 = 0.95046. Shape fixed, C1, C2 free: same open choice as row 3' of #11850 | scope-(a) negative |
| Reeb-Hodge Maxwell limit (`reeb-hodge-continuum-maxwell-limit`) | c_light = a/gamma in cell units; needs the cell length a, which no q-function supplies (dispersion audit 2026-12-03) | scope-(a) negative |
| Selecting U-1 (P3) | none of 12 dynamical numbers (ln q, ln q/pi, gamma, c_q, h, hbar_q, ...) is within 1 % of e_E = q(q-1) = 0.12207; nearest 0.949 (sqrt q (q-1)) is 5 % off | scope-(a) negative for these candidates only |
| Resolvent (P4) | sum_{k>=2} q^-k = 8.19176 = 1/(q(q-1)) = E0/m_e: the one-step channel's response at z = 1/q. This is the existing T2 Reading, now seen as a dynamical statement; it does not say why the electron sits at that channel | Reading (known) |

## Why this is expected (literature, read first)

- **Buckingham 1914**: one dimensionful input fixes one unit; dynamics of a dimensionless algebra cannot add another.
- **Modular/thermal time** (Tomita-Takesaki; see Chirco and collaborators, [The Time in Thermal Time](https://arxiv.org/html/2407.18948v1), sec. 2.3-2.4):
  a faithful state fixes a one-parameter group, but "t isn't always time" and the unit of the parameter is tied to the KMS inverse temperature,
  which is a physical input. This matches the corpus's own KMS remark. The time-domain Kron reduction
  ([arXiv:2203.12084](https://ar5iv.labs.arxiv.org/html/2203.12084)) takes edge L and R as inputs and creates no frequency dependence of its own;
  frequency enters only through a supplied impedance. Same shape as G1.
- **Chamseddine-Connes-Marcolli 2007** (already in the E0 audit): the spectral action's one scale is taken from data.
- Quantum-group integrable models (six-vertex / XXZ transfer matrices, e.g. [Baxter TQ overview](https://arxiv.org/pdf/cond-mat/0411758)):
  q enters through Delta = cosh ln q, a dimensionless anisotropy; the lattice spacing and exchange J set the energy unit externally.
- arXiv.org was not fetched directly (sandbox rule); ar5iv and arxiv.org/html were used. Not read in full: the second half of 2407.18948.

## What this changes for #11850 and #11861

Both stops stand and are now one statement: **Y(E) exists only as shape; its energy axis is U-1.** Rows 3' (PdD) and 8 (D+D pole position)
cannot be repaired by a better dynamical law, only by the owner's choice of unit. If U-1 is later adopted, the Nyquist mode would put a
damped resonance at E_unit * pi with Gamma/E = 0.0332; whether one step equals one E_unit^-1 is a second unforced identification, so any such number is a Reading
and was deliberately not compared to data.

## Not done
No measured quantity read; no Lean (nothing new is claimed beyond the existing T2 Lean); no content edit; no scorecard or production row; Gamma/E not checked against any resonance.
Open for the owner only if wanted: whether "one transfer-matrix step = one unit of 1/E_unit" should be named as a Reading alongside U-1 (it adds an identification, so it needs a tap).
