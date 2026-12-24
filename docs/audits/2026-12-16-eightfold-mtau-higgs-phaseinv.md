# Audit Report: Eightfold Way `m_\tau` Muon-Anchored Hecke Chain & Bend Exclusions, Higgs `T(2, 8)` Level-Selection Gate, and `\delta_{\mathrm{CP}}` Phase Invariance (`qou-se9w`, `qou-pvu4`, `qou-pgzo`, `qou-hjs8`)

- **Date:** `2026-12-16`
- **Branch:** `claude/eightfold-mtau-chain-higgs-t28-thetares-2026-12-16`
- **Tracking Issue:** `#15282`
- **Beans Addressed:**
  - `qou-se9w` (*`m_\tau` structural route: tau mass through the muon-anchored Hecke-energy chain instead of raw volume*)
  - `qou-pvu4` (*GAP: `m_\tau` — no knot identification; hyperbolic/torus candidate & `H_2(q)` bend exclusions*)
  - `qou-pgzo` (*GAP: `m_H` — `T(2, 8)` identification conjectural; Reshetikhin–Turaev level selection + invariant-to-mass map open*)
  - `qou-hjs8` (*`\theta_{\mathrm{res}}^2` vs PDG `e^+/e^-` mass split: `\delta_{\mathrm{CP}}` is identically phase-free and distinct from bar-even `\rho` mass equality*)
