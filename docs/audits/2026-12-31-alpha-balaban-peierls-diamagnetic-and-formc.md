# Audit: Balaban Multiscale Block-Spin Contraction, Peierls Polymer Cluster Criterion, Fan–Hoffman Scalar Diamagnetic Collapse & Form C Bloch-`B₃(ℂ)` Orientation Lock (`qou-afb4` Phase 3)

**Date:** 2026-12-31  
**Lean modules (pure Stage-`T2`, zero `T3`/`T4`, locally compiled on Lean `v4.35.0` with `-DautoImplicit=false -DwarningAsError=true`, `0` errors, `0` warnings, `lean-best-practices-lint --fail-on minor` `0/0/0`, `pt=stage 2`, `sx=[]`):**
1. [`BalabanMultiscalePeierlsAndDiamagneticBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BalabanMultiscalePeierlsAndDiamagneticBridge.lean) (`10` declarations: `9` theorems + `1` def)
2. [`FormCTwoLoopBlochOrientationLock.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/FormCTwoLoopBlochOrientationLock.lean) (`8` declarations: `7` theorems + `1` def)

**Witness producer:** [`alpha_em_balaban_peierls_diamagnetic_and_formc_probe.py`](../../computations/alpha/alpha_em_balaban_peierls_diamagnetic_and_formc_probe.py) (`nonexact-compute-audit {}`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`)  
**Witness:** [`alpha-em-balaban-peierls-diamagnetic-and-formc.witness.json`](../../computations/alpha/alpha-em-balaban-peierls-diamagnetic-and-formc.witness.json) (Strict 2-step dual 90-dps FLINT `arb` + 94-dps `libmpdec`/`mpmath` + exact `SymPy`, `82`-dps serialized output, `< 10^{-80}` inter-engine agreement and certified FLINT `arb` ball radii, `0` raw JSON floats, `commitSha == scriptCommitSha`)

---

## 1. Exact Algebraic & Analytic Breakthroughs

### 1A. Fan–Hoffman + Kato–Simon Lattice Scalar Diamagnetic Trace Collapse (`BalabanMultiscalePeierlsAndDiamagneticBridge.lean` §1)
For the Euclidean $A_4^*$ Wilson–Dirac operator $D(A) = \Delta_F I - \sum_{\mu=1}^5 \big(P_{-\mu} U_\mu T_{+\mu} + P_{+\mu} U_\mu^\dagger T_{-\mu}\big)$ with chiral projectors $P_{-\mu} + P_{+\mu} = I_4$:
1. **Exact spin cancellation (`hermitian_part_wilson_dirac_spin_cancellation`):** Taking the Hermitian part cancels all Dirac matrices identically, leaving the spin-trivial covariant scalar Laplacian $\mathrm{Re}\, D(A) = H(A) \otimes I_4$, where $H(A) = \Delta_F I_V - X(A)$ and $X(A) = \frac{1}{2}\sum_{\mu=1}^5 (U_\mu T_{+\mu} + U_\mu^\dagger T_{-\mu})$ satisfies $\|X(A)\|_{\mathrm{op}} \le 5 < \Delta_F = 5.16505$.
2. **Fan–Hoffman singular-value bound (`fan_hoffman_inverse_power_monotone`):** By the Fan–Hoffman theorem (1955), $\Delta_{\mathrm{gap}} \le \lambda_k^{\uparrow}(H(A)) \le \sigma_k^{\uparrow}(D(A))$ for every $k = 1, \dots, 4V$, giving $\frac{1}{4V}\mathrm{Tr}(|D(A)|^{-2p}) \le \frac{1}{V}\mathrm{Tr}(H(A)^{-2p})$ for all $p \in \{1, 2, 3\}$.
3. **Kato–Simon closed-walk diamagnetic domination (`diamagnetic_closed_walk_termwise_domination`):** Expanding $H(A)^{-2p} = \Delta_F^{-2p} \sum_{n=0}^{\infty} \binom{n+2p-1}{2p-1} \Delta_F^{-n} X(A)^n$ and applying $\mathrm{Re}(\prod_{e \in \gamma} (\pm U_e)) \le 1$ termwise to every closed walk $\gamma$ of length $n$ proves **deterministically for EVERY gauge field $A \in \mathbb{R}^{5V}$ and EVERY $L \le \infty$** (ZERO small-field assumption, ZERO probability theory, ZERO $\ln V$):
   $$\frac{1}{4V}\mathrm{Tr}\!\left(|D(A)|^{-2p}\right) \;\le\; \frac{1}{V}\mathrm{Tr}\!\left(H_{\mathrm{per}}(0)^{-2p}\right) \;=\; I_{2p}^{\mathrm{sc}}(L).$$
4. **Quantitative impact (`diamagnetic_cap_collapse_lifts_layer_cake`):**
   - Slashes the deterministic all-field tail cap $C_2^{\mathrm{sup}}$ by **`54,841.5×`** at $L = 32 \to \infty$ (`26,202.4 → 0.4778`), **`54,247×`** on $24^4$ (`0.4830`), **`41,510×`** on $16^4$ (`0.6312`), **`4,778×`** on $8^4$ (`5.4838`), and **`327.6×`** on $4^4$ (`79.991`).
   - **Alone (zero probability theory)** lifts the volume-independent $L \to \infty$ unconditional threshold to **`t_diamag(32^4 → ∞) = 0.0052746`** (**`54,841.5×`** sharper than the same-formula uniform-$R_\infty^6$ bound, **`124,800×`** vs PR `#21784`'s `4.226 × 10^{-8}`, and **`1.48×` higher** than PR `#22167`'s entire Huang–Tropp plateau `0.003573`!).
   - Combined with **volume-independent Ky Fan + Huang–Tropp + Fan–Hoffman Hölder** (`ky_fan_holder_diamagnetic_tail_domination`), lifts the thermodynamic plateau further to **`t_uncond_HT_diamag(32^4 → ∞) = 0.0054191`** (**`1.517×`** over PR `#22167`, **`56,343.8×`** over same-formula uniform-$R_\infty^6$, **`128,233×`** over PR `#21784`), cutting the remaining infinite-volume gap from `25.7×` down to **`16.92×`**.

### 1B. Exact `rho_M`-Dependent Landau Ward-Takahashi + Balaban Block-Spin Contraction & Kotecký–Preiss Peierls Criterion (`§2`)
1. **Exact `rho_M`-dependent Landau Ward-Takahashi + Fan–Hoffman Diamagnetic Layer Cake:** Replacing PR `#22167`'s conservative `(alpha_M / rho_M)^2` scaling and `23,000` tail cap by the exact Landau Ward-Takahashi variance (exact 9-FFT on $4^4, 8^4$, exact 1-FFT Feynman filtering + exact Landau on survivor $S_4 \times \mathbb{Z}_2$ orbits on $16^4, 24^4$) and the deterministic diamagnetic cap `C_2^{diamag}(L)` lifts every finite-$L$ unconditional all-field threshold:
   - **$4^4$ AP:** **`t_*^uncond = 0.1304755` (`1.4228× t_phys`, `ratio@t_phys = 0.52856` — `47.1%` unconditional margin)**
   - **$8^4$ AP:** **`t_*^uncond = 0.0533517` (`58.18%` of $t_{\mathrm{phys}}$, `ratio@t_phys = 10.462` — `13.1×` tighter at $t_{\mathrm{phys}}$ than PR `#22167`'s `137.4`)**
   - **$16^4$ AP:** **`t_*^uncond = 0.0230075` (`25.09%` of $t_{\mathrm{phys}}$, `ratio@t_phys = 22.969` vs `#22167`'s `948,773` — `41,306×` tighter)**
   - **$24^4$ AP:** **`t_*^uncond = 0.0158550` (`17.29%` of $t_{\mathrm{phys}}$, `ratio@t_phys = 17.576` vs `#22167`'s `952,228` — `54,178×` tighter)**
2. **Exact Balaban `2 × 2` Block-Spin Schur Contraction (`balaban_schur_contraction_factor_strictly_improves`, `balaban_multiscale_geometric_contraction`):** At cutoff $\Lambda = 3/2$ across $8^4$ and $16^4$, the UV block contraction remains strictly volume-independent (`y_UU(t_phys) = 0.09579` on $8^4$, `0.10009` on $16^4$, both `<< 1`), and Schur elimination cuts the effective IR perturbation `y_eff = y_II + y_IU^2 / (1 - y_UU)` by **`2.566×` (`8^4`) and `1.897×` (`16^4`)** below single-scale `y_full`.
3. **Exact Kotecký–Preiss (1986) Peierls Polymer Cluster Criterion (`kotecky_preiss_peierls_cluster_criterion`):** Across all 6 dyadic photon shells $j = 0, \dots, 5$ on $24^4$ at $t = t_{\mathrm{phys}}$ and $M = 1/2$ (with $A_4^*$ coordination number $z = 10$ and $a = 1$), the Peierls cluster convergence margin satisfies **`max_j (10 · e · p_j) = 6.9707 × 10^{-10} << 1`** (peaking on UV shell `j = 1`, down to `~10^{-381}` on IR shell `j = 5`).

### 1C. Form C Two-Loop Bloch-`B₃(ℂ)` Orientation & Sign Lock (`FormCTwoLoopBlochOrientationLock.lean`, `conj:alpha-em-two-loop-bloch-schwinger`)
1. **Noncommutative Bar-Odd Orientation Lock (`hecke_barOdd_skein_scalar_and_involution`, `barOdd_two_position_orientation_lock`):** Proves over any noncommutative `[Ring A]` that the four-history bar-odd skein join at ANY two strand positions `(σ, τ)` on an `EmFermionLoop` factors identically as `-((σ - σinv)(τ - τinv)) = -(h^2)` (matching `EmPhotonJoinRules.barOdd_eq`), locking the exact negative two-loop screening orientation independently of strand placement or tadpole moments.
2. **Sign Dichotomy & All-Loop Parity (`barOdd_vs_barEven_sign_and_gap_dichotomy`, `barOdd_all_loop_alternating_sign_lock`):** Proves `-h^2 < 0 < 4 + h^2` separated by `4 + 2 h^2 > 4` and strict parity alternation `(-h^2)^{2m+1} < 0 < (-h^2)^{2m}` at all loop orders.
3. **Cleared Form-C Decomposition & Screening Window (`formC_two_loop_cleared_decomposition_and_screening_window`, `bloch_b3_termwise_factorization_and_positivity`, `formC_bloch_b3_analytic_bridge_quarantine`):**
   - Proves termwise strict positivity `1 - lam^{n+1} = (1 - lam) · geomSum lam (n+1) > 0` for `0 < lam = q^{-2} < 1`.
   - Proves `64 π^2 (c_2 - H h^2) = (q + u)(Δ_{B_3} - 8 π h^2)`, isolating the exact screening window `Δ_{B_3} < 8 π h^2`.
   - Dual 90/94-dps verification (`82`-dps output, `< 5 × 10^{-85}` inter-engine agreement and FLINT ball radii) at both proton and muon `q_0` anchors certifies **`Δ_{B_3}(q_0) = 0.2757369`** and **`Δ_{B_3}(q_0) / (8 π h^2) = 0.251022 < 1`** (preserving the net screening sign `c_2 - H h^2 < 0` with a `74.9%` margin).
   - **Honest Quarantine (`fake_retirements = 0`):** `conj:alpha-em-two-loop-bloch-schwinger` is NOT prematurely retired; its single remaining open hypothesis — that the analytic two-loop Bring-surface period measure produces `64 π^2 c_2 = (q + u) Δ_{B_3}(q)` — is cleanly isolated in `formC_bloch_b3_analytic_bridge_quarantine`.

---

## 2. Honest Epistemic Accounting (`fake_retirements = 0`)

- **Closed unconditionally on $4^4$ AP** (`t_*^uncond = 0.1304755 = 1.4228× t_phys`, `47.1%` margin at $t_{\mathrm{phys}}$), and pushed substantially upward across $8^4$ (`58.18%`), $16^4$ (`25.09%`), $24^4$ (`17.29%`), and $L \to \infty$ (`0.0054191`, `1.517×` over PR `#22167` and `56,344×` over same-formula uniform-$R_\infty^6$ / `128,233×` over PR `#21784`).
- **Remaining infinite-volume gap (`qou-afb4` stays open at $L \to \infty$):** A **`16.92×`** volume-independent gap remains between `t_ht_diamag(∞) = 0.0054191` and `t_phys = 0.0917012` because Fan–Hoffman discards the anti-Hermitian Dirac kinetic term $K(A)$ (`I_6^{sc}(∞) = 0.7795` vs Dirac `I_6(∞) = 0.0254`). Bridging that final `16.92×` factor at $L \to \infty$ requires a full gauge-covariant multi-step Balaban RG induction preserving the linear Dirac dispersion $|p|$ across IR scales while controlling large-field Peierls polymers via our certified Kotecký–Preiss bounds.
- **Remaining Form C analytic bridge (`conj:alpha-em-two-loop-bloch-schwinger` stays open):** The algebraic orientation/sign lock `-H h^2` and net screening inequality `Δ_{B_3} < 8 π h^2` are formally proved; constructing the explicit Bring-surface two-loop period integral yielding `c_2 = (q + q^{-1}) Δ_{B_3}(q) / (64 π^2)` remains the sole isolated analytic hypothesis.

---

## Literature

- K. Fan and A. J. Hoffman, *Some metric inequalities in the space of matrices*, Proc. Amer. Math. Soc. **6**, 111–116 (1955) — exact singular-value lower bound $\lambda_k^{\uparrow}(\mathrm{Re}\, D) \le \sigma_k^{\uparrow}(D)$ for arbitrary complex matrices.
- T. Kato, *Schrödinger operators with singular potentials*, Israel J. Math. **13**, 135–148 (1972); B. Simon, *Universal diamagnetism of spinless Bose systems*, Phys. Rev. Lett. **36**, 1083–1084 (1976) — Kato–Simon lattice diamagnetic inequality for covariant scalar Laplacians.
- T. Balaban, *Propagators and renormalization transformations for lattice gauge theories. I–II*, Commun. Math. Phys. **95**, 17–40 (1984); **96**, 223–250 (1984); *Large field renormalization I–II*, Commun. Math. Phys. **122**, 175–202, 355–392 (1989) — gauge-covariant block-spin renormalization group and small-field/large-field decomposition.
- R. Kotecký and D. Preiss, *Cluster expansion for abstract polymer models*, Commun. Math. Phys. **103**, 491–498 (1986) — exact polymer cluster convergence criterion $\sum_{\gamma \ni 0} |w(\gamma)| e^{a|\gamma|} \le a$.
- D. Brydges, J. Imbrie, and G. Slade, *Functional integrals for self-avoiding walk*, Probab. Surv. **6**, 34–61 (2009); J. Dimock, *The renormalization group according to Balaban. I–III*, Rev. Math. Phys. **25** (2013), J. Math. Phys. **54** (2013), Ann. Henri Poincaré **15** (2014).
- J. A. Tropp, *An Introduction to Matrix Concentration Inequalities*, Found. Trends Mach. Learn. **8**, 1–230 (2015); D. Huang and J. A. Tropp, *Nonlinear Matrix Concentration via Semigroup Methods*, Electron. J. Probab. **26**, 1–31 (2021).
- D. Zagier, *Polylogarithms, Dedekind zeta functions and the algebraic K-theory of fields*, Arithmetic Algebraic Geometry, Progr. Math. **89**, 391–430 (1991) — weight-3 Bloch group $B_3(\mathbb{C})$ and trilogarithm regulator.
- QOU internal lineage: PR `#9360` (`EmFermionLoopFourTopology.lean`), `EmPhotonJoinRules.lean` (`barOdd_eq`), PR `#21784`, PR `#21839`, PR `#21971`, and PR `#22167` (`MultiscaleBlockSpinAndIRSafeSunsetBridge.lean`).
