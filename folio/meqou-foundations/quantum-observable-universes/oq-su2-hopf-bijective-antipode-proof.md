Every identity here is between maps that are multiplicative or anti-multiplicative. Each is checked on the four generators and then carried to all of $A$.

*Coassociativity and counit.* The maps $(\Delta \otimes \mathrm{id})\Delta$ and $(\mathrm{id} \otimes \Delta)\Delta$, after the associator, are algebra maps $A \to A \otimes A \otimes A$. An algebra map out of $A$ is determined by the images of the generators. On $u_{ij}$, with $u$ the generator matrix, both give $\sum_{k,l} u_{ik} \otimes u_{kl} \otimes u_{lj}$, so they agree. Likewise $(\varepsilon \otimes \mathrm{id})\Delta$ and $(\mathrm{id} \otimes \varepsilon)\Delta$ are algebra maps that send $u_{ij}$ to $\sum_k \delta_{ik}u_{kj} = u_{ij}$, so they are the identity. $\Delta$ and $\varepsilon$ exist because the matrix formulas respect the seven relations.

*The maps $S$ and $T$.* For a unit $w$, the assignment $(\alpha, \beta, \gamma, \delta) \mapsto (\delta, w^{-1}\beta, w\gamma, \alpha)$ respects the relations when read in the opposite algebra. So it defines an anti-multiplicative map $S_w$, and $S = S_{-q}$, $T = S_{(-q)^{-1}}$. When $wv = 1$, the composite $S_w S_v$ is multiplicative and fixes each generator: $\beta \mapsto v^{-1}\beta \mapsto w^{-1}v^{-1}\beta = \beta$, and similarly for the others. So $S_wS_v = \mathrm{id}$, and $S$ and $T$ are inverse to each other.

*The antipode laws.* Fix a character $\chi$ (here $\chi = \varepsilon$) and maps $f, g$ with $f$ anti-multiplicative and $g$ multiplicative. The set of $x$ with $\sum f(x_{(1)})\,g(x_{(2)}) = \chi(x)1$ contains the scalars, because $f(1) = g(1) = 1$ and $\chi(1) = 1$, and is closed under sums. It is also closed under products: if it holds for $x$ and $y$, then

$$
  \sum f(x_{(1)}y_{(1)})\,g(x_{(2)}y_{(2)}) = \sum f(y_{(1)})\,f(x_{(1)})\,g(x_{(2)})\,g(y_{(2)}) = \chi(x)\chi(y).
$$

The same holds with the roles reversed. So each law needs only the four generators. For $m(S \otimes \mathrm{id})\Delta$:

- on $\alpha$: $S(\alpha)\alpha + S(\beta)\gamma = \delta\alpha - q^{-1}\beta\gamma = 1$;
- on $\beta$: $S(\alpha)\beta + S(\beta)\delta = \delta\beta - q^{-1}\beta\delta = 0$, because $\beta\delta = q\delta\beta$;
- on $\gamma$: $S(\gamma)\alpha + S(\delta)\gamma = -q\gamma\alpha + \alpha\gamma = 0$;
- on $\delta$: $S(\gamma)\beta + S(\delta)\delta = -q\gamma\beta + \alpha\delta = 1$.

These are the counit values. The right law $m(\mathrm{id} \otimes S)\Delta$ and the two laws for $T$ with the opposite coproduct are checked the same way, each time using a determinant relation (together with $\beta\gamma = \gamma\beta$) or one $q$-commutation relation per generator.
