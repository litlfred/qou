*Let $A$ be a real $*$-algebra with a trace $\tau$, $\tau(1)=1$, and a tower of subalgebras $\mathbb{R} = S_0 \subseteq S_1 \subseteq \dots \subseteq S_n = A$ with trace-preserving, $*$-preserving conditional expectations $E_k \colon A \to S_k$ that are $S_k$-bimodule maps. Write $\langle x, y\rangle = \tau(x^\dagger y)$ and $N(x) = \langle x, x\rangle$. For $x \in A$ with $N(E_k x) \neq 0$, the* slot ratio *is*

$$
  R_k(x) = \frac{N(E_{k+1}x)}{N(E_k x)}, \qquad 0 \le k < n,
$$

*and the* pairing fidelity *of $x$ is $Z(x) = \prod_{k=0}^{n-1} R_k(x)^{-1}$.*

For a braid word $x \in H_n$ with the Jones conditional expectations of the Hecke–Markov tower ([this remark](#meqou-foundations:rem:markov-trace-inductive-limit)), $E_k$ forgets the strands above $k$, so $R_k$ measures how much of $x$ is seen for the first time at level $k+1$. Since $S_0 = \mathbb{R}$, $E_0 x = \tau(x)\,1$.
