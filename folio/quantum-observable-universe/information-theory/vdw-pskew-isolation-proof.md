The bar involution exchanges $q^2$ and $q^{-2}$, so the natural way to
split $q^2e_+ + q^{-2}e_-$ is into the average and the difference of the two
weights. The average multiplies $e_+ + e_- = 1$ and is fixed by the bar; the
difference multiplies $e_+ - e_-$ and changes sign. The hyperbolic functions
are only names for that average and difference.

By [the symmetric decomposition](#prop:hopf-link-symmetric-decomposition),
$\sigma_1^2 = q^2e_+ + q^{-2}e_-$. Write $q^2 = a + b$ and $q^{-2} = a - b$ with
$a = \tfrac12(q^2 + q^{-2})$ and $b = \tfrac12(q^2 - q^{-2})$. Then
$2\sigma_1^2 = 2a(e_+ + e_-) + 2b(e_+ - e_-) = (q^2 + q^{-2})\mathbf 1 + (q^2 - q^{-2})(e_+ - e_-)$.
The bar also sends $\sigma_1$ to $\sigma_1^{-1} = \sigma_1 - (q - q^{-1})$. This fixes $e_+ = (\sigma_1 + q^{-1})/[2]_q$,
because $\sigma_1^{-1} + q = \sigma_1 + q^{-1}$, and in the same way it fixes $e_-$.
Under $q \mapsto q^{-1}$ the first coefficient is fixed and the second changes
sign, so the two terms are the bar-even and bar-odd parts. With
$\lambda = \ln q$ (for real $q > 0$), $q^2 + q^{-2} = 2\cosh 2\lambda$ and
$q^2 - q^{-2} = 2\sinh 2\lambda$, which is the stated form. Before the
substitution, the identity holds over any commutative ring in which $q$ and
$[2]_q$ are units; the factor $2$ on the left avoids dividing by $2$. $\square$
