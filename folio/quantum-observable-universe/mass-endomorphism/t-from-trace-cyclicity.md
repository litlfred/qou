*Orientation reversal $R$ acts as **word reversal on signed $n$-strand braid words**:*

$$
  R \;:\;
  \sigma_{i_1}^{\epsilon_1} \cdots \sigma_{i_\ell}^{\epsilon_\ell}
  \;\longmapsto\;
  \sigma_{i_\ell}^{\epsilon_\ell} \cdots \sigma_{i_1}^{\epsilon_1}.
$$

*Under the generator-fixing anti-involution of $H_n(q)$ combined with trace cyclicity $\mathrm{tr}(ab) = \mathrm{tr}(ba)$, word reversal preserves every representation character and Markov trace functional on $H_n(q)$ across every strand count $n$ and representation dimension $d$: $\mathrm{tr}_M(\rho, R(w)) = \mathrm{tr}_M(\rho, w)$. Moreover, $R$ is an involution ($R^2 = \mathrm{id}$) that preserves crossing length and the multiset of signed Hecke generators $(i_k, \epsilon_k)$ while reversing crossing order.*

For a braid word $\beta$, write $\beta^R$ for the reversed word. Reversal produces the orientation-reversed link closure $K^R$, and since $R$ preserves both the Markov closure trace and the crossing-sign multiset (hence writhe), the Jones polynomial of $K$ and of its reversed-word closure $K^R$ coincide \cite{jones1985}. Word reversal $R$ is time reversal $T$. Braid inversion $\beta \mapsto \beta^{-1}$, which runs the strand world-lines backwards, is the composite of $R$ with braid-mirror crossing reversal (parity $P$); the two factors commute, so braid inversion is $PT$. Since $R$ is invisible to every trace, braid inversion and crossing reversal take the same trace values.
