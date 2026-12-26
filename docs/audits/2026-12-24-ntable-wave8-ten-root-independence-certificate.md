# Wave-8 Capstone Audit: Formal Independence & Countermodel Certificate for All 10 Remaining Active N-Choices (`{N5, N12, N18, N26, N28, N32, N34, N47, N64, N70}`)

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` explicit countermodels, separation witnesses, and unified 10-choice capstone certificate + 110/85-dps `python-flint` (`arb`) & exact `SymPy` witness certifying why each of the **10** remaining active counted N-table choices after Closure Batch #3 (`16 → 10` counted choices) is genuinely independent of the axioms and remaining rows.  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/NTableTenRootIndependenceAudit.lean` (imported in `QOU.lean`; `0 sorry`, `0` custom axioms, `0 ℝ`/`ℂ`/`ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` transcendental-boundary tokens)
- 110/85-dps producer: `computations/standard_model/ntable_wave8_ten_root_independence_probe.py` (`probe-float64-guard --strict` CLEAN, `0 import math`, `0` precision-mutation tokens)
- 110/85-dps witness: `computations/standard_model/ntable-wave8-ten-root-independence-certificate.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 105`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`)

> **Register edit separation:** Per swarm coordination, this PR adds only the Lean module, `QOU.lean` import, 110/85-dps certified producer & witness, and this capstone audit doc (zero edits to `folio/quantum-observable-universe/introduction/intro-named-choices.md`).

---

## 1. Master 10-Choice Independence & Countermodel Matrix

Across the session's N-table reduction campaign (`16 → 10` active counted choices across Closure Batches #1–#3, retiring `N66`, `N43`, `N44`, `N69`, `N63`, and `N20`), the register reached **6 top-level roots** (`{N26, N34, N28, N47, N18, N70}`) plus **4 dependents** (`{N5, N12, N32, N64}`). The unified capstone theorem `ntable_ten_remaining_active_choices_independence_certificate` certifies an explicit algebraic countermodel or separation witness for **every single one of the 10 remaining active choices**:

| # | Choice | Role | Explicit Countermodel / Separation Witness | Proved Lean Certificate |
|---:|---|---|---|---|
| 1 | **`N18`** | Root (Extensivity) | Quadratic superadditive valuation $M_{\mathrm{quad}}(c) = \lambda c^2$ (defect $2\lambda c_1 c_2 > 0$) and cleared saturating subadditive valuation $f(c) = \lambda c / (1 + c)$ (cleared defect $\lambda c_1 c_2(c_1 + c_2 + 2) > 0$) both satisfy vacuum $M(0) = 0$, positivity, and monotonicity while violating split-union additivity $M(L_1 \sqcup L_2) = M(L_1) + M(L_2)$. | `n18_nonextensive_valuation_countermodel` |
| 2 | **`N26`** | Root (Pure-Braid Constituent Rule) | Non-minimal pure braids $\sigma_0^{2+2k}$ ($L = 2+2k > 2$) and trivial split unlink $1_{B_2}$ ($g = 0$, Hecke trace gap $q^2 - 1 > 0$) share exact colour-singlet charge $0$ with the minimal Hopf meson $\sigma_0^2$; non-pure electron $\sigma_0\sigma_1\sigma_0$ (Specht `(2,1)` trace $0$) separates strictly from pure meson + spectator $\sigma_0^2$ (trace $q^2 + q^{-2} > 2$) despite identical Hopf-link closure. | `n26_nonminimal_split_and_electron_separation` |
| 3 | **`N64`** | Dependent on `N26` (Bring $A_4^*$ Lattice & Reeb Mass Gap) | Exact fourth-moment relative directional-spread separation between Bring's $A_4$ root walls ($\mathrm{RelSpread}(A_4) = \frac{1/4 - 1/6}{1/5} = \frac{5}{12}$) and hypercubic $\mathbb{Z}^4$ ($\mathrm{RelSpread}(\mathbb{Z}^4) = \frac{1 - 1/4}{1/2} = \frac{3}{2}$): $5 \cdot \mathrm{RelSpread}(\mathbb{Z}^4) = 18 \cdot \mathrm{RelSpread}(A_4)$ (**exact $3.6\times$ sharper isotropy**); plus rescaled non-Reeb dispersion $\Delta_\alpha(n) = \alpha(q^n + q^{-n} - 2)$ ($\alpha > 1$) preserving deck symmetry, parity, and vacuum zero while strictly shifting the bulk gap by $(\alpha - 1)\lvert Q\rvert > 0$. | `n64_a4_root_quadratic_and_quartic_identities`, `n64_a4star_vs_z4_isotropy_and_nonreeb_countermodel` |
| 4 | **`N5`** | Dependent on `N26` (Lepton Ladder Reading) | Transposition $\pi_{\mu\tau} \in S_3$ swapping generations $2 \leftrightarrow 3$ preserves cardinality ($3$), Bring Euler genus sum ($1+2+3=6$), and prime length sum ($3+5+7=15$) while strictly reversing Frohman–Gelca ordering ($W_{\mathrm{FG}}(3) - W_{\mathrm{FG}}(2) = (q - 1)(q^2 + q^{-3}) > 0$); mass triples with $m_\tau > 2 m_\mu$ separate Koide from a single volume rule. | `n5_relabeling_automorphism_separation` |
| 5 | **`N12`** | Dependent on `N34` (Electroweak Triplet Carrier & `F4`) | Equal-budget Bring triple $\{2, 2, 2\}$ matches $\{1, 2, 3\}$ on $\sum g_i = 6 = -\chi(\Sigma_4)$ yet strictly separates in total two-row Plancherel trace: $(P_4 + P_6 + P_8) - 3 P_6 = (q^2 - 1)^2(q^4 + q^{-8}) > 0$; ungraded $(P_6 + P_8, P_6 P_8)$ are $Z \leftrightarrow H$ invariant; tree-level $4(m_H^2 - m_Z^2) = v^2(8\lambda - G)$ flips sign across $\lambda = 0$ vs `F4`. | `n12_carrier_maximiser_and_quartic_separation` |
| 6 | **`N28`** | Root (Coframe Soldering / HS vs BM) | Kernel-free $O(h^2)$ HS-vs-BM Levi-Civita compatibility residual $2 q^4 \Delta_{\mathrm{BM}}(\nabla_{\mathrm{HS}}) = q^8 \lvert Q\rvert(\lvert Q\rvert + 4) > 0$ independent of $l_6$ (Wave-6 `#18957`). | `ntable_ten_remaining_active_choices_independence_certificate` (item 5) |
| 7 | **`N32`** | Dependent on `N26, N37` (Antiparticle $q^{-1}$ Root) | Bar-even $\mathbb{Z}[\delta]$ observables are strictly deck-invariant ($q \leftrightarrow q^{-1}$), whereas the chiral electron antiparticle ratio $q^6 > 1$ at $q > 1$ separates $q^{-1}$ from $q$ readout while CPT mass equality is not adopted as an axiom (Wave-5 `#18948`, 2026-12-22 owner ruling). | `ntable_ten_remaining_active_choices_independence_certificate` (item 6) |
| 8 | **`N34`** | Root (Colour Volume Form & Chirality Reading) | Under $\Lambda^2 V \cong \mathbf 1$, $\Lambda^5(W \oplus V) \cong \mathbf 1 \iff \Lambda^3 W \cong \mathbf 1$ reverses the dependency arrow without removing a datum, and the classical octonion-split braiding fails the braid relation by $\delta h^2 = (q + q^{-1})(q - q^{-1})^2 > 0$ (Wave-6 `#18957`). | `ntable_ten_remaining_active_choices_independence_certificate` (item 7) |
| 9 | **`N47`** | Root (Nuclear Length $d = \tfrac32 \bar\lambda_\pi$) | Single-density mean vs mode $3a \ne 2a$ (`SpacingRatioFree`), single-Yukawa golden-ratio no-go at $u = 3 > \phi$ ($1 + 3 - 9 = -5 < 0$), and universal two-Yukawa equilibrium for every $u > 1$ (Wave-7 `#18984`). | `ntable_ten_remaining_active_choices_independence_certificate` (item 8) |
| 10 | **`N70`** | Root (Bring Residue $F_n(q)$) | Single-orbit $S_5$-invariant residue no-go ($m \cdot r = 0 \implies r = 0$ on $O_{24}, O_{30}, O_{60}$) and strict separation $F_n(q) - 1 = h_q q^n F_n(q) > 0$ from any rigid $q$-independent classical residue across all $0 \le n \le 10$ on $1 < q \le 113/100$ (Wave-7 `#18984`). | `ntable_ten_remaining_active_choices_independence_certificate` (item 10) |

