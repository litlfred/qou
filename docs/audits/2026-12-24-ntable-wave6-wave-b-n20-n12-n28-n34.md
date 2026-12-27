# Wave-6 Hard Structural Roots (Wave B + Diagnostics) Audit: `N20 → N36`, `N12`, `N28`, and `N34`

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Wave-B & diagnostic hard-root theorems + 85-dps `python-flint` (`arb`) ball certification following PR #18922, PR #18934, PR #18942, PR #18945, and PR #18948.  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/NTableWave6WaveBHardRoots.lean` (imported in `QOU.lean`; `0 sorry`, `0` custom axioms, `0 ℝ`/`ℂ`/`ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` transcendental-boundary tokens)
- 85-dps producer: `computations/standard_model/ntable_wave6_wave_b_hard_roots_probe.py` (`probe-float64-guard --strict` CLEAN, zero `import math`)
- 85-dps witness: `computations/standard_model/ntable-wave6-wave-b-hard-roots.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`)

> **Register edit separation:** Per swarm coordination, this PR does not touch `folio/quantum-observable-universe/introduction/intro-named-choices.md`; all register updates are held for Closure Batch #3 / #4.

---

## 1. Exact Mathematical Closures & Diagnostic Verdicts

| Row | Wave-6 Result | Proved Lean Theorems | Verdict / Honest Scope Boundary |
|---|---|---|---|
| **`N20 → N36`** | **DHR Exclusion + Pole-Freeness Closure** | `n20_borromean_markov_sign_change_in_one_two`, `n20_bosonic_pole_vs_exterior_positivity` | The Borromean Markov core $t(q, q^{-1}) = 3 - h^4 [3]_q$ strictly changes sign across $(1, 2)$ ($t(1, 1) = 3 > 0$, $64\,t(2, 1/2) = -1509 < 0$, real zero $q_* \in (1, 2)$). On every slot level $K_m = q^{-(2m+1)}$, the symmetric (bosonic) factor $1 - x K_m$ vanishes at $x = q^{2m+1} > 1$ (no inverse in any nontrivial ring) and turns strictly negative for $x > q^{2m+1}$ (destroying totality as $x = 1/\hat R_k$ diverges near $q_*$), whereas the exterior Koszul factor $1 + x K_m$ ($\psi^2 = 0$, cited DHR Exclusion `N36`) is strictly positive ($1 \le 1 + x K_m$, and $> 1$ for $x > 0$) for **all** $x \ge 0, q > 0$. **Ready to retire `N20 → Cited Premise N36`!** |
| **`N12 → N26+N34+N63`** | **Custodial Electroweak Triplet Uniqueness** | `n12_custodial_ew_triplet_and_bar_split_unique` | Combines Bring $\Sigma_4$ sub-saturation ($(1, 2, 3)$ unique positive triple $< 4$, sum $6 = -\chi(\Sigma_4)$, excluding $T(3,5)$ on both rank $3 > 2$ and genus $4$), custodial `SO(3)_V` + `F18` flat $d \le 4$ (`N63`) uniqueness ($\dim_q \Phi = [2]_q^2 = 1 + [3]_q = 4 + h^2$, $T(B(N_g, N_H)) = 0 \iff N_H = 1$), bar-involution direct sum ($A_+ \cap A_- = \{0\}$ separating CPT-even $H$ from CP-odd $B$), and strict 2-row Plancherel monotonicity $q^2 + q^{-2} < q^4 + q^{-4} < q^6 + q^{-6} < q^8 + q^{-8}$. (The two-component carrier reading and `F4` quartic premise remain explicitly flagged.) |
| **`N28` Diagnostic** | **Exact Kernel-Free $O(h^2)$ HS vs BM Discriminant** | `n28_hs_vs_bm_kernel_free_h2_discriminant`, `n28_hs_bm_strictly_distinct_for_q_gt_one` | Imports `T2HSvsBMLeviCivita` and proves that ALL FIVE connection differences $l_i^{\mathrm{HS}} - l_i^{\mathrm{BM}}$ ($i = 1..5$) are **100% independent of the kernel gauge parameter $l_6$**, vanish identically at $q = 1$ (identical classical GR, Holst-free Palatini trace-reversal $-1/2$, and $O(h)$ limit), and separate at exact $O(h^2) = O(\lvert Q\rvert(\lvert Q\rvert + 4))$ on $l_1, l_2, l_3, l_4$ ($O(h^3)$ on $l_5$), with $2 q^4 \mathrm{bmEq63}_{\mathrm{HS}} = q^8 \lvert Q\rvert(\lvert Q\rvert + 4) > 0$ for every $q > 1$. **Diagnostic verdict:** `N28` carries a genuine non-degenerate $O(h^2)$ quantum-gravity choice (stays active). |
| **`N34` Arrow Check** | **`5 - 2 = 3` & $\Lambda^5(W \oplus V) \cong \mathbf{1}$ Equivalence** | `n34_architectural_arrow_five_minus_two_eq_three` | Given Bring's 5D total rank $r_W + r_V = 5$ and axiom 3(b) ($r_V = 2$), $r_W = 3$ is uniquely forced; under determinant factorisation $d_5 = d_W d_V$ with $d_V = 1$ ($\Lambda^2 V \cong \mathbf{1}$), $d_W = 1 \iff d_5 = 1$ (strict logical equivalence), and $3 Y_W + 2 Y_V = 0$ with $2 Y_V = -1$ forces $3 Y_W = 1$. **Honest tradeoff:** Trading $\Lambda^3 W \cong \mathbf{1}$ for Bring's $\Lambda^5(W \oplus V) \cong \mathbf{1}$ reverses the dependency arrow rather than eliminating a datum, and `N34`'s colour two-strand chirality clause remains an independent Reading. |

