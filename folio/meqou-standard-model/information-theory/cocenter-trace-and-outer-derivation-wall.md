> *General Volume 0 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-foundations:prop:hochschild-cocenter-cyclic-trace-factorisation](#meqou-foundations:prop:hochschild-cocenter-cyclic-trace-factorisation); here we record its Standard Model reading.

*Let $R$ be a commutative ring and let $A$ be an associative $R$-algebra with commutator $R$-submodule $[A, A] = \mathrm{span}_R\{ab - ba \mid a, b \in A\}$ and zeroth Hochschild homology (cocenter) $HH_0(A) = A / [A, A]$. Call an $R$-linear functional $\tau \colon A \to R$ **cyclic** when $\tau(ab) = \tau(ba)$ for all $a, b \in A$. Then:*

1. ***(Cocenter factorisation and commutator blindness.)*** *Every cyclic functional $\tau \colon A \to R$ vanishes on $[A, A]$, takes equal values $\tau(a) = \tau(b)$ whenever $a - b \in [A, A]$, and descends to a unique $R$-linear functional $\bar{\tau} \colon HH_0(A) \to R$. Contrapositively, any $R$-linear functional $\varphi \colon A \to R$ that separates a commutator-equivalent pair ($a - b \in [A, A]$ with $\varphi(a) \neq \varphi(b)$) is non-cyclic.*
2. ***(Conjugation quantifier invariance on endomorphism algebras.)*** *For every finite free $R$-module $V$ and every invertible operator $u \in \mathrm{End}_R(V)^\times$, let $Q_u \colon \mathrm{End}_R(V) \to \mathrm{End}_R(V)$ denote the conjugation relabelling $Q_u(x) = u x u^{-1}$. The module trace $M = \mathrm{tr}_R$ satisfies the operator identities*

$$
  M \circ Q_u \;=\; M,
  \qquad
  M \circ (Q_u - \mathrm{id}) \;=\; 0.
$$

3. ***(Census factorisation and decision-axis blindness.)*** *On finite Boolean witness spaces $\{0, 1\}^k$, define the accepting-witness census $c(p) = \sum_{i=1}^k p(i) \in \mathbb{N}$ and say that $F \colon (\mathrm{Fin}\,k \to \{0, 1\}) \to \alpha$ factors through the census when $c(p) = c(q) \implies F(p) = F(q)$. For every post-processing map $b \colon \mathbb{N} \to \alpha$ (in particular, the surreal birthday of the witness count), $b \circ c$ factors through the census; there exist distinct predicates $p \neq q$ on $\mathrm{Fin}\,2$ on which every census-factoring functional agrees, whereas predicates of unequal census are separated.*
4. ***(Inner-derivation trace annihilation and outer-derivation criterion.)*** *For every $x \in A$, the inner derivation $\mathrm{ad}_x(a) = xa - ax$ satisfies the Leibniz rule $\mathrm{ad}_x(ab) = \mathrm{ad}_x(a)b + a\,\mathrm{ad}_x(b)$, has image contained in $[A, A]$, and satisfies $\tau \circ \mathrm{ad}_x = 0$ for every cyclic functional $\tau$. Consequently, any derivation class invisible to inner commutators yet detectable outside $HH_0(A)$ must represent a non-zero outer class in $HH^1(A) = \mathrm{Der}_R(A) / \mathrm{Inn}_R(A)$.*