- **Lean 4 Stage-`T2` Formalisation:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/TauHeckeChainHiggsT28LevelAndPhaseInvariance.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 Module`, `0 Classical`, `0 noncomputable`, `0 [Field]`, `0 ℝ/ℂ`, `0` empirical literals, `0` instances)
- **85-dps Witness & Producer:**
  - `computations/eightfold_way/eightfold_mtau_higgs_phaseinv_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`)
  - `computations/eightfold_way/eightfold-mtau-higgs-phaseinv.witness.json` (`5/5` assertions passed, `allPassed: true`, `fitted_parameters = 0`)

---

## 1. Executive Summary

This tranche delivers division-free Stage-`T2` commutative-ring and strict-ordered-ring theorems (`TauHeckeChainHiggsT28LevelAndPhaseInvariance.lean`) paired with 85-dps proton-pinned measurements (`eightfold-mtau-higgs-phaseinv.witness.json`) evaluated at our local ambient patch benchmark $q_0 = 1.10997858275138080759\dots$ (where $q(x) > 1$ varies locally across spacetime patches), resolving the exact algebraic boundary across four Wave-12C Eightfold Way (`qou-8lxd`) derivation-gap beans under `NO FITTING, EXCEPT CAL-1/2/3`:

1. **`qou-se9w` & `qou-pvu4` (Muon-Anchored Hecke-Energy Chain, Universal `H_2(q)` Bend Strip `1 < \chi_5^2 / (\chi_3 \chi_7) < 25 / 21`, & `[CommRing R]` Log-Convexity Exclusion):**
   - `muon_anchored_tau_hecke_chain_cleared` proves over `[CommRing R]` (`q \cdot q^{-1} = 1`) that combining the cleared figure-eight muon relation $(1 - q^{-1})^2 m_\mu = \mathrm{Vol}(4_1) m_e$ with a dimensionless Hecke-energy factor $d_F m_\tau = n_F m_\mu$ telescopes identically to $d_F (1 - q^{-1})^2 m_\tau = n_F \mathrm{Vol}(4_1) m_e$ and $d_F (q - 1)^2 m_\tau = q^2 n_F \mathrm{Vol}(4_1) m_e$, with scale-homogeneous residual $d_F (c m_\tau) - n_F (c m_\mu) = c(d_F m_\tau - n_F m_\mu)$.
   - `h2_lepton_bend_strip_and_chebyshev_exact` and `h2_lepton_character_bend_lt_25_over_21` prove that the odd-torus $H_2(q)$ characters $\chi_n = q^n - q^{-n}$ ($n = 3, 5, 7$) satisfy the exact Chebyshev recurrence $\chi_7 - (q^2 + q^{-2})\chi_5 + \chi_3 = 0$ and two universal sum-of-squares identities in $h := q - q^{-1}$:
     $$\chi_5^2 - \chi_3 \chi_7 = (q^2 - q^{-2})^2 > 0, \qquad 25 \chi_3 \chi_7 - 21 \chi_5^2 = h^4\bigl(4 h^6 + 40 h^4 + 140 h^2 + 175\bigr) > 0,$$
     trapping the bare $H_2(q)$ character bend strictly inside $1 < \chi_5^2 / (\chi_3 \chi_7) < 25/21 \approx 1.190476\dots$ for **every** $q(x) > 1$ (`1.174227833309...` at benchmark $q_0$, versus empirical charged-lepton bend $m_\mu^2/(m_e m_\tau) \approx 12.2952$).
   - `two_mode_log_convexity_commring_exclusion` lifts positive two-mode geometric log-convexity from fields to arbitrary strict ordered commutative rings via the exact Lagrange square $x(w) x(w + 4) - x(w + 2)^2 = c d g^w u^w (g^2 - u^2)^2 \ge 0$. Across the pre-declared corpus $F_\tau$ vocabulary (`m_tau_hecke_energy_route.py`), no candidate reaches within $12\%$ of CODATA $m_\tau/m_\mu = 16.8170$ (closest: $(\chi_7/\chi_5)/\hbar_{q_0} = 14.742074\dots$, $12.3383\%$ away), keeping `TauHeckeEnergyFactorPremise` at zero instances (`selected = "none"`).

2. **`qou-pgzo` (Two-Strand `T(2, 7)` vs `T(2, 8)` vs `4_1` Dichotomy & Quartic / Level-Selection Underdetermination):**
   - `two_strand_t27_t28_and_fig8_dichotomy` proves that $T(2,7)$ ($1$-component knot, $\chi = -5$) and $T(2,8)$ ($2$-component link, $\chi = -6$, $\mathrm{lk} = 4$) share canonical Seifert genus $g = 3$, and across $\{T(2,6), T(2,7), T(2,8), 4_1\}$ zero candidates satisfy both the $2$-component boson rule and $\mathrm{lk} = 0$ mirror self-conjugacy.
   - `higgs_quartic_and_trace_ratio_underdetermined` proves over `[CommRing R]` / `[IsStrictOrderedRing R]` that tree-level $(g_2^2 + g_1^2) m_W^2 = g_2^2 m_Z^2$ is completely independent of the quartic self-coupling $\lambda$, while $g_2^2 m_H^2 = 8 \lambda m_W^2$ separates $2 \lambda_1 v^2 < 2 \lambda_2 v^2$ strictly for any $\lambda_1 < \lambda_2$ at identical $(m_W^2, m_Z^2)$. Moreover, the $T(2,8)/T(2,4)$ trace-polynomial ratio $P_4(h)/P_2(h) = (2 + 5 h^2 + h^4)/(2 + h^2)$ satisfies $2 P_4(h) - 2 P_2(h) = h^2(4 + h^2) > 0$ and evaluates to $1.0864777266\dots = O(1)$ at $q_0$, proving that any un-derived scalar multiplier $c_{\mathcal{B}}$ or unselected Reshetikhin–Turaev level $k$ would constitute a forbidden fit (`HiggsT28LevelSelectionPremise`, `0` instances, `selected = "none"`).

3. **`qou-hjs8` (Stage-`T2` `R[i]` Proof of `\delta_{\mathrm{CP}}` Phase Invariance & Separation from Bar-Even `e^+/e^-` Mass Equality):**
   - `crossing_discriminant_gauss_phase_invariant` constructs `GaussPair R` ($R[i]$ over `[CommRing R]`, zero `ℝ`/`ℂ` imports) and proves that for *any* radial modulus $r \cdot r^{-1} = 1$ and *any* unit-circle phase rotation $u = (c, s)$ with $c^2 + s^2 = 1$, $q_\theta = (r c, r s)$ and $q_\theta^{-1} = (r^{-1} c, -r^{-1} s)$ satisfy $q_\theta \cdot q_\theta^{-1} = (1, 0)$, positive-braid squared moduli $|n q_\theta|^2 = (n r)^2$ and $|-n q_\theta^{-1}|^2 = (n r^{-1})^2$ as well as cleared discriminant $(r^2 + 1)(n r - n r^{-1}) = (r^2 - 1)(n r + n r^{-1})$ are **identically independent of $(c, s)$**, and even on a general mixed-sign $(n_+, n_-)$ braid the squared-modulus asymmetry
     $$|S_c(H)|^2 - |S_c(H^\sigma)|^2 = (n_+^2 - n_-^2)(r^2 - r^{-2})$$
     cancels $(c, s)$ identically. At benchmark $q_0$, $\delta_{\mathrm{CP}} = (q_0^2 - 1)/(q_0^2 + 1) = \tanh(\ln q_0) = 0.103963710052410145676652858536\dots$, which exceeds `observations/cp-violation-evidence.md`'s $\tanh(\ln q_0)\cdot \alpha_{\mathrm{EM}} \approx 7.5866 \times 10^{-4}$ by the exact factor $1/\alpha_{\mathrm{EM}} \approx 137.036$.
   - `topological_mass_equality_iff_rho_bar_even` proves $m_+ = m_- \iff \rho(q) = \rho(q^{-1})$ when the geometric prefactor $m_e \mathrm{Vol}(K)/\hbar_q^2$ is mirror-invariant, demonstrating that $e^+/e^-$ mass equality is governed by bar-evenness of $\rho$ rather than $O(\theta_{\mathrm{res}}^2)$ suppression of $\delta_{\mathrm{CP}}$ (`BarEvenMassFactorAndCpReadingPremise`, `0` instances, `selected = "none"`).

---

## 2. Exact Stage-`T2` Identities & 85-dps Witness Measurements

### 2.1 `qou-se9w` & `qou-pvu4`: `H_2(q_0)` Character Ladder, Universal Bend Strip, & Pre-Declared $F_\tau$ Candidates

| Quantity / Pre-Declared Arm | Algebraic Expression | Value at Local Patch Benchmark $q_0$ (First 30 Digits Shown; Full 85 Digits in Witness) | Comparison / Status |
|---|---|---|---|
| Model muon ratio $\mathrm{Vol}(4_1)/\hbar_{q_0}^2$ | $\mathrm{Vol}(4_1)/(1 - q_0^{-1})^2$ | `206.768326370673890289609586410` | CODATA `206.7682827` |
| $\chi_3(q_0)$ (`T(2,3)` trefoil) | $q_0^3 - q_0^{-3}$ | `0.636318129401951513925371248814` | $> 0$ |
| $\chi_5(q_0)$ (`T(2,5)` cinquefoil) | $q_0^5 - q_0^{-5}$ | `1.09138701286492971705513224912` | $> \chi_3$ |
| $\chi_7(q_0)$ (`T(2,7)` septafoil) | $q_0^7 - q_0^{-7}$ | `1.59415628470186879760224565011` | $> \chi_5$ |
| $H_2$ character bend $\chi_5^2/(\chi_3 \chi_7)$ | $(q_0^5 - q_0^{-5})^2 / ((q_0^3 - q_0^{-3})(q_0^7 - q_0^{-7}))$ | `1.17422783330915632284718964183` | Trapped in $(1, 25/21 \approx 1.190476)$ vs empirical `12.2952` |
| Candidate `chi7/chi5 = [7]_q/[5]_q` | $(q_0^7 - q_0^{-7})/(q_0^5 - q_0^{-5})$ | `1.46067001522874261089294838544` | `91.3143%` from CODATA `16.8170` |
| Candidate `(chi7/chi5) / hbar_q` | $(\chi_7/\chi_5)/(1 - q_0^{-1})$ | `14.7420742549137966273829467540` | `12.3383%` from CODATA `16.8170` (honest negative) |
| Candidate `(V_S(7)/V_S(5))^2 / hbar_q` | $(25/21)^2 / (1 - q_0^{-1})$ | `14.3036840364941119488434954020` | `14.9451%` from CODATA `16.8170` |
| Candidate `(chi7/chi5)(V_S(7)/V_S(5))^2 / hbar_q` | $(\chi_7/\chi_5)(25/21)^2/(1 - q_0^{-1})$ | `20.8929623794129770796243576445` | `24.2372%` from CODATA `16.8170` |

### 2.2 `qou-pgzo`: Carrier Topology & Trace-Polynomial Ratios at Benchmark $q_0$

| Carrier / Observable | Components $c$ | Seifert Genus $g$ | Linking $\mathrm{lk}$ | Boson ($c=2$) & Self-Conjugate ($\mathrm{lk}=0$) Verdict / 85-dps Value |
|---|---|---|---|---|
| $T(2,6)$ ($Z$ link candidate) | `2` | `2` ($\chi = -4$) | `3` | Fails self-conjugacy ($-3 \neq 3$) |
| $T(2,7)$ (2-strand knot) | `1` | `3` ($\chi = -5$) | `0` | Fails 2-component boson rule ($1 \neq 2$) |
| $T(2,8)$ (Higgs link candidate) | `2` | `3` ($\chi = -6$) | `4` | Passes $c=2$, fails self-conjugacy ($-4 \neq 4$); $\mathrm{Vol}_{\mathrm{hyp}} = 0$ |
| $4_1$ (figure-eight knot) | `1` | `1` ($\chi = -1$) | `0` | Passes amphichiral $\mathrm{lk}=0$, fails 2-component rule ($1 \neq 2$) |
| $P_4(h_0) / P_2(h_0)$ | — | — | — | `1.08647772662063810912464955667` ($O(1)$, requires level/quartic principle) |
| $\tfrac{6}{5}(1 - 2 G h_0^4)$ | — | — | — | `1.19580070224633224887051361684` (unwired ratio diagnostic, `selected = "none"`) |

### 2.3 `qou-hjs8`: Exact Phase-Rotation Invariance Across Five Rational Pythagorean Angles

| Test Quantity | Stage-`T2` `GaussPair R` Value | 85-dps Benchmark $q_0$ Measurement | Verdict |
|---|---|---|---|
| Positive-braid $\delta_{\mathrm{CP}}(q_0 \cdot u)$ ($n \in \{1,3,5,7\}$, 5 angles $c^2+s^2=1$) | $(r^2 - 1)/(r^2 + 1)$ ($\equiv \tanh\ln r$) | `0.103963710052410145676652858536` | Max phase residual `2.25e-95` ($\partial_\theta \delta_{\mathrm{CP}} \equiv 0$) |
| Mixed-braid $|S_c(H)|^2 - |S_c(H^\sigma)|^2$ across 5 angles | $(n_+^2 - n_-^2)(r^2 - r^{-2})$ | `0.0` at amphichiral $(2,2)$, exact across $(3,0),(2,1),(1,2)$ | Max phase residual `< 1e-94` |
| `cp-violation-evidence.md` line 27 expression $\tanh(\ln q_0)\cdot \alpha_{\mathrm{EM}}$ | $\delta_{\mathrm{CP}}(q_0) \cdot \alpha_{\mathrm{EM}}$ | `0.00075866` (6 sig figs) vs theorem `0.103964` | Differs by $1/\alpha_{\mathrm{EM}} = 137.036$ |
| Topological mass split $(m_+ - m_-)/(m_+ + m_-)$ for bar-even $\rho$ | $(\rho(q) - \rho(q^{-1}))/(\rho(q) + \rho(q^{-1}))$ | `0.0` | Governed by $\rho(q) = \rho(q^{-1})$, not $\theta_{\mathrm{res}}^2$ |

---

## 3. Literature Checked

1. **D. Rolfsen (1976),** *Knots and Links,* Publish or Perish, §5.D & Appendix C — linking numbers, Seifert genera of $T(2,n)$ torus knots/links, and amphichirality of the figure-eight knot $4_1$ used in Section 2.
2. **W. P. Thurston (1980),** *The Geometry and Topology of Three-Manifolds,* Princeton lecture notes, Ch. 5–6 — zero hyperbolic volume of Seifert-fibred torus-link complements $S^3 \setminus T(2,n)$ and mirror-invariance $\mathrm{Vol}(K^\sigma) = \mathrm{Vol}(K)$ used in Sections 2 and 3.
3. **V. F. R. Jones (1987),** *"Hecke algebra representations of braid groups and link polynomials,"* Ann. of Math. **126**, 335–388 — two-strand $H_2(q)$ character $\chi_{(2,1)}(\sigma_1^n) = q^n - q^{-n}$ and Markov trace structure underlying the universal $(1, 25/21)$ bend strip in Section 1.
4. **N. Reshetikhin and V. G. Turaev (1991),** *"Invariants of $3$-manifolds via link polynomials and quantum groups,"* Invent. Math. **103**, 547–597 — level-$k$ root-of-unity evaluation needed to extract non-trivial 3-manifold invariants on $\mathrm{Vol}_{\mathrm{hyp}} = 0$ torus-link carriers (`qou-pgzo`).
5. **R. L. Graham, D. E. Knuth, and O. Patashnik (1994),** *Concrete Mathematics,* 2nd ed., Addison-Wesley, §6.6 — Chebyshev/Fibonacci trace-polynomial coefficients $2 P_m(h) = \sum_{j=0}^m \binom{m+j}{2j} h^{2j}$ evaluated for $m = 2, 4$ in Section 2.

---

## 4. Framed Owner Decisions

Three governance choices are surfaced by these Stage-`T2` proofs (`selected = "none"` throughout; zero manuscript or `ACCURACY.md` files are modified in this branch).

### Decision A — Next structural attack on `m_\tau` (`qou-se9w`, `qou-pvu4`)

A decision is needed on whether to keep `m_\tau` explicitly open as a derived higher-strand / binding-subtracted gap (`TauHeckeEnergyFactorPremise`) while focusing active research on 3-strand `K5`/`K7` tower dynamics (`qou-dsmi`), or spend further compute sweeping 2-strand $H_2(q)$ factor combinations.

- **Option A1 (Recommended — Judgement): Close out the 2-strand $H_2(q)$ factor search negatively and route `m_\tau` research exclusively through 3-strand ($H_3(q)$ and tower) `K5`/`K7` dynamics (`selected = "none"`).**
  - **What it means:** Record `h2_lepton_character_bend_lt_25_over_21` ($1 < \chi_5^2/(\chi_3\chi_7) < 25/21$) and `two_mode_log_convexity_commring_exclusion` as final no-go theorems on 2-strand $H_2(q)$ linear/additive readouts, and require any future $F_\tau = m_\tau/m_\mu$ derivation (`TauHeckeEnergyFactorPremise`) to come from `strandRank >= 3` (`K5`/`K7` in `qou-dsmi` or Nahm-tower branching).
  - **What it costs:** Zero file changes to `ACCURACY.md`; prevents wasted search cycles on 2-strand factor combinations.
  - **What it risks:** Leaves `m_\tau` unpredicted in `ACCURACY.md` until a genuine 3-strand/tower operator is derived; `100%` reversible when such an operator lands.
  - **What it commits to:** Treating any near-hit built by multiplying ad-hoc powers of $\chi_7/\chi_5$, $V_S(T(2,n))$, and $\hbar_q$ without a derived operator as forbidden numerology under `NO FITTING, EXCEPT CAL-1/2/3`.

- **Option A2: Introduce a named lepton binding-subtraction ansatz $m_\tau = c_1 m_\mu F - c_2 m_e$ analogous to the nucleon $-6 m_e$ subtraction.**
  - **What it means:** Postulate integer coefficients $(c_1, c_2)$ alongside a 2-strand Hecke factor $F$ to match $m_\tau/m_e = 3477.23$.
  - **What it costs:** One exploratory script, plus `+1` `N`-table premise if wired.
  - **What it risks:** High risk of integer-lattice post-hoc selection (`CAL-4` violation) unless $(c_1, c_2)$ are forced independently by strand/crossing counting before evaluating $m_\tau$.
  - **What it commits to:** Carrying an un-derived subtraction rule against `Milestone qou-nt00`.

- **Default (No-Op):** `TauHeckeEnergyFactorPremise` stays zero-instance (`selected = "none"`), `m_\tau` remains marked open in the 26-parameter SM synopsis, and `ACCURACY.md` is unchanged.
- **Blast radius in physics-and-paper terms:** Governs only the open $m_\tau$ entry of `intro-sm-26-parameters.md` and `rem:m-tau-knot-prediction`; zero existing predicted rows in `ACCURACY.md` depend on $m_\tau$.
- **Recommendation (Judgement):** Take **Option A1**, because the $(1, 25/21)$ bend theorem mathematically rules out bare 2-strand $H_2(q)$ character ladders.

### Decision B — Higgs carrier & mass-map status (`qou-pgzo`)

A decision is needed on how `higgs-t28.md` and `intro-sm-26-parameters.md` should present $m_H$ given that neither $T(2,8)$ nor $4_1$ passes both the 2-component boson rule and $\mathrm{lk} = 0$ self-conjugacy, and $g_2^2 m_H^2 = 8 \lambda m_W^2$ requires a derived quartic $\lambda$ or Reshetikhin–Turaev level principle (`HiggsT28LevelSelectionPremise`).

- **Option B1 (Recommended — Judgement): Keep both `4_1` (mass mechanism) and `T(2,8)` (boson link) open at the carrier level while classifying $m_H$ as open pending `HiggsT28LevelSelectionPremise` (`selected = "none"`).**
  - **What it means:** Preserve the owner's 2026-12-04 ruling keeping $4_1$ and $T(2,8)$ open, retire any lingering prose reference to an un-derived multiplier $c_{\mathcal{B}}$ in `higgs-t28.md` on a dedicated prose-cleanup card, and keep $m_H$ unwired in `ACCURACY.md` until a level/quartic derivation lands.
  - **What it costs:** Zero witness churn; optional `~15`-line prose cleanup in `higgs-t28.md` if approved.
  - **What it risks:** Leaves $m_H$ among the open SM parameters rather than claiming a $\sim 0.5\%$ constructed formula (`HiggsCategoricalMassFormula.lean`) as derived.
  - **What it commits to:** Enforcing `NO FITTING, EXCEPT CAL-1/2/3` on the scalar quartic sector.

- **Option B2: Promote the constructed ratio $m_H = m_W (P_4(h_0)/P_2(h_0))\tfrac{6}{5}(1 - 2 G h_0^4)$ as a named Reading (`N`-table premise).**
  - **What it means:** Add an `N`-table premise asserting the $|S_3|/|\mathrm{partitions}(4)| = 6/5$ and Borromean $2 G h_0^4$ correction factors prior to categorical proof.
  - **What it costs:** Adds `+1` `N`-table row (against `Milestone qou-nt00`) and still depends on $m_W$.
  - **What it risks:** Referee pushback on an un-derived $6/5$ prefactor (`PR #1154` negative on direct categorical match).
  - **What it commits to:** Defending a constructed formula before its Reshetikhin–Turaev level derivation exists.

