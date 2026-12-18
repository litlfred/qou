# `FSC-4` Audit: Unconditional Bloch-Defect Jet Cut & Prop. 3.9.3 Two-Sided Haar $q^{-2n}$ KMS Sunset Subtraction

- **Date:** 2026-12-17
- **Tracking Issue:** `#15384`
- **Lean 4 Modules:**
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmHaarModularSunsetBlochDefect.lean` (division-free `[CommRing R]` / `[IsStrictOrderedRing R]` core, `0` `ℝ`/`ℂ`, `0` outside-boundary transcendental tokens)
  - `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/AlphaEmFormCUnconditionalJetAndSunset.lean` (`+` single-step submodules `DeltaB3JetCutUnconditional.lean`, `DeltaB3ZetaSubHaarPolylogTsum.lean`, `0` per-theorem strangler debt)
- **85-dps Probe:** `computations/standard_model/alpha_em_fsc4_haar_sunset_unconditional_jet_probe.py`
- **Stamped Witness:** `computations/standard_model/alpha-em-fsc4-haar-sunset-unconditional-jet.witness.json`
- **Calibration Discipline:** Zero fitted parameters beyond `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`). The substrate deformation parameter $q(x) > 1$ varies locally across cosmic and gravitational patches; $q_0$ serves solely as our local ambient patch benchmark.

---

## 1. Scope & Upstream Discovery (`FSC-4`)

Two independent strands already existed in the repository prior to `FSC-4` without being connected:

1. **Unwired Unconditional Bernoulli-Jet Instance:** `QOU.Transcendental.MassTheory.BlochDefectCalculusInstance` already proved `blochDefectJetExpansion (ħ : ℝ) (h0 : 0 < ħ) (hπ : ħ < π) : BlochDefectJetExpansion ħ` from the all-weight polylogarithm Bernoulli jet, yet `BlochDefectExactJet.deltaB3_jet_cut` still required `[h : BlochDefectJetExpansion ħ]` as a typeclass hypothesis and carried no unconditional wrapper connecting the certified geometric tail cut to `AlphaEmFormCConditionalContent.FormCPinned` (`deltaReq`).
2. **Why Exponent `-2` (`Li₃(q⁻²)`) Enters the KMS-Subtracted Torus Sunset (`Prop. 3.9.3`):** `FlatSunsetConnectedPeriod.lean` formalized Zagier's flat-torus connected sunset period $C_{1,1,1}(\tau) - E_3(\tau) = \zeta(3) = \sum_{n \ge 1} n^{-3}$ across all six Bring genus-1 torus quotients $|H| \in \{2, 4, 4, 6, 6, 12\}$, while `docs/audits/2026-11-28-alpha-em-two-loop-measure-bring.md` noted that the bare flat sunset gave $q$-independent $\zeta(3)$ with no route to $\mathrm{Li}_3(q^{-2})$. By Proposition 3.9.3 (`prop:haar-modular-automorphism-pivotal`, `OqSU2Characters.modularAut_eq_twoSided`), Woronowicz's Haar modular automorphism on $\mathcal{O}_q(\mathrm{SU}(2))$ (`rank τ(V_1) = 2`, `N46`) is **two-sided** pivotal convolution translation
   $$\sigma_q \;=\; L_{\chi_{q^{-1}}} \circ R_{\chi_{q^{-1}}}.$$
   On the positive-winding generator power $u_{11}^n$ ($n \ge 1$), left character $\chi_{q^{-1}}(u_{11}) = q^{-1}$ and right character $\chi_{q^{-1}}(u_{11}) = q^{-1}$ multiply to give the **squared** modular eigenvalue $(q^{-1})^n (q^{-1})^n = q^{-2n}$ (strictly smaller than one-sided $q^{-n}$ for $q > 1$, whereas adjoint conjugation $L_{\chi_{q^{-1}}} \circ R_{\chi_q}$ gives $q^{-n} q^n = 1$), while the fundamental doublet pivotal weight trace is $\mathrm{Tr}_{V_1}(\mathrm{diag}(q, q^{-1})) = q + q^{-1} = [2]_q$. Subtracting the Haar modular-weighted (`\sigma_q`) winding sum $\sum_{n \ge 1} q^{-2n}/n^3 = \mathrm{Li}_3(q^{-2})$ from the classical (`q = 1`) flat-torus sunset sum $\sum_{n \ge 1} 1/n^3 = \zeta(3)$ yields
   $$(1 - \sigma_q)\text{-sunset} \;=\; \sum_{n \ge 1} \frac{1 - q^{-2n}}{n^3} \;=\; \zeta(3) - \mathrm{Li}_3(q^{-2}) \;=\; \Delta_{B_3}(q),$$
   vanishing identically at $q = 1$.

---

## 2. Exact Mathematical Results Proved in Lean 4

### 2.1 Pure Ring-First Core (`QOU.StandardModel.AlphaEmHaarModularSunsetBlochDefect`)

Proved over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` or analytic tokens, `0` `[Field]`/`field_simp`, and `0` array/grid or linear-space imports:

