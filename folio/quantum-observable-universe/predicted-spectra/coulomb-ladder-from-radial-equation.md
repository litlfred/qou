Let $R$ be a commutative ring and let $\nu, p, b \in R$. A function $u = r^{\nu} e^{-pr} P(r)$ with $P \in R[X]$ is read through its polynomial factor: $r\,\tfrac{d}{dr}$ acts on $u$ as the operator
$$
  \theta P = X P' + (\nu - pX)\, P
$$
on $P$, and $r^2 u'' = (r\tfrac{d}{dr})^2 u - r\tfrac{d}{dr} u$. Say that $P$ solves the *radial Coulomb equation* $r^2 u'' = \bigl(\nu(\nu - 1) - 2br + p^2 r^2\bigr) u$ if
$$
  \theta(\theta P) - \theta P = \bigl(\nu(\nu - 1) - 2bX + p^2 X^2\bigr) P .
$$

1. *(Quantisation.)* If $P$ solves the radial Coulomb equation and has degree $n$, then
$$
  2\,\bigl(p\,(n + \nu) - b\bigr)\cdot \operatorname{lead}(P) = 0 .
$$
In particular, if the leading coefficient of $P$ is not a zero divisor, then $2b = 2p\,(n + \nu)$.
2. *(Existence.)* For every $n \ge 0$ the polynomial
$$
  L_{\nu,p,n}(X) = \sum_{k=0}^{n} (-2p)^k \binom{n}{k} \prod_{j=k}^{n-1} (2\nu + j)\; X^k ,
$$
which is $n!\,L_n^{(2\nu - 1)}(2pX)$ written without a division, solves the radial Coulomb equation with $b = p\,(n + \nu)$. Its constant term is $\prod_{j<n}(2\nu + j)$ and its coefficient of $X^n$ is $(-2p)^n$.
3. *(Levels.)* Let $\tau, \kappa, E \in R$ with $E = -\tau p^2$ and $\kappa = 2\tau b$, let $\ell \ge 0$, and let $P$ solve the radial Coulomb equation with $\nu = \ell + 1$, with degree $n_r$ and leading coefficient not a zero divisor. Then, with $n = n_r + \ell + 1$,
$$
  4\tau\, n^2 E = -\kappa^2 .
$$
4. *(From space to the radial equation.)* Let $A$ be a commutative $R$-algebra with $R$-derivations $\partial_a$ indexed by a finite set of size $d$, and elements $x_a, r, t, e \in A$ with $\partial_a x_c = \delta_{ac}$, $\sum_a x_a^2 = r^2$, $rt = 1$, $\partial_a r = x_a t$ and $\partial_a e = -p\, x_a t\, e$. Write $\Delta = \sum_a \partial_a \partial_a$. Let $H \in A$ satisfy $\sum_a x_a \partial_a H = \ell H$ and $\Delta H = 0$, and let $2\nu = 2\ell + d - 1$ in $R$. For $\psi = e\, P(r)\, H$,
$$
  r\,\bigl(\Delta\psi + 2b\,t\,\psi - p^2 \psi\bigr) = e \cdot \bigl(XP'' + 2(\nu - pX)P' + 2(b - p\nu)P\bigr)(r) \cdot H ,
$$
and $\psi = e\, L_{\nu,p,n}(r)\, H$ satisfies $\Delta\psi + 2p\,(n + \nu)\, t\, \psi = p^2 \psi$ for every $n$. When $d = 3$ one may take $\nu = \ell + 1$, with coupling $b = p\,(n + \ell + 1)$.

As an immediate consequence of part 1, when $2$ is also not a zero divisor the ladder reads $b = p\,(n + \nu)$. A *bound state* here means a solution of the stated shape, a polynomial times $r^{\nu} e^{-pr}$; that the square-integrable solutions of the radial equation on $r > 0$ are exactly these is classical analysis \cite{bethesalpeter1957} and is not used. In part 4, $t$ plays the part of $1/r$ and $e$ of $e^{-pr}$; neither is needed as a function, only through the stated derivative rules. Part 3 gives the same cleared level identity $4\tau n^2 E_n = -\kappa^2$ as Proposition \ref{prop:bohr-model-from-scale-balance}, here from the radial equation and without the scale balance.

**Remark (classical formula recovered).** Part 3 is the hydrogen spectrum. With the kinetic term $-\tau\bigl(\tfrac{d^2}{dr^2} - \ell(\ell + 1)/r^2\bigr)$ and the potential $-\kappa/r$, the levels are $E_n = -\kappa^2/(4\tau n^2)$, the Bohr levels \cite{bohr1913}, and they depend on $n_r$ and $\ell$ only through the principal number $n = n_r + \ell + 1$. Parts 2 and 4 give the classical eigenfunctions, a Laguerre polynomial in $2pr$ times $e^{-pr}$ times a harmonic polynomial of degree $\ell$, in any dimension $d$ \cite{bethesalpeter1957}.
