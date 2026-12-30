This remark explains when the no-splitting hypothesis of [Inductive Gröbner--Shirshov reduction](#prop:inductive-gb-reduction) holds.

Suppose the supports are separated: the generators used by $\mathcal{N}_{\le k}$, the generator $\sigma_g$ and the generators used by $\mathfrak{N}_{k+1}$ form three disjoint sets, and $\sigma_g$ separates the other two. Take one term $T_u$ of $\mathcal{N}_{\le k}$, one term ($1$ or $\sigma_g$) of $C$, and one term $T_v$ of $\mathfrak{N}_{k+1}$. In the Hecke algebra $T_x T_s = T_{xs}$ whenever $\ell(xs) = \ell(x) + 1$, and the splitting $T_xT_s = h_{\mathrm{A}}T_x + T_{xs}$ happens only when the length drops (\cite[Ch.~7]{humphreys1990}, where the rule is stated in the normalisation $T_xT_s = (q-1)T_x + qT_{xs}$). A generator that does not occur in a reduced word for $x$ always lengthens it. Here $s_g$ does not occur in $u$, and none of the generators of $v$ occurs in $u s_g$, so the lengths add at every multiplication and

$$
  T_u \cdot T_{s_g} \cdot T_v = T_{u s_g v},
  \qquad
  T_u \cdot 1 \cdot T_v = T_{u v},
$$

each a single basis word. Two choices may give the same basis word, which only lowers the count. The product therefore has at most $|\mathcal{N}_{\le k}| \cdot 2 \cdot 6$ terms, and the division algorithm $r(\cdot, G)$ of the [nuclear Gröbner–Shirshov reduction](#prop:nuclear-groebner-reduction), which only rewrites the result in the normal-form basis, does not increase that number.

This argument is proved in full in [the separated-support count](#prop:separated-support-count), which also shows that the count is exact over a ring with no zero divisors. The separation of supports is what makes the count multiplicative. If a factor reused a generator already present in $\mathcal{N}_{\le k}$, a single product word could split into two under the Hecke relation, and only the dimension bound $n!$ would remain.