1. **Two-Sided Haar Modular Eigenvalue Factorization (`two_sided_haar_modular_eigenvalue_factorization`):**
   - For $q \cdot q_i = 1$, $1 < q$, and $1 \le n$, `twoSidedHaarModularWeight qi n := leftPivotalChar qi n * rightPivotalChar qi n` equals $(q_i^2)^n$ (`(q^2)^n * twoSidedHaarModularWeight qi n = 1`), whereas adjoint conjugation satisfies `leftPivotalChar qi n * q^n = 1` and one-sided translation differs strictly:
     $$0 < (q_i^2)^n < q_i^n < 1, \qquad q_i^n \neq (q_i^2)^n.$$
   - Simultaneously, `qTwoBalanced q qi := q + qi` satisfies $(q + q_i) - 2 = q_i (q - 1)^2 > 0$.
2. **KMS-Subtracted Finite Winding Mode Sum Algebra (`kms_subtracted_mode_factorization`, `kms_subtracted_mode_pos_lt_one_and_strict_mono`):**
   - For every $n \in \mathbb{N}$ and $q \cdot q_i = 1$,
     $$1 - (q_i^2)^n \;=\; (1 - q_i^2)\sum_{j=0}^{n-1}(q_i^2)^j \;=\; q_i(q - q_i)\sum_{j=0}^{n-1}(q_i^2)^j,$$
     vanishing at $q_i = 1$, and satisfying strict positivity, strict mode monotonicity, and unit upper bound for $1 < q$ and $1 \le n$:
     $$0 < 1 - (q_i^2)^n < 1 - (q_i^2)^{n+1} < 1.$$
