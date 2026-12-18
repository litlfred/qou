Set $\hbar_q = (q - 1)q^{-1} \in R$, where $q \cdot q^{-1} = 1$ and $q - 1 \in R^\times$. From the circuit normalisation $n_R \cdot \hbar_q = 1$, the element $\hbar_q$ has left inverse $n_R$ in the commutative ring $R$ and is therefore a unit. Multiplying $n_R \cdot (q - 1)q^{-1} = 1$ on the right by $q$ and using $q^{-1} q = 1$ yields

$$
  n_R\,(q - 1) = n_R\bigl((q - 1)q^{-1}\bigr)q = 1 \cdot q = q.
$$

Multiplying on the right by $(q - 1)^{-1}$ gives $n_R = q(q - 1)^{-1} = t_P(q)$ ([Planck time](#def:planck-time)), while multiplying $\hbar_q\,\hbar_q^{-1} = 1$ by $n_R$ gives $n_R = \hbar_q^{-1}$. Over a strict ordered field with $q > 1$, positivity of $q > 0$ and $q - 1 > 0$ together with $q - 1 < q$ yields $0 < (q - 1)/q < 1$ and hence $n_R(q) = q/(q - 1) > 1$. $\square$

**Regime values ($q > 1$).**

| $q$ | $n_R(q)$ | Regime reading |
|---|---|---|
| $\to \infty$ | $\to 1$ | Deep-quantum limit: one iteration per circuit, maximally discrete |
| $2$ | $2$ | Two discrete iterations per Reeb circuit |
| $1.01$ | $101$ | Near-classical regime: $101$ iterations per circuit |
| $\to 1^+$ | $\to \infty$ | :refterm[Classical limit]{#classical-limit-functor}: unboundedly many steps, continuum Reeb flow |

**Information rate.**
For real $q > 1$, multiplying the circuit step count $n_R(q)$ by the per-step entropy rate $\eta_q = (2q - 1)/q^3$ gives the information processed per Planck circuit, $I_P(q) = n_R(q)\,\eta_q$, which vanishes as $q \to \infty$ ($n_R \to 1$, $\eta_q \to 0$) and diverges as $q \to 1^+$ ($\eta_q \to 1$, $n_R \to \infty$).
