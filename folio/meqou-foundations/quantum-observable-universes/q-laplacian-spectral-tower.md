Realise the $q$-Laplacian on the monomials $z^k$ as $\Delta_q = -(zD_q)^2$, with the symmetric $q$-derivative $D_q f(z) = \bigl(f(qz) - f(q^{-1}z)\bigr)/\bigl((q - q^{-1})z\bigr)$. In this monomial realisation each $z^k$ is an eigenvector of $\Delta_q$ with eigenvalue $-[k]_q^2$, so up to sign the spectrum is the $q$-integer tower

$$
  [k]_q^2, \qquad [k]_q = \frac{q^k - q^{-k}}{q - q^{-1}} \quad (k = 1, 2, 3, \ldots),
$$

and $k = 0$ gives the constant, $q$-harmonic, mode.

At the root of unity $q = \zeta_r = e^{i\pi/r}$ with $r \geq 2$, and more generally in any nonzero commutative ring whenever $q^{2r} = 1$ and $q^{2k} - 1$ is not a zero divisor for $0 < k < r$ (in an integral domain: for a primitive $2r$-th root of unity), the $q$-integer $[r]_q$ vanishes, $[1]_q, \ldots, [r-1]_q$ are not zero divisors, and the nonzero values of the tower truncate to exactly the finite set

$$
  \{\,[1]_q^2, [2]_q^2, \ldots, [r-1]_q^2\,\},
$$

**Remark (not part of the proved statement).** The truncated set is the Verlinde / ADE quantum-dimension data of the truncated representation category. The surviving quantum dimensions $[k]_q = \sin(k\pi/r)/\sin(\pi/r)$ ($1 \le k < r$) are real algebraic numbers in $\mathbb{Q}(\cos(\pi/r)) \subset \mathbb{Q}(e^{i\pi/r})$, the $2r$-th cyclotomic field. By Kazhdan–Lusztig \cite{kazhdan-lusztig1993-tensor-i} and its sequels, the semisimplified truncated category is the modular tensor category of level-$(r-2)$ $\mathrm{SU}(2)$ Wess–Zumino–Witten representations. These identifications are cited as external inputs. That equivalence concerns representation categories only; no conformal field theory is constructed here, and the real :refterm[aether]{#meqou-annexes:aether} value $q_0$ is not a root of unity, so it lies outside this truncation.
