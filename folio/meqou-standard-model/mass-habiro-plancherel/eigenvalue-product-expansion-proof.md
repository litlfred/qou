The symmetric channel product is a product of one eigenvalue per crossing, and there are only three kinds of crossing. So $\Lambda_{\mathrm{sym}}$ is a monomial in three eigenvalues whose exponents are the crossing counts, and the logarithmic expansion is the algebra of rewriting those counts in terms of $A$ and $T$.

**Eigenvalues per crossing.** In the Hoefsmit seminormal basis ([Hoefsmit seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form)) the generator is diagonal, $T_1 = \mathrm{diag}(q, -q^{-1})$, so a crossing of the form $c\,T_1 + d\,I$ has symmetric eigenvalue $cq + d$ and antisymmetric eigenvalue $-cq^{-1} + d$:

| Crossing | $(c, d)$ | $\lambda_{\mathrm{sym}} = cq + d$ | $\lambda_{\mathrm{anti}} = -cq^{-1} + d$ |
|----------|---------|:---:|:---:|
| pp ($\sigma$) | $(1, 0)$ | $q$ | $-q^{-1}$ |
| nn ($\sigma^{-1}$) | $(1, -h)$ | $q^{-1}$ | $-q$ |
| pn (mixed) | $(1, -h/2)$ | $[2]/2$ | $-[2]/2$ |

The nn row is the quadratic relation $\sigma^{-1} = \sigma - h$ with $h = q - q^{-1}$. The pn row takes the mixed weight halfway between (the trace average of its one crossing $\sigma^{\pm 1}$), $d = -h/2$; this is the $\delta = 0$ case of the colour-tube interface factor $d = -h(1/2 - \delta/4)$, and the proof is stated for that case. For $\delta \neq 0$ both pn eigenvalues shift by $h\delta/4$, the pn factor is no longer $[2]/2$, and the closed form below changes accordingly.

**The product.** Multiplying one symmetric eigenvalue per crossing,

$$
  \Lambda_{\mathrm{sym}}
  = q^{n_{\mathrm{pp}}} \cdot (q^{-1})^{n_{\mathrm{nn}}}
    \cdot ([2]/2)^{n_{\mathrm{pn}}}
  = q^{n_{\mathrm{pp}} - n_{\mathrm{nn}}}
    \cdot ([2]/2)^{n_{\mathrm{pn}}}.
$$

Every pair of nucleons crosses once, so $n_{\mathrm{pp}} = Z(Z{-}1)/2$, $n_{\mathrm{nn}} = N(N{-}1)/2$ and $n_{\mathrm{pn}} = ZN$. The pp and nn crossings enter with opposite powers of $q$, so only their difference matters:

$$
  n_{\mathrm{pp}} - n_{\mathrm{nn}}
  = \frac{Z^2 - N^2 - (Z - N)}{2}
  = \frac{(Z{-}N)(Z{+}N{-}1)}{2}
  = T \cdot (A - 1),
$$

with the signed $T = (Z - N)/2$. This gives the first display of the statement.

**The expansion.** For $q > 0$ both factors are positive, so $\ln|\Lambda_{\mathrm{sym}}| = \ell \cdot T(A - 1) + \ell_2 \cdot ZN$. Substituting $Z = A/2 + T$ and $N = A/2 - T$ gives $ZN = A^2/4 - T^2$, and expanding,

$$
  \ln|\Lambda_{\mathrm{sym}}|
  = \ell_2 \cdot \frac{A^2}{4} + \ell \cdot T \cdot A - \ell \cdot T - \ell_2 \cdot T^2.
$$

The sign of $T$ matters: the term $\ell\,T(A-1)$ records whether pp or nn crossings are in excess, so replacing $T$ by $|T|$ would give the wrong answer whenever $N > Z$. $\square$
