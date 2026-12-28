Let $R$ be a strictly linearly ordered integral domain, and let $q, q_i, a, a_i \in R$ satisfy $1 < q$, $1 \le a$, $q\, q_i = 1$, and $a\, a_i = 1$. Suppose $b_N, b_{N-1}, b_2 \in R$ satisfy the balanced quantum-integer relations
$$
b_N (q - q_i) = a - a_i, \qquad
b_{N-1} (q - q_i) = a q_i - a_i q, \qquad
b_2 (q - q_i) = q^2 - q_i^2.
$$
Suppose further that a fundamental object $V$ has tensor-square channel quantum dimensions $d_S, d_L \in R$ satisfying $d_S + d_L = b_N^2$, $d_L b_2 = b_N b_{N-1}$, and the categorical exterior-unit condition $d_L = 1$ of [quantum observable universe](#def:quantum-observable-universe), while an $H_3(q)$ Markov trace with Ocneanu parameter $z \in R$ and Wedderburn weights $y_3, y_{2,1}, y_{1^3} \in R$ satisfies
$$
z b_N^2 = q d_S - q_i d_L, \qquad
y_3 + 2 y_{2,1} + y_{1^3} = 1, \qquad
q y_3 + (q - q_i) y_{2,1} - q_i y_{1^3} = z, \qquad
q^2 y_3 - y_{2,1} + q_i^2 y_{1^3} = z^2.
$$
Independently, on the transcribed fibre side, let $n, s \in \mathbb{N}$ and let $d \colon \mathbb{N} \to \mathbb{Z}$ be a non-negative Clebsch--Gordan fibre-rank sequence ($d_0 = 1$, $d_1 = n$, $d_{k+2} = n d_{k+1} - d_k$, $d_k \ge 0$) with tensor-square channel span $s + 1 = n^2$, and define the total rank of the truncated matrix-coefficient aether coend $C_{a,\le J} = \bigoplus_{k=0}^J \tau_a(V_k) \otimes \tau_a(V_k)^\vee$ ([aether as observer colimit](#thm:aether-as-observer-colimit)) by
$$
\mathrm{coendRank}(d, J) := \sum_{k=0}^J (d_k)^2.
$$
Finally, let $m_p, M_1 \in R$ satisfy $(1 - q_i)^3 M_1 = q_i (1 + q_i)$. If $\mathrm{coendRank}(d, J)$ grows at most polynomially in $J$, then:

1. **Unconditional categorical two-row Markov trace from $d_L = 1$ (independent of classical fibre rank):** Without invoking $n = 2$ or [polynomial growth N46](#conj:fibre-polynomial-growth), the categorical exterior-unit hypothesis $d_L = 1$ alone forces
   $$
   b_N = q + q_i, \qquad
   z (q + q_i) = q^2, \qquad
   y_{1^3} = 0, \qquad
   (q + q_i)^2 y_{2,1} = 1.
   $$

2. **Aether coend polynomial growth forces $n = 2$, the [channel ranks](#thm:channel-ranks) $3$ and $1$, and cubic Gelfand--Kirillov growth ($\mathrm{GKdim} = 3$):** Polynomial boundedness of $\mathrm{coendRank}(d, J)$ is equivalent to [polynomial growth](#conj:fibre-polynomial-growth) on $d_k$, which the [Noetherian vacuum algebra](#def:quantum-observable-universe) (condition 3(b), former :refterm[N46]{#named-choice-n46}) implies, and forces ([classical specialization and polynomial growth](#prop:transcription-fibre-rank-two)) \cite{bichon2003,walton-wang2016,chirvasitu-walton-wang2019}:
   $$
   n = 2, \qquad
   \binom{n}{2} = 1, \qquad
   s = 3, \qquad
   s + 1 = n^2 \;\land\; s - 1 = n, \qquad
   6\,\mathrm{coendRank}(d, J) = (J + 1)(J + 2)(2J + 3) \quad (\forall J \in \mathbb{N}).
   $$

3. **Cleared scale-chart separation of Convention U-1, backup $E_0$, and $q_0$-anchored nuclear scales:** For $1 < q$ with $q\, q_i = 1$,
   $$
   q(q + 1) < q^4 + 1, \qquad
   q^2 \bigl(1 - (1 - q_i)^2\bigr) = 2q - 1, \qquad
   \bigl(q(q - 1)\bigr)\bigl((1 - q_i) m_p\bigr) = (q - 1)^2 m_p, \qquad
   (1 - q_i)^3 (q M_1) = 1 + q_i.
   $$
