> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:three-strand-mixed-cable-recoupling-defect](#meqou-geometry-and-mass:prop:three-strand-mixed-cable-recoupling-defect); here we record its Standard Model reading.

Let $R$ be a commutative ring, $\delta \in R$, and write $[2] = \delta$, $[3] = \delta^2 - 1$.

*Setting.* The items below are identities about the following coefficient expressions; that they describe pieces glued through a cable is the reading, and is not part of what is proved. On three strands the hook shape $(2,1)$ is read as having a multiplicity space of rank two. A piece acting on strands $1, 2$ is taken diagonal in one basis of it, with weights $a_0, a_1$; a piece acting on strands $2, 3$ is taken diagonal in a second basis, with weights $b_0, b_1$. The two bases are taken to be related by the recoupling matrix, with denominators cleared,
$$
  F = \begin{pmatrix} -1 & [3] \\ 1 & 1 \end{pmatrix}.
$$

1. *The weights come from the Temperley–Lieb relations.* In any ring containing a central $\delta$ and elements $e_1, e_2$ with $e_1^2 = \delta e_1$ and $e_1 e_2 e_1 = e_1$,
$$
  e_1 (\delta - e_2)\, e_1 = (\delta^2 - 1)\, e_1 .
$$
When $\delta$ is invertible, with $p_i = e_i/\delta$, this and $e_1 e_2 e_1 = e_1$ read $p_1 p_2 p_1 = [2]^{-2}\, p_1$ and $p_1 (1 - p_2)\, p_1 = [3][2]^{-2}\, p_1$. Cleared of denominators the two weights are $1$ and $[3]$, and they sum to $[2]^2$.
2. *Recoupling squares to a scalar.* $F^2 = [2]^2 \cdot 1$.
3. *Glued trace and its defect.* With $A = \mathrm{diag}(a_0, a_1)$ and $B = \mathrm{diag}(b_0, b_1)$,
$$
  \operatorname{Tr}(A\,F B F) = a_0 (b_0 + [3]\, b_1) + a_1 ([3]\, b_0 + b_1),
$$
$$
  2 \operatorname{Tr}(A\,F B F) - [2]^2 \operatorname{Tr} A \,\operatorname{Tr} B = -\bigl([2]^2 - 2\bigr)(a_0 - a_1)(b_0 - b_1).
$$
4. *When the trace factorises.* If $R$ has no zero divisors and $[2]^2 \neq 2$, the left side of the last identity vanishes if and only if $a_0 = a_1$ or $b_0 = b_1$: one of the two pieces is a scalar on the multiplicity space.
5. *Central pieces.* Let $H$ be a ring, $\tau \colon H \to R$ a map with $\tau(xy) = \tau(yx)$, $c \in R$, and $z, E_{00}, E_{01}, E_{10}, E_{11}$ elements of $H$ with $\tau(z E_{01} E_{10}) = c\,\tau(z E_{00})$ and $\tau(z E_{10} E_{01}) = c\,\tau(z E_{11})$. If $z$ commutes with $E_{01}$, then $c\,\tau(z E_{00}) = c\,\tau(z E_{11})$.
6. *Two crossings.* Let $q \in R$ be invertible with $\delta = q + q^{-1}$, and take as the crossing $\sigma_i = q - e_i$, which has weight $q - \delta = -q^{-1}$ where $e_i$ acts by $\delta$ and weight $q$ where $e_i$ acts by $0$. With the weights $(-q^{-1}, q)$ for a crossing on strands $1, 2$ and the same pair for a crossing on strands $2, 3$ in its own basis, the glued trace is $-[2]^2$, and the defect of item 3 is $-([2]^2 - 2)[2]^2$.
7. *Reaction coefficients.* For pieces $\alpha + \beta\sigma_1$ and $\alpha' + \beta'\sigma_2$, with $q$, $\delta$ and $\sigma_i$ as in item 6, the weights are $(\alpha - \beta q^{-1}, \alpha + \beta q)$ and $(\alpha' - \beta' q^{-1}, \alpha' + \beta' q)$, and the defect is $-([2]^2 - 2)[2]^2\,\beta\beta'$. With $Q = [2] - 2$ and $h = q - q^{-1}$,
$$
  [2]^2 - 2 = Q(Q + 4) + 2 = h^2 + 2 .
$$
