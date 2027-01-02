The Kashiwara crystal limit $q \to 0$ ([the crystal of simple modules](#meqou-foundations:prop:hecke-simple-modules-restricted)) has a counterpart at $q \to \infty$, obtained from it by the bar involution $q \mapsto q^{-1}$ ([Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](#meqou-foundations:def:bar-involution), D1). Below, that counterpart is defined and shown to be a crystal with the same graph.

**Setting.** Let $R$ be a commutative ring and $q \in R$ a unit. Let $M$ be an $R$-module that is the direct sum of weight spaces $M_\mu$, where $\mu$ runs over an abelian group with elements $\alpha_i$ (the simple roots) and additive integer-valued functions $h_i$ with $\langle h_i, \alpha_i \rangle = 2$. For each $i$ let $E_i, F_i$ be operators on $M$ that send $M_\mu$ to $M_{\mu + \alpha_i}$ and $M_{\mu - \alpha_i}$, that satisfy
$$
  E_iF_i - F_iE_i = [\langle h_i, \mu \rangle]_i \quad \text{on } M_\mu,
$$
and a power of which kills any given vector. Here $[n]_i$ is the quantum integer for $q_i = q^{d_i}$, with a positive integer $d_i$. Suppose that every $[n]_i$ with $n \ge 1$ is a unit, and write $F_i^{(n)} = F_i^n / [n]_i!$. No relation between different $i$ is used. A *bar involution* of $M$ is an additive bijection $\psi$ that commutes with every $E_i$ and $F_i$, maps each $M_\mu$ into itself and satisfies $\psi(rv) = \bar r\,\psi(v)$, where $r \mapsto \bar r$ is an automorphism of $R$ with $\bar q = q^{-1}$.

The main example has $R = \mathbb{Q}(q)$. Let $U_q(\mathfrak{g})$ be the quantised enveloping algebra of a symmetrisable Kac--Moody algebra, with its bar involution $\bar q = q^{-1}$, $\bar E_i = E_i$, $\bar F_i = F_i$, $\bar K_i = K_i^{-1}$. For a dominant integral weight $\lambda$, let $M$ be the irreducible module $V(\lambda)$ with highest-weight vector $v_\lambda$. It carries the bar involution $\psi(u\,v_\lambda) = \bar u\,v_\lambda$ \cite{kashiwara1991} (for finite simply-laced type also \cite{lusztig1990}).

**Lemma (string decomposition).** *Every $v \in M_\mu$ has exactly one expression $v = \sum_{n \ge 0} F_i^{(n)} u_n$, a finite sum with $u_n \in M_{\mu + n\alpha_i}$, $E_i u_n = 0$, and $u_n = 0$ whenever $F_i^{(n)} u_n = 0$.*

*Proof.* Write $m = \langle h_i, \mu \rangle$ and drop the index $i$. A vector $x$ of weight $m'$ with $Ex = 0$ satisfies $EF^{n+1}x = [n+1][m'-n]F^nx$, by induction on $n$. Three consequences follow.

(a) If $b + a \le m'$, then $E^aF^{b+a}x$ is a unit times $F^bx$, because the factors are $[b+k+1][m'-b-k]$ with $0 \le k < a$. For $a > n$, $E^aF^nx = 0$.