---

## 2. Certified 110/85-dps Witness Summary (`python-flint` `arb` + `SymPy`)

Verified across 4 certified patches $q \in \{101/100, 105/100, q_0, 113/100\}$ (`q0Anchor = "proton"`, `WORK_DPS = 105`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`):
- **All 7/7 assertions PASS**, exact `0` SymPy defect on all symbolic identities, maximum algebraic residual $< 10^{-105}$, maximum 110-dps `flint.arb` certified ball radius $< 10^{-100}$.
- At the proton-pinned ambient benchmark $q_0 = 1.1099785827513808\dots$:
  - `N5`: $W_{\mathrm{FG}}(3) - W_{\mathrm{FG}}(2) = 0.21495736\dots > 0$;
  - `N12`: $(P_4 + P_6 + P_8) - 3 P_6 = 0.10497240\dots > 0$;
  - `N18`: $M_{\mathrm{quad}}(2+3) - M_{\mathrm{quad}}(2) - M_{\mathrm{quad}}(3) = 12 > 0$, $f(2) + f(3) - f(5) = 7/12 > 0$;
  - `N26`: $q_0^2 - 1 = 0.23205245\dots > 0$, $\chi_{(2,1)}(\sigma_0^2) = q_0^2 + q_0^{-2} = 2.04370620\dots > 2$ vs electron $0$;
  - `N28`: $\Delta_{\mathrm{BM}}(\nabla_{\mathrm{HS}}) = 0.03317199\dots > 0$;
  - `N32`: electron antiparticle ratio $q_0^6 = 1.87035361\dots > 1$;
  - `N34`: classical octonion braiding failure $\delta h_0^2 = 0.08788867\dots > 0$;
  - `N47`: single-Yukawa curvature factor $1 + 3 - 9 = -5 < 0$;
  - `N64`: $\mathrm{RelSpread}(\mathbb Z^4)/\mathrm{RelSpread}(A_4) = (3/2)/(5/12) = 18/5 = 3.6$ exact, non-Reeb $\alpha = 2$ gap $\lvert Q\rvert = 0.01089686\dots > 0$;
  - `N70`: $F_{10}(q_0) - 1 = 1.45999841\dots > 0$.

---

## 3. Literature

1. **J. Bhowmick and S. Mukhopadhyay (2019).** "Covariant connections on bicovariant differential calculus." `arXiv:1912.04689`.
2. **E. S. Bring (1786); F. Klein (1884).** Bring's genus-4 $S_5$-invariant algebraic curve $\Sigma_4$.
3. **J. H. Conway and N. J. A. Sloane (1999).** *Sphere Packings, Lattices and Groups*, 3rd ed., Springer (root lattice $A_4$ and dual Voronoi lattice $A_4^*$).
4. **C. Frohman and R. Gelca (2000).** "Skein modules and the noncommutative torus." *Trans. Amer. Math. Soc.* **352**(10), 4877–4888.
5. **I. Heckenberger and K. Schmüdgen (1997, 1998).** *Comm. Math. Phys.* **185**, 177–196; *J. Reine Angew. Math.* **502**, 141–162.
6. **V. F. R. Jones (1987); N. Yu. Reshetikhin and V. G. Turaev (1990).** Hecke algebra Markov trace and ribbon invariants.
7. **G. Riera and R. E. Rodríguez (1992).** "The period matrix of Bring's curve." *Pacific J. Math.* **154**, 179–200.
8. **J. D. Walecka (1974); B. D. Serot and J. D. Walecka (1986).** *Ann. Phys.* **83**, 491–529; *Adv. Nucl. Phys.* **16**, 1–327.
