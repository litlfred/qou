Let $\Sigma$ be a finite alphabet and $I \subseteq \Sigma \times \Sigma$ a symmetric, irreflexive *independence* relation. The *trace monoid* $M = M(\Sigma, I)$ is the free monoid on $\Sigma$ modulo the relations $ab = ba$ for $(a, b) \in I$; its elements are *traces*. Write $u \leq w$, and call $u$ a *prefix* of $w$, when $uv = w$ for some $v \in M$, and write $\downarrow w = \{u : u \leq w\}$.

1. **(Monoid.)** $M$ is left and right cancellative and has no units other than $1$. The prefix relation is a partial order, and any two traces $u, w$ have a greatest common prefix $u \wedge w$.
2. **(Prefix lattices.)** For each trace $w$, $\downarrow w$ is a finite distributive lattice. It is isomorphic to the lattice of order ideals of the *dependence poset* of $w$ (the letter occurrences of $w$, each below every later occurrence of a dependent letter). Its meet is $\wedge$ and its join $u_1 \vee u_2$ is the least common extension of $u_1$ and $u_2$ inside $w$.
3. **(Causal coverage.)** Let $\mathcal{B}_+$ be the category with one object for each trace and one arrow $u \to w$ exactly when $u \leq w$. A sieve on $w$ is a down-closed subset of $\downarrow w$. Declare that a sieve $S$ on $w$ *covers* $w$, written $S \in J_{CF}(w)$, when $S$ contains finitely many traces $u_1, \dots, u_p$ with $u_1 \vee \dots \vee u_p = w$ in $\downarrow w$. Then $J_{CF}$ is a Grothendieck topology on $\mathcal{B}_+$. In particular the empty family covers the empty trace $1$.
4. **(Sheaves.)** A presheaf $F : \mathcal{B}_+^{\mathrm{op}} \to \mathbf{Set}$ is a $J_{CF}$-sheaf if and only if
   - $F(1)$ is a singleton, and
   - for all prefixes $u_1, u_2$ of a common trace $w$, restriction gives a bijection
     $$F(u_1 \vee u_2) \;\xrightarrow{\ \cong\ }\; F(u_1) \times_{F(u_1 \wedge u_2)} F(u_2).$$

   In particular every $J_{CF}$-sheaf has a unique initial state: $F(1)$ is a point.
5. **(Points.)** Call a trace $p$ *prime* when $p \ne 1$ and $p = a \vee b$ implies $a = p$ or $b = p$. A trace is prime exactly when its dependence poset has a greatest element. Let $\mathcal{P} \subseteq \mathcal{B}_+$ be the full subcategory of prime traces. Restriction to $\mathcal{P}$ is an equivalence
   $$\mathrm{Sh}(\mathcal{B}_+, J_{CF}) \;\simeq\; [\mathcal{P}^{\mathrm{op}}, \mathbf{Set}].$$

The sheaf condition thus needs only two pieces at a time, but it must hold for *all* pairs of prefixes of a common trace, not only for single letters.
