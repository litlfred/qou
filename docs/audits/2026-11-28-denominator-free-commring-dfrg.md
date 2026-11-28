# Audit Report — Denominator-Free `[CommRing R]` Reformulation (`qou-dfrg`, `2026-11-28`)

## Owner Question (`Bean qou-dfrg`)
> *"can we rewrite some of the formulas so no denominators? or somehow make it better posed in general comm ring R?"*

## Answer & Architectural Synthesis

**Yes** — denominators across QOU formulas fall into **four distinct algebraic classes**, three of which vanish **completely** over an arbitrary commutative ring `[CommRing R]` (even in positive characteristic $p > 0$) once written in the canonical ring/basis, while the fourth reduces to a minimal explicit unit localization $\mathbb{Z}[q, q^{-1}, (q - 1)^{-1}, (q^2 + 1)^{-1}]$:

1. **Factorial & Perturbative Saddle Denominators ($1/n!$ and Garoufalidis–Zagier $24^k$ / $3$-adic Cumulants) $\longrightarrow$ Divided-Power (Hurwitz) Ring $R\langle\langle u\rangle\rangle$ (`MathlibExt/DividedPowerHurwitzRing.lean`):**
   - Replacing monomials $u^n$ by Grothendieck–Berthelot divided powers $\gamma_n(u) = u^{[n]}$ equips `HurwitzSeries R` with the **denominator-free binomial Cauchy product** $(f \star g)_n = \sum_{i=0}^n \binom{n}{i} f_i g_{n-i}$ (`CommRing (HurwitzSeries R)`), divided-power derivative $\partial_{\mathrm{DP}}(f)_n = f_{n+1}$ (`dpDeriv_mul`), and **unit exponential** `expDP R` (`coeff n = 1` for all $n \ge 0$, `expDPScaled_mul`: $\exp_{\mathrm{DP}}(au) \star \exp_{\mathrm{DP}}(bu) = \exp_{\mathrm{DP}}((a+b)u)$).
   - Under `toHurwitz : PowerSeries R →+* HurwitzSeries R` ($f_n \mapsto n!\,f_n$) and the tetrahedral variable $v^2 = \frac{27}{4}\frac{\pi^2}{N^2}$, the even $4_1$ Kashaev cumulant series (`ω₂, ω₄, ω₆, ω₈`) becomes a **pure integer Hurwitz series** in `HurwitzSeries ℤ`:
     $$1\,\gamma_2 + 147\,\gamma_4 + 155919\,\gamma_6 + 627382323\,\gamma_8 \in \mathbb{Z}\langle\langle v\rangle\rangle \quad (\text{zero denominators!}).$$

2. **Odd-Denominator Catalan Period Towers ($\pi$ & $\mathrm{Vol}(4_1)$) $\longrightarrow$ Odd-Euler Picard–Fuchs D-Module (`QOU/Core/DenominatorFreeCommRingFormulations.lean` §1):**
   - The central-binomial series $B(X) = \sum_{n \ge 0} \binom{2n}{n} X^n \in R[[X]]$ (`B_n = (n + 1) C_n`) has **pure integer coefficients** and satisfies the denominator-free Picard–Fuchs equation
     $$(1 - 4X)\,\vartheta_X B(X) - 2X\,B(X) = 0 \quad \text{in } \mathtt{PowerSeries\;R}$$
     for **every `[CommRing R]`** (`centralBinom_picardFuchs_eq_zero`).
   - Defining the odd radial Euler operator $\mathcal{D}_{\mathrm{odd}}(f) = 2\,\vartheta_X f + f$ (`coeff n = (2n + 1) f_n`, zero `1/(2n+1)` or `1/16`), the Catalan period tower (`π/3` and `Vol(4₁)/2` at $X = 1/16$) is specified over **any** `[CommRing R]` by the denominator-free differential system `IsOddEulerPeriodTower R P1 P2`:
     $$\mathcal{D}_{\mathrm{odd}} P_1 = B(X), \qquad \mathcal{D}_{\mathrm{odd}} P_2 = P_1,$$
     satisfying the universal order-3 Picard–Fuchs annihilator `[(1 - 4X) ϑ_X - 2X] (D_odd² P2) = 0` over every `[CommRing R]` and unique wherever `ℕ`-torsion-free (`NoZeroSMulDivisors ℕ R`), while `not_exists_oddEulerPeriodTower_int` proves why unlocalized `ℤ[[X]]` has no power-series solution ($3 \nmid \binom{2}{1} = 2$).

3. **Colored-Jones / Habiro Knot Invariants $\longrightarrow$ Bar-Symmetric Chord Expansion $R[[u]]$ (`DenominatorFreeCommRingFormulations.lean` §2):**
   - Setting $u = q + q^{-1} - 2$ and defining Chebyshev chord polynomials $A_j(u) \in R[u]$ ($A_0 = 2, A_1 = 2 + u, A_{j+2} = (2 + u) A_{j+1} - A_j$) gives $A_j(q + q^{-1} - 2) = q^j + q^{-j}$ and $u \mid (2 - A_{j+1}(u))$ for every $j \ge 0$.
   - Hence $\prod_{j=1}^m (2 - A_j(u)) \in u^m R[u]$ stabilizes adically in `PowerSeries R` (`R[[u]]`) **with zero denominators to all orders over every `[CommRing R]`**, yielding:
     $$J(4_1; u) = 1 - u + 4u^2 - 35u^3 + 543u^4 - 13162u^5 + 459507u^6 - \cdots \in R[[u]].$$

4. **Rational Substrate Observables ($\hbar_q, z_D, E_0/m_e, E_{\mathrm{osc}}/m_e, F_{\mathrm{Bor}}(q)$) $\longrightarrow$ Universal Affine Scheme $\mathrm{Spec}\,\mathbb{Z}[q, q^{-1}, (q - 1)^{-1}, (q^2 + 1)^{-1}]$ (`DenominatorFreeCommRingFormulations.lean` §3):**
   - Because $h^2 + 4 = (q + q^{-1})^2 = q^{-2}(q^2 + 1)^2$ and $[3]_q! = q^{-3}(q^2 + 1)(q^4 + q^2 + 1)$ share a factor of $q^2 + 1$, $F_{\mathrm{Bor}}(q)$ simplifies to $(4 + h^2 - 3h^4 - h^6)(q^4 + q^2 + 1) q^{-4} (q^2 + 1)^{-1}$ — requiring **no primes or polynomials beyond $q, q - 1, q^2 + 1$**!
   - Thus `QouUniversalInput R` hosts **all** algebraic QOU observables natively inside `R` (`0` `ℚ`, `0` `ℝ`, `0` `[Field]`) and commutes functorially with every ring homomorphism `φ : R →+* S` (`observables_map`).
