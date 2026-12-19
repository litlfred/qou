Throughout, $H_5$ is the Hecke algebra with $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ and $h = q - q^{-1}$. We work in the seminormal form of [the single-generator proof](#prf:symbolic-character-table), over any commutative ring with seminormal data: a unit $q$ with inverse $q^{-1}$, and weights $a_\rho$ with $a_1 = q$, $a_\rho + a_{-\rho} = h$ for $\rho\ne0$, and the Yang–Baxter relation $a_x a_y = a_{x+y}(a_x + a_y - h)$ for $x, y, x+y \ne 0$. (The Lean structure `SeminormalData` also carries the off-diagonal weights $c_\rho$ and the Jucys–Murphy eigenvalues $e_x$ with their axioms; the argument below does not use them.) Hoefsmit's values $a_\rho = h/(1-q^{-2\rho})$ are one such choice. The generator $\sigma_i$ sends the basis vector $v_T$ of a standard tableau $T$ to $a_{\rho_T(i)}v_T + c_{\rho_T(i)}v_{s_iT}$, where $\rho_T(i)$ is the axial distance (content of $i+1$ minus content of $i$) and the second term is present only when the tableau $s_iT$, with $i$ and $i+1$ swapped, is standard.

*Step 1 (products of distinct generators).* Let $i_1,\dots,i_r$ be pairwise distinct with $r\in\{2,3\}$. Expanding $\sigma_{i_1}\cdots\sigma_{i_r}v_T$ term by term, each term follows a path that at each factor either stays (weight $a$) or swaps. A path contributes to the coefficient of $v_T$ only if the composite of its swaps fixes $T$. A standard tableau is an injective filling, so this composite must be the identity permutation. A single transposition is not the identity. Two distinct adjacent transpositions do not compose to the identity: if $i<k$, then $s_is_k$ moves $i$, and if $i>k$ it moves $i+1$. Three transpositions compose to an odd permutation. So only the path that never swaps returns to $T$, and
$$
\operatorname{tr}(\sigma_{i_1}\cdots\sigma_{i_r})=\sum_T a_{\rho_T(i_1)}\cdots a_{\rho_T(i_r)} .
$$

*Step 2 (the six tableaux).* A standard tableau of shape $[3,1,1]$ has $1$ in the corner, and it is determined by the two of $2,3,4,5$ that lie in the first row. In the first row these two have contents $1,2$ in order, and in the first column the other two have $-1,-2$. The six choices of first-row pair $\{2,3\},\{2,4\},\{2,5\},\{3,4\},\{3,5\},\{4,5\}$ give the axial-distance sequences $(\rho(1),\rho(2),\rho(3),\rho(4))$
$$
(1,1,-3,-1),\ (1,-2,3,-4),\ (1,-2,-1,4),\ (-1,2,1,-4),\ (-1,2,-3,4),\ (-1,-1,3,1).
$$

*Step 3 (the scalar relations).* Write $a_{-\rho} = h - a_\rho$, so in particular $a_{-1} = -q^{-1}$. Yang–Baxter at $(1,1)$, $(2,1)$ and $(3,1)$ gives
$$
a_2(q+q^{-1}) = q^2,\qquad a_3(a_2+q^{-1}) = q\,a_2,\qquad a_4(a_3+q^{-1}) = q\,a_3 .
$$

*Step 4 (the values).* Apply Step 1 to the list of Step 2. For $\sigma_1\sigma_3$ the pairs $(\rho(1),\rho(3))$ are $(1,-3),(1,3),(1,-1),(-1,1),(-1,-3),(-1,3)$, so
$$
\chi(\sigma_1\sigma_3) = q\,(a_3+a_{-3}+a_{-1}) - q^{-1}(a_3+a_{-3}+a_1) = q(h-q^{-1}) - q^{-1}(h+q) = h^2-2 .
$$
The same computation gives $h^2-2$ for $\sigma_1\sigma_4$ (pairs with $\pm4$, using $a_4+a_{-4}=h$) and for $\sigma_2\sigma_4$, where $a_{\pm2}$ also pair up. For $\sigma_1\sigma_2$ the pairs are $(1,1),(1,-2)^2,(-1,2)^2,(-1,-1)$, so
$$
\chi(\sigma_1\sigma_2)=q^2+q^{-2}+2q(h-a_2)-2q^{-1}a_2 = q^2+q^{-2}+2qh-2a_2(q+q^{-1}) = q^2-2+q^{-2} = h^2 ,
$$
by $qq^{-1}=1$ and the first relation of Step 3. For $\sigma_2\sigma_3$ the same expansion reduces to $h^2$ with the second relation, and for $\sigma_3\sigma_4$ with the third. For the triple $\sigma_1\sigma_2\sigma_3$ the sum of the six products $a_{\rho(1)}a_{\rho(2)}a_{\rho(3)}$ is a polynomial in $q, q^{-1}, a_2, a_3$, and it equals
$$
-h + (q^{-1}-q)\bigl[(qq^{-1}-1) + (a_2(q+q^{-1})-q^2) + (a_3(a_2+q^{-1})-q a_2)\bigr],
$$
so it is $-h$. For $\sigma_2\sigma_3\sigma_4$ the same identity holds with the second and third relations of Step 3 in place of the first and second. This proves all eight values, for every admissible $i$ and $j$.

**Lean.** `QOU.SchurWeyl.ProductTrace` is Step 1: `comp_swap_ne` (one swap), `sw_sw_ne` with `comp_sw_sw_ne` (two distinct swaps) and `comp_sw_sw_sw_ne` (three swaps, via the sign of a permutation) are the three cases. `trace_eq_sum`, `G_single_self` and `G_single_zero` read off diagonal entries, and `trace_pair` and `trace_triple` are the trace formula. In `QOU.SchurWeyl.ThreeOneOneTraces`, `mu311` is the shape and `card_syt` counts its six tableaux. `ax01`, `ax02`, `ax03`, `ax12`, `ax13`, `ax23`, `ax012` and `ax123` are the projections of the list of Step 2 onto the needed indices, each checked as a multiset by kernel evaluation, and `sum_of_map` turns a sum over tableaux into a sum over such a multiset. `a_neg`, `a_neg_one`, `a_two`, `a_three` and `a_four` are Step 3, and `trace_far`, `trace_adjacent` and `trace_triple_adjacent` are Step 4, collected as `pair_triple_characters`. The Lean states each far pair with $i<j$; the reverse order $\sigma_j\sigma_i$ has the same trace because the two generators commute. The Lean indexes generators from $0$, so `s D 0` is $\sigma_1$. Everything is over a generic commutative ring, without division. $\square$

**Second argument (parabolic restriction).** The same values follow from restricting $S^{[3,1,1]}$ to parabolic subalgebras. By Tits deformation, at generic $q$ the restriction of $S^\lambda$ to a parabolic subalgebra $H_\nu$ decomposes with the same multiplicities as the restriction of the Specht module of $S_n$ to $S_\nu$ \cite[Ch.~9]{geckpfeiffer2000}. Write $V=S^{[3,1,1]}$; at $q=1$ it is $\Lambda^2$ of the four-dimensional standard representation of $S_5$.

*(i) $\sigma_i\sigma_j$ with $|i-j|\ge2$.* Take $\sigma_1,\sigma_3$. They commute and generate $H_2\otimes H_2$, whose irreducibles are the four characters $\sigma_1\mapsto\epsilon_1$, $\sigma_3\mapsto\epsilon_3$ with $\epsilon\in\{q,-q^{-1}\}$. At $q=1$ the character of $V$ is $6$ at the identity, $0$ at $s_1$ and $s_3$ (for $\Lambda^2$, $\chi(g)=\tfrac12(\chi_{\mathrm{std}}(g)^2-\chi_{\mathrm{std}}(g^2))=\tfrac12(4-4)$), and $-2$ at $s_1s_3$ ($\tfrac12(0-4)$). Solving for the multiplicities $m_{\epsilon_1\epsilon_3}$ of the four sign characters of $S_2\times S_2$ gives $m_{++}=m_{--}=1$ and $m_{+-}=m_{-+}=2$. Hence
$$
\chi_{[3,1,1]}(\sigma_1\sigma_3)=q^2+q^{-2}-4=h^2-2 .
$$

*(ii) $\sigma_i\sigma_{i+1}$.* Take $\sigma_1\sigma_2\in H_3$. Two applications of the branching rule give $V\!\downarrow_{H_3}=[3]\oplus2[2,1]\oplus[1^3]$. On these, $\sigma_1\sigma_2$ has trace $q^2$, $-1$ and $q^{-2}$. (On $[2,1]$, Step 1 gives the matrices of $\sigma_1,\sigma_2$, and the trace of their product is $-1$; it is $-1$ at $q=1$ too, the character of a $3$-cycle.) So
$$
\chi_{[3,1,1]}(\sigma_1\sigma_2)=q^2-2+q^{-2}=h^2 .
$$

*(iii) $\sigma_i\sigma_{i+1}\sigma_{i+2}$.* Take the Coxeter element $c=\sigma_1\sigma_2\sigma_3\in H_4$, so that $V\!\downarrow_{H_4}=[3,1]\oplus[2,1,1]$. With the standard generators $T_i=q\sigma_i$, which satisfy $T_i^2=(q^2-1)T_i+q^2$, a Coxeter element of $H_4$ has character $0$ on non-hook irreducibles and $(-1)^kq^{2(3-k)}$ on the hook $(4-k,1^k)$ \cite[Ch.~8]{geckpfeiffer2000}. Dividing by $q^3$ gives $\chi_{(4-k,1^k)}(c)=(-1)^kq^{3-2k}$, so
$$
\chi_{[3,1,1]}(\sigma_1\sigma_2\sigma_3)=-q+q^{-1}=-h .
$$

*Cross-check.* An exact symbolic computation builds the six $6\times6$ seminormal matrices of $\sigma_1,\dots,\sigma_4$ on $S^{[3,1,1]}$. It verifies the quadratic, braid and far-commutation relations, and it gives the same three values for every $i$ and $j$, together with $\chi(\sigma_i)=3h$.
