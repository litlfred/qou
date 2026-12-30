# Active Named Choices `N20` & `N18(2)`: Quantum Torus Slot-Level Polynomial Independence and Pairwise Scalar-Exchange Unification

**Date:** 2026-12-30  
**Scope:** Pure Stage-`T2` constructive `[CommRing R]` Lean `v4.35.0` formalization ([`N20QuantumTorusLevelDegree.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N20QuantumTorusLevelDegree.lean)) closing the explicit Quantum Torus Lean gap noted in active counted choice **`N20`** and unifying its vacuum-algebra reading with **`N18` clause (2)** (*independent levels / the level premise*).

---

## 1. The Explicit Gap in `N20` & `N18`

In [`folio/meqou-foundations/introduction/intro-named-choices.md`](../../folio/meqou-foundations/introduction/intro-named-choices.md), active counted choice **`N20`** (slot-level finite degree) states:
> *"A sufficient reading: if the ring of a level is the one-letter ring that its weight element generates inside the vacuum algebra, it is $k[y]$, because a nonconstant monomial of the quantum plane has linearly independent powers; its Koszul dual is $\Lambda(\psi)$, so the level has degree 1. ... **The Lean covers the quantum plane without $x$ inverted; the level elements $(x^{-1} y)^m x^{-1}$ need the quantum torus, where the same argument runs on its Laurent-monomial basis.**"*

And active counted choice **`N18` clause (2)** (*independent levels*, the *level premise*) states:
> *"Distinct levels of a slot exchange by a scalar flip, so every set of distinct levels is a basis state, and the cost of a set is one function of its joint factor. The braiding of the slot module does not give this."*

---

## 2. Proved Stage-`T2` Theorems in Lean `v4.35.0` (`N20QuantumTorusLevelDegree.lean`)

Over **every** commutative ring `[CommRing R]` (requiring neither `[Field R]` nor `[IsDomain R]`, zero `Matrix`, zero `Classical`, zero `by_contra`, zero `ℝ/ℂ/ℚ`, zero `sorry`) and every unit `u : Rˣ` (representing $q \in R^\times$):

1. **Constructive Quantum Torus `QuantumTorus R u`:**
   Realized explicitly on the free `R`-module of Laurent monomials `(ℤ × ℤ) →₀ R` with twisted convolution
   $$(r_1 x^{a_1} y^{b_1}) \cdot (r_2 x^{a_2} y^{b_2}) = (r_1 r_2 \, u^{b_1 a_2}) \, x^{a_1 + a_2} y^{b_1 + b_2},$$
   carrying full `Ring` and `Algebra R` instances with two-sided inverses `xGen u * xInv u = 1`, `yGen u * yInv u = 1`, defining relation `yGen u * xGen u = (u : R) • (xGen u * yGen u)`, and general Laurent $q$-commutation `basis_comm_rel`.
2. **Exact Closed Form & Cartan Weight of Every Verma Slot-Level Element (`slotLevel_eq_monomial`, `slotLevel_cartan_weight`):**
   For every $m \in \mathbb{N}$, the actual slot-level weight element $w_m = (x^{-1} y)^m x^{-1}$ equals
   $$w_m = u^{-m(m+1)/2} \, x^{-(m+1)} y^m,$$
   carrying exact Cartan weight $\operatorname{wt}(x^{-(m+1)} y^m) = m - (-(m+1)) = 2m + 1$ (matching the `N18`/`N20` slot weight $K_m = q^{-(2m+1)}$ identically for all $m \in \mathbb{N}$).
3. **Universal Quantum-Torus Linear Independence & Polynomial Injectivity — Closing `N20`'s Gap (`monomial_powers_linearIndependent`, `slotLevel_powers_linearIndependent`, `slotLevel_aeval_injective`, `slotLevel_pow_ne_zero`):**
   - For **every** nonzero bidegree $(a, b) \neq (0, 0)$ and unit $c \in R^\times$, the powers $k \mapsto (c x^a y^b)^k$ are `R`-linearly independent over **every** commutative ring `[CommRing R]`.
   - Specializing to $w_m = (x^{-1} y)^m x^{-1}$ ($a = -(m+1) \neq 0$), `Polynomial.aeval (slotLevel u m) : Polynomial R →ₐ[R] QuantumTorus R u` is **injective** for every $m \in \mathbb{N}$ (`R[w_m] ≅ R[X]`, never `R[X]/(X^2)` since `w_m^k ≠ 0` in every nontrivial ring), forcing the Koszul dual of each level's symmetric ring to be the degree-1 exterior algebra $\Lambda(\psi_m)$ with $\psi_m^2 = 0$ and graded character $1 + x K_m$.
4. **Exact Pairwise Scalar-Exchange Unification with `N18` Clause (2) (`slotLevel_mul_comm`, `koszulExchangeScalar_inv`, `slotLevel_skew_triple_coherence`, `slotLevel_subset_character_eq_prod`):**
   - Inside the same vacuum quantum torus `QuantumTorus R u`, **every** pair of distinct slot levels $(m, n)$ satisfies the exact pure-scalar $q$-exchange relation
     $$w_m \cdot w_n = u^{\,n - m} \, w_n \cdot w_m$$
     with **zero** off-diagonal mixing!
   - Passing to the quadratic Koszul dual gives the $q$-skew exterior generators $\psi_m \psi_n = -u^{m-n} \psi_n \psi_m$ with $\psi_m^2 = 0$, exact inverse antisymmetry $s(m, n) s(n, m) = 1$, exact triple diamond-lemma overlap coherence for every triple $(i, j, k)$, and exact $2^r$-subset graded character
     $$\sum_{S \subseteq \mathrm{Fin}\;r} \prod_{i \in S} (x K_i) = \prod_{i \in \mathrm{Fin}\;r} (1 + x K_i).$$

---

## 3. Impact on the Active N-Table Hierarchy (`N20` & `N18`)

- **What is completely discharged:**
  1. The explicit Lean proof gap stated inside `N20` (*"The Lean covers the quantum plane without $x$ inverted; the level elements $(x^{-1} y)^m x^{-1}$ need the quantum torus"*) is now proved unconditionally over every `[CommRing R]`.
  2. Under the **single** placement premise — *the algebra of slot levels is the subalgebra generated by $\{w_m = (x^{-1} y)^m x^{-1}\}_{m \ge 0}$ inside the vacuum quantum torus $\mathcal{T}_q(R)$* — **BOTH** `N20` (finite degree 1, $R[w_m] \cong R[X]$, Koszul dual $\Lambda(\psi_m)$, $\psi_m^2 = 0$, totality $1 + x K_m \ge 1$) **AND** `N18` clause (2) (distinct levels exchange by a pure scalar factor $q^{n-m}$, yielding a $2^r$-dimensional subset basis with exact product character $\prod_m (1 + x K_m)$) follow simultaneously as algebraic theorems!
- **What stays honestly open (pending owner ruling, no silent retirement):**
  - Placing the slot-level algebra inside the vacuum quantum torus $\mathcal{T}_q(R)$ (rather than using the Verma slot module's own $U_q(\mathfrak{sl}_2)$ braiding, which truncates at two occupied levels) remains a single unified placement premise replacing the two separate assumptions of `N18(2)` and `N20`. Active N-table counts are not altered in this PR.

---

## 4. Literature

- **Manin, Yu. I. (1988).** *Quantum Groups and Non-Commutative Geometry.* Centre de Recherches Mathématiques, Université de Montréal. (Standard framework for quadratic quantum-plane/torus algebras and their Koszul-dual exterior algebras.)
- **Polishchuk, A., & Positselski, L. (2005).** *Quadratic Algebras.* University Lecture Series 37, American Mathematical Society, Ch. 2. (Koszul duality between symmetric polynomial rings $k[y]$ of global dimension 1 and degree-1 exterior algebras $\Lambda(\psi)$, and $q$-skew polynomial vs $q$-skew exterior duals.)
- **Priddy, S. B. (1970).** *Koszul resolutions.* Trans. Amer. Math. Soc. 152, 39–60. (Original characterization of Koszul algebras and Hilbert-series duality $H_A(t) H_{A^!}(-t) = 1$.)
- **Kassel, C. (1995).** *Quantum Groups.* Graduate Texts in Mathematics 155, Springer, Ch. IV & VI. (Quantum plane $k_q[x, y]$, quantum torus $k_q[x^{\pm 1}, y^{\pm 1}]$, and Verma module weight realizations.)