3. **Bring 6-Quotient Probability-Normalized Pullback Invariance & Cumulant Bridge (`bring_six_quotient_pullback_invariance_and_nonuniqueness`, `haar_kms_sunset_cumulant_bridge`, `HaarModularSunsetIdentificationPremise`):**
   - Across all $6$ Bring genus-1 torus quotient subgroup orders $d \in [2, 4, 4, 6, 6, 12]$, un-normalized 2-vertex pullback factors $d^2 \in [4, 16, 16, 36, 36, 144]$ are non-unique ($4 \neq 144$), whereas probability-normalized pullback (`d^2 * κ_norm = d^2 * (μ_1^2 * Δ)`) uniquely forces $\kappa_{\mathrm{norm}} = \mu_1^2 \Delta$ for every $d$.
   - Plugging `haarKmsSunsetLoopMeasure μ₁ Δ := ⟨μ₁, μ₁² * (1 + Δ)⟩` and $\theta = q + q_i = [2]_q$ into `EmTwoLoopMeasureConnected.LoopMeasure` gives `connected = μ₁² * Δ`, two-loop decomposition $[2]_q \mu_1^2 + [2]_q \mu_1^2 \Delta$, and exact factorization at $\Delta = 0$, paired with zero-instance `HaarModularSunsetIdentificationPremise slot μ₁ Δ`, whose field is the equation `slot = haarKmsSunsetLoopMeasure μ₁ Δ` (`selected = "none"`; satisfiable and refutable over $\mathbb{Z}$ at $(a, b) = (11, 10)$, cleared first mode $121 - 100 = 21 > 0$, where Form B's $\langle 1, 1\rangle$ fails it). Restated 2026-12-18 on Carl's tap: the earlier version carried the identification as a `Bool` field, which any data satisfied.

### 2.2 Behind-Boundary Analytic Package (`QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset`)

Split into three single-step files (`0` per-theorem strangler debt, `0` new `coev-routing` quantities):

1. **`deltaB3_jet_cut_unconditional` (`DeltaB3JetCutUnconditional.lean`):** For every $0 < \hbar < \pi$ and every order $M \in \mathbb{N}$ (with **zero** `[BlochDefectJetExpansion ħ]` premise),
   $$\Bigl|\Delta_{B_3}(e^\hbar) - \mathrm{mainPart}(2\hbar) - \sum_{m < M} e_{2m+4}(2\hbar)^{2m+4}\Bigr| \;\le\; \frac{\pi^2 (2\hbar)^2}{72}\,\frac{(\hbar/\pi)^{2(M+1)}}{1 - (\hbar/\pi)^2},$$
   and under `FormCPinned (Real.exp ħ) α` ($0 < \alpha$), `deltaReq (Real.exp ħ) α` obeys the identical unconditional majorant.
2. **`deltaB3_eq_zeta3_tsum_sub_haar_polylog3_tsum` (`DeltaB3ZetaSubHaarPolylogTsum.lean`):** For every $q \ge 1$, both $\sum'_{n=0}^\infty 1/(n+1)^3$ and $\sum'_{n=0}^\infty ((q^2)^{-1})^{n+1}/(n+1)^3$ are summable, their exact difference equals `deltaB3 q`, `deltaB3 1 = 0`, and `1 < q → 0 < deltaB3 q`.
3. **`c2_leading_hbar_over_192_cancellation` (`AlphaEmFormCUnconditionalJetAndSunset.lean`):** At $\mu_1 = 1/(8\pi)$, the $\pi^2$ in `mainPart (2ħ)`'s leading $\zeta(2)(2\hbar) = (\pi^2/3)\hbar$ cancels $(8\pi)^2 = 64\pi^2$ identically over $\mathbb{R}$, yielding $(q + q^{-1})(1/(8\pi))^2 ((\pi^2/6)(2\hbar)) = (q + q^{-1})\hbar / 192$.

---

## 3. Literature Checked

1. **Woronowicz, S. L. (1987), *Twisted $\mathrm{SU}(2)$ group. An example of a non-commutative differential calculus*, Publications of the RIMS, Kyoto University 23(1), 117–181 (Appendix A1):** Unique left- and right-invariant Haar functional $h$ on $\mathcal{O}_q(\mathrm{SU}(2))$ and its non-tracial modular automorphism $h(xy) = h(y\,\sigma(x))$ scaling the matrix generator $\alpha = u_{11}$ by $q^{-2}$ and $\delta = u_{22}$ by $q^2$.
2. **Klimyk, A. & Schmüdgen, K. (1997), *Quantum Groups and Their Representations*, Texts and Monographs in Physics, Springer (§4.1–§4.3 & §11.3):** Peter–Weyl decomposition of $\mathcal{O}_q(\mathrm{SU}(2))$, realization of Woronowicz's modular automorphism as two-sided convolution translation by the pivotal character $\chi_{q^{-1}}$, and quantum trace $\mathrm{Tr}_q(I_{V_1}) = q + q^{-1} = [2]_q$.
3. **D'Hoker, E., Green, M. B., & Vanhove, P. (2015), *On the modular structure of the genus-one Type II superstring low energy expansion*, Journal of High Energy Physics 2015(08), 041 (arXiv:1502.06698, with Zagier's proof):** Exact genus-one flat-torus modular graph identity $C_{1,1,1}(\tau) = E_3(\tau) + \zeta(3)$ for all $\tau \in \mathfrak{H}$, making the connected two-loop flat sunset period $C_{1,1,1}(\tau) - E_3(\tau) = \zeta(3)$ independent of the torus modulus $\tau$.
4. **Lewin, L. (1981), *Polylogarithms and Associated Functions*, North-Holland (Ch. 7, §7.2); NIST DLMF §25.12.12:** Convergent expansion of $\mathrm{Li}_3(e^{-\mu})$ for $0 < |\mu| < 2\pi$: $\mathrm{Li}_3(e^{-\mu}) = \zeta(3) - \zeta(2)\mu + \frac{\mu^2}{2}(3/2 - \ln\mu) + \frac{\mu^3}{12} - \sum_{k \ge 4} \frac{B_{k-2}}{(k-2)\,k!}\mu^k$, whose odd terms $k \ge 5$ vanish because $B_{2j+1} = 0$ for $j \ge 1$.

