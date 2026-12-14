Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) whose fundamental object $V = V_1$ generates the Temperley–Lieb category at generic $q$, with simple objects $V_k$, $V_0 = \mathbf{1}$, and Clebsch–Gordan rule $V_1 \otimes V_{k+1} \cong V_k \oplus V_{k+2}$. Write $n = \operatorname{rank} \tau(V)$ and $d_k = \operatorname{rank} \tau(V_k)$. Because $\tau$ is additive and strong monoidal,
$$
  d_0 = 1, \qquad d_1 = n, \qquad d_{k+2} = n\, d_{k+1} - d_k .
$$

**Named choice N46 (polynomial growth).** The fibre ranks of the simple objects grow at most polynomially: there are $C$ and $m$ with $d_k \le C (k+1)^m$ for every $k$. By the Peter–Weyl decomposition of the coend, $\tau(A) \cong \bigoplus_k \tau(V_k)^{\vee} \otimes \tau(V_k)$ as a filtered module, so this says the truncations $A_{\le J}$ have polynomially growing rank, that is, $\tau(A)$ has finite Gelfand–Kirillov dimension \cite{walton-wang2016} \cite{chirvasitu-walton-wang2019}. The condition mentions neither $q$ nor a classical limit.

The following are proved and do not depend on the choice.

1. Ranks are non-negative, so $n \ge 2$: for $n = 0$ one would have $d_2 = -1$, for $n = 1$ one would have $d_3 = -1$.
2. If $n = 2$, then $d_k = k + 1$ for every $k$.
3. If $n \ge 3$, then $d_k \ge 2^k$ for every $k$.
4. For non-negative ranks, polynomial growth holds if and only if $n = 2$. Every $n \ge 2$ meets the recurrence and non-negativity, so the categorical data alone do not select the rank; this matches the fibre functors of every rank $n \ge 2$ of \cite{bichon2003}.

The recurrence follows from the Clebsch–Gordan rule for any rank that is invariant under isomorphism, additive, multiplicative and one on the unit; that step is proved in this generality.

Given N46 the fibre has rank two ([rank two](#prop:transcription-fibre-rank-two)). [Fibre-rank naturality](#conj:fibre-rank-naturality) is an equivalent reading of the same fact at the classical point; N46 replaces it as the stated hypothesis.
