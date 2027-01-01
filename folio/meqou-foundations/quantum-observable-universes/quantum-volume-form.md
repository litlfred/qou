*Let $R$ be a commutative ring, $q \in R$ a unit and $n \geq 0$. Let $\mathcal{O}_q(M_n)$ be the $R$-algebra on generators $x_{ij}$, $0 \leq i, j < n$, with the relations, for $i < k$ and $j < l$,*

$$
x_{ij} x_{il} = q\, x_{il} x_{ij}, \quad
x_{ij} x_{kj} = q\, x_{kj} x_{ij}, \quad
x_{il} x_{kj} = x_{kj} x_{il}, \quad
x_{ij} x_{kl} - x_{kl} x_{ij} = (q - q^{-1})\, x_{il} x_{kj} .
$$

*Let $\Lambda$ be the $R$-algebra on $\xi_0, \ldots, \xi_{n-1}$ with $\xi_i^2 = 0$ and $\xi_k \xi_i = -q\, \xi_i \xi_k$ for $i < k$, and put $\omega = \xi_0 \xi_1 \cdots \xi_{n-1}$. Write $\ell(f)$ for the number of inversions of a map $f \colon \{0, \ldots, n-1\} \to \{0, \ldots, n-1\}$.*

1. ***(Quantum volume element.)*** *The element*

$$
\mathrm{vol}_q = \sum_{\sigma \in S_n} (-q)^{\ell(\sigma)}\, x_{0,\sigma(0)}\, x_{1,\sigma(1)} \cdots x_{n-1,\sigma(n-1)}
$$

*is central in $\mathcal{O}_q(M_n)$, and $\Delta(\mathrm{vol}_q) = \mathrm{vol}_q \otimes \mathrm{vol}_q$ for the coproduct $\Delta(x_{ij}) = \sum_k x_{ik} \otimes x_{kj}$.*

2. ***(Hopf algebra and coaction.)*** *The quotient $\mathcal{O}_q(\mathrm{SL}_n) = \mathcal{O}_q(M_n)/(\mathrm{vol}_q - 1)$ is a Hopf algebra, whose antipode sends $x_{ij}$ to $(-q)^{i-j}$ times the quantum minor without row $j$ and column $i$. The algebra map $\delta \colon \Lambda \to \mathcal{O}_q(\mathrm{SL}_n) \otimes \Lambda$ with $\delta(\xi_i) = \sum_j x_{ij} \otimes \xi_j$ is a coaction.*

3. ***(Top degree.)*** *$\Lambda$ is free over $R$ on the increasing products of the $\xi_i$. For every $f$ the product $\xi_{f(0)} \cdots \xi_{f(n-1)}$ is $(-q)^{\ell(f)}\, \omega$ if $f$ is a permutation, and $0$ if not. So the top degree is $R\,\omega$, free of rank one.*

4. ***(Invariance.)*** *$\delta(\omega) = 1 \otimes \omega$. The top degree is the trivial comodule, and $\omega \mapsto 1$ is an isomorphism of it with $\emptystrand$.*

For $n = 2$ this volume element is $x_{00} x_{11} - q\, x_{01} x_{10}$, and $\omega \mapsto 1$ is the $q$-form of the [alternating area form](#lem:qou-exists-axiom-4): the isomorphism $\Lambda_q^2 V \cong \emptystrand$ of axiom W2 for the standard comodule $V$ of $\mathcal{O}_q(\mathrm{SL}_2)$. The alternating area form itself is the case $q = 1$. These identities hold over any commutative ring $R$ and for any unit $q$ (roots of unity included), rather than over a field as in the textbook accounts of Kassel \cite{kassel1995} ($n = 2$) and Klimyk–Schmüdgen \cite{klimyk-schmudgen1997} (general $n$).
