# Audit Report — 1D `q`-CLT, Radial `q`-Bessel, & Compact `SU_q(2)` Little `q`-Jacobi Spherical Bridge (`qou-qjbj`, `2026-11-28`)

## Owner Question (`Bean qou-qjbj`)
> *"1D Q-CLT --> related to q-bessel? do we also need q-jaboi anaolgue to enter?"*

## Answer & Mathematical Synthesis

**Yes to both parts**, unified by a three-tier geometric hierarchy proved over arbitrary commutative rings `[CommRing R]` in `folio/quantum-observable-universe/lean/QOU/Core/QCltQBesselAndLittleQJacobiBridge.lean` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0 Real.*`) and verified at 85 dps on the proton pin (`q_0^{(p)} = 1.1099785827513808075916691\dots`) in `computations/probes/qclt_qbessel_little_qjacobi_contraction_probe.py`:

| Geometric Tier | Algebraic / Harmonic Kernel | Domain & Base at Proton Pin | Physical Observables Controlled |
| :--- | :--- | :--- | :--- |
| **1. 1D Strand Chain** | Noncommutative $q$-CLT (`centred_sum_second_moment_commRing`, `QCltCut`) | 1D $A$-step chain; Bożejko–Speicher 4th-moment $(2+q)v^2 > 3v^2$ fails PSD at $q_0 > 1$ (`qGaussian_fourth_moment_kurtosis_and_disk_inversion`) | $A$-linear second moment $\omega(S_n^2) = n v$; forces harmonic series onto bar-inverted disk $p = q_0^{-1} = 0.90091828\dots < 1$, $Q = p^2 = q_0^{-2} = 0.81165375\dots < 1$ |
| **2. Compact $\mathrm{SU}_q(2) / S^2_q$ Sphere** | Little $q$-Jacobi $p_\ell(\zeta; a, b \mid Q)$ (`littleQJacobi_sturm_liouville_all_n`, `OqSU2LittleQJacobiBasis`) | Compact quantum sphere $\zeta \in [0, 1]_Q$, Woronowicz Jackson-$q$-integral Haar state | Angular Peter–Weyl $2L^2 = 2,8,18,32,50,72$; Hopf spinor (`a = Q, b = 1`) Mayer–Jensen magic numbers **`28, 50, 82, 126`**; Pauli $(N - Z)^2$ Fermi-shell isobaric convexity |
| **3. Flat Radial $E_q(2)$ Plane** | Hahn–Exton $J_\nu^{(3)}(w; Q)$ & Jackson $J_\nu^{(1)}(z; Q) \equiv J_\nu^{(2)}(Q^{-1}z; Q^{-1})$ | Koornwinder / KLS (§14.12.13) Inönü–Wigner contraction $\zeta = Q^\ell x^2$, $y := Q^\ell \to 0$ (`littleQJacobi_inonu_wigner_to_qBessel`) | Scale-free Jackson-lattice $p^{\mathbb{Z}}$ Coulomb shape factors $f_{\mathrm{qhankel}}(\ell)$ across $s, p, d$ shells ($\ell = 0, 1, 2$) |

---

## 1. 1D $q$-CLT $\longrightarrow$ Radial $q$-Bessel (`§1` of Lean Module)

1. **`[CommRing R]` Variance Additivity & $q_0 > 1$ Kurtosis Cut:**
   - `centred_sum_second_moment_commRing` generalises `QCltMarkovSecondMoment.tau_S_sq` from `[Field K]` to any `[CommRing R]`, ring `A`, and `R`-linear state $\omega : A \to_R R$: $\omega((\sum_{i<n} X_i)^2) = n \cdot v$.
   - `qGaussian_fourth_moment_kurtosis_and_disk_inversion` proves over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that $(2 + q)v^2 - 3v^2 = (q - 1)v^2 > 0$ for $1 < q, v \ne 0$ (triggering `QCltCut.q_eq_one_of_fourth_limit`), while the bar-inverted base $p = q^{-1}$ satisfies $0 < p < 1$ and $0 < p^2 < 1$.
2. **Isotropic Radial Projection & Base-Inversion Duality:**
   - `radial_projection_centralBinom_bridge` proves $(2k)! = \binom{2k}{k} k! k!$: isotropic circular/spherical averaging ($\binom{2k}{k}/4^k$) strips $\binom{2k}{k}$ from the 1D exponential denominator $(2k)!$, leaving the radial Bessel double-factorial $(k!)^2$ whose $q$-analogue is `qBesselDen a Q k = (Q; Q)_k (a Q; Q)_k`.
   - `hahnExton_and_jackson_cleared_contiguity` and `jackson_first_second_base_inversion_duality` prove over `[CommRing R]` that inverting $(Q, a) \mapsto (Q^{-1}, a^{-1})$ maps Jackson's First-Kind $q$-Bessel on the unit disk $Q = q_0^{-2} < 1$ **identically** term-by-term onto Jackson's Second-Kind $q$-Bessel on the exterior $Q^{-1} = q_0^2 > 1$ (85-dps probe residual: `6.434e-86`).

---

## 2. Why Compact $\mathrm{SU}_q(2)$ Little $q$-Jacobi Must Enter (`§2` of Lean Module)

A 1D $q$-CLT chain (`ChainBindingNoSaturationPeak`) depends only on $A = Z + N$ and cannot see angular shell closures, spin–orbit intruder lowering, or isobaric $(N - Z)^2$ symmetry energy:

1. **All-$n$ Sturm–Liouville Eigenvalue Law & `#10046` Jet Agreement:**
   - `littleQJacobi_sturm_liouville_all_n` proves over **every `[CommRing R]`** and **every $n \in \mathbb{N}$** that any polynomial satisfying the cleared two-term Little $q$-Jacobi recurrence satisfies
     $$\mathcal{L}_{a,b,Q}(P) = (1 - Q^{-n})(1 - a b Q^{n+1})\,X\,P,$$
     instantiated explicitly at $n = 0, 1$ (`littleQJacobi_sturm_liouville_clear01`) and bridged for all $n$ to `#10046`'s `littleQJacobiLambdaJet` in `PowerSeries ℚ` (`littleQJacobi_casimir_eq_lambdaJet`).
   - At 85 dps (`check_1`), Woronowicz Jackson-$q$-integral orthogonality across scalar `(0,0)`, Hopf spinor `(1,0)`, and isospin `(2,1)` sectors holds to `9.497e-82`, matching Koekoek–Lesky–Swarttouw (§14.12.2) analytic norms to `1.408e-78`.
