*Telescoping.* If traces at four levels satisfy $t_0 r_1 = t_1$, $t_1 r_2 = t_2$ and $t_2 r_3 = t_3$ in a commutative ring, then $t_0\,r_1r_2r_3 = t_3$ by substitution (`three_level_character_ratio_telescopes`, stated there under the unneeded assumption that $t_1t_2$ is not a zero divisor). So if one trace is used at the quark, nucleon and nuclear levels, only the first and last values matter. In an ordered ring, if $r_1, r_2 \in (0, 1)$ and $0 < r_3 \leq 1$, then $0 < r_1r_2r_3 < r_2 < 1$.

*The one ratio computed.* Let $T = [2]_q^2\,\mathrm{tr}_M$ be the cleared Markov trace of $H_3(q)$ with $\mathrm{tr}_M(1) = 1$ and $[2]_q\,\mathrm{tr}_M(\sigma_i) = q^2$, so that $T(1) = [2]_q^2$. On a word of writhe $0$ the module takes $T = (q^2 + q^{-2}) + \chi_{(2,1)}$ as its definition, where $\chi_{(2,1)}$ is the character of the two-dimensional representation. For $\beta = (\sigma_0\sigma_1^{-1})^3$, whose closure is the Borromean link of the [Borromean baryon](#meqou-standard-model:def:borromean-baryon),

$$
  [2]_q^2 - T(\beta) = (q - q^{-1})^4\,(q^2 + 1 + q^{-2}),
$$

and $0 < T(\beta) < [2]_q^2$ whenever $q > 1$ and $q^2 < q + 1$ (`borromean_quark_markov_ratio_exact`, `borromean_quark_markov_ratio_strict_unit_interval`). The nucleon ratio is not computed in this module. The nuclear ratio is written as $1 - \sum_{k=1}^{K} c_k (q - q^{-1})^{2k}$ with free coefficients $c_k$; it is unchanged under $q \leftrightarrow q^{-1}$ for every choice of the $c_k$. No binding energy follows until these inputs are supplied.

*Lepton words.* The same module checks, in Lean, the linking numbers, the split $w = 2\,\mathrm{lk} + s$ and the common mass of the two $\tau$ words in [the lepton register](#rem:lepton-word-gauge-ledger) (`lepton_linking_gradings_and_c0_exclusion`, `tau_k5_and_k7_share_t26_markov_mass`). It adds that no constant times the writhe gives one nonzero charge to both the electron word, of writhe $3$, and a $\tau$ word, of writhe $5$ or $7$, in any commutative ring where $2$ is not a zero divisor (`charge_not_linear_in_writhe`). The equality of the gauge couplings across the words holds by definition there: the coupling function does not read the word.
