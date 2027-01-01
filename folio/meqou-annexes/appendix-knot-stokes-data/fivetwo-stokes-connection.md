For $\operatorname{Re} b > 0$ let $\varphi_b$ be Faddeev's quantum dilogarithm, normalised as in [the theorem on $4_1$](#thm:figure-eight-borel-singularity), and $Q = b + b^{-1}$. For a complex number $\zeta$ put
$$
  J(b; \zeta) = \int_{-\infty}^{\infty} \varphi_b(w)^3\, e^{-2\pi i (w^2 - Qw)}\, e^{2\pi i \zeta w}\, dy, \qquad
  J'(b; \zeta) = \int_{-\infty}^{\infty} \varphi_b(w)^3\, e^{-\pi i (w^2 - Qw)}\, e^{2\pi i \zeta w}\, dy,
$$
where $w = h + iy$ with a small $h > 0$. The first integral converges for $-\operatorname{Re} Q < \operatorname{Re}\zeta < \tfrac12 \operatorname{Re} Q$, and the second for $-\tfrac12\operatorname{Re} Q < \operatorname{Re}\zeta < \operatorname{Re} Q$. $J(b; 0)$ is the state integral of the knot $5_2$ \cite{andersen-kashaev2014,garoufalidis-gu-marino2023peacock}.

1. *(The mirror image.)* For real $b > 0$ and $\zeta$ in the strip of the first integral,
$$
  \overline{J(b; \zeta)} = e^{-\pi i (b^2 + b^{-2} + 3)/2}\, J'(b; -\bar\zeta) .
$$

2. *(Continuation.)* For $\operatorname{Re} b > 0$ and $\operatorname{Im} b > 0$ both integrals extend to entire functions of $\zeta$.

3. *(Connection.)* Let $\operatorname{Re} b > 0$ and $\operatorname{Im} b > 0$, and put $b' = i/b$ and $\tilde q = e^{-2\pi i/b^2}$. Let $S^{+}(q)$ be the [Stokes matrix of $5_2$](#prop:fivetwo-stokes-unimodular). Its entries converge at $q = \tilde q$, and
$$
  \bigl( J'(b'; b'),\ J'(b'; 0),\ J'(b'; -b') \bigr)\, R
  = e^{-\pi i (b - b^{-1})^2/2}\, \bigl( J(b; -b^{-1}),\ J(b; 0),\ J(b; b^{-1}) \bigr)\, T\, S^{+}(\tilde q) ,
$$
where
$$
  R = \begin{pmatrix} 0 & 0 & -1 \\ 1 & 1 & 0 \\ 0 & 1 & 0 \end{pmatrix}, \qquad
  T = \begin{pmatrix} 0 & 0 & -1 \\ -3 & 1 & 0 \\ 1 & 0 & 0 \end{pmatrix}.
$$

**What the formula says**

The matrix $R$ is the right factor in the definition of $S^{+}$, and $R$ and $T$ have determinant $-1$ and $1$. So up to two constant changes of basis, $S^{+}(\tilde q)$ is the matrix that expresses three values of one integral through three values of another. The formula is exact. It holds to all orders in $\tilde q$, for every $b$ in the quadrant. Its first column is
$$
  J'(b'; 0) = e^{-\pi i (b - b^{-1})^2/2} \bigl( -S^{+}_{31}\, J(b; -b^{-1}) + (S^{+}_{21} - 3 S^{+}_{11})\, J(b; 0) + S^{+}_{11}\, J(b; b^{-1}) \bigr) .
$$

The two sides belong to opposite half planes. The integrand of $J'(b'; 0)$ does not change when $b'$ is replaced by $1/b' = -ib$, and $(-ib)^2 = -b^2$. So the left side is the integral of the mirror image at $-\tau$, where $\tau = b^2$ is the variable of the right side.

**Known results**

The bilinear expression of $J(b; 0)$ in $q$-series and $\tilde q$-series is due to Garoufalidis and Kashaev \cite{garoufalidis-kashaev2017}. Garoufalidis, Gu and Mariño \cite{garoufalidis-gu-marino2023peacock} extend it to integer shifts of $\zeta$, and they note that these integrals are entire functions of the shift. They obtain $S^{+}(q)$ in another way: they compare the $q$-series with numerical Borel sums of the perturbative series of $5_2$ as $\tau \to 0$. The theorem starts from the integrals and uses no Borel sums. Its proof includes all constants.

**Non-claims**

The theorem is about the integrals. It does not say that the integrals are the Borel sums of the perturbative series of $5_2$, and it does not find the singularities of their Borel transforms. The singularities are in [the theorem on the Borel transforms of $5_2$](#thm:fivetwo-borel-singularities).