2. **Scalar vs Hopf Spinor Casimir Shift & Magic Numbers:**
   - `hopf_spinor_vs_scalar_casimir_shift` proves $\mu_n(Q, 1; Q) - \mu_n(1, 1; Q) = (1 - Q^{-n}) Q^{n+1} (1 - Q)$, separating Dąbrowski–Sitarz charge-$\pm 1$ Hopf spinor harmonics on $S^2_q$ from scalar zonal modes.
   - `peter_weyl_and_spin_orbit_magic_numbers` proves cumulative $2L^2 = [2, 8, 18, 32, 50, 72]$, 3D oscillator closures $[2, 8, 20, 40, 70, 112]$, and Mayer–Jensen spin–orbit magic numbers **`[28, 50, 82, 126]`**.
3. **Pauli Fermi-Shell $(N - Z)^2$ Isobaric Convexity:**
   - `pauli_fermi_shell_isobaric_convexity` proves `2(E(Z) + E(N)) = c_2(Z + N)^2 + c_2(N - Z)^2 + 2 c_1(Z + N) + 4 c_0`, strictly penalising $N \ne Z$ whenever $c_2 > 0$.

---

## 3. Exact `[CommRing R]` Inönü–Wigner Contraction & 85-dps Measurements (`§3` & Probe)

Under the Koornwinder / Koekoek–Lesky–Swarttouw (§14.12.13) flat-tangent rescaling $\zeta = Q^\ell x^2$ (`y := Q^\ell = p^{2\ell}`), `littleQJacobi_inonu_wigner_to_qBessel` proves over **every `[CommRing R]`** that setting `y = 0` sends the $k$-th cleared Little $q$-Jacobi summand **identically** to the $k$-th cleared Hahn–Exton $q$-Bessel summand $(-1)^k Q^{k(k+1)/2} x^{2k}$ for **all** $a, b \in R$, while `littleQJacobi_rescaled_casimir_contraction` proves $-Q^\ell \mu_\ell(a, b; Q) = (1 - y)(1 - a b Q y) \to 1$.

### 3.1 Inönü–Wigner Geometric Convergence at $Q = p^2 = 0.8116537543657581$ (`z = 0.35`)

