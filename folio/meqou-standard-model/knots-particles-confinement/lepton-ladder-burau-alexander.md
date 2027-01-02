[The Alexander polynomial of a closed coloured braid](#meqou-foundations:thm:closed-labelled-braid-alexander) can be read off from one minor of its coloured Burau matrix. This is carried out here for the three lepton words $e = \sigma_0\sigma_1\sigma_0$, $\mu = \sigma_0^4\sigma_1^{-1}$ and $\tau = \sigma_0^6\sigma_1^{-1}$, and for all words $\sigma_0^{2k}\sigma_1^{-1}$ with $k \ge 0$.

Each closure has two components. Colour each strand by its component, $t_1$ for the component of strand $0$ and $t_2$ for the other one. The colours of the three strands are $(t_1, t_2, t_1)$ for $e$ and $(t_1, t_2, t_2)$ for $\sigma_0^{2k}\sigma_1^{-1}$, and the word returns them to their places.

**Proposition.** *Let $M_{00}(w)$ be the minor of $I - B(w)$ without the first row and column. Over every commutative ring, for units $t_1, t_2$ and $k \ge 0$,*

$$
M_{00}(e) = 1 - t_1, \qquad
M_{00}\bigl(\sigma_0^{2k}\sigma_1^{-1}\bigr) = t_2^{-1}(1 - t_1)\sum_{j=0}^{k-1}(t_1t_2)^j .
$$

*Let $A$ be a domain and $t_2 \neq 1$ a unit of $A$. Over $A[t_1^{\pm1}]$ the Alexander polynomials of the closures are, up to units,*

$$
\Delta_e = 1, \qquad
\Delta_{\sigma_0^{2k}\sigma_1^{-1}} = \sum_{j=0}^{k-1}(t_1t_2)^j .
$$

*In particular $\Delta_\mu = 1 + t_1t_2$ and $\Delta_\tau = 1 + t_1t_2 + (t_1t_2)^2$.*

For $A = \mathbb{Z}[t_2^{\pm1}]$ the ring is $\mathbb{Z}[t_1^{\pm1}, t_2^{\pm1}]$, and the units are the monomials $\pm t_1^at_2^b$.

*Proof.* Let $e_0, e_1, e_2$ be the standard basis and $S_k = \sum_{j<k}(t_1t_2)^j$. The rows of $B(\sigma_0^{2k}\sigma_1^{-1})$ are

$$
\begin{aligned}
r_0 &= e_2 + \bigl((t_1t_2)^k + (1 - t_1)S_k\bigr)(e_0 - e_2),\\
r_1 &= e_2 + (1 - t_1)S_k\,(e_0 - e_2),\\
r_2 &= t_2^{-1}e_1 + (1 - t_2^{-1})e_2 .
\end{aligned}
$$

This is an induction on $k$. For $k = 0$ the matrix is that of $\sigma_1^{-1}$. In front of a word that starts with the colours $(t_1, t_2, t_2)$, the right-hand letter of $\sigma_0\sigma_0$ acts first. It replaces $(r_0, r_1)$ by $\bigl((1 - t_1)r_0 + t_1r_1,\ r_0\bigr)$. The left-hand letter then replaces the pair $(r_0', r_1')$ so obtained by $\bigl((1 - t_2)r_0' + t_2r_1',\ r_0'\bigr)$. The new second row is $r_1 + (1 - t_1)(r_0 - r_1)$, and the difference of the two rows is multiplied by $t_1t_2$. Since $r_0 - r_1 = (t_1t_2)^k(e_0 - e_2)$, this is the claim for $k + 1$.

The entries of $I - B$ in the rows and columns $1, 2$ are $1$ and $-1 + (1 - t_1)S_k$ in row $1$, and $-t_2^{-1}$ and $t_2^{-1}$ in row $2$. Their determinant is $t_2^{-1}(1 - t_1)S_k$. For $e$ the product of the three matrices is computed directly.

Over $A[t_1^{\pm1}]$, an element is divisible by $t_1 - 1$ exactly when its value at $t_1 = 1$ is $0$. So $t_1 - 1$ is prime, because $A$ is a domain. It does not divide $t_2 - 1$, whose value at $t_1 = 1$ is $t_2 - 1 \neq 0$. The theorem therefore applies with $c_a = t_1$ and $c_b = t_2$, and $M_{00} = (t_1 - 1)\Delta$. Cancelling $t_1 - 1$ gives $\Delta = -1$ for $e$ and $\Delta = -t_2^{-1}S_k$ for $\sigma_0^{2k}\sigma_1^{-1}$. These are $1$ and $S_k$ up to units. $\square$

The proposition is a statement about the presentation of the group of the closure. By Artin's theorem, which is proved in Lean as `nonempty_fundamentalGroup_equiv_artin`, that group is the fundamental group of the link complement, so these are the two-variable Alexander polynomials of the links. The link itself is the torus link $T(2,2k)$: Markov moves turn $\sigma_0^{2k}\sigma_1^{-1}$ into $\sigma_0^{2k}$ on two strands, and $\sigma_0\sigma_1\sigma_0$ into $\sigma_0^2$. These two facts are background and are not part of the proof.
