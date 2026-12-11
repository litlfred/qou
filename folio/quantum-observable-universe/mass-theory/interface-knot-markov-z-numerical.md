The values below evaluate [the interface-knot factorisation](#prop:interface-knot-markov-z) at $q = q_0$; they illustrate the identity and are not part of its proof.

### Evaluation of the full trace at $z = q^3/(q^2+1)$ (four atoms)

The Markov trace $\mathrm{tr}_M$ is evaluated as $\sum_\lambda y_\lambda\,\chi_\lambda$ with the
two-row weights at $z = q^3/(q^2+1)$ and Hoefsmit characters evaluated to fifty
digits at $q_0$, the value of $q$ fixed by a measured mass, for $H_n$ with
$n \in \{6, 9, 12\}$; averaged letters are expanded by linearity, and the
result agrees with the trace computed by Markov ascent. Census word ($p$-$n$ interface $=\sigma_g$, as listed below):

| atom | $A$ | $p_+$ | $p_-$ | $\mathrm{tr}_M^{\mathrm{FULL}}/\mathrm{tr}_M^{\mathrm{CONSTIT}}$ | predicted $z^{p_+}(z-h)^{p_-}$ | rel. err. |
|---|:-:|:-:|:-:|---:|---:|---:|
| D    | 2 | 1 | 0 | 0.61268804 | 0.61268804 | $4\times10^{-51}$ |
| T    | 3 | 1 | 1 | 0.24729789 | 0.24729789 | $2\times10^{-50}$ |
| ${}^{3}$He  | 3 | 2 | 0 | 0.37538663 | 0.37538663 | $3\times10^{-50}$ |
| ${}^{4}$He  | 4 | 2 | 1 | 0.15151646 | 0.15151646 | $4\times10^{-51}$ |

The canonical word carries the bar-invariant colour-weighted $p$-$n$ letter
$\sigma_g - h(\tfrac12 - \tfrac{\delta}{4})$ instead of $\sigma_g$; with that factor in
place of $z$ the ratios are $\approx 0.50822979$, $0.20513564$, $0.31138631$ and
$0.12568415$, again equal to the predicted product to $\le 5\times10^{-50}$ (and
likewise for the colour-blind $\sigma_g - h/2$). So the identity ($\star$) is
reproduced at $z = q^3/(q^2+1)$ on each of these words to within $10^{-50}$.

### Constit-side companion identity (conjectural)

The factorisation $(\star)$ isolates the **interface** contribution
to the $\mathrm{tr}_M$ ratio.  The complementary **constit** factor —
$\mathrm{tr}_M(\mathcal{B}_K^{\mathrm{vac}})$ at varying $Z$ — admits its own
clean categorical form at the aether point:
$$
  \frac{\mathrm{tr}_M\!\bigl(\beta_{(Z+1, N)}^{\mathrm{constit}}\bigr)}
       {\mathrm{tr}_M\!\bigl(\beta_{(Z, N)}^{\mathrm{constit}}\bigr)}
  \;=\; (2q - 1) \,+\, O(h^4)
  \quad\text{at }q_0.
$$
This is the content of
the conjectured constituent factor $2q - 1$, which agrees to $0.033\%$ at the
half-argument weight $\sqrt{q}/(q+1)$ on the grouped intra-nucleon word.

**The step does not survive at $z = q^3/(q^2+1)$.** The constituent product is
multiplicative over disjoint strand blocks (by the block-multiplicativity lemma of the proposition), so the constituent
step is the single-proton trace $\mathrm{tr}_M(\beta_p)$. At $z = q^3/(q^2+1)$ and
$q_0$ this is $\approx 0.62932840$ on the canonical (alternating) word and
$\approx 1.14575969$ on the grouped word, against $2q_0 - 1 \approx 1.21995717$:
misses of $48.4\%$ and $6.1\%$. The full per-$Z$ step on the canonical word is
correspondingly $\approx 0.38558198$, not $q^3(2q-1)/(q^2+1) \approx 0.7475$. So the identification $(2q-1)$ for the constituent factor does not
hold at $z = q^3/(q^2+1)$ for either intra-nucleon ordering; it says nothing about
whether some other closed form describes the per-$Z$ step.