| Degree $n$ | $Q^n = q_0^{-2n}$ | Scalar $|p_n(Q^n z^2; 1, 1 \mid Q) - {}_1\phi_1|$ | Ratio $/ Q^n$ | Spinor $|p_n(Q^n z^2; Q, 1 \mid Q) - {}_1\phi_1|$ | Ratio $/ Q^n$ |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `5` | `3.52252e-01` | `4.11311e-01` | `1.16766` | `3.23684e-01` | `0.91890` |
| `15` | `4.37081e-02` | `2.88868e-02` | `0.66090` | `3.32563e-02` | `0.76087` |
| `40` | `2.37046e-04` | `1.37568e-04` | `0.58035` | `1.73924e-04` | `0.73372` |
| `100` | `8.65128e-10` | `5.01691e-10` | `0.57990` | `6.34627e-10` | `0.73357` |

### 3.2 Multi-Shell $\ell = 0, 1, 2$ (`s, p, d`) `qhankel` Coulomb Shape Factors & Benchmark Nuclides

| Nuclide | $(Z, N, A)$ | $N - Z$ | $(N - Z)^2 / A$ | $a_{\mathrm{iso}} = Q^{|N-Z|}$ | $f_{\mathrm{qhankel}}$ ($s$-wave $\ell=0$) | $f_{\mathrm{qhankel}}$ (multi-shell $s, p, d$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `${}^4\mathrm{He}$` | `(2, 2, 4)` | `0` | `0.00000` | `1.000000` | `0.520010562995` | `0.520010562995` |
| `${}^{12}\mathrm{C}$` | `(6, 6, 12)` | `0` | `0.00000` | `1.000000` | `0.520010562995` | `0.509708707055` |
| `${}^{16}\mathrm{O}$` | `(8, 8, 16)` | `0` | `0.00000` | `1.000000` | `0.520010562995` | `0.508818635464` |
| `${}^{40}\mathrm{Ca}$` | `(20, 20, 40)` | `0` | `0.00000` | `1.000000` | `0.520010562995` | `0.501911177406` |
| `${}^{56}\mathrm{Fe}$` | `(26, 30, 56)` | `4` | `0.28571` | `0.433993` | `0.520010562995` | `0.502851064898` |
| `${}^{208}\mathrm{Pb}$` | `(82, 126, 208)` | `44` | `9.30769` | `0.000103` | `0.520010562995` | `0.500045937436` |

- Pure-shell `qhankel` shape factors (`p = 1/q_0`, full Jackson lattice): $\ell = 0$ ($s$): **`0.520010562994850862...`** (reproducing PR `#9665` `F_QHANKEL` to `< 1e-55`), $\ell = 1$ ($p$): **`0.506646362947...`**, $\ell = 2$ ($d$): **`0.496292228205...`**, approaching the uniform-ball limit $(3/5)^{3/2} = 0.464758001545\dots$ from above as higher-$\ell$ shells populate.

### 3.3 Honest Negative on $n = 3$ Bar-Odd Jacobi–Anger Single-$x$ Collapse (`qbessel_quadratic_binding_wiring_gate.py` Respected)

- Under the **canonical Wenzl Markov weights** $y_\lambda(q_0^{(p)})$ (`y_3 + 2 y_{21} + y_{111} = 1`), the `H_3` bar-odd nucleon character difference $\chi_\lambda(\mathcal{B}_n - \mathcal{B}_p)$ satisfies the exact identity $W_3(q_0) = -\frac{1}{4}(y_3 + 2 y_{21} + y_{111}) = -0.25$, with $W_1 = 0.123648943374\dots$ and $W_5 = -0.126351056626\dots$ (matching `qbeta_reeb_tower_jacobi_anger_physical_weight.py` identically; note `PHYSICAL_WEIGHT_RESIDUAL_N3 = 0.0683508` in `qbeta_jacobi_anger_tower_general.py` was a stale pre-`y_{(1,1,1)}` reference before the 3-row sign irrep was restored).
- Solving $f_3 / f_1 = W_3 / W_1 = -2.021853104\dots$ with **zero fitted parameters** yields $W_5 / W_1$ relative residuals of **`14.2709%`** (classical $J_\ell(x)$, $x_* = 4.431617833$), **`74.5185%`** (Hahn–Exton $J_\ell^{(3)}((1-Q)x/2; Q)$, $x_* = 4.641325071$), and **`419.564%`** (zonal Little $q$-Jacobi $p_\ell(\zeta; 1, 1 \mid Q)$, $\zeta_* = 0.613918490$). Per `qbessel_quadratic_binding_wiring_gate.py`, single-$x$ radial Jacobi–Anger over-determination at $n = 3$ strands is **not** wired into nuclear binding; Little $q$-Jacobi enters legitimately through compact $\mathrm{SU}_q(2) / S^2_q$ angular shell closures, spin–orbit magic numbers, Pauli $(N-Z)^2$ symmetry convexity, and its exact Inönü–Wigner contraction to the scale-free `qhankel` Coulomb density.
