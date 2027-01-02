[The $q$-Plancherel measure](#prop:q-plancherel-measure-conjugation-identities) $\mathbb{M}_{n,q}$ gives a weight to each partition of $n$, for each $n$ separately. These measures belong together: we can start with the empty partition and add one box at a time, by a fixed rule, and the partition that we have after $n$ steps has the law $\mathbb{M}_{n,q}$. The rule depends only on the present partition. That its weights add up to $1$ is an identity for hook lengths. It holds over every commutative ring and for every $q$, if we clear the denominators.

*Notation.* As on [the page of the measure](#prop:q-plancherel-measure-conjugation-identities), $\{k\}_q = 1 + q + \dots + q^{k-1}$, $n(\lambda) = \sum_i (i - 1) \lambda_i$, and $f^\lambda$ is the number of standard Young tableaux of shape $\lambda$. The measure is $\mathbb{M}_{n,q}(\lambda) = q^{\,n(\lambda)} f^\lambda / H(\lambda)$, if all $\{k\}_q$ with $k \ge 1$ are units; here $q$ itself need not be a unit. Here
$$
  H(\lambda) = \prod_{\square \in \lambda} \{h(\square)\}_q
$$
is the product over the hook lengths. We write $\lambda \nearrow \Lambda$ if the partition $\Lambda$ is made from $\lambda$ by adding one box. If the new box is in row $i$ and column $j$, then $n(\Lambda) - n(\lambda) = i - 1$ and $n(\Lambda') - n(\lambda') = j - 1$, where $\lambda'$ is the conjugate partition.

Let $R$ be a commutative ring and $q \in R$.

1. *For every partition $\lambda$,*
$$
  \sum_{\Lambda :\, \lambda \nearrow \Lambda} q^{\,n(\Lambda) - n(\lambda)}\, H(\lambda) \prod_{\substack{M :\, \lambda \nearrow M \\ M \ne \Lambda}} H(M) \;=\; \prod_{\Lambda :\, \lambda \nearrow \Lambda} H(\Lambda) .
$$
*The same is true with $n(\Lambda') - n(\lambda')$ in place of $n(\Lambda) - n(\lambda)$.*

2. *Let $\{k\}_q$ be a unit of $R$ for every $k \ge 1$, and for $\lambda \nearrow \Lambda$ let*
$$
  p_q(\lambda, \Lambda) = q^{\,n(\Lambda) - n(\lambda)}\, \frac{H(\lambda)}{H(\Lambda)} .
$$
*Then, for every partition $\lambda$ of $n$ and every partition $\Lambda$ of $n + 1$,*
$$
  \sum_{M :\, \lambda \nearrow M} p_q(\lambda, M) = 1 , \qquad
  \mathbb{M}_{n+1,q}(\Lambda) = \sum_{\mu :\, \mu \nearrow \Lambda} \mathbb{M}_{n,q}(\mu)\, p_q(\mu, \Lambda) .
$$

3. *If moreover $R$ is a totally ordered ring and $q > 0$, then $p_q(\lambda, \Lambda) > 0$. So the $p_q(\lambda, \Lambda)$ are the transition probabilities of a Markov chain. If it starts at the empty partition, its law after $n$ steps is $\mathbb{M}_{n,q}$.*

*Example.* From $(2, 1)$ we can go to $(3, 1)$, $(2, 2)$ and $(2, 1, 1)$. The weights are
$$
  \frac{\{3\}_q}{\{2\}_q \{4\}_q} , \qquad \frac{q}{\{2\}_q^2} , \qquad \frac{q^2 \{3\}_q}{\{2\}_q \{4\}_q} .
$$
At $q = 1$ they are $3/8$, $1/4$ and $3/8$.

**Earlier work.** The chain and its law are due to Kerov \cite{kerov1992-q-hook-walk}. Items 2 and 3 are in Section 2.1 of Féray and Méliot \cite{feray-meliot2012}, for real $q > 0$. It is headed "Definition-Proposition 1" in the arXiv version. They give this history, and they refer to Strahov for the relation to another definition of the measure. To describe a partition by the contents of its corners, as in the proof, is also a method of Kerov. For $q = 1$ the chain is the Plancherel growth process.
