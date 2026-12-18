All four clauses rest on one algebraic mechanism: cyclic trace functionals—including the Jones--Markov trace $\mathrm{tr}_M$ \cite{jones1987} and $K_0$ dimension or Euler-characteristic traces—read only the abelianised quotient $HH_0(A) = A / [A, A]$, whereas basis relabelling and inner derivations act strictly inside the commutator kernel $[A, A]$ \cite{weibel1994}.

**Clause 1 (Cocenter factorisation and commutator blindness).** For any generator $ab - ba$ of $[A, A]$, linearity and cyclicity of $\tau$ give $\tau(ab - ba) = \tau(ab) - \tau(ba) = 0$. Since $\ker \tau$ is an $R$-submodule of $A$, $[A, A] \subseteq \ker \tau$ follows by $R$-linear span induction. Whenever $a - b \in [A, A]$, linearity gives $\tau(a) - \tau(b) = \tau(a - b) = 0$, and the universal property of the quotient module $A / [A, A]$ produces a unique $R$-linear map $\bar{\tau} \colon HH_0(A) \to R$ with $\bar{\tau}(a + [A, A]) = \tau(a)$. Taking the contrapositive, if $\varphi(a) \neq \varphi(b)$ while $a - b \in [A, A]$, then $\varphi$ cannot be cyclic.

**Clause 2 (Conjugation quantifier invariance).** On $\mathrm{End}_R(V)$ for a finite free $R$-module $V$, the module trace $M = \mathrm{tr}_R$ satisfies $M(fg) = M(gf)$. For any unit $u \in \mathrm{End}_R(V)^\times$ and endomorphism $x \in \mathrm{End}_R(V)$, cyclic permutation yields

$$
  (M \circ Q_u)(x) \;=\; \mathrm{tr}_R(u x u^{-1}) \;=\; \mathrm{tr}_R(x u^{-1} u) \;=\; \mathrm{tr}_R(x) \;=\; M(x),
$$

establishing $M \circ Q_u = M$ and hence $\bigl(M \circ (Q_u - \mathrm{id})\bigr)(x) = M(Q_u(x)) - M(x) = 0$ identically. Note that Markov move I invariance of knot link closures is precisely this conjugation invariance, explaining why trace invariants preserve knot type at the exact price of discarding conjugation-sensitive witness coordinates.

**Clause 3 (Census factorisation and decision blindness).** For any map $b \colon \mathbb{N} \to \alpha$, equal census $c(p) = c(q)$ immediately implies $b(c(p)) = b(c(q))$ by congruence. On $\mathrm{Fin}\,2 \to \{0, 1\}$, the predicates $p = (1, 0)$ and $q = (0, 1)$ satisfy $p \neq q$ at index $0$ while sharing identical census $c(p) = 1 = c(q)$, forcing $F(p) = F(q)$ for every census-factoring functional $F$; conversely, $p_0 = (0, 0)$ and $p_2 = (1, 1)$ have $c(p_0) = 0 \neq 2 = c(p_2)$.

**Clause 4 (Inner-derivation trace annihilation).** Expanding in the non-commutative ring $A$ gives

$$
  \mathrm{ad}_x(ab) \;=\; xab - abx \;=\; (xa - ax)b + a(xb - bx) \;=\; \mathrm{ad}_x(a)b + a\,\mathrm{ad}_x(b).
$$

Each image element $\mathrm{ad}_x(a) = xa - ax$ is a commutator generator in $[A, A]$, so Clause 1 yields $\tau(\mathrm{ad}_x(a)) = 0$ for every cyclic functional $\tau$. Because a split semisimple Iwahori--Hecke algebra $H_n(q)$ at generic real $q > 1$ has vanishing first Hochschild cohomology $HH^1(H_n(q)) = 0$ \cite{weibel1994,geckpfeiffer2000} (complementing central-idempotent annihilation in [Wedderburn block rigidity](#prop:block-rigidity)), non-zero outer derivations arise only at non-semisimple root-of-unity specializations $H_n(\zeta_r)$ or through outer algebra involutions permuting blocks. $\square$
