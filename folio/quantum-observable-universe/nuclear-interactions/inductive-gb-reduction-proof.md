The bound has two parts. The cap $n!$ is the dimension of $H_n(q)$: the standard basis $\{T_w\}_{w \in S_n}$ has $n!$ elements, so no element of the algebra, reduced or not, is a combination of more basis words than that. The factor $6 \cdot 12^{k-1}$ comes from counting what each inductive step can add: by the image hypothesis every new basis word is a product of one word from each of three supports of sizes $|\mathcal{N}_{\le k}|$, at most $2$ and at most $6$, so the count grows by a factor of at most $12$. After the count comes the reason separated supports give the image hypothesis; that part is an explanation, not part of the proved statement.

**The count.** By the image hypothesis, the support of $\mathcal{N}_{\le k+1}$ lies in the image of the product set $\mathrm{supp}\,\mathcal{N}_{\le k} \times \mathrm{supp}\,C \times \mathrm{supp}\,\mathfrak{N}_{k+1}$ under $(u, c, v) \mapsto ucv$. The image of a finite set has at most as many elements as the set, so $|\mathcal{N}_{\le k+1}| \le 2 \cdot 6 \cdot |\mathcal{N}_{\le k}|$.

**Induction.** From $|\mathcal{N}_{\le 1}| \le 6$ and $|\mathcal{N}_{\le k+1}| \le 12\,|\mathcal{N}_{\le k}|$ it follows that $|\mathcal{N}_{\le k}| \le 6 \cdot 12^{k-1}$. Together with the dimension bound this gives $|\mathcal{N}_{\le k}| \le \min(6\cdot 12^{k-1},\ n!)$. $\square$

The separation of supports is what makes the count multiplicative. If a factor reused a generator already present in $\mathcal{N}_{\le k}$, a single product word could split into two under the Hecke relation, and only the dimension bound $n!$ would remain.

**Why separated supports give the image hypothesis.** The first nucleon normal form $\mathcal{N}_{\le 1} = \mathfrak{N}_1$ is an element of the Hecke algebra on its three strands, which has dimension $|S_3| = 6$, so it has at most $6$ terms. The inductive step is

$$
  \mathcal{N}_{\le k+1} = r\bigl(\mathcal{N}_{\le k}\cdot C \cdot \mathfrak{N}_{k+1},\ G\bigr),
$$

where $\mathfrak{N}_{k+1}$ is the normal form of the new nucleon on its own three strands, and $C$ is the typed crossing on the generator $\sigma_g$ that joins the new strands to the old ones. Suppose the supports are separated: the generators used by $\mathcal{N}_{\le k}$, the generator $\sigma_g$, and the generators used by $\mathfrak{N}_{k+1}$ form three disjoint sets, and $\sigma_g$ separates the other two.

**The crossing has at most two terms.** With $h_{\mathrm{A}} = q - q^{-1}$, the three typed crossings are $C_{pp} = \sigma_g$, $C_{nn} = \sigma_g^{-1} = \sigma_g - h_{\mathrm{A}}$ and $C_{pn} = \tfrac12(\sigma_g + \sigma_g^{-1}) = \sigma_g - \tfrac12 h_{\mathrm{A}}$, each a combination of $\sigma_g$ and $1$. Their squares stay in the same two-dimensional span, which is the Hecke relation at work: $C_{pp}^2 = h_{\mathrm{A}} C_{pp} + 1$, $C_{nn}^2 = -h_{\mathrm{A}} C_{nn} + 1$, and $C_{pn}^2 = 1 + \tfrac14 h_{\mathrm{A}}^2$, a scalar because the linear terms cancel. So a crossing, or a repeated crossing of the same type, never contributes more than two terms.

**Products of separated basis words do not split.** Take one term $T_u$ of $\mathcal{N}_{\le k}$, one term ($1$ or $\sigma_g$) of $C$, and one term $T_v$ of $\mathfrak{N}_{k+1}$. In the Hecke algebra $T_x T_s = T_{xs}$ whenever $\ell(xs) = \ell(x) + 1$, and the splitting $T_xT_s = h_{\mathrm{A}}T_x + T_{xs}$ happens only when the length drops. A generator that does not occur in a reduced word for $x$ always lengthens it. Here $s_g$ does not occur in $u$, and none of the generators of $v$ occurs in $u s_g$, so the lengths add at every multiplication and

$$
  T_u \cdot T_{s_g} \cdot T_v = T_{u s_g v},
  \qquad
  T_u \cdot 1 \cdot T_v = T_{u v},
$$

each a single basis word. Two choices may give the same basis word, which only lowers the count. So every basis word of the product is a single product $T_{ucv}$ of support words, which is the image hypothesis; the division algorithm $r(\cdot, G)$ of the [nuclear Gröbner–Shirshov reduction](#prop:nuclear-groebner-reduction), only rewrites the result in the normal-form basis and does not add words.
