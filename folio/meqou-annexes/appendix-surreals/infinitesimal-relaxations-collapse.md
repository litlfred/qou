*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the infinitesimal axiom-collapse proposition](#meqou-geometry-and-mass:prop:infinitesimal-axiom-collapse); this annex entry preserves the original cross-reference target and annex context.

*Let $\mathbf{No}$ be the field of surreal numbers, $\mathcal{O}$ the ring of finite surreals, $\mathfrak{m} \subset \mathcal{O}$ the ideal of infinitesimals, and $\mathrm{st} : \mathcal{O} \to \mathbb{R}$ the [standard part](#def:standard-part-functor).*

1. *(Frobenius axiom.) Let $M$ be a finitely generated $\mathcal{O}$-module and $\varphi$ an endomorphism of $M$ with $\varphi(M) \subset \mathfrak{m}M$. Then $1 + \varphi$ is invertible.*
2. *(Observability.) If $n \in \mathbb{N}$ and $n \leq \varepsilon$ for some $\varepsilon < 1$, then $n = 0$. If $V$ is a vector space over $\mathbf{No}$ with a size $\lvert \cdot \rvert \geq 0$ such that $\lvert cx \rvert = \lvert c \rvert \lvert x \rvert$, and every vector has size less than $1$, then every vector has size $0$.*
3. *(Varying $q$.) Let $r \in \mathbb{R}$ and $\delta \in \mathfrak{m}$. If $r + \delta$ is infinitesimal, then $r = 0$.*
4. *(Nimbers.) Let $p \geq 2$. The Hecke algebra $H_1$ has one Kazhdan–Lusztig cell, so its cells are not in bijection with a set of $p$ elements.*

The [axioms of a quantum observable universe](#meqou-foundations:def:quantum-observable-universe) cannot be weakened by allowing an infinitesimal error:

- Suppose that a pairing on $\mathcal{O}^n$ has, in some basis, the identity matrix up to infinitesimal entries. By part 1 with $M = \mathcal{O}^n$ that matrix is invertible, so the pairing is perfect. So the Frobenius axiom up to $\varepsilon$ describes the same algebras as the strict axiom.
- By part 2 the condition $\dim \mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) \leq \varepsilon$ says that the dimension is $0$, which is the strict axiom. A condition on the size of the elements does not help, because a nonzero vector of infinitesimal size has a multiple of size $1$.
- By part 3 a parameter $q(x) = 1 + \varepsilon(x)$ with $\varepsilon(x)$ infinitesimal cannot also have the form $q(x) = q_0 + \delta(x)$ with $\delta(x)$ infinitesimal and $q_0 \neq 1$ real. One can ask instead that $\varepsilon(x)$ has the coefficient $q_0 - 1$ at $\omega^{-1}$. Every function $(q_0 - 1)\omega^{-1} + \delta(x)\omega^{-2}$ with $\delta$ real then qualifies, so nothing is determined.
- By part 4 the cells of $H_n$ at a $p$-th root of unity are not indexed by the $p^n$ nimbers with $n$ digits in base $p$, already for $n = 1$.
