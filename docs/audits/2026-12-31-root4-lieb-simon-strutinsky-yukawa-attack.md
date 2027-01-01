# Audit: Root 4 Direct Mathematical Attack — Lieb–Simon Variational Sandwich & Strutinsky Second-Order Yukawa Bound on $H_{\mathrm{QOU}}$

- **Date:** 2026-12-31
- **Protocol:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`
- **Lean 4.35.0 Companion:** [`Root4LiebSimonAndStrutinskyYukawaAttackBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/Root4LiebSimonAndStrutinskyYukawaAttackBridge.lean) (Stage-`T2` pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` custom axioms, `lean-best-practices-lint --fail-on minor` `0/0/0`)
- **Dual-Engine Probe & Witness:**
  - [`root4_lieb_simon_and_strutinsky_yukawa_attack_probe.py`](../../computations/standard_model/root4_lieb_simon_and_strutinsky_yukawa_attack_probe.py) (`FLINT 150-dps arb` + `mpmath 140-dps`, `100-dps` serialized, `0` quadrature, `0` float64)
  - [`root4-lieb-simon-and-strutinsky-yukawa-attack.witness.json`](../../computations/standard_model/root4-lieb-simon-and-strutinsky-yukawa-attack.witness.json)

---

## 1. Executive Summary

Building on the 5-Root Blueprint (`#22181`) and Pillar 3/3B (`#22088`, `#22106`), this audit executes **Attacks 4A and 4B** on **Root 4** (Continuum Nuclear Density & Shell Limit of the microscopic Hamiltonian $H_{\mathrm{QOU}} = T + V_{\mathrm{Yuk}}^{\mathrm{QOU}} + V_{\mathrm{Coul}}$):

1. **Attack 4A (Hohenberg–Kohn / Lieb Legendre–Fenchel Duality, Lieb–Simon Variational Sandwich, & One-Density Lock):**
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` exact Legendre–Fenchel duality (`E_v ≤ F_ρ + ⟨v, ρ⟩ ↔ -⟨v, ρ⟩ ≤ F_ρ + (-E_v)`), Hohenberg–Kohn monotonicity (`⟨v₁ - v₂, ρ₁ - ρ₂⟩ ≤ 0`, strict `< 0` for non-degenerate ground states), the Lieb–Simon variational sandwich (`E_TF ≤ E_exact ≤ E_TF + Δ_gap`), and exact `O(A^{-2/3})` convergence of the post-ETF bulk/curvature gap (`A_c² gap T_F = c_curv`, strictly monotone decay `0.943%` in `¹⁶O` → `0.171%` in `²⁰⁸Pb`, matching `13^{2/3} = 5.52877...` identically).
   - Proves the exact **One-Density Coupling Lock**: QOU's single saturation density $\rho_0 = 8\sqrt{2}/(27\bar\lambda_\pi^3) = 0.148273\;\mathrm{fm}^{-3}$ simultaneously fixes the Coulomb radius $r_0 = 1.17206\;\mathrm{fm}$, Fermi momentum $k_F = 1.29962\;\mathrm{fm}^{-1}$ (universal invariant $8 k_F^3 r_0^3 = 9\pi$, $k_F r_0 = 1.523237$), Fermi kinetic energy $T_F = 21.0136\;\mathrm{MeV}$ ($\varepsilon_F = 35.0227\;\mathrm{MeV}$), and folded-Yukawa shell depth $U_0 = \varepsilon_F + B_{\mathrm{sat}} = 51.6476\;\mathrm{MeV}$ ($\mu_{\mathrm{eff}}^2 r_0^3 U_0 = -3 g_{\mathrm{eff}}$), matching empirical Woods–Saxon depths (`50–52 MeV`) with zero fitted parameters.
2. **Attack 4B (Exact Strutinsky Energy Theorem & Friedel–Yukawa Second-Order Remainder Bound):**
   - Proves unconditionally over `[CommRing R]` exact cancellation of the first-order variation $\langle U[\bar\rho], \delta\rho\rangle$ around the smooth Strutinsky density $\bar\rho$: $E_{\mathrm{tot}} - (E_{\mathrm{ETF}} + \delta E_1) = E_2 = c_2 (\delta\rho)^2$.
   - At the Friedel shell-oscillation wavenumber $k = 2 k_F$, proves strict Yukawa Fourier suppression $S_Y(2 k_F, \mu_\pi) = \mu_\pi^2 / (4 k_F^2 + \mu_\pi^2) = 0.06894$ (`14.50×` tightening vs uniform $L^1$ bound) and exact $O(A^{1/3})$ remainder scaling ($E_2^{\mathrm{Yuk}} / B \sim O(A^{-2/3})$), yielding $E_2^{\mathrm{Yuk}}(^{208}\mathrm{Pb}) = 1.137\;\mathrm{MeV}$ (`0.0695%` of $B$, `8.88%` of $|\delta E_1|$) — directly recovering Brack et al.'s (1972) `~1 MeV` benchmark with zero fitted parameters.
3. **Honest Continuum Boundary (`fake_retirements = 0`):** The non-algebraic thermodynamic `A → ∞` interacting many-body convergence leaf is explicitly isolated in `Root4ContinuumNuclearLimitLeaf` (`0` global instances).

---

## 2. Certified Zero-Fit Closed-Shell Benchmarks (`100-dps` Dual-Engine FLINT + mpmath)

| Nucleus | $A$ | $T_W^{\mathrm{surf}} / T_{\mathrm{TF}}$ ($O(A^{-1/3})$) | $T_W^{\mathrm{curv}} / T_{\mathrm{TF}}$ ($O(A^{-2/3})$) | Friedel $\eta_{\mathrm{sh}}$ | $E_2^{L^1}$ (MeV) | $E_2^{\mathrm{Yuk}}(2k_F)$ (MeV) | $E_2^{\mathrm{Yuk}} / B$ | $E_2^{\mathrm{Yuk}} / |\delta E_1|$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{16}\mathrm{O}$ | `16` | `1.969%` | **`0.943%`** | `13.03%` | `7.011` | **`0.4834`** | **`0.3788%`** | **`19.34%`** |
| $^{40}\mathrm{Ca}$ | `40` | `1.451%` | **`0.512%`** | `9.60%` | `9.516` | **`0.6561`** | **`0.1918%`** | **`18.74%`** |
| $^{90}\mathrm{Zr}$ | `90` | `1.107%` | **`0.298%`** | `7.32%` | `12.469` | **`0.8597`** | **`0.1097%`** | **`17.19%`** |
| $^{208}\mathrm{Pb}$ | `208` | `0.838%` | **`0.171%`** | `5.54%` | `16.486` | **`1.1366`** | **`0.0695%`** | **`8.88%`** |

---

## Literature

1. P. Hohenberg and W. Kohn, *Inhomogeneous Electron Gas*, Phys. Rev. **136** (1964) B864–B871.
2. E. H. Lieb, *Density functionals for Coulomb systems*, Int. J. Quantum Chem. **24** (1983) 243–277.
3. E. H. Lieb and B. Simon, *The Thomas–Fermi theory of atoms, molecules and solids*, Adv. Math. **23** (1977) 22–116.
4. E. H. Lieb and W. E. Thirring, *Bound for the kinetic energy of fermions which proves the stability of matter*, Phys. Rev. Lett. **35** (1975) 687–689; R. L. Frank, D. Hundertmark, M. Jex, and P. T. Nam, *The Lieb–Thirring inequality revisited*, J. Eur. Math. Soc. **23** (2021) 2583–2600.
5. V. M. Strutinsky, *Shell effects in nuclear masses and deformation energies*, Nucl. Phys. A **95** (1967) 420–442; *Shells in deformed nuclei*, Nucl. Phys. A **122** (1968) 1–33.
6. M. Brack, J. Damgaard, A. S. Jensen, H. C. Pauli, V. M. Strutinsky, and C. Y. Wong, *Funny Hills: The Shell-Correction Approach to Nuclear Shell Effects and Its Applications to the Fission Process*, Rev. Mod. Phys. **44** (1972) 320–405.
7. M. Brack, C. Guet, and H.-B. Håkansson, *Selfconsistent semiclassical description of average nuclear properties — A link between microscopic and macroscopic models*, Phys. Rep. **123** (1985) 275–364.
8. M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, *The AME 2020 atomic mass evaluation (II)*, Chin. Phys. C **45** (2021) 030003.
9. QOU Upstream Landed Witnesses & Bridges: `n47-two-yukawa-fcc-equilibrium-attack.witness.json`, `qou-fcc-delta-c-and-nuclear-weak-structure.witness.json`, `#22088`, `#22106`, and `#22181`.