---

## 2. Certified 85-dps Numerical Verification (`python-flint` + `mpmath` + `SymPy`)

Verified across 5 patches $q \in \{101/100, 105/100, q_0, 113/100, 6/5\}$ (`q0Anchor = "proton"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`):
- All 6/6 assertions PASS with exact zero SymPy symbolic residuals, algebraic residuals $< 4.5 \times 10^{-95}$, and `flint.arb` 110-dps certified ball radii $< 5.2 \times 10^{-110}$.
- `N20`: Borromean Markov root $q_* = 1.57334424119898453514\dots \in (1, 2)$ certified to 85 dps; bosonic pole $1 - q^{2m+1} K_m = 0$ and sign flip for $x > q^{2m+1}$ vs strict exterior positivity $1 + x K_m > 1$ verified across $m = 0..4$ on all 5 patches.
- `N28`: Exact gauge invariance ($l_6 = 0$ vs $l_6 = 7$) and non-zero $O(h^2)$ HS-vs-BM separation vector certified at proton-pinned $q_0 = 1.10997858275138080759\dots$:
  - $l_2^{\mathrm{HS}} - l_2^{\mathrm{BM}} = 0.05079123872166346744\dots$ ($O(h^2)$),
  - $l_3^{\mathrm{HS}} - l_3^{\mathrm{BM}} = l_4^{\mathrm{HS}} - l_4^{\mathrm{BM}} = 0.01937179533106462462\dots$ ($O(h^2)$),
  - $l_5^{\mathrm{HS}} - l_5^{\mathrm{BM}} = 0.00364860492180095898\dots$ ($O(h^3)$),
  - $\mathrm{bmEq63}_{\mathrm{HS}} = 0.03317199063959003708\dots > 0$.

---

## 3. Literature

1. **J. Bhowmick and S. Mukhopadhyay (2019).** "Covariant connections on bicovariant differential calculus." `arXiv:1912.04689`. (BM Levi-Civita compatibility condition on $\Gamma_1(u)$.)
2. **S. Doplicher, R. Haag, and J. E. Roberts (1971).** "Local observables and particle statistics I." *Comm. Math. Phys.* **23**, 199–230. (Superselection statistics and exclusion principle `N36`.)
3. **I. Heckenberger and K. Schmüdgen (1997, 1998).** "Levi-Civita connections on the quantum groups $\mathrm{SL}_q(N)$, $\mathrm{O}_q(N)$ and $\mathrm{Sp}_q(N)$", *Comm. Math. Phys.* **185**, 177–196 (`q-alg/9512001`); "Classification of bicovariant differential calculi on the quantum groups $\mathrm{SL}_q(n+1)$ and $\mathrm{Sp}_q(2n)$", *J. Reine Angew. Math.* **502**, 141–162.
4. **P. Sikivie, L. Susskind, M. Voloshin, and V. Zakharov (1980).** "Isospin breaking in technicolor models." *Nucl. Phys. B* **173**, 189–207. (Custodial $\mathrm{SU}(2)_V$ decomposition $\Phi = V_L \otimes V_R \cong V_0 \oplus V_1$.)
5. **T. Kerler (1993); H. Wenzl (1988).** Braided tensor category colour chirality and Hecke quotient cut to at most three rows (`N34`).
