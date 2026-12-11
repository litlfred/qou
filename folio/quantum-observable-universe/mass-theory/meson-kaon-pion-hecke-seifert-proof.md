The ratio is a product by definition, so the proof evaluates its two
factors separately: an algebraic one, read off the eigenvalues of a Hecke
generator, and a topological one, read off the base orbifolds of the two
torus-knot complements.

**The Hecke character.** In $H_3(q)$ each generator satisfies
$\sigma_i^2 = h\sigma_i + 1$, so on any representation its eigenvalues lie
in $\{q, -q^{-1}\}$, and it is diagonalisable whenever these two roots are
distinct ($q^2 \neq -1$). On the two-dimensional irreducible representation $(2,1)$,
$\sigma_1$ cannot act by a scalar: it is conjugate to $\sigma_0$ by the
braid relation, so both would be the same scalar and every subspace would
be invariant. Hence $\sigma_1$ has eigenvalues $q$ and $-q^{-1}$, once each
(in the [seminormal basis](../braids-and-knots/hoefsmit-binding-amplitude.md)
this is visible for $\sigma_0$, which is diagonal). Raising to an odd power
$n$ keeps the eigenvectors, so

$$
  \chi^{(2,1)}(\sigma_1^n)
  = q^n + (-q^{-1})^n
  = q^n - q^{-n}
  = h \cdot [n]_q ,
$$

the last step being the definition of the balanced $q$-integer
$[n]_q = (q^n - q^{-n})/(q - q^{-1})$. For $n = 5$ this is $q^5 - q^{-5}$.

**The Seifert ratio.** The complement of the torus knot $T(2,n)$ is
Seifert fibred over a disc with two cone points, of orders $2$ and $n$.
The size of this base is measured by
$1 - \tfrac{1}{2} - \tfrac{1}{n}$ (minus its orbifold Euler
characteristic), and $V_S$ is $2\pi$ times it:

$$
  V_S(T(2,3)) = 2\pi\cdot\tfrac{1}{6} = \frac{\pi}{3}, \qquad
  V_S(T(2,5)) = 2\pi\cdot\tfrac{3}{10} = \frac{3\pi}{5}.
$$

The factor $2\pi$ cancels in the quotient, which is the rational number
$\tfrac{3}{10} \big/ \tfrac{1}{6} = \tfrac{9}{5}$.

**Assembly.** Squaring the Seifert ratio and multiplying by the character,

$$
  \chi^{(2,1)}(\sigma_1^5) \times \Bigl(\frac{9}{5}\Bigr)^{2}
  = \frac{81}{25}\,\bigl(q^5 - q^{-5}\bigr).
$$

The character step uses only the Hecke relation, so it holds over any
coefficient ring in which $q$ is a unit. The Seifert step divides by $6$
and $10$, so it needs $2$, $3$ and $5$ invertible. Nothing in the
argument depends on a measured value; the exponent $2$ is part of the
definition, not something the proof derives. $\square$
