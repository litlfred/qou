**Class invariants of the confined nucleons**

The $\mathcal{B}_3$-confined proton has the normal form

$$
  \mathrm{NF}(\mathfrak{p})
  =
  -0.100\,\mathbf{1} + 0.036\sigma_0 + 0.998\sigma_1 + 0.099 L_+ + 0.009 L_- - 0.043\,e^- .
$$

These coefficients are coordinates in the basis $T_w$ of $H_3(q)$ and change under conjugation, so their signs are not properties of the nucleon. The invariants are the characters $\chi_\lambda$ of $H_3(q)$, $\lambda \vdash 3$, with the convention-D Markov weights $y_\lambda$ ([hydrogen](#ex:hydrogen-derived-nf) gives the weights). At $q_0$:

| | $\chi_{(3)}$ | $\chi_{(2,1)}$ | $\chi_{(1,1,1)}$ | $\mathrm{tr}_M$ |
|---|---|---|---|---|
| proton | $1.122$ | $-0.092$ | $-0.911$ | $0.544$ |
| neutron | $0.911$ | $-0.182$ | $-1.122$ | $0.415$ |

To the precision of these vectors the two nucleons exchange the trivial and sign characters: $\chi_{(3)}(\mathfrak{n}) = -\chi_{(1,1,1)}(\mathfrak{p})$ and $\chi_{(1,1,1)}(\mathfrak{n}) = -\chi_{(3)}(\mathfrak{p})$. This is observed on two computed vectors and is not proved here. Since $y_{(1,1,1)} = 0$, the neutron's trace sees the proton's sign character, which the proton's own trace does not.

**Confinement universality**

The confined nucleon NF depends only on $q_0$ and the quark types. It is independent of the photon polarization $(\varphi_0, \varphi_1, \varphi_{01})$ that created the quarks.

**Consistency check in characters**

This check is a comparison and is not part of the proof of the selection, which uses no physical input ([the link-theoretic form](#rem:confinement-operator-selection-topological)). Each one-dimensional character sends every generator to a scalar, $\chi_{(3)}(\sigma_i) = q$ and $\chi_{(1,1,1)}(\sigma_i) = -q^{-1}$, so on a word it depends only on the exponent sum. The Borromean braid $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ has exponent sum $0$: it leaves both one-dimensional channels of the typed crossings unchanged and acts only on the $(2,1)$ channel, where it moves $\chi_{(2,1)}$ of the proton from $-0.107$ to $-0.092$, a Markov-trace shift of $y_{(2,1)} \cdot 0.015 \approx 0.004$. Three other candidates have exponent sum $0$ (Table 2), and $(\sigma_0\sigma_1^{-1})^2$ moves the $(2,1)$ channel by a comparable amount ($0.014$). The characters therefore do not single out $\mathcal{B}_3$ among the exponent-sum-zero operators; the selection rests on the Brunnian closure alone. The cost-minimising channel $L_+$ has exponent sum $2$ and raises $\chi_{(3)}$ by the factor $q^2$.
