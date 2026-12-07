The idea is that the bar is substitution of $-X$ for $X$, and substitution of anything for $X$ is a ring homomorphism $R[X] \to R[X]$. So the bar automatically respects sums, products and constants, and everything else follows from what it does to the single element $X$. A monomial $X^n$ picks up one sign per factor of $X$, which is why even and odd degrees behave differently.

**Step 1. The bar is a ring involution.** For a fixed polynomial $r$, the map $p \mapsto p(r)$ is the unique ring homomorphism $R[X] \to R[X]$ that fixes $R$ and sends $X$ to $r$. With $r = -X$ this is the bar, so $\overline{p + p'} = \overline p + \overline{p'}$, $\overline{p\,p'} = \overline p\,\overline{p'}$, $\overline 1 = 1$, and $\overline c = c$ for every constant $c \in R$. Applying the bar twice substitutes $-(-X) = X$ for $X$, so $\overline{\overline p} = p$.

**Step 2. The indeterminate and the monomials.** By definition $\overline X = -X$. Since the bar is multiplicative, $\overline{X^n} = (\overline X)^n = (-X)^n = (-1)^n X^n$. For $n = 2m$ the sign is $((-1)^2)^m = 1$, so $X^{2m}$ is bar-symmetric; for $n = 2m+1$ the sign is $-1$, so $X^{2m+1}$ is bar-anti-symmetric.

**Step 3. The bar on coefficients.** Writing $p = \sum_n a_n X^n$ and using additivity with Step 2,
$$
  \overline p = \sum_n (-1)^n a_n X^n .
$$
So $\overline p = p$ exactly when $a_n = -a_n$, that is $2a_n = 0$, for every odd $n$.

**Step 4. The bar-symmetric subring.** An element of $R[X^2]$ has $a_n = 0$ for every odd $n$, so it is bar-symmetric by Step 3. If $2$ is not a zero divisor in $R$, then $2a_n = 0$ forces $a_n = 0$, so every bar-symmetric polynomial has only even powers and lies in $R[X^2]$. Over $\mathbb{F}_2$ the condition $2a_n = 0$ is empty: $-1 = 1$, so $\overline X = X$ is bar-symmetric while $X \notin \mathbb{F}_2[X^2]$, and the inclusion is strict. $\square$

In Lean, `QOU.BraidKnot.PolynomialBarInvolution` defines the bar as `p.comp (-X)`. Step 1 is `barPoly_add`, `barPoly_mul`, `barPoly_one`, `barPoly_C` and `barPoly_involutive`; Step 2 is `barPoly_X`, `barPoly_X_pow`, `barPoly_X_pow_even` and `barPoly_X_pow_odd`; Step 3 is `coeff_barPoly`; Step 4 is `barPoly_fixed_iff` together with the counterexample `zmod2_X_bar_fixed`.
