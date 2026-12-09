# Pre-Registration: QOU Exhaustive Operator Enumeration vs. Physics Standard Model Completeness (`w8a4`, 2026-12-09)

Written and committed **in its own standalone commit prior to executing** `computations/standard_model/sm_completeness_and_obstructions_probe.py`.

## 1. Strict Calibration, Precision & Anti-Fit Protocol (`NO FITTING, EXCEPT CAL-1/2/3`)

- **Fitted parameters:** `fitted_parameters = 0` (`selected = "none"` across all pre-existing derived Sweedler / Type-B threshold scales).
- **Working / output precision:** `mpmath` at `WORK_DPS = 95` (`set_compute_dps(95)`), serialized at `OUT_DPS = 85`, with `QOU_WITNESS_STRICT_FLOAT64=1` (`0` `float64` casts, `0` numerical root-finders, quadratures, ODE solvers, or grid scans; `nonexact-compute: 0`).
- **Allowed physical inputs (CAL-1/2/3 only):**
  1. **CAL-1:** Electron rest mass $m_e$ (`codata("electron mass energy equivalent in MeV")`).
  2. **CAL-2 (Proton-pinned substrate modulus):** $q_0 = \texttt{q\_at}(95)$ from $m_{\mathfrak{p}}/m_e$ (`q0Anchor = "proton"`), fixing $\hbar_{q_0} = 1 - q_0^{-1}$, $h_0 = q_0 - q_0^{-1}$, Sweedler step $u_0 = q_0^2 - 1$, Form-B Bring–Schwinger $\alpha_{\mathrm{EM}}(q_0)$ and $v_{\mathrm{EW}}(q_0)$ via closed-form Cardano/Vieta cubic roots, and one-step Sirlin on-shell $M_Z(q_0)$.
  3. **CAL-3:** Charged-pion rest mass $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$.

## 2. Mathematical Question & Set-Theoretic Comparison (`StandardModelCompletenessAndObstructions.lean`)

We start strictly inside QOU's mathematical algebra $(H_n(R, q), \mathrm{tr}_M, \Sigma_4, \Lambda_{\mathrm{FCC}})$ — with zero physics textbook input — exhaust QOU's symmetry-admissible operator basis $\mathcal{O}_{\mathrm{QOU}}$ by algebraic filtration, and compare $\mathcal{O}_{\mathrm{QOU}}$ at the comparison boundary against the textbook Physics Standard Model operator sets $\mathcal{O}_{\mathrm{SM}}^{(25)}$ (minimal massless-$\nu$) and $\mathcal{O}_{\mathrm{SM}}^{(27)}$ (massive-$\nu$ with $\nu_R$/seesaw, `tbl:intro-sm-26-parameters`):

1. **QOU Handle-Exterior Exhaustion & Anomaly Uniqueness (`Λ^{even} K^5`):**
   - $\dim \Lambda^{\mathrm{even}} K^5 = \binom{5}{0} + \binom{5}{2} + \binom{5}{4} = 1 + 10 + 5 = 16$ Weyl states per generation, with exact cleared (`6Y`) gravitational, $\mathrm{SU}(3)^2\mathrm{U}(1)$, $\mathrm{SU}(2)^2\mathrm{U}(1)$, and cubic $\mathrm{U}(1)^3$ anomaly vanishing.
2. **Leading Flat-$q_0$, Single-Doublet, $2d \le 8$ ($d \le 4$) & $2d = 10$ ($d = 5$) Exhaustion (`𝒪_QOU` vs `𝒪_SM^phys`):**
   - $\bigl|\mathcal{O}_{\mathrm{QOU}}^{(\mathrm{flat},1H,d\le 4)}\bigr| = 27 = \bigl|\mathcal{O}_{\mathrm{SM}}^{(27)}\bigr|$ (`100%` bijection with the 27-term massive-neutrino Physics SM), whereas $\bigl|\mathcal{O}_{\mathrm{QOU}}^{(\mathrm{flat},1H,d\le 4)} \setminus \mathcal{O}_{\mathrm{SM}}^{(25)}\bigr| = 2$ (proving the 25-term minimal Physics SM is **incomplete already at $d \le 4$** by omitting QOU's $\Lambda^0 K^5$ $\nu_R$ kinetic and seesaw terms).
   - Decidable search over all matter–Higgs scalar/Yukawa exponent tuples without $\nu_R$ up to $2d \le 10$ proves zero $\Delta(3B) \neq 0$ or $\Delta L \neq 0$ singlets at $2d \le 8$, and uniqueness of the $\Delta L = \pm 2$ Weinberg singlet $(L_L \tilde{H})^2$ at $2d = 10$.
3. **Full-Algebra Incompleteness of the Physics Standard Model (`𝒪_QOU \ 𝒪_SM^{(27)} ≠ ∅`) & QOU Restrictions on Free SM Terms (`𝒪_SM^{free} \ 𝒪_QOU`):**
   - Proves three explicit operator classes present in QOU's full algebra $\mathcal{O}_{\mathrm{QOU}}$ that the 27-term Physics SM **does not have**: (a) Type-B second reflection Higgs doublet $B_{(2,1)}$ above $M_{H_2}(q_0)$ (`(126,-90,-210)` vs `(123,-95,-210)`), (b) higher-fold Hecke / $d \ge 5, 6$ UV threshold & Brunnian contact operators at $M_R, M_{4C}$, and (c) local-$q(x)$ Regge-curvature differential Hecke skein dispersion ($d_q = q + q^{-1} > 2$).
   - Proves two freedoms permitted by textbook SM gauge/anomaly rules that QOU **eliminates**: $N_g \ge 4$ chiral generations ($[9]_q - 3[3]_q = h_q^2 [3]_q^3 > 0$ fission cut) and non-zero tree-level $\bar\theta_{\mathrm{QCD}}$.
4. **Formal Open Question (`PhysicsSmCompletenessAgainstQouQuestion`, `conj:physics-sm-completeness-against-qou`):**
   - Formalizes the open low-energy comparison question below $M_{H_2}(q_0)$ at $\nabla q = 0$: does QOU's full Gröbner–Shirshov / Wedderburn / Bring-handle infrared projection satisfy $\mathcal{O}_{\mathrm{QOU}}^{\mathrm{IR,flat}} \setminus \mathcal{O}_{\mathrm{SM}}^{(27)} = \emptyset$ (*Physics SM is infrared-complete relative to QOU*), or is $\mathcal{O}_{\mathrm{QOU}}^{\mathrm{IR,flat}} \setminus \mathcal{O}_{\mathrm{SM}}^{(27)} \neq \emptyset$ (*Physics SM is missing surviving low-energy QOU operators, specifically gauge-neutral topological knot states in $\ker \rho_{G_{\mathrm{SM}}}$*)?

## 3. Pre-Registered Zero-Fit Dimensionless QOU-Minus-SM Operator Suppression Scales (`selected = "none"`)

At $q_0 = \texttt{q\_at}(95)$, evaluate at 85 dps (`selected = "none"`) the dimensionless ratios governing the $\mathcal{O}_{\mathrm{QOU}} \setminus \mathcal{O}_{\mathrm{SM}}^{(27)}$ operators at $E = M_Z(q_0)$ and $E = m_{\mathfrak{p}}$:
$M_Z / M_R^{(k=14)}$, $(M_Z / M_{4C}^{(k \in \{6,7,8\})})^2$, $(m_{\mathfrak{p}} / M_{4C}^{(k=7)})^2$, $(m_{\mathfrak{p}} / \Lambda_{\mathrm{EWB}})^4$, and $(M_Z / \Lambda_{\mathrm{EWB}})^2$.
