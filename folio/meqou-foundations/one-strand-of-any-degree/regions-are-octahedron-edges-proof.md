*Proof.* Use $1 - u_1 = (w_b - w_r)/w_b$, $1 - u_2 = (w_b - w_l)/w_b$, $1 - u_3 = x/(w_l w_r)$, $1 - v_1 = (w_l - w_t)/w_l$ and $1 - v_2 = (w_r - w_t)/w_r$. Three tetrahedra meet at each edge of the equator. At $CD$ they are $ACDB$, $ACED$ and $BDFC$, with the corners $1 - u_3$, $1/(1 - v_1)$ and $1/(1 - v_2)$. Their product is
$$
  \frac{x}{w_l w_r} \cdot \frac{w_l}{w_l - w_t} \cdot \frac{w_r}{w_r - w_t} = \frac{x}{(w_l - w_t)(w_r - w_t)} ,
$$
the factor of the region $t$. The edges $AB$, $BC$ and $DA$ give the factors of $b$, $r$ and $l$ in the same way. At $AC$ the corners are $1/u_1$, $1/u_3$ and $v_1$, and $v_1 = u_1 u_3$. At $BD$ they are $1/u_2$, $1/u_3$ and $v_2 = u_2 u_3$. So both products are $1$.

For the sign $-1$ the corners and the factors are both inverted. The product over all crossings at one region is therefore the left side of its region equation.

*The eight other edges.* Write $d_i$ for the difference of the two regions beside the arc $i$ of a strand, $a_i$ for the region on its left and $a_i'$ for the one on its right. The crossings inside a run contribute $\frac{d_i/a_i}{d_{i+1}/a_{i+1}} \cdot \frac{d_{i+1}/a'_{i+1}}{d_i/a'_i}$, and the two ends contribute $a_0/a'_0$ and $a'_n/a_n$, or all these terms are inverted. The product is $1$ by induction on $n$. $\square$
