# Filtered continuation and functional equations: what is really transcendental

Date: 2026-12-07. Epic qou-dk7p (transcendental strangler). PR #12830, issue #12829.

The owner asked for the analytic-continuation domains of `Γ` and `ζ` to be set up as filtrations, and for the result to be used to understand functional equations. Why do they hold, what is special about them, are there others, do they exhaust what a surface allows, and what does a functional equation look like before the archimedean place? The owner also asked that the answer serve as the meta-strategy for the strangler ("see what's really transcendental").

## 1. What is now in Lean

All of it is in `QOU/Transcendental/Zeta/`, sorry-free, with standard axioms only, and clean on all 9 strangler ratchets.

| File | Statement | Content |
|---|---|---|
| `AdelicContinuation.lean` | `adelic_continuation` | The Tate decomposition over ℚ, place by place. **∞:** `2·mellin(e^{−πx²}) = Γ_ℝ`. **Γ:** `(s)_n Γ(s+n)⁻¹ = Γ(s)⁻¹` for every `s`, and `Γ⁻¹` is entire. **Γ-polar:** `(−n)_n = (−1)^n n!` and `n!(s+n)Γ(s) → (−1)^n`. **p:** `(1 − p^{−s})L = 1`. **𝔸:** `Λ = Γ_ℝ ζ` and the Euler product, for `Re s > 1`. **ξ:** `Λ₀` is entire, `Λ₀(1−s) = Λ₀(s)`, and `s(s−1)Λ = s(s−1)Λ₀ + 1`. |
| `FilteredContinuation.lean` | `Filtration f`, `gammaInvFiltration`, `zetaFiltration`, `filtered_continuation` | A filtration is an increasing chain of open domains `D k` with a fraction-free representation `P k · f = G k` on each. **Γ⁻¹:** `D k = {Re s > −k}` and `Γ(s+k)·Γ(s)⁻¹ = (s)_k`; the domains exhaust ℂ. **ζ:** `D k = {Re s > 1−k} \ {1}` and `(1 − 2^{1−s})ζ = Hasse sum`; level `k` is absolutely convergent by Sondow's bound, and the domains exhaust `ℂ \ {1}`. |

## 2. What the filtration shows is transcendental

Both filtrations have the same shape. Each level moves one unit to the left, and the step from level `k` to level `k+1` is an identity in a polynomial or binomial ring:

- for `Γ⁻¹` the step is the Pochhammer factor `(s)_{k+1} = (s)_k (s+k)`, which is divided-power data: `(s)_k = k!·C(s+k−1, k)`;
- for `ζ` the step is one more Newton difference, `Δ_{k+1} = Δ ∘ Δ_k` (binomial coefficients), and Sondow's bound raises the exponent by one.

Only two inputs are transcendental:

1. **Level 0 of each filtration.** For `Γ` this is the Euler integral on `Re s > 0`. For `ζ` it is the Dirichlet series and Euler product on `Re s > 1`.
2. **The functional equation.** This is the one step that is not a level-by-level move. It reflects `D_0` onto `{Re s < 0}` instead of extending to the left by one.

Every other line is algebra. This is the strangler target for the whole `Zeta/` directory: one archimedean statement per filtration (level 0), one archimedean statement for the reflection, and everything else algebraic in Core. That is the "one archimedean step per module" rule of the per-theorem audit, read off the mathematics rather than imposed.

## 3. Why functional equations hold

In every known case the functional equation is a **self-duality**:

