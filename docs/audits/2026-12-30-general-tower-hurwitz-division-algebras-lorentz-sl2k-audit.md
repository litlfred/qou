# General-Tower Pillar T19: Hurwitz Normed Division Algebras (`ℝ, ℂ, ℍ, 𝕆`), Exact 1/2/4/8-Square Composition, Sedenion Zero-Divisor Obstruction, & `SL(2, 𝕂) ≅ Spin(1, d)` Spacetime Ladder (`d = 2, 3, 5, 9`)

**Date:** 2026-12-30  
**Scope:** General QOU Tower Pillar T19 — Completing the Cartan–Bott–Lovelock–Hurwitz geometry cycle by connecting the Bott mod-`8` spinor exhaustion (`#22124`) and global Lovelock–Weyl gravity uniqueness (`#22138`) directly to the four Hurwitz normed division algebras (`ℝ, ℂ, ℍ, 𝕆`) and the constructive sedenion (`n = 16`) zero-divisor breakdown, with ZERO `3+1D` or Standard Model assumptions up front.  
**Lean File:** `folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerHurwitzDivisionAlgebrasAndLorentzSL2KBridge.lean`  
**Probe & Witness:** `computations/standard_model/general_tower_hurwitz_division_algebras_sl2k_probe.py` / `computations/standard_model/general-tower-hurwitz-division-algebras-sl2k.witness.json`  
**Honesty Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "independent"`, zero raw JSON floats, zero numerical quadrature calls.

---

## 1. Executive Summary

Building the iterated Cayley–Dickson doubling tower `(a, b) * (c, d) = (a c - d̄ b, d a + b c̄)` directly over ANY commutative ring `[CommRing R]` yields four exact, first-principles algebraic theorems linking Hurwitz division algebras to Lorentzian spacetime dimensions:

1. **Exact `[CommRing R]` Norm-Composition Identities (`n = 1, 2, 4, 8`):**
   - `n = 1` (`ℝ`): `(a b)^2 = a^2 b^2`;
   - `n = 2` (`ℂ`, **Brahmagupta–Fibonacci 2-square identity**): `|z w|^2 = |z|^2 |w|^2`;
   - `n = 4` (`ℍ`, **Euler 4-square identity**): `|q r|^2 = |q|^2 |r|^2`;
   - `n = 8` (`𝕆`, **Degen–Graves 8-square identity**): `|x y|^2 = |x|^2 |y|^2`.
2. **Constructive Cayley–Dickson Property-Loss Chain & Sedenion (`n = 16`) Zero-Divisor Obstruction:**
   - `ℝ` (`n = 1`): ordered, commutative, associative, alternative;
   - `ℂ` (`n = 2`): loses order, keeps commutativity and associativity (proved over `[CommRing R]`);
   - `ℍ` (`n = 4`): loses commutativity (`e_1 e_2 ≠ e_2 e_1`), keeps associativity (proved over `[CommRing R]`);
   - `𝕆` (`n = 8`): loses associativity (`(e_1 e_2) e_4 = +e_7 ≠ -e_7 = e_1 (e_2 e_4)`), keeps norm composition;
   - **`𝕊` (`n = 16`, sedenions): CONSTRUCTIVE ZERO-DIVISOR BREAKDOWN!** The explicit nonzero elements `x = e_1 + e_{10}` (`|x|^2 = 2`) and `y = e_4 - e_{15}` (`|y|^2 = 2`) satisfy **`x * y = 0`** (`|x y|^2 = 0 ≠ 4 = |x|^2 |y|^2`), constructively proving from first principles that Cayley–Dickson division and norm composition terminate at `n = 8`.
3. **Exact `Herm_2(𝕂)` Minkowski Light-Cone & `SL(2, 𝕂) ≅ Spin(1, d)` Ladder (`d = 2, 3, 5, 9`):**
   - For all four Hurwitz algebras (`k = 1, 2, 4, 8`), `2 × 2` Hermitian elements `X = [[t + x, z], [z̄, t - x]]` have real dimension `D = k + 2 ∈ {3, 4, 6, 10}` (`d = k + 1 ∈ {2, 3, 5, 9}`) and exact Minkowski determinant $\det(X) = (t + x)(t - x) - |z_{\mathbb{K}}|^2 = t^2 - x^2 - |z_{\mathbb{K}}|^2$ of signature `(1, d)`!
   - Exact Lorentz Lie dimension $\dim \mathfrak{so}(1, k + 1) = (k + 2)(k + 1)/2 \in \{3, 6, 15, 45\}$ and exact minimal spinor real dimension $2 k \in \{2, 4, 8, 16\}$ match Bott mod-`8` (`#22124`) identically!
