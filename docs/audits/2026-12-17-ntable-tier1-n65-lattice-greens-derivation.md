# N-Table Tier 1A Derivation Audit — Exact Lattice Green's Function Pole Theorem Retiring `N65` (`q = exp(a / ξ)`) from `N64` and Row-34 Quantum Pressure

**Tracking Issue:** `#15350`  
**Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/LatticeGreensPoleAndCorrelationLengthN65.lean`  
**85-dps Probe & Witness:** `computations/standard_model/ntable_tier1_n65_lattice_greens_probe.py` -> `computations/standard_model/ntable-tier1-n65-lattice-greens.witness.json`  
**Calibration & Anti-Fit Scope:** $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ only (`fitted_parameters = 0`, `selected = "none"`).  
**Owner Decision Status:** Approved by owner tap (`2026-12-17`, Q1+Q2) retiring Named Choice `N65` (`19 -> 18` active Named Choices under Milestone `qou-nt00`).

---

## 1. Executive Summary & Exact Ring-First Theorem

Named Choice `N65` previously treated the correlation-length relation $q = e^{a/\xi}$ ($\xi / a = 1 / \ln q$) as *"A Reading, not a derivation"*, on the grounds that the Row-34 bulk quantum pressure $|Q_{\mathrm{Row\,34}}| = (q - 1)^2 / q = 4\sinh^2(\lambda/2)$ ($\lambda := a/\xi = \ln q$) differs from the continuum squared inverse correlation length $\lambda^2 = (a/\xi)^2$ by the factor $1 + \lambda^2/12 + \lambda^4/360 + \cdots$.

In `LatticeGreensPoleAndCorrelationLengthN65.lean`, we prove over arbitrary commutative rings `[CommRing R]` and strict ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (zero unproved goals, zero custom axioms, zero division rings, zero continuum analytic imports) that **`N65` is an exact discrete Green's function pole theorem of `N64` combined with Row-34 bulk quantum pressure**:

1. **Exact Cancellation of $+2$ and $-2$ in the Lattice Helmholtz Symbol (`lattice_helmholtz_cleared_characteristic_factorization`, `lattice_helmholtz_unit_inverse_pole_factorization`):**
   - Over any `[CommRing R]` (even without assuming $q$ invertible), clearing $-q z$ in the discrete Helmholtz symbol $(2 - z - z^{-1}) + (q - 1)^2 / q$ yields the exact polynomial factorization:
     $$q(z^2 - 2z + 1) - (q - 1)^2 z = q z^2 - (q^2 + 1)z + q = (z - q)(q z - 1).$$
   - When $q \cdot q^{-1} = 1$, $m_{\mathrm{lat}}^2 := (q - 1)^2 q^{-1} = q + q^{-1} - 2$: the $+2$ of the nearest-neighbour lattice Laplacian symbol $2 - z - z^{-1}$ and the $-2$ of $q + q^{-1} - 2$ cancel **identically to all orders in $q$**, leaving the monic transfer-pole factorization:
     $$(z - q)(z - q^{-1}) = z^2 - (2 + m_{\mathrm{lat}}^2) z + 1.$$

2. **Exact 1D & Axis-Projected 4D Hypercubic Lattice Green's Function (`axis_projected_4d_laplacian_reduces_to_1d`, `lattice_greens_function_homogeneous_and_wronskian_origin`):**
   - On the 4D `N64` hypercubic lattice $\mathbb{Z}^4$, evaluating the 8-neighbour negative lattice Laplacian $-\Delta_{\mathrm{lat}}^{(4\mathrm{D})}$ on a zero-transverse-momentum wall correlator $\mathcal{G}(n_1, n_2, n_3, n_4) = G(n_1)$ cancels all three transverse differences identically, reducing $(-\Delta_{\mathrm{lat}}^{(4\mathrm{D})} + |Q_{\mathrm{Row\,34}}|)\mathcal{G}$ to the 1D difference operator $(-\Delta_{\mathrm{lat}} G)_n + m_{\mathrm{lat}}^2 G_n = 2 G_n - G_{n+1} - G_{n-1} + m_{\mathrm{lat}}^2 G_n$.
   - For $G_n := G_0 (q^{-1})^{|n|}$ ($n \in \mathbb{Z}$):
     - **Homogeneous exactness ($n \neq 0$):** $(-\Delta_{\mathrm{lat}} G + m_{\mathrm{lat}}^2 G)_n = 0$ identically for **every** $n \neq 0$, with zero truncation error at any order in $q - 1$;
     - **Wronskian origin jump ($n = 0$):** $(-\Delta_{\mathrm{lat}} G + m_{\mathrm{lat}}^2 G)_0 = (q - q^{-1}) G_0$ (so $G_0 = (q - q^{-1})^{-1}$ gives the exact unit-source fundamental Green's function on $\mathbb{Z}$).

3. **Exact Per-Step Decay Ratio & Bounded-Mode Uniqueness (`bernoulli_linear_lower_bound_on_growing_mode`, `homogeneous_recurrence_unique_from_initial_pair`, `decaying_greens_mode_step_ratio_and_uniqueness`):**
   - On every spacetime patch where the locally varying substrate deformation field satisfies $q(x) > 1$ ($q \cdot q^{-1} = 1$, with $q_0 \approx 1.10997858275$ serving solely as our local solar/galactic ambient patch benchmark) and $G_0 > 0$:
     - $0 < q^{-1} < 1$, $0 < G_{n+1} < G_n$, and **$G_n = q \cdot G_{n+1}$ at every lattice step $n \in \mathbb{N}$** (not merely asymptotically as $n \to \infty$). Consequently, writing spatial decay per lattice step $a$ as $G_{n+1}/G_n = e^{-a/\xi}$ fixes $e^{a/\xi} = G_n / G_{n+1} = q \iff \xi / a = 1 / \ln q$ identically.
     - By the inductive Bernoulli bound $q^n \ge 1 + n(q - 1)$, any non-zero growing admixture $A q^n + B q^{-n}$ with $A > 0, B \ge 0$ satisfies $A q^n + B q^{-n} \ge A + n A(q - 1)$ (unbounded growth), and two-point Cauchy matching at $(n = 0, 1)$ forces $A = 0, B = G_0$.

4. **Continuum-vs-Lattice Dispersion Reconciliation (`half_step_sinh_square_and_dispersion_jet_reconciliation`):**
   - Over `[CommRing R]` with half-step $u \cdot u^{-1} = 1, q = u^2, q^{-1} = u^{-2}$ ($u = e^{\lambda/2}$), $m_{\mathrm{lat}}^2 = (u - u^{-1})^2$ ($= 4\sinh^2(\lambda/2)$) while the Helmholtz polynomial $(z - u^2)(z - u^{-2})$ retains its exact pole at $z = u^{-2} = q^{-1} = e^{-\lambda}$.
   - Using cleared degree-4 ($24 = 4!$) and degree-6 ($720 = 6!$) exponential polynomial jets, $e_4(\lambda) + e_4(-\lambda) - 48 = 2\lambda^2(12 + \lambda^2) = 24\lambda^2(1 + \lambda^2/12)$ and $e_6(\lambda) + e_6(-\lambda) - 1440 = 2\lambda^2(360 + 30\lambda^2 + \lambda^4) = 720\lambda^2(1 + \lambda^2/12 + \lambda^4/360)$: the $1 + \lambda^2/12 + \cdots$ factor is the exact ratio between the discrete second-difference symbol $-4\sinh^2(\lambda/2)$ and the continuum second-derivative symbol $-\lambda^2$ at imaginary wavenumber $k = i\lambda/a = i/\xi$, **not** an approximation error in $q = e^{a/\xi}$.

---

## 2. Five-Patch Varying-$q(x)$ Numerical Profile (85-dps Witness Summary)

At our local ambient patch benchmark $q_0 = 1.1099785827513808\dots$ (`q0Anchor = "proton"`), $\lambda(q_0) = \ln q_0 = 0.1043407203195195\dots$, $\xi(q_0)/a = 1/\ln q_0 = 9.5839859734313648\dots$, $|Q_{\mathrm{Row\,34}}(q_0)| = 0.0108968667071223\dots$, and under the `N47` strand-pair spacing $a = \hbar c / (2 m_{\pi^\pm}) = 0.7069084655\text{ fm}$ ($\mathrm{Cal}_\pi = 139.57039\text{ MeV}$), $\xi(q_0) = 6.7750008182\text{ fm}$. Across all 5 patches and $n \in [-12, 12]$, the discrete Green's function residual is $\le 2.10 \times 10^{-95}$.

| Patch Label | $q(x)$ | $\lambda = \ln q$ | $\xi / a = 1 / \ln q$ | $|Q_{\mathrm{Row\,34}}| = (q-1)^2/q$ | $|Q| / \lambda^2$ | $\xi\text{ (fm, N47)}$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `near_horizon_21_20` | `1.05000000` | `0.04879016` | `20.49593431` | `0.00238095` | `1.00019839` | `14.48874948` |
| `sub_local_27_25` | `1.08000000` | `0.07696104` | `12.99358721` | `0.00592593` | `1.00049368` | `9.18527680` |
| `local_ambient_benchmark_q0` | `1.10997858` | `0.10434072` | `9.58398597` | `0.01089687` | `1.00090758` | `6.77500082` |
| `moderate_cusp_8_7` | `1.14285714` | `0.13353139` | `7.48887569` | `0.01785714` | `1.00148677` | `5.29394962` |
| `deep_cusp_6_5` | `1.20000000` | `0.18232156` | `5.48481495` | `0.03333333` | `1.00277317` | `3.87726212` |

---

## 3. Literature Checked

1. **I. Montvay and G. Münster**, *"Quantum Fields on a Lattice"*, Cambridge University Press (1994), Ch. 1–2 (Eqs. 1.54–1.63) — exact transfer-matrix pole and wall-to-wall zero-transverse-momentum scalar lattice propagator $(-\Delta_{\mathrm{lat}} + \hat{m}^2) G = \delta$ with physical correlation length $a/\xi = \hat{m}_{\mathrm{pole}} = 2\,\mathrm{arsinh}(\hat{m}/2) \iff \hat{m}^2 = 4\sinh^2(a/(2\xi))$.
2. **H. J. Rothe**, *"Lattice Gauge Theories: An Introduction"*, 4th ed., World Scientific (2012), Ch. 3 — hypercubic lattice free boson Green's function, imaginary-momentum pole $k_1 = i/\xi$, and exact exponential decay $e^{-|n_1| a/\xi}$ of slice-summed correlators.
3. **S. Katsura, T. Morita, S. Inawashiro, T. Horiguchi, and Y. Abe**, *"Lattice Green's Function. Introduction"*, Journal of Mathematical Physics **12** (1971) 892–895 — closed-form 1D and hypercubic discrete Helmholtz Green's functions and Wronskian origin jump $(z_+ - z_-)$.
4. **K. Symanzik**, *"Continuum limit and improved action in lattice theories (I)"*, Nuclear Physics B **226** (1983) 187–204 — $O(a^2)$ dispersion expansion $4\sinh^2(k a / 2) = (k a)^2 (1 + (k a)^2/12 + \cdots)$ separating continuum derivative truncation artefacts from exact transfer-matrix eigenvalues.
5. **NIST CODATA 2022** (`qou_substrate.codata`) and **Particle Data Group (PDG 2024)** (`library/pdg-2024/values.json`) — exact SI $\hbar c$ conversion and $\mathrm{Cal}_\pi$ charged-pion mass $m_{\pi^\pm} = 139.57039\text{ MeV}$ for the physical `N47` fm benchmark.

---

## 4. Six-Part Decision Record (Owner Tap `2026-12-17` Retiring `N65`)

### Resolved Modelling Decision — Retirement of Named Choice `N65` (`19 -> 18` Active Named Choices)

This record documents the decision already approved by the owner (`2026-12-17`, Q1+Q2) on how `N65` (the lattice correlation-length identification $q = e^{a/\xi}$, $\xi/a = 1/\ln q$) is classified in the Named Choices dependency hierarchy under `N64` (the long-wavelength 4D hypercubic effective action).

- **Option 1 (Approved by Owner Tap `2026-12-17` — Retire `N65` as Derived from `N64` + Row-34 Bulk Quantum Pressure):**
  - *What it means:* Reclassify `N65` from an independent *"Reading"* to a **Derived** consequence of `N64` and Row-34 quantum pressure $|Q_{\mathrm{Row\,34}}| = (q - 1)^2 / q$, backed by `LatticeGreensPoleAndCorrelationLengthN65.lean` and the 85-dps witness `ntable-tier1-n65-lattice-greens.witness.json`, reducing the active N-table count from `19` to `18`.
  - *What it costs:* Four net-new verification files on this Ready PR (`LatticeGreensPoleAndCorrelationLengthN65.lean`, `ntable_tier1_n65_lattice_greens_probe.py`, `.witness.json`, and this audit report; `0` edits to existing tracked prose files on this branch so the sibling prose-wiring branch lands conflict-free).
  - *What it risks:* Zero numerical movement anywhere in the corpus ($\xi/a = 1/\ln q_0 = 9.58398597\dots$ and $(a/\xi)^2/12 = 9.0725 \times 10^{-4}$ are unchanged to 85 dps); `N65` remains explicitly conditional on root `N64` just as retired `N67` does.
  - *What it commits to:* Commits the long-wavelength correlation length $\xi(x)$ on any patch $q(x) > 1$ to the zero-transverse-momentum pole of the discrete `N64` Helmholtz operator $-\Delta_{\mathrm{lat}} + |Q_{\mathrm{Row\,34}}|$ rather than a separate continuum ansatz.
- **Option 2 (Not Chosen — Retain `N65` as a Separate Reading Under `N64`):**
  - *What it means:* Keep `N65` counted as an active Reading in the N-table despite the exact discrete pole identity $(z - q)(z - q^{-1}) = z^2 - (2 + |Q_{\mathrm{Row\,34}}|)z + 1$.
  - *What it costs:* Zero file changes, but overcounts the active Named Choices by `1`.
  - *What it risks:* Misstates a proved discrete transfer-matrix theorem as an unproved modelling choice.
  - *What it commits to:* Nothing; leaves an artificial derivation gap open in Milestone `qou-nt00`.

**Default prior to owner tap:** Option 2 (status quo on `main` before Tier 1A).  
**Blast radius:** Zero existing Lean modules, witnesses, or `ACCURACY.md` scorecard values change on this branch; the companion prose-retirement PR (`intro-named-choices.md` + `named-choices-baseline.json`) references `LatticeGreensPoleAndCorrelationLengthN65` to move `N65` into the Retired table (`19 -> 18`).  
**Judgement & Status:** **Option 1** is mathematically forced by `lattice_greens_function_homogeneous_and_wronskian_origin` and `decaying_greens_mode_step_ratio_and_uniqueness`, and is **approved by owner tap (`2026-12-17`)**.
