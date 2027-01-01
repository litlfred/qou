The sub-shells of shell $n$ have sizes $1, 3, 5, \ldots, 2n-1$, and odd numbers stack into squares: an $n \times n$ square of cells becomes an $(n+1)\times(n+1)$ square when an L-shaped border of $2n+1$ cells is added. The orbital count $n^2$ is this picture, the capacity $2n^2$ is the same count with each orbital holding two spin states, and the $q$-integers carry the identical bookkeeping before $q$ is set to $1$.

**Orbital count.** The argument is by induction on $n$. For $n = 0$ the sum is empty and equals $0 = 0^2$. If $\sum_{\ell=0}^{n-1}(2\ell+1) = n^2$, then adding the next sub-shell $\ell = n$ gives
$$
  n^2 + (2n+1) \;=\; (n+1)^2 ,
$$
which is the border step of the picture. Hence $\sum_{\ell=0}^{n-1}(2\ell+1) = n^2$ for every $n$.

**Capacity.** Each sub-shell term is multiplied by the same spin factor $2$, and a constant factor comes out of a finite sum, so $\sum_{\ell=0}^{n-1} 2(2\ell+1) = 2n^2$. This is the count of bonding sites at level $n$ in the sense of [the shell capacity](#def:electron-shell-braid-capacity).

**The $q \to 1$ value.** The $q$-integer is a sum of $m$ monomials,
$$
  [m]_q \;=\; \frac{q^m - q^{-m}}{q - q^{-1}} \;=\; q^{m-1} + q^{m-3} + \cdots + q^{-(m-1)} ,
$$
and each monomial equals $1$ at $q = 1$, so $[m]_1 = m$. With $q = e^{t}$ this is $\sinh(mt)/\sinh t = U_{m-1}(\cosh t)$, the bar-even Chebyshev evaluation named in the statement. Therefore $[n]_q^2$ specialises to $n^2$ and $[2\ell+1]_q$ to $2\ell+1$, and both integer identities above are the $q = 1$ values of $[n]_q^2$ and of $2[n]_q^2$.

**The identity holds before specialisation.** The integer identity is the shadow of the $q$-Clebsch–Gordan identity $[n]_q^2 = \sum_{\ell=0}^{n-1}[2\ell+1]_q$. To prove it without dividing by $q - q^{-1}$, clear the negative powers. Put $x = q^{2}$ and $S(m) = 1 + x + \cdots + x^{m-1}$, so that $q^{m-1}[m]_q = S(m)$. Multiplying the identity by $q^{2(n-1)}$ turns it into
$$
  S(n)^2 \;=\; \sum_{\ell=0}^{n-1} x^{\,n-1-\ell}\, S(2\ell+1),
$$
a statement about polynomials in $x$ that makes sense in every commutative ring. It is proved by induction on $n$; for $n = 0$ both sides are $0$. Passing from $n$ to $n+1$ multiplies every old term on the right by $x$ and adds the new term $S(2n+1)$, so by the induction hypothesis the right side becomes $x\,S(n)^2 + S(2n+1)$. On the left, $S(n+1) = S(n) + x^{n}$. Splitting $S(2n+1) = S(n) + x^{n}S(n+1)$ into its first $n$ and last $n+1$ terms, the two sides differ by
$$
  S(n)\bigl((1-x)\,S(n) - (1 - x^{n})\bigr),
$$
and the bracket vanishes because the geometric sum telescopes, $(1-x)\,S(n) = 1 - x^{n}$. That telescoping is the only place where the factor $q - q^{-1}$ would otherwise have been divided out. Setting $x = 1$ makes every $S(m)$ equal to $m$, and the cleared identity becomes the orbital count, which is why the two computations agree.

The proof uses only arithmetic of $q$-integers. The further reading of the shell's state space as the self-fusion $V \otimes V$ of one angular object is a modelling hypothesis of the chapter, and nothing above depends on it. $\qquad\blacksquare$