- **Default (No-Op):** `HiggsT28LevelSelectionPremise` remains zero-instance (`selected = "none"`), and both `4_1` and `T(2,8)` remain recorded as open per the 2026-12-04 ruling.
- **Blast radius in physics-and-paper terms:** Affects only `higgs-t28.md` and the $m_H$ row of `intro-sm-26-parameters.md`; zero downstream nuclear or hadronic witnesses read $m_H$.
- **Recommendation (Judgement):** Take **Option B1**.

### Decision C — Reconciling the two `\theta_{\mathrm{res}}` prose blocks (`qou-hjs8`)

`crossing_discriminant_gauss_phase_invariant` confirms over `[CommRing R]` that $\delta_{\mathrm{CP}} = (r^2 - 1)/(r^2 + 1)$ has zero $\theta$-dependence, while two `observations/` blocks (`cosmological-chirality-flip.md` and `cp-violation-evidence.md` lines 18–27) still attribute $\delta_{\mathrm{CP}}$ to a complex phase $\theta_{\mathrm{res}}$ and quote $\tanh(\ln q_0)\cdot \alpha_{\mathrm{EM}} \sim 10^{-3}$ for kaons (off by $1/\alpha_{\mathrm{EM}} = 137.036\times$ from $\delta_{\mathrm{CP}}(q_0) = 0.103964$), and `complex-chirality-rotation.md` conflates $\delta_{\mathrm{CP}}$ with $e^+/e^-$ mass equality (which actually rests on bar-even $\rho(q) = \rho(q^{-1})$).

