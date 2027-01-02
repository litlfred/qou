*(a)* Let $\iota_i\colon F_i \to F$ and $\pi_i\colon F \to F_i$ be the maps of the direct sum. A piece that acts by $p_i$ on $F_i$ is $\sum_i\iota_i\,p_i\,\pi_i$. The trace is additive, and $\operatorname{tr}(xy) = \operatorname{tr}(yx)$. So the trace of this piece is $\sum_i\operatorname{tr}(p_i\,\pi_i\,\iota_i) = \sum_i\operatorname{tr}(p_i)$. If $p_i$ is the action of a closed diagram $s$, this diagram stands to the left of the strand $F_i$. The right trace closes the strand on the right, so the diagram is outside the loop and can be taken out: $\operatorname{tr}(p_i) = s\,d_i$. This gives the first three formulas. The product $AB$ acts on $F_i$ by $a_ib_i$, and this gives the fourth.

*(b)* Expand the right side:
$$
  \sum_{i,j}d_id_j\,(a_ib_i - a_ib_j - a_jb_i + a_jb_j) .
$$
The first and the fourth term each give $\bigl(\sum_jd_j\bigr)\bigl(\sum_id_ia_ib_i\bigr)$. The second and the third each give $-\bigl(\sum_id_ia_i\bigr)\bigl(\sum_jd_jb_j\bigr)$. By (a) the sum is the left side.

*(c)* If $a_i = c$ for all $i$, then both sides are $c\,\bigl(\sum_id_i\bigr)\bigl(\sum_id_ib_i\bigr)$ by (a). The case of $B$ is the same.

*The sign.* Under the assumptions every term on the right side of (b) is not negative, so twice the defect is not negative. In a totally ordered ring the defect is then not negative either. $\square$
