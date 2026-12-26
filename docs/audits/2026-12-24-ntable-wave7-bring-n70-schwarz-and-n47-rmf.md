# Wave-7 Deep Root Frontier Audit: `N70` (Bring Canonical Ring / Belyi / Schwarz–Szegő Gap) & `N47` (FCC Yukawa / QHD-I Variational Stationarity)

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` structural analysis and 110/85-dps `python-flint` (`arb`) ball certification of the two deepest remaining active N-table roots (`N70` and `N47`) following Closure Batch #3 (`12 → 10` counted N-choices).  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/NTableWave7BringN70AndN47Variational.lean` (imported in `QOU.lean`; `0 sorry`, `0` custom axioms, `0 ℝ`/`ℂ`/`ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` transcendental-boundary tokens)
- 110/85-dps producer: `computations/standard_model/ntable_wave7_bring_n70_and_n47_variational_probe.py` (`probe-float64-guard --strict` CLEAN, `0 import math`, `0` precision-mutation tokens)
- 110/85-dps witness: `computations/standard_model/ntable-wave7-bring-n70-and-n47-variational.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 105`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`)

> **Register edit separation:** Per swarm coordination, this PR delivers only the Lean proof module, 110/85-dps certified witness, and audit report without editing `folio/quantum-observable-universe/introduction/intro-named-choices.md`.

---

## 1. Executive Verdicts on Both Deep Roots

| Root | Frontier Tested | Exact Proved Result | Honest Verdict |
|---|---|---|---|
| **`N70`** (Bring residue $F_n(q) = 1/(1 - h_q q^n)$) | Bring canonical ring $\Sigma_4 \subset \mathbb{P}^4$, $S_5$ Belyi orbit residue pairing, Riera–Rodríguez $\mathbb{Z}[\phi]$ period ring, & Schwarz–Szegő kernel residue | Proved: (1) Bring–Jerrard quintic collapse & canonical-ring Hilbert series $(1-t^2)(1-t^3)/(1-t)^4 = 1 + 4t + 9t^2 + 15t^3 + \dots$ ($h_d = 6d - 3$ for $d \ge 2$); (2) **Single-orbit $S_5$-invariant residue no-go** ($m \cdot r = 0 \implies r = 0$ on $O_{24}, O_{30}, O_{60}$), multi-orbit Belyi logarithmic residue balance $24(5 c_0) + 60(2 c_1) + 30(-4(c_0+c_1)) = 0$, and $A_5$-chiral split on $O_{24} = O_{12}^+ \sqcup O_{12}^-$; (3) over Riera–Rodríguez's rigid $\mathbb{Z}[\phi]$ period ring ($\phi^2 = \phi + 1$, $(2+\sqrt{5})(\sqrt{5}-2)=1$), ANY $q$-independent classical residue ($F_{\mathrm{rigid}} = F_n(1) = 1$) separates strictly from $F_n(q)$ across all $0 \le n \le 10$ on $1 < q \le 113/100$ ($F_n(q) - 1 = h_q q^n F_n(q) > 0$), whereas a Reeb-twisted Szegő/Fredholm kernel obeying $(1 - h_q q^n)\,\mathrm{res}_n = 1$ uniquely reproduces $F_n(q)$. | **STAYS HONEST ACTIVE ROOT** (exact transcendental/operator-theoretic gap isolated: classical rigid $\Sigma_4$ Belyi/Szegő residues are $q$-independent; closing `N70` requires constructing the $q$-deformed Reeb-twisted Szegő/Schwarz kernel on $\Sigma_4$). |
| **`N47`** (Nuclear length $d = \tfrac32\bar\lambda_\pi$, $a = \bar\lambda_\pi/2$) | FCC 12-neighbour Fermi-kinetic + single/two-Yukawa ($\sigma$ at $a = \bar\lambda_\pi/2$, $\omega$ at $\kappa = m_\omega / (2 m_\pi)$) & Dirac–Walecka QHD-I RMF variational stationarity $E'(d) = 0$ | Proved: (1) **Single-Yukawa Golden-Ratio No-Go** (`n47_single_yukawa_golden_stability_no_go`): for $E_{\mathrm{KY}}(u) = A u^{-2} - B e^{-u} u^{-1}$ at any stationary point $E'(u) = 0$, $2 u^2 E(u) = \tilde B u(u - 1)$ and $u^4 E''(u) = \tilde B u(1 + u - u^2)$, so convexity holds **iff $u < \phi = \frac{1+\sqrt{5}}{2}$** and binding holds **iff $u < 1$** — making `N47`'s $u = 3$ both **unbound** and an **unstable local maximum** ($-15 \tilde B < 0$), and even 1-pion $w = 3/2 < \phi$ strictly **unbound**; (2) **Two-Yukawa ($\sigma + \omega$) Exact Inversion & Binding-Implies-Convexity Window**: for ANY $\kappa > 1$, binding at $u = 3$ automatically forces strict convexity ($\frac{5}{9\kappa^2 - 3\kappa - 1} < \frac{2}{3\kappa - 1} < \frac{\tilde C}{\tilde B} < \frac{4}{3\kappa + 1}$ via $3(\kappa-1)(6\kappa-1) > 0$) with closed-form incompressibility $K_0(3,\kappa) = (6\kappa - 1)T_F + (12\kappa + 3)B_{\mathrm{sat}} > 5 T_F + 15 B_{\mathrm{sat}} = 354.44\;\mathrm{MeV}$ ($941.73\;\mathrm{MeV}$ at $\kappa = m_\omega/(2m_\pi)$, vs $573.09\;\mathrm{MeV}$ in QHD-I RMF); (3) **Variational Irreducibility**: EVERY $u > 1$ admits a unique positive bound convex equilibrium $(\tilde B(u), \tilde C(u))$. | **CONFIRMED HONEST IRREDUCIBLE ROOT** (pure 1-Yukawa is unconditionally excluded by the golden-ratio bound; with short-range repulsion $\kappa > 1$ or QHD-I, $u = 3$ is a strict bound convex minimum **iff** the microscopic vector-to-scalar ratio $\tilde C/\tilde B$ or $C_V^2/C_S^2 = 0.764122$ is derived independently of `N47`). |

---

## 2. Unifying Algebraic Theme: The Golden Polynomial $X^2 - X - 1 = 0$

Astonishingly, both Wave-7 frontiers are governed by the exact same quadratic polynomial over `[CommRing R]`:
- On **Bring's curve $\Sigma_4$ (`N70`)**, the Riera–Rodríguez / Weber–Seifert period lattice and $A_5$ character ring live over $\mathbb{Z}[\phi]$ where $\phi^2 - \phi - 1 = 0$ ($s_5 = 2\phi - 1$, $s_5^2 = 5$, $(2 + s_5)(s_5 - 2) = 1$).
- On the **FCC nuclear lattice (`N47`)**, the exact variational stability boundary of Fermi-kinetic + attractive Yukawa energy $E_{\mathrm{KY}}(u) = A u^{-2} - B e^{-u} u^{-1}$ is $u^4 E''(u) = \tilde B u(1 + u - u^2) = 0 \iff u^2 - u - 1 = 0 \iff u = \phi \approx 1.618034$. Because $u = 3 > \phi$, short-range vector repulsion ($\kappa > 1$) is algebraically mandatory to stabilize nuclear matter at `N47`.

---

## 3. 110/85-dps Certified Numerical Verification (`python-flint` `arb` + `SymPy`)

- **Symbolic exactness (`SymPy`):** `0` defect across all Newton–Girard identities $p_1..p_5$, Bring–Jerrard discriminant $256 e_4^5 + 3125 e_5^4$, Hilbert series degrees $0..10$, single-Yukawa stationarity identities, general two-Yukawa closed-form $K_0(u, \kappa)$, and all three `N47` window factorisations.
- **`N70` Schwarz–Szegő $q$-gap (4 patches in $(1, 113/100]$, $n = 0..10$):**
  - At proton-pinned ambient benchmark $q_0 = 1.1099785827513808\dots$: $F_0(q_0) = 1.2643219\dots$, $F_3(q_0) = 1.4003656\dots$, $F_4(q_0) = 1.4648661\dots$, $F_{10}(q_0) = 2.4599984\dots$ (strict gap $F_{10}(q_0) - 1 = 1.4599984\dots > 0$ from classical rigid Bring normalization $F_n(1) = 1$).
- **`N47` Two-Yukawa & QHD-I RMF Variational Certification (`T_F(3) = 21.013831 MeV`, `B_sat^QOU = 16.624881 MeV`, `κ = m_ω/(2 m_π) = 2.803818`):**
  - Two-Yukawa viable window at $u = 3$: $\frac{5}{9\kappa^2 - 3\kappa - 1} = 0.08152 < \frac{2}{3\kappa - 1} = 0.26985 < \frac{\tilde C}{\tilde B} = 0.34761 < \frac{4}{3\kappa + 1} = 0.42501$.
  - Two-Yukawa incompressibility: $K_0(3, \kappa) = 941.732\;\mathrm{MeV} > 5 T_F + 15 B_{\mathrm{sat}} = 354.442\;\mathrm{MeV}$.
  - Zero-fit Dirac–Walecka QHD-I RMF variational curve at $C_S^2 = 363.589, C_V^2 = 277.826$ ($C_V^2 / C_S^2 = 0.764122$):
    - $u = 2.5$: $+4.412\;\mathrm{MeV}$ ($M^*/M_N = 0.3170$)
    - $u = 2.8$: $-14.778\;\mathrm{MeV}$ ($M^*/M_N = 0.4489$)
    - **`u = 3.0` (`N47`):** **`-16.625 MeV`** ($M^*/M_N = 0.5341$, exact global minimum, $K_0^{\mathrm{QHD\text{-}I}} = \mathbf{573.092\;\mathrm{MeV}}$)
    - $u = 3.2$: $-15.715\;\mathrm{MeV}$ ($M^*/M_N = 0.6077$)
    - $u = 3.5$: $-12.962\;\mathrm{MeV}$ ($M^*/M_N = 0.6950$)
  - Irreducibility sweep across $u \in \{2, 5/2, 3, 7/2, 4\}$ confirms every $u > 1$ admits a unique positive bound convex equilibrium $(\tilde B(u), \tilde C(u))$ with $K_0(u, \kappa) > 0$.

---

## 4. Literature

1. **H. W. Braden and T. P. Northover (2012).** "Bring's curve: its period matrix and the vector of Riemann constants." *Journal of Algebra* **371**, 169–196 (`arXiv:1108.1510`).
2. **H. W. Braden and L. Disney-Hogg (2024).** "Bring's curve: old and new." *European Journal of Mathematics* **10**, 3 (`arXiv:2208.13692`).
3. **E. S. Bring (1786); F. Klein (1884).** *Meletemata quaedam mathematica* (Lund); *Vorlesungen über das Ikosaeder* (Teubner).
4. **W. L. Edge (1978).** "Bring's curve." *Journal of the London Mathematical Society* (2) **18**, 539–545.
5. **H. M. Farkas and I. Kra (1992).** *Riemann Surfaces*, 2nd ed., Springer Graduate Texts in Mathematics **71** (Riemann–Roch, canonical embeddings, and residue theorem).
6. **G. Riera and R. E. Rodríguez (1992).** "The period matrix of Bring's curve." *Pacific Journal of Mathematics* **154**(1), 179–200.
7. **B. D. Serot and J. D. Walecka (1986).** "The Relativistic Nuclear Many-Body Problem." *Advances in Nuclear Physics* **16**, 1–327.
8. **J. D. Walecka (1974).** "A theory of highly condensed matter." *Annals of Physics* **83**(2), 491–529.
9. **C. Weber and H. Seifert (1933).** "Die beiden Dodekaederräume." *Mathematische Zeitschrift* **37**, 237–253.
