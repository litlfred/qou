The Casimir operator is a sum of products of elements of $L$, and it is also a homotopy. This is the reason why the cohomology vanishes wherever the operator is invertible. The rest of the proof finds such an operator for simple modules and reduces the other modules to them.

**Item 1.** For $x \in L$ write $\iota_x f = f(x, \cdot)$, let $\theta_x$ be the Lie derivative on cochains, and let $\rho_x$ act on the values only, $(\rho_x f)(v) = x\, f(v)$. Then $\theta_x = \rho_x - s_x$, where $s_x f$ is the sum of the cochains obtained from $f$ by replacing one argument $v_i$ by $[x, v_i]$. Cartan's formula is $\iota_x d + d \iota_x = \theta_x$. With $h = \sum_a \rho_{e_a} \iota_{e'_a}$ it gives
$$
  dh + hd = \sum_a \bigl(d \rho_{e_a} - \rho_{e_a} d\bigr)\iota_{e'_a} + \sum_a \rho_{e_a}\theta_{e'_a}.
$$
The last sum is $C - \sum_a \rho_{e_a} s_{e'_a}$, so the claim is
$$
  \sum_a \bigl(d \rho_{e_a} - \rho_{e_a} d\bigr)\iota_{e'_a} = \sum_a \rho_{e_a} s_{e'_a}.
$$
Prove this by induction on the degree, by applying $\iota_y$ to both sides. By Cartan's formula, $\iota_y (d\rho_x - \rho_x d) = \rho_{[y,x]} - (d \rho_x - \rho_x d)\iota_y$, and $\iota_y s_x = \iota_{[x, y]} + s_x \iota_y$. The terms with $\iota_y$ on the right agree by the induction hypothesis for $\iota_y f$, because $\iota_y$ and $\iota_{e'_a}$ anticommute. What remains is
$$
  \sum_a \rho_{[y, e_a]}\, \iota_{e'_a} = \sum_a \rho_{e_a}\, \iota_{[e'_a, y]},
$$
which is the hypothesis on $\sum_a e_a \otimes e'_a$. The same hypothesis shows that $C$ commutes with $L$.

If $df = 0$ and $f$ has positive degree, then $Cf = d(hf)$; in degree $0$, $Cf = h(df) = 0$. So $C$ is zero on cohomology. If $C$ is bijective, its inverse commutes with $L$, hence with $d$, and $f = d(C^{-1} h f)$, or $f = 0$ in degree $0$.

**Item 2.** Let $J$ be the kernel of the action of $L$ on $M$. Since $L$ is semisimple, $L = I \oplus J$ with an ideal $I$. The trace form $B(x, y) = \mathrm{tr}_M(xy)$ is invariant, and it is non-degenerate on $I$: its radical $S$ in $I$ is an ideal that acts faithfully on $M$ with zero trace form, so $S$ is solvable by Cartan's criterion, and a semisimple Lie algebra has no solvable ideal except $0$. Take a basis $e_a$ of $I$ and the dual basis $e'_a$ for $B$. The invariance of $B$ says that $L$ kills $\sum_a e_a \otimes e'_a$. The trace of $C$ is $\sum_a B(e_a, e'_a) = \dim I$. This is not zero in $K$, because $M$ is not trivial, so $I \ne 0$, and the characteristic is zero. So $C \ne 0$. Its kernel is a submodule of the simple module $M$, so it is $0$, and $C$ is bijective. Item 1 applies.

**Item 3.** *Extensions.* Let $N \subseteq M$ be a submodule and let $f$ be a cocycle with values in $M$. If the image of $f$ in $M/N$ is a coboundary $dg$, lift $g$ to a cochain $g'$ of $M$, which is possible over a field. Then $f - dg'$ has values in $N$. So if $H^n(L, N)$ and $H^n(L, M/N)$ are zero, then $H^n(L, M)$ is zero. By induction on the dimension it is enough to treat simple modules, and by item 2 only trivial ones are left.

*Degree $1$.* If $M$ is trivial, a $1$-cocycle is a linear map $f$ with $f([x, y]) = 0$. A complement of the ideal $[L, L]$ is an abelian ideal, so it is $0$ and $L = [L, L]$. Hence $f = 0$.

*Degree $2$.* If $M$ is trivial and $f$ is a $2$-cocycle, then $x \mapsto f(x, \cdot)$ is a $1$-cocycle with values in the module $\mathrm{Hom}(L, M)$: written out, the two cocycle conditions are the same. By the case of degree $1$ there is a linear map $g\colon L \to M$ with $f(x, y) = (x g)(y) = -g([x, y])$, and this says $f = dg$.

*Union of submodules of finite dimension.* A cochain is determined by its values on the finitely many tuples of basis elements of $L$. These lie in a submodule $N$ of finite dimension, so all values do. A cocycle of $M$ is therefore a cocycle of $N$, and it is a coboundary there.

**Item 4.** Let $N \subseteq M$ be a submodule and $\pi\colon M \to N$ a linear map that is the identity on $N$. For $x \in L$ the map $x\pi = [x, \pi]$ is zero on $N$. So $x \mapsto x\pi$ is a $1$-cocycle with values in the module $W$ of linear maps $M \to N$ that are zero on $N$. By item 3 there is $\kappa \in W$ with $x\pi = x\kappa$ for all $x$. Then $\pi - \kappa$ commutes with $L$ and is the identity on $N$, and its kernel is the complement. $\square$

*Why a field of characteristic zero.* Item 3 and item 4 fail over a general ring. In $\mathfrak{sl}_2(\mathbb{Z})$, with $[h, e] = 2e$, $[h, f] = -2f$ and $[e, f] = h$, the coefficient of $e$ in every bracket is even. The coefficient of $e$ modulo $2$ is therefore a nonzero $1$-cocycle with values in the trivial module $\mathbb{Z}/2$, and it is not a coboundary, since coboundaries with values in a trivial module are zero. Call it $c$ and let $x$ act on $(\mathbb{Z}/2)^2$ by $(u, v) \mapsto (c(x)\,v, 0)$. The submodule $v = 0$ has no complement: the action on a complement would be zero, and then the whole action would be zero. The second lemma fails as well. Let $e^*, f^*, h^*$ be the coordinates modulo $2$. Every bracket is a multiple of $h$ modulo $2$, and the coefficient of $h$ in $[x, y]$ is $(e^* \wedge f^*)(x, y)$, so every $2$-coboundary with values in $\mathbb{Z}/2$ is a multiple of $e^* \wedge f^*$. But $e^* \wedge h^*$ is a cocycle too: its coboundary is $e^* \wedge e^* \wedge f^* = 0$, up to sign. What survives over every commutative ring is item 1.