- **ℚ (Riemann, Tate).** Poisson summation on `𝔸/ℚ`. The Gaussian `e^{−πx²}` and `1_{ℤ̂}` are their own Fourier transforms, so the global zeta integral is symmetric under `f ↦ f̂`, `s ↦ 1−s`. Over ℚ this is the same as theta modularity, `θ(1/t) = √t θ(t)`, which is the input Mathlib uses (`completedRiemannZeta₀_one_sub`).
- **Curves over 𝔽_q (Weil, Schmidt).** Riemann–Roch with Serre duality, `D ↦ K − D`. The zeta function is a rational function `Z(T) = L(T)/((1−T)(1−qT))`, with `deg L = 2g`. The functional equation `Z(1/(qT)) = q^{1−g} T^{2−2g} Z(T)` is a coefficient symmetry of `L`, `a_{2g−i} = q^{g−i} a_i`. It is **purely algebraic, with no archimedean place**. This is the pre-archimedean prototype the owner asked about.
- **Compact hyperbolic surfaces (Selberg).** The trace formula, with spectral and geometric sides dual to each other. For a surface with Euler characteristic `χ` (Bring: `χ = −6`, `QOU.BringRegularMap.euler`), the gamma factor is the Barnes double gamma raised to the power `−χ`. That is the analogue of the `2 − 2g` in the function-field equation, which also carries `χ`.

## 4. What is special, and whether these exhaust what a surface allows

- **Rigidity (Hamburger, 1921).** A Dirichlet series with the functional equation of `ζ`, the same gamma factor and finitely many poles is a constant multiple of `ζ`. The functional equation together with the Euler product pins the function down.
- **On a surface the shape is forced.** In the function-field case the exponent in the functional equation is the degree of the canonical class, `2g − 2 = −χ`. In the Selberg case the gamma factor is the zeta-regularised determinant of the Laplacian on the sphere or plane model, raised to the power `−χ`. In both cases the topology of the surface fixes the shape: the gamma factor is a local factor of the Euler characteristic. Functional equations of a different shape on the same surface would need a different self-duality. For curves, the Weil conjectures (Deligne) show that the only freedom is in `L`, a polynomial with the weighted palindrome symmetry above.
- **Tate's thesis gives every Hecke L-function at once.** The same adelic argument, with a character, proves the functional equation for every Grössencharacter. The family obtained is "all functional equations from one self-dual test function on `GL₁`".

## 5. Pre-archimedean form, and the next Lean targets

The function-field functional equation is algebraic and fraction-free, and it carries `χ`. It is the right "pre-archimedean" statement to formalise next. Proposed targets, in order:

1. **Weighted palindrome.** For a polynomial `L` of degree `2g` over a commutative ring, `q^g T^{2g} L(1/(qT)) = L(T)` if and only if `a_{2g−i} = q^{g−i} a_i`. Use `Polynomial.reverse` and keep it fraction-free.
2. **Riemann–Roch implies the functional equation, abstractly.** From counts `A_n` of effective classes satisfying Riemann–Roch and Serre duality, derive (1). This is pure algebra.
3. **Strong approximation over ℚ, algebraic core.** `ℚ/ℤ ≅ ⊕_p ℤ[1/p]/ℤ` (partial fractions). This turns Mathlib's theta input into adelic Poisson summation. Mathlib's `FiniteAdeleRing` has almost no API yet, so state the rational core first.
4. **Bring's factor at ∞.** Sarnak's `det_ζ(Δ − s(1−s))·(Barnes Γ₂ factor)^{−χ}` goes in the same slot as `Γ_ℝ`, with `χ` taken from `QOU.BringRegularMap.euler`. The finite side is the Bring thread's `QOU.BringSelbergZetaFormal.eulerFactor`. Mathlib has no Barnes `Γ₂`. Its shift identity `Γ₂(s+1) = Γ₂(s)/Γ(s)` (up to normalisation) is again a Pochhammer-type level step, so the filtration above carries over.

## Literature

- Tate, *Fourier analysis in number fields and Hecke's zeta functions* (thesis 1950; Cassels–Fröhlich 1967).
- Hamburger, *Über die Riemannsche Funktionalgleichung der ζ-Funktion*, Math. Z. 10 (1921).
- Hasse (1930); Sondow, Proc. AMS 120 (1994).
- Weil, *Sur les courbes algébriques et les variétés qui s'en déduisent* (1948); Schmidt (1931).
- Selberg (1956); Sarnak, *Determinants of Laplacians*, CMP 110 (1987).
- Loeffler–Stoll, *Formalizing zeta and L-functions in Lean* (2025), arXiv:2503.00959.
- Mercuri, *Formalising the local compactness of the adele ring* (2024), arXiv:2405.19270.
