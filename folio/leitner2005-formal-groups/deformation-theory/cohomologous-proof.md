The thesis gives no proof (erratum E2.9). The idea is that the two brackets differ by a coboundary, and a coboundary is what a change of variable $a \mapsto a - \lambda\varphi(a)$ does to the first coefficient of a product. So a deformation with one infinitesimal is carried to a deformation with the other. The argument works to every order $n \le \infty$, and it uses only that $2$ is invertible in $k$ and that the bracket is alternating.

**The map $\varphi$.** By [Lemma 2.2.4](#lem:skewed-cohomologous) there is a $k$-linear $\varphi\colon S\mathfrak{g}\to S\mathfrak{g}$ with

$$
\pi_<(a,b) - \tfrac12\{a,b\} = \varphi(ab) - a\varphi(b) - \varphi(a)b .
$$

At $a = b = 1$ both brackets vanish, so $\varphi(1) = 0$.

**Transport.** Let $\star_\lambda$ be a deformation of order $n$ with $\star_1 = \frac12\{\ ,\ \}$. Extend $f := \mathrm{id} - \lambda\varphi$ to power series in $\lambda$. It is invertible, because a series $u$ can be recovered from $w = u - \lambda\varphi(u)$ one coefficient at a time: $u_0 = w_0$ and $u_{N+1} = w_{N+1} + \varphi(u_N)$. In particular, if $f(u)$ and $f(v)$ agree modulo $\lambda^{n+1}$, then so do $u$ and $v$. Define

$$
a\,\hat\star_\lambda\,b := f^{-1}\big(f(a)\star_\lambda f(b)\big).
$$

*Associativity.* Applying $f$ to $(a\,\hat\star_\lambda\,b)\,\hat\star_\lambda\,c$ gives $(f(a)\star_\lambda f(b))\star_\lambda f(c)$, and applying it to $a\,\hat\star_\lambda\,(b\,\hat\star_\lambda\,c)$ gives $f(a)\star_\lambda(f(b)\star_\lambda f(c))$. These agree modulo $\lambda^{n+1}$ because $\star_\lambda$ is associative modulo $\lambda^{n+1}$ on power series, and hence so do the two triple products.

*Unit.* Since $\varphi(1) = 0$ we have $f(1) = 1$, so $1\,\hat\star_\lambda\,a = f^{-1}(f(a)) = a$, and likewise on the right.

*Infinitesimal.* Modulo $\lambda^2$ we have $f^{-1} = \mathrm{id} + \lambda\varphi$, so the coefficient of $\lambda$ in $a\,\hat\star_\lambda\,b$ is

$$
\tfrac12\{a,b\} + \varphi(ab) - \varphi(a)b - a\varphi(b) = \pi_<(a,b).
$$

For finite $n$, drop the coefficients of $\hat\star_\lambda$ above $\lambda^n$. This does not change the products modulo $\lambda^{n+1}$. So $\pi_<$ integrates to order $n$.

**The converse.** Exchanging the two brackets replaces $\varphi$ by $-\varphi$, and the same argument carries a deformation with infinitesimal $\pi_<$ to one with infinitesimal $\frac12\{\ ,\ \}$. $\square$

> **Erratum E2.9.** The thesis prints no proof. The erratum transports along $\mathrm{id} + \lambda\varphi$, which is the inverse of $f$ to first order and gives the same argument read in the other direction.