(b) $F^nx = 0$ for every $n > m'$. Some power of $F$ kills $x$. If $F^{n+1}x = 0$ with $n > m'$, then $0 = EF^{n+1}x = [n+1][m'-n]F^nx$, and the coefficient is a unit, so $F^nx = 0$.

(c) Let $u$ have weight $m + 2n$ and $Eu = 0$. If $n + m < 0$, then $F^nu = 0$ by (b). If $n + m \ge 0$, then $E^nF^nu$ is a unit times $u$ by (a), so $F^nu = 0$ only for $u = 0$. So the last condition of the lemma says that $u_n = 0$ for $n + m < 0$. In this form the conditions on $(u_n)$ are linear.

*Uniqueness.* By linearity it suffices to treat $v = 0$. If some $u_n$ is not zero, let $N$ be the largest such $n$. By (c), $N + m \ge 0$. Applying $E^N$ to $\sum_n F^{(n)}u_n = 0$ kills the terms with $n < N$ by (a) and leaves a unit times $u_N$. So $u_N = 0$, a contradiction.

*Existence for $m \ge 0$.* This is an induction on $N$ with $E^Nv = 0$. Let $E^{N+1}v = 0$. The vector $E^Nv$ has weight $m + 2N$ and is killed by $E$, and by (a) there is a multiple $u$ of it by a unit with $E^NF^{(N)}u = E^Nv$. Then $E^N$ kills $v - F^{(N)}u$, which has a decomposition by induction.

*Existence for $m \le 0$.* Exchanging $E$ and $F$ changes the sign of the weights, so by the previous case $v = \sum_n E^{(n)}w_n$ with $w_n$ of weight $-\nu$, $\nu = 2n - m$, and $Fw_n = 0$. By (b) with $E$ and $F$ exchanged, $E^{\nu+1}w_n = 0$, so $x = E^\nu w_n$ has weight $\nu$ and is killed by $E$. By (a) with $E$ and $F$ exchanged, $F^{n-m}x = F^{n-m}E^{n+(n-m)}w_n$ is a unit times $E^nw_n$. So each term $E^{(n)}w_n$ is $F^{(n-m)}$ of a multiple of $x$, which is an expression of the required kind, and by (c) sums of such expressions are again of this kind. $\square$

The *Kashiwara operators* are the linear maps $\tilde f_i, \tilde e_i$ on $M$ with
$$
  \tilde f_i v = \sum_{n \ge 0} F_i^{(n+1)} u_n, \qquad \tilde e_i v = \sum_{n \ge 1} F_i^{(n-1)} u_n
$$
for $v \in M_\mu$ with the string decomposition of the lemma \cite{kashiwara1991}.

**Definition.** Let $A \subseteq R$ be a subring and $t \in A$. A *crystal base of $M$ for $(A, t)$* is a pair $(L, B)$ with the following properties.

- $L$ is the $A$-span of an $R$-basis of $M$, it is the sum of its parts $L \cap M_\mu$, and it is stable under every $\tilde e_i$ and $\tilde f_i$.
- $B$ is a basis of $L/tL$ over $A/tA$ that consists of classes of weight vectors, and $\tilde e_i B$ and $\tilde f_i B$ are contained in $B \cup \{0\}$.
- For $b, b' \in B$, $b' = \tilde f_i b$ if and only if $b = \tilde e_i b'$.

For $R = \mathbb{Q}(q)$ write $A_0$ and $A_\infty$ for the rational functions in $q$ regular at $0$ and at $\infty$. The pair $(A_0, q)$ gives the crystal bases at $q = 0$, and $(A_\infty, q^{-1})$ gives the crystal bases at $q = \infty$. The map $f \mapsto \bar f$ sends $A_0$ onto $A_\infty$, because $f(q)$ is regular at $0$ exactly when $f(q^{-1})$ is regular at $\infty$. For $V(\lambda)$ Kashiwara's theorem supplies a crystal base $(L(\lambda), B(\lambda))$ at $q = 0$ \cite{kashiwara1991}.

**Definition.** The **reverse crystal** of a crystal base $(L, B)$ is the pair $(L^\infty, B^\infty) = (\psi L, \psi B)$, where $\psi B$ is read in $\psi L / \bar t\,\psi L$.

**Proposition (the reverse crystal is the bar image).** *Let $M$ have a bar involution $\psi$, and let $(L, B)$ be a crystal base of $M$ for $(A, t)$. Then $(\psi L, \psi B)$ is a crystal base of $M$ for $(\bar A, \bar t)$. The map $b \mapsto \psi(b)$ is a bijection $B \to \psi B$ that commutes with every $\tilde e_i$ and $\tilde f_i$ and preserves weights. So the reverse crystal graph is isomorphic to the crystal graph of $(L, B)$, with the same arrow colours and the same weights. In particular the reverse crystal of a crystal base at $q = 0$ is a crystal base at $q = \infty$.*

*Proof.* Two facts about $\psi$ do the work.

First, $\psi$ is additive and bar-semilinear, so $\bar a\,\psi(x) = \psi(ax)$. For $a \in A$ and $x \in L$ this shows that $\psi L$ is an $\bar A$-module. The image under $\psi$ of an $R$-basis of $M$ is again an $R$-basis, and if $L$ is the $A$-span of the first, $\psi L$ is the $\bar A$-span of the second. Also $\psi(tL) = \bar t\,\psi L$. Hence $\psi$ induces an additive isomorphism $M/tL \to M/\bar t\,\psi L$ that carries $L/tL$ to $\psi L/\bar t\,\psi L$. It is semilinear for the ring isomorphism $A/tA \to \bar A/\bar t\bar A$, so it carries the basis $B$ to a basis. Since $\psi$ preserves weight spaces, $\psi L$ is the sum of its weight parts and $\psi B$ consists of classes of weight vectors, with the same weights.

Second, $\psi$ commutes with the Kashiwara operators. The quantum integers $[n]_i$ are symmetric in $q_i$ and $q_i^{-1}$, so $\overline{[n]_i!} = [n]_i!$ and $\psi$ commutes with $F_i^{(n)}$. Let $v \in M_\mu$ have the string decomposition $v = \sum_n F_i^{(n)}u_n$. Then $\psi(v) = \sum_n F_i^{(n)}\psi(u_n)$, where $\psi(u_n) \in M_{\mu + n\alpha_i}$ and $E_i\psi(u_n) = \psi(E_iu_n) = 0$. If $F_i^{(n)}\psi(u_n) = 0$, then $\psi(F_i^{(n)}u_n) = 0$, so $F_i^{(n)}u_n = 0$, $u_n = 0$ and $\psi(u_n) = 0$. By the uniqueness in the lemma this is the string decomposition of $\psi(v)$. Therefore $\tilde f_i\,\psi(v) = \psi(\tilde f_i v)$ and $\tilde e_i\,\psi(v) = \psi(\tilde e_i v)$. Both sides are additive in $v$, so this holds on all of $M$.

The remaining conditions on $(\psi L, \psi B)$ are the images under $\psi$ of the conditions on $(L, B)$, and the bijection $B \to \psi B$ commutes with $\tilde e_i$ and $\tilde f_i$. $\square$

**Arrow colours.** The bar involution keeps weights, so an arrow of colour $i$ in the crystal graph goes to an arrow of colour $i$ in the reverse crystal, not of colour $-i$. What the bar involution reverses is the parameter, $q \to 0$ against $q \to \infty$, not the root data. For $V(\lambda)$ the lattice $\psi L(\lambda)$ is the $L_\infty$ member of Kashiwara's balanced triple $(V_{\mathbb{Q}}(\lambda), L(\lambda), \psi L(\lambda))$ \cite{kashiwara1991}, which is how the two conventions meet in the global basis.

**Cited background.** That $V(\lambda)$ has a bar involution and a crystal base at $q = 0$ is Lusztig's and Kashiwara's theorem. It supplies the main example, and the proposition does not use it.

**The Hecke-algebra fragment.** The Hecke algebra has a similar duality. Let its generators $T_i$ satisfy the braid relations and $(T_i - q)(T_i + 1) = 0$. The elements $X_i = -q^{-1}T_i$ satisfy the braid relations too, because both sides of each relation are multiplied by the same power of $-q^{-1}$, and $(T_i - q)(T_i + 1) = q^2 (X_i + 1)(X_i - q^{-1})$, so $(X_i - q^{-1})(X_i + 1) = 0$. So the $X_i$ present the Hecke algebra at the parameter $q^{-1}$. At $q = 0$ the $T_i$, and at $q^{-1} = 0$ the $X_i$, satisfy the relations of the $0$-Hecke algebra.

**The four canonical limits of $H_n(q)$**

| Limit | Categorical content | Pairing via bar |
|-------|---------------------|-----------------|
| **$q = 1$** (classical) | group algebra of $S_n$, with the Kazhdan--Lusztig basis at $q = 1$ | self-paired (bar fixes $q = 1$) |
| **$q = q_0$** (aether) | full Hecke at the framework's calibration point | bar-paired with $q = q_0^{-1}$ |
| **$q \to 0$** (Kashiwara) | crystal basis, 0-Hecke quotient | bar-paired with $q \to \infty$ (this proposition) |
| **$q \to \infty$** (reverse limit) | reverse crystal | bar-paired with $q \to 0$ |

**Interpretation.** This paragraph is a reading within the framework, not a consequence of the proposition.

If matter is identified with Kashiwara crystal fixed points (at $q \to 0$), antimatter corresponds to reverse-crystal fixed points (at $q \to \infty$), and the bar involution swaps them. This gives a structural source for matter-antimatter conjugation orthogonal to the colour-tube charge-conjugation action of [Charge conjugation $C$ as the color-sheet flavor-swap $u \leftrightarrow \bar u$, $d \leftrightarrow \bar d$](../../meqou-standard-model/nuclear-interactions/c-from-color-flavor-swap.md).

**Diagnostics**

- **Jet order**: $h^0$.
- **Bar-symmetry status**: bar-paired by construction.