---

## 4. 85-dps Symbolic & Numerical Verification

Evaluated at `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` at our local ambient patch benchmark (`q0Anchor = "proton"`):
$$q_0 = 1.109978582751380807591669095610768879874499121873578736072814240181798963574483021137\dots$$

### 4.1 Prop. 3.9.3 Two-Sided Haar $q_0^{-2n}$ vs One-Sided $q_0^{-n}$ & KMS Sunset Split

- Fundamental doublet pivotal trace: $[2]_{q_0} = q_0 + q_0^{-1} = 2.010896866707122299752491978\dots > 2$;
- First winding mode ($n = 1$): two-sided Haar weight $q_0^{-2} = 0.81165375436575805813\dots < q_0^{-1} = 0.90091828395574149216\dots < 1$, giving KMS-subtracted numerator $1 - q_0^{-2} = 0.18834624563424194186\dots$;
- Classical ($q = 1$) flat-torus sunset: $\zeta(3) = 1.20205690315959428539973816\dots$;
- Two-sided Haar modular-weighted (`\sigma_q`) sunset: $\mathrm{Li}_3(q_0^{-2}) = 0.92632001692328570257708457\dots$ (vs one-sided contrast $\mathrm{Li}_3(q_0^{-1}) = 1.05098559212115230655\dots$);
- KMS-subtracted Bloch defect: $\Delta_{B_3}(q_0) = \zeta(3) - \mathrm{Li}_3(q_0^{-2}) = 0.27573688623630858282265358\dots > 0$ (matching direct $1{,}250$-term `tsum` difference to `9.36335270e-96`);
- Probability-normalized pullback spread across all $6$ Bring torus quotients $d \in [2, 4, 4, 6, 6, 12]$: `4.57194956e-100`;
- Connected two-loop contribution $[2]_{q_0} \Delta_{B_3}(q_0)/(8\pi)^2 = 8.7781893597694907009978876\dots \times 10^{-4}$, vs leading rational $O(\hbar_0)$ approximation $[2]_{q_0} \hbar_0 / 192 = 1.092804310210864354437888\dots \times 10^{-3}$ ($\pi^2$-cancellation residual `0.0`).

### 4.2 Unconditional Bernoulli-Jet Cut Table ($\hbar_0 = \ln q_0 = 0.1043407203\dots$, $r_0 = (\hbar_0/\pi)^2 = 1.103082299\dots \times 10^{-3}$)