- **Option C1 (Recommended — Judgement): Author a targeted `observations/` prose correction replacing the refuted $\theta_{\mathrm{res}}^2$ claims with the proved modulus-inversion identity $\delta_{\mathrm{CP}} = (q^2 - 1)/(q^2 + 1)$ and attributing $e^+/e^-$ mass equality to bar-even $\rho$ (conditional on proving $\rho$ bar-even).**
  - **What it means:** Update `observations/cp-violation-evidence.md`, `observations/cosmological-chirality-flip.md`, and `complex-chirality-rotation.md` on a dedicated prose PR so they no longer claim $\delta_{\mathrm{CP}} \sim O(\theta_{\mathrm{res}}^2)$ or the $1/\alpha_{\mathrm{EM}}$-mismatched kaon estimate, instead citing `crossing_discriminant_gauss_phase_invariant` and `topological_mass_equality_iff_rho_bar_even`.
  - **What it costs:** One focused `~40`-line content-block PR (`3` `.md` files + `.jsonld` KG refresh).
  - **What it risks:** Drops the informal $\sim 10^{-3}$ kaon heuristic in `cp-violation-evidence.md` line 27 in favour of honest mathematical consistency across the paper.
  - **What it commits to:** Separating crossing-energy modulus asymmetry ($\tanh\ln q$) from genuine CKM/baryogenesis CP violation and from bar-even particle/antiparticle mass equality.