4. **Double Uniqueness of `𝕂 = ℂ` (`k = 2`, `d = 3`, `D = 4`, `SL(2, ℂ)`):**
   - **Algebraic Uniqueness:** `ℂ` is the UNIQUE Hurwitz division algebra that is simultaneously non-ordered (admitting complex chirality), commutative, AND associative.
   - **Spinor–Anomaly–Gravity Triple Lock:** `ℂ` (`d = 3, D = 4`) is ALSO the UNIQUE Hurwitz algebra whose spacetime is even (`D % 2 = 0`, chiral Weyl spinors) AND free of Alvarez-Gaumé–Witten pure gravitational anomalies (`D % 4 ≠ 2`, `#22124`), coinciding identically with global Lovelock–Weyl uniqueness (`#22138`: `N_Weyl = 10 > 0`, `n_grav = 2`, `N_Lov_extra = 0`)!

---

## 2. Complete Hurwitz–Lorentz–Bott–Lovelock Unification Table

| Algebra `𝕂` | Dim `k` | Spatial `d = k+1` | Spacetime `D = k+2` | `SL(2, 𝕂) ≅ Spin(1, d)` | `dim so(1, d)` | Min Spinor Real Dim (`2k`) | Bott Class (`#22124`) | Lovelock Extra (`#22138`) | Pure Grav Anomaly? |
|---|---:|---:|---:|---|---:|---:|---|---:|---|
| `ℝ` | `1` | `2` | `3` | `SL(2, ℝ) ≅ Spin(1, 2)` | `3` | `2` | Real Majorana (non-chiral) | `0` (`N_Weyl = 0`) | No (odd `D`) |
| **`ℂ`** | **`2`** | **`3`** | **`4`** | **`SL(2, ℂ) ≅ Spin(1, 3)`** | **`6`** | **`4`** | **Complex Weyl + Massive Majorana** | **`0` (`N_Weyl = 10`)** | **No (`D % 4 = 0`)** |
| `ℍ` | `4` | `5` | `6` | `SL(2, ℍ) ≅ Spin(1, 5)` | `15` | `8` | Symplectic-Majorana–Weyl (pseudoreal) | `1` (`E_4` GB) | **Yes (`D = 6`)** |
| `𝕆` | `8` | `9` | `10` | `SL(2, 𝕆) ≅ Spin(1, 9)` | `45` | `16` | Majorana–Weyl (real chiral) | `3` (`E_4, E_6, E_8`) | **Yes (`D = 10`)** |
| `𝕊` (obstructed) | `16` | — | — | **Breaks (zero divisors!)** | — | — | `x = e_1 + e_{10}`, `y = e_4 - e_{15}` ⇒ `x y = 0` | — | — |

---

## 3. Formal Verification Summary

- **Lean `v4.35.0` File:** `GeneralTowerHurwitzDivisionAlgebrasAndLorentzSL2KBridge.lean` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, pure `[CommRing R]` / `ℕ`, zero forbidden tokens, zero global typeclasses).
- **Dual-Engine Probe:** `flint.arb` (`135` dps) + `mpmath` (`130` dps) + exact SymPy across `30` certified quantities (`60` witness assertions) with `95`-dps parity tolerance and `0` raw JSON floats.

---

## Literature

1. A. Hurwitz, *Über die Composition der quadratischen Formen von beliebig vielen Variablen*, Nachr. Ges. Wiss. Göttingen, Math.-Phys. Kl., 309–316 (1898).
2. J. F. Adams, *On the non-existence of elements of Hopf invariant one*, Ann. of Math. **72**, 20–104 (1960).
3. T. Kugo and P. Townsend, *Supersymmetry and the division algebras*, Nucl. Phys. B **221**, 357–380 (1983).
4. A. Sudbery, *Division algebras, (pseudo)orthogonal groups and spinors*, J. Phys. A **17**, 939–955 (1984).
5. J. C. Baez, *The Octonions*, Bull. Amer. Math. Soc. **39**, 145–205 (2002), `arXiv:math/0105155`.
6. J. C. Baez and J. Huerta, *Division algebras and supersymmetry I*, Proc. Symp. Pure Math. **81**, 65–80 (2010), `arXiv:0909.0551`.
