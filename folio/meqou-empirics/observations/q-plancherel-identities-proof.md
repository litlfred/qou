The first two identities compare two kinds of $q$-integer in a hook product. Each change of $q$-integer costs a power of $q$, and the total power is a sum over the boxes of $\lambda$ that can be evaluated.

*Two facts about hooks.* Conjugation reflects the diagram in its diagonal. It exchanges the arm and the leg of every box, so it preserves hook lengths, and it turns a standard tableau of shape $\lambda$ into one of shape $\lambda'$, so $f^{\lambda'} = f^\lambda$. Next, the hook length is the arm plus the leg plus one. Summed over the boxes, the arms give $\sum_\square (j-1)$: in a row of length $r$ both sums are $0 + 1 + \dots + (r-1)$. The legs give $\sum_\square (i-1)$ in the same way. Since $\sum_\square (i-1) = n(\lambda)$ and $\sum_\square (j-1) = n(\lambda')$,

$$
  \sum_{\square \in \lambda} \bigl(h(\square) - 1\bigr) = n(\lambda) + n(\lambda'), \qquad \kappa_\lambda = n(\lambda') - n(\lambda) .
$$

*Conjugation.* Reading the sum $\{k\}_q$ backwards gives $\{k\}_q = q^{k-1}\{k\}_{q^{-1}}$. In particular every $\{k\}_{q^{-1}}$ is a unit too. Taking the product over the hooks,

$$
  \prod_\square \{h(\square)\}_q = q^{\,n(\lambda) + n(\lambda')} \prod_\square \{h(\square)\}_{q^{-1}} .
$$

The numerator of $\mathbb{M}_{n,q^{-1}}(\lambda')$ is $q^{-n(\lambda')} f^{\lambda}$, and its hook product is $\prod_\square \{h(\square)\}_{q^{-1}}$ over the boxes of $\lambda$. Substituting, the power of $q$ is $-n(\lambda') + n(\lambda) + n(\lambda') = n(\lambda)$, which is that of $\mathbb{M}_{n,q}(\lambda)$.

*Fake-degree form.* Similarly $\{k\}_{q^2} = q^{k-1}[k]_q$, so $\prod_\square \{h(\square)\}_{q^2} = q^{\,n(\lambda) + n(\lambda')} \prod_\square [h(\square)]_q$. Hence $\prod_\square [h(\square)]_q$ is a unit, and

$$
  \mathbb{M}_{n,q^2}(\lambda) = \frac{q^{2n(\lambda)} f^\lambda}{q^{\,n(\lambda)+n(\lambda')} \prod_\square [h(\square)]_q} = \frac{q^{-\kappa_\lambda} f^\lambda}{\prod_\square [h(\square)]_q} .
$$

The exponent $-\kappa_\lambda$ is thus forced by the hook sum. Multiplying by $[n]_q!$ gives the claim.

*Total mass.* Grow a diagram one box at a time, passing from $\lambda$ to $\Lambda = \lambda + \square$ with weight

$$
  p(\lambda, \Lambda) = q^{\,n(\Lambda) - n(\lambda)}\, \frac{\prod_{\square \in \lambda} \{h(\square)\}_q}{\prod_{\square \in \Lambda} \{h(\square)\}_q} .
$$

The weights that leave a diagram sum to one \cite{feray-meliot2012}; this is the branching rule of the weights of the Markov trace at one value of its parameter. A standard tableau of shape $\Lambda$ is one of shape $\lambda$ with $n + 1$ in the added box, so $f^\Lambda$ is the sum of $f^\lambda$ over the diagrams $\lambda$ below $\Lambda$. By induction on $n$, the chain that starts at the empty diagram has at time $n$ the law $\mathbb{M}_{n,q}$, and its total mass stays equal to one. $\square$
