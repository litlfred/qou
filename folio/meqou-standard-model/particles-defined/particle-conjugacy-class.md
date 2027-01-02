Fix $n \ge 1$ and let $B_n$ act on $H_n(R,q)$ through the images of its generators, which are units. A :defterm[particle class]{#particle-class} is the conjugacy class $[w] = \{\, u\,w\,u^{-1} : u \in B_n \,\}$ of a particle word $w \in H_n(R,q)$. The [photon](#def:photon) $\gamma(\varphi)$ is the class $[\gamma(\varphi)]$; the four-term word of the definition is one representative of it. The strand count $n$ is part of the data: closing a word and passing to its link by Markov stabilisation is not allowed, since it identifies the photon with the trivial word and identifies $\sigma_0\sigma_1\sigma_0$ with every other word whose closure is the Hopf link.

A composite of particles $w_1, \dots, w_k$ is taken up to :defterm[common frame]{#common-frame} conjugation: the tuple $(w_1, \dots, w_k)$ is identified with $(u w_1 u^{-1}, \dots, u w_k u^{-1})$ for one $u \in B_n$, not with tuples in which each factor is conjugated separately.

Three facts fix what the definition changes and what it leaves alone.

1. Every trace-like function $\tau$, that is one with $\tau(xy) = \tau(yx)$, is constant on a particle class. The Markov trace, and every quantity read through it, therefore depends on the class only.
2. Conjugation by one unit is an algebra automorphism, so every product identity among particle words, such as the factorisation $V^3 = \gamma(0,0,qh)\,\gamma(0,0,-q^{-1}h)$ of the Borromean braid, holds in every common frame.
3. Conjugating one factor alone does not preserve such identities: $(\sigma_1 V \sigma_1^{-1})\,V\,V \ne V^3$ in $H_3(R,q)$ when $R$ is nontrivial. Likewise $\sigma_1 V \sigma_1^{-1}$ lies outside the span of $\{\mathbf{1}, \sigma_0, \sigma_1, V\}$, so the support of a photon is a property of the chosen representative, not of the class.
