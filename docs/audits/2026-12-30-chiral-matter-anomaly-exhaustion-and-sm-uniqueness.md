# Generic-`r_V` Chiral Matter Anomaly Exhaustion and Standard Model Uniqueness

**Date:** 2026-12-30  
**Scope:** Track-2 Exhaustion Pillar 5 — First-principles Diophantine anomaly exhaustion pulled all the way back to arbitrary QOU color rank `r_V`, specializing to the visible sector (`r_V = 3`) alongside `r_V = 5` and the QOU dark sector (`r_V = 7`).  
**Lean File:** `folio/quantum-observable-universe/lean/QOU/StandardModel/ChiralMatterAnomalyExhaustionAndSMUniquenessBridge.lean`  
**Probe & Witness:** `computations/standard_model/chiral_matter_anomaly_exhaustion_probe.py` / `computations/standard_model/chiral-matter-anomaly-exhaustion.witness.json`  
**Honesty Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "independent"`, zero raw JSON floats, zero numerical quadrature calls.

---

## 1. Executive Summary

Pulling chiral anomaly cancellation back from Standard Model assumptions to an **arbitrary QOU color rank `r_V`** (`SU(r_V) × SU(2)_L × U(1)_Y`) reveals that the Standard Model chiral hypercharge table, quark electric-charge quantization, sterile right-handed neutrino neutrality, `U(1)_{B-L}` uniqueness, and 4D spacetime selection are all **universal algebraic consequences** of a single Diophantine polynomial family parameterized solely by `r_V`:

1. **Universal 5-Field Cubic Factorization (Generic `r_V`):** For left-handed Weyl fields
   $Q(\mathbf{r_V}, \mathbf{2}, y_Q)$, $u^c(\overline{\mathbf{r_V}}, \mathbf{1}, y_u)$, $d^c(\overline{\mathbf{r_V}}, \mathbf{1}, y_d)$, $L(\mathbf{1}, \mathbf{2}, y_L)$, $e^c(\mathbf{1}, \mathbf{1}, y_e)$,
   the linear anomalies (`SU(r_V)^2 U(1)_Y`, `SU(2)_L^2 U(1)_Y`, `Grav^2 U(1)_Y`) uniquely force $y_d = -2 y_Q - y_u$, $y_L = -r_V y_Q$, and $y_e = 2 r_V y_Q$, and the cubic `U(1)_Y^3` trace factors identically over `[CommRing R]` as:
   $$A_{YYY}^{(5)}(r_V) = -6\,r_V\,y_Q\,\bigl(y_u + (r_V + 1) y_Q\bigr)\,\bigl(y_u - (r_V - 1) y_Q\bigr).$$
   Over any strictly ordered commutative ring with $r_V > 0$, this exhausts all solutions into **only two physical classes** (up to $u^c \leftrightarrow d^c$ relabeling):
   - Vector-like trivial-lepton branch ($y_Q = y_L = y_e = 0$, $y_d = -y_u$);
   - **Unique QOU chiral branch** with cleared electric-charge quantization $Q_u = +\frac{r_V + 1}{2 r_V}$, $Q_d = -\frac{r_V - 1}{2 r_V}$, and $Q_u - Q_d = 1$.
2. **Odd-`r_V` Global Parity & Color-Singlet Baryon Quantization:** Both the Witten `SU(2)_L` global anomaly (`r_V + 1` Weyl doublets per generation is even iff $r_V$ is odd) and integer-charge $r_V$-quark color-singlet baryons (`Q_p = +1`, `Q_n = 0` for $r_V = 2 k + 1$) lock $r_V \in \{3, 5, 7, \dots\}$:
   - **$r_V = 3$ (Visible QOU / SM):** $Q_u = +2/3$, $Q_d = -1/3$, $4$ doublets, $-18 y_Q (y_u + 4 y_Q)(y_u - 2 y_Q) = 0$.
   - **$r_V = 5$:** $Q_u = +3/5$, $Q_d = -2/5$, $6$ doublets, $-30 y_Q (y_u + 6 y_Q)(y_u - 4 y_Q) = 0$.
   - **$r_V = 7$ (Dark QOU `SU(7)_dark`):** $Q_u = +4/7$, $Q_d = -3/7$, $8$ doublets, $-42 y_Q (y_u + 8 y_Q)(y_u - 6 y_Q) = 0$.
3. **Generic-`r_V` 6-Field (`+ ν^c`) Extension & `U(1)_{(B-L)_{r_V}}` Uniqueness:** Adding a gauge singlet $\nu^c(\mathbf{1}, \mathbf{1}, y_\nu)$ yields the exact factorization
   $$A_{YYY}^{(6)}(r_V) = -6\,r_V\,y_Q\,\bigl(y_u + (1 - r_V) y_Q + y_\nu\bigr)\,\bigl(y_u + (1 + r_V) y_Q - y_\nu\bigr).$$
   Dirac Yukawa invariance $L H \nu^c$ ($y_L + y_H + y_\nu = 0$ with charge-conserving Higgs hypercharge $y_H = r_V y_Q$) uniquely locks **$y_\nu = 0$** (sterile right-handed neutrino) for every $r_V$. Conversely, any flavor-universal Higgs-neutral anomaly-free extra $U(1)_X$ is uniquely locked to $(1, -1, -1, -r_V, r_V, r_V)\,x_Q = r_V x_Q (B - L)_{r_V}$, cancels all six pure and mixed ($Y^2 X$, $Y X^2$) anomalies identically for every $r_V$, and forces $x_Q = 0$ if $\nu^c$ is absent.
4. **4D Selection (`C_3 = 0` vs `C_5 > 0`) & `N_g = 3` Generation Exhaustion:**
   - The odd hypercharge power sum $C_n(r_V)$ satisfies $C_1(r_V) = C_3(r_V) = 0$ identically, while the 6D box trace is **$C_5(r_V) = 20\,r_V^3 (r_V - 1)(r_V + 1) > 0$** strictly for all $r_V > 1$ (`4,320` at `r_V = 3`, `60,000` at `r_V = 5`, `329,280` at `r_V = 7`).
   - Adding $k$ sequential chiral heavy-quark generations amplifies the coherent heavy-quark gluon-fusion loop by $\mu_{ggH}(k) = (1 + 2 k)^2$ (`1` for $N_g = 3$, **`9`** for $N_g = 4$, `25` for $N_g = 5$).
   - Bring's genus-4 curve ($-\chi(\Sigma_4) = 2 g - 2 = 6$) is saturated exactly by the 3 distinct positive charged-lepton rungs $1 + 2 + 3 = 6$, whereas 4 distinct positive rungs require at least $1 + 2 + 3 + 4 = 10 > 6$.

---

## 2. Generic-`r_V` Rank Table (120-dps Dual-Engine Certified)

| Color Rank `r_V` | Sector | Witten `SU(2)_L` Doublets (`r_V + 1`) | Up-Quark Charge `Q_u` | Down-Quark Charge `Q_d` | Baryon Number `B_q = 1/r_V` | 4D `C_3(r_V)` | 6D Box `C_5(r_V)` |
|---:|---|---:|---:|---:|---:|---:|---:|
| **`3`** | Visible QOU / SM | `4` (even) | `+2/3` | `-1/3` | `1/3` | `0` | `4,320` |
| **`5`** | Generic Odd BSM | `6` (even) | `+3/5` | `-2/5` | `1/5` | `0` | `60,000` |
| **`7`** | Dark QOU (`SU(7)_dark`) | `8` (even) | `+4/7` | `-3/7` | `1/7` | `0` | `329,280` |

---

## 3. Tier-2 Collider Comparison Boundary (`r_V = 3`, Quarantined)

External collider data are strictly isolated in `ChiralMatterEmpiricalBoundaryPremise` (Lean) and `comparison_boundary_experimental` (witness JSON) with zero back-propagation into the Tier-1 algebraic exhaustion theorems:

| Observable | Measurement | Citation | Pull vs `N_g = 3` | Pull vs `N_g = 4` |
|---|---|---|---:|---:|
| `Z` invisible width `N_ν` | `2.9840 ± 0.0082` | LEP EWWG (2006) | `-1.95σ` | **`-123.90σ`** |
| `Z` invisible width `N_ν` (improved Bhabha) | `2.9963 ± 0.0074` | Janot & Jadach (2020) | `-0.50σ` | **`-135.64σ`** |
| LHC Higgs `ggF` signal strength `μ_{ggF}` | `1.01 ± 0.06` | PDG (2024) | `+0.17σ` | **`-133.17σ`** (vs `9×`) |

---

## 4. Formal Verification Summary

- **Lean `v4.35.0` File:** `ChiralMatterAnomalyExhaustionAndSMUniquenessBridge.lean` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero forbidden tokens, zero global typeclasses).
- **Dual-Engine Probe:** `flint.arb` (`128` dps) + `mpmath` (`120` dps) + exact SymPy symbolic verification across `36` certified quantities (`72` witness assertions) with `85`-dps parity tolerance and `0` raw JSON floats.

---

## Literature

1. C. Q. Geng and R. E. Marshak, *Uniqueness of quark and lepton representations in the standard model from the anomalies viewpoint*, Phys. Rev. D **39**, 693 (1989).
2. J. A. Minahan, P. Ramond, and R. C. Warner, *Comment on anomaly cancellation in the standard model*, Phys. Rev. D **41**, 715 (1990).
3. S. Weinberg, *The Quantum Theory of Fields, Vol. II: Modern Applications* (Chapter 22, Anomaly Cancellation), Cambridge University Press (1996).
4. D. B. Costa, B. A. Dobrescu, and P. J. Fox, *General Solution to the $U(1)$ Anomaly Equations*, Phys. Rev. Lett. **123**, 151601 (2019), `arXiv:1905.13729`.
5. ALEPH, DELPHI, L3, OPAL, SLD Collaborations and LEP Electroweak Working Group, *Precision electroweak measurements on the $Z$ resonance*, Phys. Rep. **427**, 257 (2006), `arXiv:hep-ex/0509008`.
6. P. Janot and S. Jadach, *Improved Bhabha cross section at LEP and the number of light neutrino species*, Phys. Lett. B **803**, 135319 (2020), `arXiv:1912.02067`.
7. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
