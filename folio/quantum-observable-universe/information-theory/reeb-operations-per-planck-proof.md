**Proof.** The Reeb time coordinate is $t = \hbar_q \cdot \mathcal{T}$ ([information-theoretic time](#def:information-theoretic-time)), with $\hbar_q = 1 - q^{-1} = (q-1)/q$. Since $q \neq 1$, $\hbar_q$ is a unit of $k$. One $f_q$-iteration increments $\mathcal{T}$ by $1$ and so advances $t$ by $\hbar_q$, the fraction $\hbar_q$ of a full circuit (duration $1$). The number $n_R$ of iterations in one circuit is therefore the solution of $n_R\,\hbar_q = 1$, namely $n_R = \hbar_q^{-1} = q/(q-1) = t_P(q)$. This is an identity in $k$; nothing beyond $q \neq 1$ is used. $\square$

For real $q > 1$ the count is a real number greater than $1$, and the following values illustrate it.

**Regime values.**

| $q$ | $n_R$ | Interpretation |
|---|---|---|
| $\to \infty$ | $\to 1$ | Deep-quantum: one iteration per circuit, fully discrete |
| $2$ | $2$ | Two iterations per circuit |
| $1.01$ | $101$ | Near-classical: $\sim 100$ iterations per circuit |
| $\to 1$ | $\to \infty$ | :refterm[Classical limit]{#classical-limit-functor}: infinitely many, continuous Reeb flow |

**Information rate.**
For real $q > 1$, the information processed per Planck unit is

$$
  I_P(q) =  n_R(q) \cdot \eta_q.
$$

Here $\eta_q = (2q-1)/q^3$ is the :refterm[operational entropy]{#operational-entropy}. It is the information generated per $f_q$-iteration.

In the deep-quantum regime ($q \to \infty$), $n_R \to 1$ and $\eta_q \to 0$. Hence $I_P \to 0$. At the classical limit ($q \to 1$), $\eta_q \to 1$ nat per step.