- **Option C2: Replace `def:crossing-energy`'s modulus discriminant in `cp-violation-evidence.md` by a genuinely phase-sensitive observable (such as the spectral imaginary part $\sin(6\theta)/r^6$ of `conj:cp-violation-spectral-form`).**
  - **What it means:** Redefine $\delta_{\mathrm{CP}}$ as a non-modulus phase functional on `R[i]` rather than $(|S_c(T)| - |S_c(T^\sigma)|)/(|S_c(T)| + |S_c(T^\sigma)|)$, and derive a physical mechanism fixing $\theta_{\mathrm{res}} \neq 0$.
  - **What it costs:** Requires a new derivation of $\theta_{\mathrm{res}}$ plus rewriting both `complex-chirality-rotation` and `cp-violation-evidence`.
  - **What it risks:** Introduces an un-derived phase parameter $\theta_{\mathrm{res}}$ unless forced by CAL-1/2/3.
  - **What it commits to:** Building a complex-$q$ extension of the substrate with derived non-zero phase.

- **Default (No-Op):** No content block is edited in this branch; `BarEvenMassFactorAndCpReadingPremise` stays zero-instance (`selected = "none"`), and the three blocks remain flagged by bean `qou-hjs8` until the author selects Reading C1 or C2.
- **Blast radius in physics-and-paper terms:** Scoped strictly to `observations/cp-violation-evidence.md`, `observations/cosmological-chirality-flip.md`, and `complex-chirality-rotation.md` (narrative interpretation blocks; zero `ACCURACY.md` scorecard rows read $\theta_{\mathrm{res}}$).
- **Recommendation (Judgement):** Take **Option C1**, eliminating an internal contradiction between proved Lean theorems and two `observations/` narrative paragraphs without introducing any new parameter.
