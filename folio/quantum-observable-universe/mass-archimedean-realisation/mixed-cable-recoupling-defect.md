Let $R$ be a commutative ring, $\delta \in R$, and write $[2] = \delta$, $[3] = \delta^2 - 1$. On three strands the hook shape $(2,1)$ has a multiplicity space of rank two. A piece acting on strands $1, 2$ is diagonal in one basis of it, with weights $a_0, a_1$; a piece acting on strands $2, 3$ is diagonal in a second basis, with weights $b_0, b_1$. The two bases are related by the recoupling matrix, with denominators cleared,
$$
  F = \begin{pmatrix} -1 & [3] \\ 1 & 1 \end{pmatrix}.
$$

1. *The weights come from the Temperley–Lieb relations.* In any ring containing a central $\delta$ and elements $e_1, e_2$ with $e_1^2 = \delta e_1$ and $e_1 e_2 e_1 = e_1$,
$$
  e_1 (\delta - e_2)\, e_1 = (\delta^2 - 1)\, e_1 .
$$
So the two transition weights between the bases are $1/[2]^2$ and $[3]/[2]^2$.
2. *Recoupling squares to a scalar.* $F^2 = [2]^2 \cdot 1$.
3. *Glued trace and its defect.* With $A = \mathrm{diag}(a_0, a_1)$ and $B = \mathrm{diag}(b_0, b_1)$,
$$
  \operatorname{Tr}(A\,F B F) = a_0 (b_0 + [3]\, b_1) + a_1 ([3]\, b_0 + b_1),
$$
$$
  2 \operatorname{Tr}(A\,F B F) - [2]^2 \operatorname{Tr} A \,\operatorname{Tr} B = -\bigl([2]^2 - 2\bigr)(a_0 - a_1)(b_0 - b_1).
$$
4. *When the trace factorises.* If $R$ has no zero divisors and $[2]^2 \neq 2$, the left side of the last identity vanishes if and only if $a_0 = a_1$ or $b_0 = b_1$: one of the two pieces is a scalar on the multiplicity space.
5. *Central pieces.* Let $\tau$ be a trace on a ring $H$, and $E_{00}, E_{01}, E_{10}, E_{11}$ elements with $\tau(z E_{01} E_{10}) = c\,\tau(z E_{00})$ and $\tau(z E_{10} E_{01}) = c\,\tau(z E_{11})$. If $z$ commutes with $E_{01}$, then $c\,\tau(z E_{00}) = c\,\tau(z E_{11})$.
6. *Two crossings.* For $\delta = q + q^{-1}$, a crossing on strands $1, 2$ has weights $-q^{-1}, q$, and so does a crossing on strands $2, 3$ in its own basis. Their glued trace is $-[2]^2$, and the defect of item 3 is $-([2]^2 - 2)[2]^2$.
7. *Reaction coefficients.* For pieces $\alpha + \beta\sigma$ on strands $1, 2$ and $\alpha' + \beta'\sigma$ on strands $2, 3$ the defect is $-([2]^2 - 2)[2]^2\,\beta\beta'$. With $Q = [2] - 2$ and $h = q - q^{-1}$,
$$
  [2]^2 - 2 = Q(Q + 4) + 2 = h^2 + 2 .
$$
