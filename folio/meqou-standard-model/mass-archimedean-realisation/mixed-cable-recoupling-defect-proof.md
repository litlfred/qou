The trace through a cable factorises when the cable carries a rank-one cut. In the setting of the statement the hook has a rank-two multiplicity space and the two pieces are diagonal in different bases of it. The proof computes how far apart those bases are.

*Item 1.* Since $\delta$ is central, $e_1 \delta e_1 = \delta e_1^2 = \delta^2 e_1$. Subtracting $e_1 e_2 e_1 = e_1$ gives the claim. When $\delta$ is invertible, dividing by the three normalisations of the elements $p_i = e_i/\delta$ gives $p_1 p_2 p_1 = [2]^{-2} p_1$ and $p_1(1 - p_2)p_1 = ([2]^2 - 1)[2]^{-2} p_1$. In the setting this is read as: a state in the first channel of one basis is found in the first channel of the other with weight $1/[2]^2$.

*Item 2.* Multiply out: the diagonal entries of $F^2$ are $1 + [3]$ and the off-diagonal entries are $-[3] + [3]$ and $-1 + 1$. Since $1 + [3] = \delta^2$, $F^2 = [2]^2$.

*Item 3.* Because $F^2 = [2]^2$, so that $F^{-1} = F/[2]^2$ where $[2]$ is invertible, $F B F$ is then $[2]^2$ times the matrix of $B$ in the first basis; the computation of its entries needs no inverse. Its diagonal entries are $b_0 + [3] b_1$ and $[3] b_0 + b_1$: each is $b$ averaged against the two transition weights of item 1. Pairing with $a_0, a_1$ gives the trace. For the defect, expand $[2]^2 (a_0 + a_1)(b_0 + b_1)$ with $[2]^2 = [3] + 1$ and subtract. The terms $a_i b_i$ carry the coefficient $2 - [2]^2$ and the terms $a_i b_j$, $i \neq j$, carry $2[3] - [2]^2 = [2]^2 - 2$, so the difference is $-([2]^2 - 2)(a_0 b_0 + a_1 b_1 - a_0 b_1 - a_1 b_0)$. The trace would factorise if all four transition weights were $\tfrac12$; the defect measures their distance from that.

*Item 4.* A product of three factors vanishes in a ring without zero divisors only if one factor does, and $[2]^2 - 2 \neq 0$ by hypothesis.

*Item 5.* Move $z$ past $E_{01}$ and use the trace property: $\tau(z E_{01} E_{10}) = \tau(E_{01} z E_{10}) = \tau(z E_{10} E_{01})$. The two sides are $c\,\tau(z E_{00})$ and $c\,\tau(z E_{11})$. When $c$ can be cancelled and the $E_{ij}$ are the units of the hook block, $E_{ij}E_{kl} = \delta_{jk}\,c\,E_{il}$, so that $\tau(z E_{ii})$ are the weights of $z$, a piece central in the cable window, such as a full twist, has equal weights and passes item 4. That identification is not formalised.

*Item 6.* The weights of $\sigma_i = q - e_i$ are $q - \delta = -q^{-1}$ and $q$. Put $a_0 = b_0 = -q^{-1}$ and $a_1 = b_1 = q$ in item 3. The trace is $q^2 + q^{-2} - 2[3] = -[2]^2$, and $a_0 - a_1 = -[2]$ on both sides.

*Item 7.* The piece $\alpha + \beta\sigma_1$ has weights $\alpha - \beta q^{-1}$ and $\alpha + \beta q$, whose difference is $-\beta[2]$; the scalar part $\alpha$ cancels. Substituting in item 3 gives the defect. The two forms of the coefficient follow from $[2] = Q + 2$ and $[2]^2 - h^2 = 4$. At $q = 1$ the coefficient $[2]^2 - 2$ is $2$.
