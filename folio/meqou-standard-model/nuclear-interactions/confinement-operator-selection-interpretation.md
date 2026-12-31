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

**Unconditional Hodge-dual phase retirement, NLO hadronic tightening, and renormalon-free heavy mesons.** Separating top-down algebraic elimination from downstream effective-theory consistency sharpens three flavour-and-hadron seams: (i) in the skew-Cayley CKM matrix, unitary diagonal quark rephasing $P = \mathrm{diag}(1, -i, 1)$ satisfies $P\,\mathrm{Cayley}(a, c)\,P^\dagger = \mathrm{Cayley}(i a, -i c)$ entry-by-entry, unconditionally retiring the discrete Hodge-dual phase choice (all same-parity choices force $J_{\mathrm{CP}} = 0$, while $J_{\mathrm{CP}} > 0$ fixes the opposite-parity orientation uniquely) and compressing the remaining discrete selector to a single algebraic one-bit branch ($N_c = 3$ vs. $[3]_q/3$); (ii) in downstream zero-fit NLO chiral and HQET comparisons against FLAG 2024, scalar-resonance Ademollo--Gatto dressing ($f_4 = -0.00678$) promotes $f_+(0) = 0.97085$ ($+0.62\sigma$) and the HQET ratio $f_B\sqrt{M_B}/(f_D\sqrt{M_D}) = 1.5113$ ($+0.46\sigma$) to $14$ benchmarks within $1\sigma$, while tightening $f_K/f_\pi$ to bracket $1.1932$ within $-0.96\%$ to $+0.35\%$; and (iii) removing the $u = 1/2$ infrared pole-mass renormalon in short-distance schemes ($\mathrm{PS}$, $\mathrm{MSR}$, $1S$) collapses the charm pole overshoot $3.5\times\text{--}6.2\times$ and yields native $f_D$ ($+0.73\%\text{--}+0.76\%$) and $f_B$ ($+1.15\%\text{--}+1.46\%$) without external heavy-meson masses (completing $7/8$ native hadron/boson scales, while bare nuclear $Q_\alpha$ remains explicitly open at the Geiger--Nuttall $2.61\text{--}9.09\;\mathrm{dex/MeV}$ octupole bottleneck).