| Cut Order $M$ | True Remainder $|\Delta_{B_3}(e^{\hbar_0}) - \mathrm{main}(2\hbar_0) - S_M|$ | Unconditional Certified Cut Bound | Bound Holds |
|---:|---:|---:|:---:|
| `0` | `6.58384796897093697208e-6` | `6.59207506534963158091e-6` | `True` |
| `1` | `9.55495057875367608076e-10` | `7.27160132081924122121e-9` | `True` |
| `2` | `3.53776494665200793884e-13` | `8.02117470519666746223e-12` | `True` |
| `4` | `1.07796783817937363608e-19` | `9.76008965514933947368e-18` | `True` |
| `8` | `3.07652160233424207919e-32` | `1.44505863680575019320e-29` | `True` |
| `12` | `1.58496267276877760281e-44` | `2.13952385437891913536e-41` | `True` |
| `16` | `1.07665727812175667548e-56` | `3.16773465578875206480e-53` | `True` |
| `20` | `8.59361107631995593221e-69` | `4.69008224841597003996e-65` | `True` |
| `28` | `7.29199175443513694951e-93` | `1.02811994602846141927e-88` | `True` |

---

## 5. Honest Epistemic Register & Remaining Premise Boundary

- **Promoted to Unconditional Lean 4 Theorems:**
  1. Two-sided Haar modular eigenvalue factorization $(q^{-1})^n (q^{-1})^n = q^{-2n} \neq q^{-n}$ (`Prop. 3.9.3`), fundamental doublet pivotal trace $[2]_q = q + q^{-1}$, and KMS-subtracted winding mode factorization $1 - q^{-2n} = q^{-1}(q - q^{-1})\sum_{j=0}^{n-1} q^{-2j}$ with strict mode monotonicity;
  2. Quotient-independent connected cumulant $\kappa_2 = \mu_1^2 \Delta$ under probability-normalized pullback across all $6$ Bring genus-1 torus quotients;
  3. Unconditional Bernoulli-jet tail cut `deltaB3_jet_cut_unconditional` for all $0 < \hbar < \pi$ (`0` `[BlochDefectJetExpansion ħ]` premise), exact convergent series decomposition $\Delta_{B_3}(q) = \sum' (n+1)^{-3} - \sum' q^{-2(n+1)}/(n+1)^3$, and exact $\pi^2$ cancellation yielding leading rational $O(\hbar)$ coefficient $[2]_q \hbar / 192$.
- **Isolated in Zero-Instance Premise Class (`HaarModularSunsetIdentificationPremise`):**
  - While $(1 - \sigma_q)$ KMS subtraction on the flat-torus sunset algebraically and analytically produces $\zeta(3) - \mathrm{Li}_3(q^{-2})$ with the exact $-2$ exponent and $[2]_q$ doublet trace, identifying the physical $1/\alpha$ two-loop connected measure slot with this $(1 - \sigma_q)$ KMS-subtracted flat-torus sunset (versus the one-factor Form B measure $\mu_2 = \mu_1$ or product $\theta$-graph measure $\mu_2 = \mu_1^2$) remains an explicit zero-instance modelling premise (`selected = "none"`, `0` global instances).

---

## 6. QA & Strangler Ratchet Summary

- Private-overlay single-threaded Lean 4 verification (`-DwarningAsError=true` + `#print axioms`): `0` `sorry`, `0` warnings, `0` custom axioms.
- `lean-best-practices-lint.py --diff`: `critical=0, major=0, minor=0`.
- `probe-float64-guard.py --strict --diff` & `nonexact-compute-audit.py --check`: `clean` (`0` float64 entry points, `QOU_WITNESS_STRICT_FLOAT64=1`).
- `strangler-ratchet-diff.py --base origin/main`: `14/14` ratchets clean (`0` outside-boundary transcendental tokens, `0` per-theorem debt, `0` unrouted quantities).
- `kg-update-check.sh --check`: `KG-UPDATE: PASS` (net-new `A` files only; `QOU.lean`, `ACCURACY.md`, and `.po` files untouched for unified wiring).
