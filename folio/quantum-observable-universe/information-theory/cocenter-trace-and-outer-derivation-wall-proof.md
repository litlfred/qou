All four clauses rest on one algebraic mechanism: cyclic trace functionals—including the Jones--Markov trace $\mathrm{tr}_M$ \cite{jones1987} and $K_0$ dimension or Euler-characteristic traces—read only the abelianised quotient $HH_0(A) = A / [A, A]$, whereas basis relabelling and inner derivations act strictly inside the commutator kernel $[A, A]$ \cite{weibel1994}.

**Clause 1 (Cocenter factorisation and commutator blindness).** For any generator $ab - ba$ of $[A, A]$, linearity and cyclicity of $\tau$ give $\tau(ab - ba) = \tau(ab) - \tau(ba) = 0$. Since $\ker \tau$ is an $R$-submodule of $A$, $[A, A] \subseteq \ker \tau$ follows by $R$-linear span induction. Whenever $a - b \in [A, A]$, linearity gives $\tau(a) - \tau(b) = \tau(a - b) = 0$, and the universal property of the quotient module $A / [A, A]$ produces a unique $R$-linear map $\bar{\tau} \colon HH_0(A) \to R$ with $\bar{\tau}(a + [A, A]) = \tau(a)$. Taking the contrapositive, if $\varphi(a) \neq \varphi(b)$ while $a - b \in [A, A]$, then $\varphi$ cannot be cyclic.

**Clause 2 (Conjugation quantifier invariance).** On $\mathrm{End}_R(V)$ for a finite free $R$-module $V$, the module trace $M = \mathrm{tr}_R$ satisfies $M(fg) = M(gf)$. For any unit $u \in \mathrm{End}_R(V)^\times$ and endomorphism $x \in \mathrm{End}_R(V)$, cyclic permutation yields

$$
  (M \circ Q_u)(x) \;=\; \mathrm{tr}_R(u x u^{-1}) \;=\; \mathrm{tr}_R(x u^{-1} u) \;=\; \mathrm{tr}_R(x) \;=\; M(x),
$$

establishing $M \circ Q_u = M$ and hence $\bigl(M \circ (Q_u - \mathrm{id})\bigr)(x) = M(Q_u(x)) - M(x) = 0$ identically. Note that Markov move I invariance of knot link closures is precisely this conjugation invariance, explaining why trace invariants preserve knot type at the exact price of discarding conjugation-sensitive witness coordinates.

**Clause 3 (Census factorisation and decision blindness).** For any map $b \colon \mathbb{N} \to \alpha$, equal census $c(\varphi) = c(\psi)$ immediately implies $b(c(\varphi)) = b(c(\psi))$ by congruence. On $\mathrm{Fin}\,2 \to \{0, 1\}$, the predicates $\varphi = (1, 0)$ and $\psi = (0, 1)$ satisfy $\varphi \neq \psi$ at index $0$ while sharing identical census $c(\varphi) = 1 = c(\psi)$, forcing $F(\varphi) = F(\psi)$ for every census-factoring functional $F$; conversely, $\varphi_0 = (0, 0)$ and $\varphi_2 = (1, 1)$ have $c(\varphi_0) = 0 \neq 2 = c(\varphi_2)$.

**Clause 4 (Inner-derivation trace annihilation).** Expanding in the non-commutative ring $A$ gives

$$
  \mathrm{ad}_x(ab) \;=\; xab - abx \;=\; (xa - ax)b + a(xb - bx) \;=\; \mathrm{ad}_x(a)b + a\,\mathrm{ad}_x(b).
$$

Each image element $\mathrm{ad}_x(a) = xa - ax$ is a commutator generator in $[A, A]$, so Clause 1 yields $\tau(\mathrm{ad}_x(a)) = 0$ for every cyclic functional $\tau$. At generic real $q > 1$ the Iwahori--Hecke algebra $H_n(q)$ is a product of matrix algebras ([seminormal form](#prop:hoefsmit-seminormal-form)), and then every derivation $D$ is inner, that is, $HH^1(H_n(q)) = 0$. Let $e^\lambda_{ij}$ be the matrix units of the blocks and put $x = \sum_{\lambda, k} D(e^\lambda_{k1})\, e^\lambda_{1k}$. For $a = e^\lambda_{ij}$, the Leibniz rule gives $a x = \sum_{\mu, k} \bigl(D(a\, e^\mu_{k1}) - D(a)\, e^\mu_{k1}\bigr) e^\mu_{1k} = D(e^\lambda_{i1})\, e^\lambda_{1j} - D(a)$, and $x a = D(e^\lambda_{i1})\, e^\lambda_{1j}$, so $\mathrm{ad}_x(a) = D(a)$. This complements the annihilation of central idempotents in [Wedderburn block rigidity](#prop:block-rigidity). So $H_n(q)$ has no non-zero outer derivation class at real $q > 1$, and the same argument applies whenever $H_n(q)$ is a product of matrix algebras. A non-zero class in $HH^1$ therefore requires a specialization where this fails, such as a non-semisimple $H_n(\zeta_r)$. Automorphisms that permute the blocks are not derivations and give no class in $HH^1$. $\square$
