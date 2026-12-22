The only input is the alternating sum over a power set: for a finite set $Y$, $\sum_{U \subseteq Y} (-1)^{|U|}$ is $1$ when $Y$ is empty and $0$ otherwise, since pairing $U$ with $U$ plus or minus a fixed element of $Y$ cancels the terms in pairs.

**Exhaustive.** Expand the cell terms and exchange the two sums:

$$
\sum_{S \subseteq X} \varphi_O(S) \;=\; \sum_{T \subseteq X} O(T) \sum_{T \subseteq S \subseteq X} (-1)^{|S \setminus T|}.
$$

The map $S \mapsto S \setminus T$ is a bijection from the clusters between $T$ and $X$ onto the subsets of $X \setminus T$, and it carries $|S \setminus T|$ to the size of the image. So the inner sum is the alternating sum over the power set of $X \setminus T$. It is $1$ when $T = X$ and $0$ otherwise, and only $O(X)$ survives.

**Unique.** Substitute $O(T) = \sum_{U \subseteq T} \psi(U)$ into the definition of $\varphi_O(S)$ and exchange the sums. The coefficient of $\psi(U)$ is $\sum_{U \subseteq T \subseteq S} (-1)^{|S \setminus T|}$. The map $T \mapsto S \setminus T$ sends the clusters between $U$ and $S$ bijectively onto the subsets of $S \setminus U$, so the coefficient is again an alternating sum over a power set. It is $1$ when $U = S$ and $0$ otherwise, and $\varphi_O(S) = \psi(S)$.

**Models and residuals.** A model $X \mapsto \sum_{C \subseteq X,\ C \in \mathcal{P}} w(C)$ is of the form in part 2 with $\psi = w$ on $\mathcal{P}$ and $\psi = 0$ off it, so these are its cell terms. Cell terms are additive in the observable, being finite signed sums of its values, so the cell term of $O - \text{model}$ on a cluster outside $\mathcal{P}$ is $\varphi_O$ there.

Every step is a finite rearrangement of finite sums, and the Lean proof follows these lines.
