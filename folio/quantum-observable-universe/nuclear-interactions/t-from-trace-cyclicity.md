*Orientation reversal $R$ acts as **word reversal on braid words at the Markov-trace level**:*

$$
  R \;:\;
  \sigma_{i_1}^{\epsilon_1} \cdots \sigma_{i_\ell}^{\epsilon_\ell}
  \;\longmapsto\;
  \sigma_{i_\ell}^{\epsilon_\ell} \cdots \sigma_{i_1}^{\epsilon_1}.
$$

*Under the generator-fixing anti-involution of $H_n(q)$ combined with trace cyclicity $\mathrm{tr}_M(ab) = \mathrm{tr}_M(ba)$, word reversal preserves every trace functional on $H_n(q)$ and in particular the Markov closure trace. Consequently, the Jones polynomial of $K$ and of its reversed-word closure $K^R$ coincide. The operator $R$ is an involution ($R^2 = \mathrm{id}$) preserving $q$, color-sheet flavors, and Hecke generator signs while reversing crossing order.*

For a braid word $\beta$, write $\beta^R$ for the reversed word. Reversal produces the orientation-reversed link closure, which shares the Jones polynomial of the original link \cite{jones1985}. Time reversal $T$ is braid inversion $\beta \mapsto \beta^{-1}$, the strand world-lines run backwards; it is the composite of $R$ with the crossing reversal of [the braid mirror](#conj:p-from-braid-mirror), and the two factors commute. Since $R$ is invisible to every trace, $T$ and crossing reversal take the same trace values (Lean `QOU.BraidsAndKnots.TwoTimeReversals`).

