The columns $c_1, c_2, c_3$ are orthonormal, and $u_2, u_3$ come from $c_2, c_3$ by a rotation in the plane they span. All four statements are read off from that.

*Item 1.* The rotation has coefficients $N/D$ and $\pm 2z/D$, up to conjugation. It is unitary because $N^2 + 4|z|^2 = (1 - |z|^2)^2 + 4|z|^2 = D^2$, and $u_2 \perp u_3$ because the two cross terms $2zN$ and $-2zN$ cancel. So $c_1, u_2, u_3$ is an orthonormal basis, and the matrices $|c_1\rangle\langle c_1|$, $|u_2\rangle\langle u_2|$, $|u_3\rangle\langle u_3|$ are complementary orthogonal projectors of trace $1$. Multiplying by $6D^2$ gives item 1. The products of $c_2$ and $c_3$ contribute $1/\sqrt 6$, which $6D^2$ turns into $\sigma$, so the cleared entries lie in $R[\sigma, i]$. The Lean proof checks the resulting polynomial identities entry by entry, so they hold with no division.

*Item 2.* The $e$-component of $c_3$ is $0$ and that of $c_2$ is $1/\sqrt 3$. Hence $(\Pi_3)_{ee} = 6 \cdot 4|z|^2/3 = 8|z|^2$ and $(\Pi_2)_{ee} = 6N^2/3 = 2N^2$. With $N^2 = D^2 - 4|z|^2$ this gives $3(\Pi_2)_{ee} = 6D^2 - 24|z|^2 = 6D^2 - 3(\Pi_3)_{ee}$.

*Item 3.* The $\mu$ and $\tau$ components of $c_2$ agree and those of $c_3$ are opposite. In $|(u_3)_\tau|^2 - |(u_3)_\mu|^2$ only the cross terms survive. They are proportional to $N(z + \bar z) = 2 t_1 N$, and collecting the constants gives $8\sigma t_1 N$.

*Item 4.* From the components, $(\Pi_2)_{e\mu} = 2N^2 + 2\sigma N z$ and $(\Pi_3)_{\mu e} = 8|z|^2 - 2\sigma N \bar z$. The product is

$$
  16N^2|z|^2 - 24N^2|z|^2 + 16\sigma N|z|^2 z - 4\sigma N^3 \bar z ,
$$

where $\sigma^2 = 6$ gave the second term. The part free of $\sigma$ is in $R$, so there is no component along $i$. The component along $\sigma i$ is $16N|z|^2 t_2 + 4N^3 t_2 = 4t_2 N(4|z|^2 + N^2) = 4 t_2 N D^2$.
