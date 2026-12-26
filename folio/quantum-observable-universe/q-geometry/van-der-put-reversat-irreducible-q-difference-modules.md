Let $K$ be a field, $q \in K^{\times}$, and let $\phi$ be the automorphism $\phi(f)(z) = f(qz)$ of the field $K(\!(z)\!)$ of formal Laurent series, that is $\phi\bigl(\sum_m a_m z^m\bigr) = \sum_m q^m a_m z^m$. A *difference module* is a $K(\!(z)\!)$-module $M$ with an additive bijection $\Phi \colon M \to M$ such that $\Phi(f m) = \phi(f)\, \Phi(m)$. A morphism of difference modules is a $K(\!(z)\!)$-linear map commuting with $\Phi$.

For $n \ge 1$, $t \in \mathbb{Z}$ and $p, c \in K^{\times}$ with $p^{n} = q$, let $E_{n,t}(p, c)$ be the module $K(\!(z)\!)^{n}$ with basis $e_0, \ldots, e_{n-1}$. Write $w^{N} = z^{k} e_i$ when $N = nk + i$ with $0 \le i < n$, so that $w$ behaves as an $n$-th root of $z$. Let $\Phi$ be the $\phi$-semilinear map with
$$
  \Phi(w^{N}) = c\, p^{N}\, w^{N + t} \qquad (N \in \mathbb{Z}).
$$
Identifying $E_{n,t}(p,c)$ with $K(\!(w)\!)$, $w^n = z$, this is $\Phi f(w) = c\, w^{t} f(pw)$. It is the module $\mathrm{Res}\, E(c z^{t/n})$ of van der Put and Reversat \cite{vanderput-reversat2007}.

1. *(The modules $E_{n,t}(p, c)$.)* Let $\gcd(t, n) = 1$.
   - If $q$ is not a root of unity, $E_{n,t}(p, c)$ is irreducible: every $K(\!(z)\!)$-submodule $W$ with $\Phi(W) \subseteq W$ is $0$ or everything.
   - If $q$ is not a root of unity, every endomorphism of $E_{n,t}(p,c)$ is multiplication by a constant $a \in K$.
   - For any $q$, there is $e$ such that $e, \Phi e, \ldots, \Phi^{n-1} e$ is a $K(\!(z)\!)$-basis and $\Phi^{n} e = a z^{t} e$ for some $a \in K$, $a \ne 0$.
2. *(Classification.)* Let $K$ be algebraically closed and $q$ not a root of unity. For each $n \ge 1$ choose $p_n \in K^{\times}$ with $p_n^{\,n} = q$. Assume also that for every $n \ge 1$, every nonempty finite set $S \subseteq K^{\times}$ contains some $\rho$ with $\rho\, p_n^{\,m} \notin S$ for all $m \ge 1$. Let $M \ne 0$ be a difference module of finite dimension over $K(\!(z)\!)$, irreducible in the sense that every submodule $W$ with $m \in W \Leftrightarrow \Phi m \in W$ is $0$ or $M$. Then there are $n \ge 1$, $t \in \mathbb{Z}$ with $\gcd(t, n) = 1$, and $c \in K^{\times}$ such that
$$
  M \cong E_{n,t}(p_n, c\, p_n^{\,k}) \qquad \text{for every } k \in \mathbb{Z}.
$$
3. *(Invariants.)* For any $q \in K^{\times}$: if $E_{n,t}(p, c) \cong E_{n',t'}(p', c')$ then $n = n'$. If $E_{n,t}(p, c) \cong E_{n,t'}(p, c')$ with $p^n = q$, then $t = t'$ and $c^{n} = c'^{\,n} q^{N}$ for some $N \in \mathbb{Z}$.

This is Proposition 1.3 (2), (3) of van der Put and Reversat \cite{vanderput-reversat2007}; see also the survey \cite{vanderput2006}, Theorem 3.4. The rational number $t/n$ is the slope of the module. Part 3 shows that $n$, $t$ and the class of $c^{n}$ modulo $q^{\mathbb{Z}}$ are invariants. Part 2 shows that $c \mapsto c\,p_n^{\,k}$, which multiplies $c^n$ by $q^k$, does not change the module.

**The extra hypothesis in part 2 holds automatically.** It is stated because the formal statement carries it. Since $q$ is not a root of unity, neither is $p_n$. Start at any $\rho_0 \in S$. If $\rho_0 p_n^{\,m_1} \in S$ for some $m_1 \ge 1$, call it $\rho_1$ and repeat. Since $S$ is finite, a chain that never stopped would return to an earlier element: $\rho_j = \rho_i$ for some $j > i$, while $\rho_j = \rho_i\, p_n^{\,m}$ with $m = m_{i+1} + \cdots + m_j \ge 1$, so $p_n^{\,m} = 1$. So the chain stops, at an element with the required property. This argument is not part of the formal proof.

**The two notions of irreducibility.** Part 1 asks for $\Phi(W) \subseteq W$, part 2 for $m \in W \Leftrightarrow \Phi m \in W$. For finite-dimensional modules they coincide, and this is immediate: since $\Phi$ is a bijection and $\phi$ an automorphism, $\Phi(W)$ is a subspace of the same dimension as $W$, so $\Phi(W) \subseteq W$ forces $\Phi(W) = W$.
