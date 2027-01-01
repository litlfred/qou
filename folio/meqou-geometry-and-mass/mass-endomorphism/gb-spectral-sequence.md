**Setting.** *Let $R$ be a commutative ring and $q \in R^\times$. The Hecke algebra $H_n(R, q)$ is free over $R$ with :refterm[standard basis]{#meqou-foundations:su2-basis} $\{T_w : w \in S_n\}$ \cite{geckpfeiffer2000}, and for a simple reflection $s$*

```tex
\[
  T_s T_w \;=\;
  \begin{cases}
    T_{sw}, & \ell(sw) = \ell(w) + 1, \\
    (q - q^{-1})\,T_w + T_{sw}, & \ell(sw) = \ell(w) - 1,
  \end{cases}
\]
```

*where $\ell$ is the Coxeter length (the number of inversions). Write $N = \ell(w_0) = n(n-1)/2$.*

**Definition (length filtration).** *For $a \in \mathbb{Z}$ put $L_a = \operatorname{span}_R\{T_w : \ell(w) \le a\}$. On the Hochschild cochains $C^k = \operatorname{Hom}_R\bigl(H_n(R, q)^{\otimes k}, H_n(R, q)\bigr)$ put*

$$
  F^p C^k \;=\; \bigl\{\, f \in C^k \;:\; f(L_{a_1} \otimes \cdots \otimes L_{a_k}) \subseteq L_{a_1 + \cdots + a_k - p} \text{ for all } a_1, \dots, a_k \,\bigr\}.
$$

*Equivalently, $F^p C^k$ is spanned by the elementary cochains $T_{w_1} \otimes \cdots \otimes T_{w_k} \mapsto T_v$ of weight $\ell(w_1) + \cdots + \ell(w_k) - \ell(v) \ge p$.*

**Proposition (length spectral sequence).** *Let $d$ be the Hochschild differential of $H_n(R, q)$ with coefficients in itself, and index pages $E_r^{p,k}$ by the filtration degree $p$ and the cochain degree $k$.*

1. *$L_a L_b \subseteq L_{a+b}$, $d(F^p C^k) \subseteq F^p C^{k+1}$ and $F^{p+1} C^k \subseteq F^p C^k$, so $(C^\bullet, d, F^\bullet)$ is a filtered cochain complex. It has a spectral sequence $(E_r^{p,k}, d_r)$, $d_r \colon E_r^{p,k} \to E_r^{p+r,k+1}$, with $E_0^{p,\bullet} = F^p C^\bullet / F^{p+1} C^\bullet$ and $E_1 = H(E_0)$.*
2. *Let $\operatorname{gr}_L H_n$ be the nil-Coxeter algebra: free over $R$ with basis $\{\bar T_w : w \in S_n\}$ and product $\bar T_u \bar T_w = \bar T_{uw}$ if $\ell(uw) = \ell(u) + \ell(w)$ and $0$ otherwise. Its Hochschild complex is graded by the same weight, and $E_1^{p,k}$ is the weight-$p$ part of $HH^k\bigl(\operatorname{gr}_L H_n, \operatorname{gr}_L H_n\bigr)$: keeping the weight-$p$ components of a cochain induces an isomorphism of $R$-modules*

$$
  E_1^{p,k} \;\cong\; HH^k\bigl(\operatorname{gr}_L H_n, \operatorname{gr}_L H_n\bigr)_p .
$$

3. *In cochain degree $k$ the filtration is finite, with weights in $[-N, kN]$. Hence $E_r^{\bullet,k} = E_\infty^{\bullet,k}$ for $r > (k+2)N$, and*

$$
  E_\infty^{p,k} \;\cong\; \operatorname{gr}^p HH^k\bigl(H_n(R, q), H_n(R, q)\bigr).
$$

*When $H_n(R, q)$ is isomorphic to a finite product of algebras $\operatorname{End}_R(R^d)$, as it is [when $[1]_q, \dots, [n]_q$ are units](#meqou-foundations:prop:hecke-separable-quantum-integers), the abutment is the centre $Z(H_n(R, q))$ in degree $0$, free of rank the number of partitions of $n$, and $0$ in positive degree.*

*All three parts are proved here, including the pages of the spectral sequence and its convergence, which are \cite{weibel1994}, Theorem 5.4.1 and the Classical Convergence Theorem 5.5.1.*

**Proof.**

*(1) Multiplicativity.* *Two facts about the standard basis recalled above are all that is used. First, $L_0 = R \cdot 1$, and if $\ell(w) \ge 1$ there is a simple reflection $s$ with $\ell(sw) = \ell(w) - 1$ and $T_w = T_s T_{sw}$; so every element of $L_{a+1}$ is a sum of products $g x$ with $g$ in $G = \{1\} \cup \{T_s\}$ and $x \in L_a$ (the factor $1$ covers the part already in $L_a$). Second, $G L_b \subseteq L_{b+1}$: $L_b \subseteq L_{b+1}$, and if $\ell(w) \le b$ the displayed rule makes $T_s T_w$ equal to $T_{sw}$ or $(q - q^{-1}) T_w + T_{sw}$, both in $L_{b+1}$. Now prove $L_a L_b \subseteq L_{a+b}$ by induction on $a$. For $a = 0$, $L_0 L_b = R L_b = L_b$. For the step, it suffices by additivity to treat $x = g x'$ with $g \in G$ and $x' \in L_a$; then $x y = g (x' y)$ with $x' y \in L_{a+b}$ by induction, so $x y \in G L_{a+b} \subseteq L_{a+b+1}$. Nothing here uses more than these two facts, so the same induction works in every ring filtered by additive subgroups that is generated in degree one in this way.*

*Filtration preservation.* *The Hochschild differential is*

```tex
\[
  (d f)(x_0 \otimes \cdots \otimes x_k)
  \;=\;
  x_0\, f(x_1 \otimes \cdots \otimes x_k)
  + \sum_{i=0}^{k-1} (-1)^{i+1} f(x_0 \otimes \cdots \otimes x_i x_{i+1} \otimes \cdots \otimes x_k)
  + (-1)^{k+1} f(x_0 \otimes \cdots \otimes x_{k-1})\, x_k .
\]
```

*The only property of $L$ the argument needs is $L_a L_b \subseteq L_{a+b}$, so it works for any multiplicatively filtered algebra (extend $L$ by $L_a = 0$ for $a < 0$, which keeps it multiplicative). Since $L_{a_1} \otimes \cdots \otimes L_{a_k}$ is spanned by elementary tensors, it is enough to test $f \in F^p C^k$ on tuples with $x_i \in L_{a_i}$. Let $f \in F^p C^k$, take $x_0, \dots, x_k$ with $x_i \in L_{a_i}$, and put $A = a_0 + \cdots + a_k$. In the first term $f(x_1 \otimes \cdots \otimes x_k) \in L_{A - a_0 - p}$, and multiplying by $x_0 \in L_{a_0}$ lands in $L_{A - p}$. In the $i$-th middle term the merged entry $x_i x_{i+1}$ lies in $L_{a_i + a_{i+1}}$, so the $k$ arguments of $f$ carry weights with the same total $A$, and the term lies in $L_{A - p}$. The last term is the first with the sides swapped. Signs do not matter, since each $L_c$ is a submodule. Hence $df \in F^p C^{k+1}$. Each $F^p C^k$ is an $R$-submodule, and $F^{p+1} C^k \subseteq F^p C^k$ because $L$ is increasing. With $d \circ d = 0$, which holds because the Hochschild differential is the alternating sum of its $k + 2$ faces and associativity makes the terms of $d \circ d$ cancel in pairs, this makes $(C^\bullet, d, F^\bullet)$ a filtered cochain complex.*

*The pages.* *A page records how far $d$ pushes a cochain up the filtration. Following \cite{weibel1994}, §5.4, put $Z_r^p = \{x \in F^p : dx \in F^{p+r}\}$ and $B_r^p = d(F^{p-r}) \cap F^p$, and*

$$
  E_{r+1}^p \;=\; Z_{r+1}^p \,/\, \bigl(B_r^p + Z_r^{p+1}\bigr).
$$

*The denominator lies in the numerator: $d$ kills $B_r^p$, and $Z_r^{p+1} \subseteq Z_{r+1}^p$ because $(p+1) + r = p + (r+1)$. If $x \in Z_{r+1}^p$ then $dx \in F^{p+r+1}$ and $d(dx) = 0$, so $dx \in Z_{r+1}^{p+r+1}$; and $d$ sends the denominator into $d(Z_r^{p+1}) \subseteq B_r^{p+r+1}$. So $d$ induces $d_{r+1} \colon E_{r+1}^p \to E_{r+1}^{p+r+1}$. Its cohomology is the next page. For the cocycles, let $d_{r+1}[x] = 0$, that is $dx = dy + z$ with $y \in F^{p+1}$ and $z \in F^{p+r+2}$. Then $y \in Z_r^{p+1}$ is zero on page $r + 1$, and $x - y$ represents the same class and lies in $Z_{r+2}^p$. For the coboundaries, let $x \in Z_{r+2}^p$. If $x = dw + z$ with $w \in F^{p-r-1}$ and $z \in Z_{r+1}^{p+1}$, then $w \in Z_{r+1}^{p-r-1}$ and $[x] = d_{r+1}[w]$ on page $r + 1$. Conversely, if $x - dw = dv + z$ with $v \in F^{p-r}$ and $z \in F^{p+1}$, then $x = d(w + v) + z$ with $dz = dx \in F^{p+r+2}$, so $x$ is zero on page $r + 2$. In cochain degree $0$ there is nothing to divide by except $Z_r^{p+1}$, and the same comparison applies.*

*(2) First page.* *The idea is that passing to $E_0$ forgets everything in the Hecke product except its top-length part, and the top-length part of the Hecke product is the nil-Coxeter product; $E_1$ is then the cohomology of the nil-Coxeter Hochschild complex, one weight at a time. There are four steps.*

*The graded pieces.* *Because the standard basis splits the filtration, a $k$-cochain is the same as its family of coefficients on the elementary cochains $T_{w_1} \otimes \cdots \otimes T_{w_k} \mapsto T_v$, each carrying the weight $\ell(w_1) + \cdots + \ell(w_k) - \ell(v)$, and $F^p C^k$ consists of the cochains whose components of weight less than $p$ vanish. Let $\pi_p$ keep the components of weight exactly $p$ and discard the rest. On $F^p C^k$ its kernel is $F^{p+1} C^k$ and its image is all cochains of pure weight $p$, so $E_0^{p,k} = F^p C^k / F^{p+1} C^k$ is identified with the weight-$p$ cochains.*

*The top-length part of the Hecke product.* *By part (1), $T_u T_w \in L_{\ell(u)+\ell(w)}$. Its component of length exactly $\ell(u) + \ell(w)$ is $T_{uw}$ if $\ell(uw) = \ell(u) + \ell(w)$ and $0$ otherwise. This is an induction on $\ell(u)$ along a left descent, using only the multiplication rule \cite{geckpfeiffer2000,humphreys1990}. If $\ell(u) = 0$ then $u = 1$ and there is nothing to prove. Otherwise pick $s$ with $\ell(su) = \ell(u) - 1$, so that $T_u T_w = T_s (T_{su} T_w)$. Multiplication by $T_s$ raises length by at most one, and it raises it, sending $T_z$ to $T_{sz}$ with coefficient $1$, exactly when $\ell(sz) = \ell(z) + 1$; in the other case it produces $(q - q^{-1}) T_z + T_{sz}$, both of length at most $\ell(z)$. So a component of $T_u T_w$ of length $\ell(u) + \ell(w)$ can only come from a component $T_z$ of $T_{su} T_w$ of top length $\ell(su) + \ell(w)$, which by induction means $z = (su)w$ with lengths adding, followed by a step $\ell(sz) = \ell(z) + 1$, landing on $sz = uw$. By subadditivity of length, these two conditions together are equivalent to $\ell(uw) = \ell(u) + \ell(w)$. Hence the top-length part of the Hecke multiplication is the nil-Coxeter multiplication: $\operatorname{gr}_L H_n$ is the nil-Coxeter algebra, and it is associative because it is the graded algebra of an associative filtered algebra.*

*The differential $d_0$.* *Take $f \in F^p C^k$ and look at the weight-$p$ component of $df$ at inputs $T_{x_0}, \dots, T_{x_k}$ and output $T_v$. Each term of the Hochschild formula is a structure constant of a product times a component of $f$. In a middle term the product $T_{x_i} T_{x_{i+1}}$ contributes its components $T_z$; the component of $f$ that is then read has weight $p - \bigl(\ell(x_i) + \ell(x_{i+1}) - \ell(z)\bigr)$, which is less than $p$, and so zero, unless the lengths add. In the outer term $T_{x_0} f(\dots)$ the component $T_z$ of $f(T_{x_1} \otimes \cdots \otimes T_{x_k})$ is multiplied by $T_{x_0}$, and it reaches $T_v$ only if $\ell(v) \le \ell(x_0) + \ell(z)$; the component of $f$ read has weight $p + \ell(v) - \ell(x_0) - \ell(z)$, again less than $p$ unless the lengths add; the last term is the same with the sides swapped. So only top-length products survive, they are nil-Coxeter products, and the components of $f$ they read are those of weight exactly $p$: $\pi_p(df) = d_{NC}(\pi_p f)$, where $d_{NC}$ is the Hochschild differential of $\operatorname{gr}_L H_n$. This differential preserves weight, so under the identification of the graded pieces $d_0$ is $d_{NC}$ on weight-$p$ cochains, and $H(E_0^{p,\bullet})$ is the weight-$p$ summand of $HH^\bullet(\operatorname{gr}_L H_n, \operatorname{gr}_L H_n)$.*

*$E_1 = H(E_0)$.* *By the definition of the pages in part (1), $E_1^{p,k}$ is the quotient of $Z_1^p = \{x \in F^p : dx \in F^{p+1}\}$ by $d(F^p) + F^{p+1}$. The denominator lies in the numerator because $d \circ d = 0$, which holds since the Hecke product is associative. Now $\pi_p$ carries the first page onto the cohomology. A cochain $x \in F^p$ has $dx \in F^{p+1}$ exactly when $\pi_p(dx) = d_{NC}(\pi_p x)$ vanishes, so $\pi_p$ sends $Z_1^p$ to weight-$p$ $d_{NC}$-cocycles. Every such cocycle $g$, read as a cochain of $H_n$, lies in $F^p$ with $\pi_p(dg) = d_{NC} g = 0$, so it is hit. Finally $\pi_p x = d_{NC}(\pi_p y)$ for some $y \in F^p$ exactly when $\pi_p(x - dy) = 0$, that is $x - dy \in F^{p+1}$, that is $x \in d(F^p) + F^{p+1}$; in cochain degree $0$ there are no coboundaries and the kernel is $F^{p+1}$. Since $\pi_p$ is $R$-linear, it induces the isomorphism of part (2).*

*(3) Convergence.* *An elementary cochain in $C^k$ has weight between $0 - N = -N$ and $kN - 0 = kN$, because each input length lies in $[0, N]$ and so does the output length. So $F^{-N} C^k = C^k$ and $F^{kN+1} C^k = 0$. A differential $d_r$ out of $E_r^{p,k}$ lands in $E_r^{p+r,k+1}$, which is zero unless $p + r \le (k+1)N$; with $p \ge -N$ this forces $r \le (k+2)N$. So every differential out of cochain degree $k$ vanishes for $r > (k+2)N$, and every differential into it vanishes for $r > (k+1)N$, which gives $E_r^{\bullet,k} = E_\infty^{\bullet,k}$ for $r > (k+2)N$. The associated graded nil-Coxeter algebra has the cubic braid relations $s t s = t s t$ for $n \ge 3$, so it is not Koszul and collapse at $E_2$ cannot be assumed; the finite bound above is what holds in general. The limit can be read off the definition of the page. Let $r \ge (k+2)N$ and $-N \le p \le kN$; for the other $p$ both sides are zero. Then $F^{p+r+1} C^{k+1} = 0$, so $Z_{r+1}^p$ is the group of cocycles in $F^p$ and $Z_r^{p+1}$ the group of cocycles in $F^{p+1}$; and $F^{p-r} C^{k-1} = C^{k-1}$, so $B_r^p$ is the group of all coboundaries in $F^p$. Hence $E_{r+1}^{p,k}$ is the cocycles in $F^p$ modulo those cohomologous to a cocycle in $F^{p+1}$, which is $F^p H^k / F^{p+1} H^k = \operatorname{gr}^p H^k(C^\bullet)$ for every such $r$, and $H^k(C^\bullet) = HH^k(H_n, H_n)$ by definition. A $0$-cochain is an element $a$ and $(da)(x) = xa - ax$, so $HH^0$ is the centre.*

*The split case.* *Now let $H_n(R, q)$ be a product of matrix algebras over the commutative ring $R$. The centre is free of rank the number of partitions of $n$; this [needs only that $q$ is a unit](#meqou-foundations:prop:hecke-separable-quantum-integers). In positive degree the idea is to average over matrix units. In the factor $M_m(R)$ take the pairs $a_j = E_{j1}$, $b_j = E_{1j}$, $1 \le j \le m$, and collect these pairs over all factors. Then $\sum_j a_j b_j = 1$, and $\sum_j x a_j \otimes b_j = \sum_j a_j \otimes b_j x$ for every $x$, as one checks on $x = E_{uv}$, where both sides are $E_{u1} \otimes E_{1v}$. For a cocycle $f$ of degree $k \ge 1$ put $g(x_2, \dots, x_k) = \sum_j a_j f(b_j, x_2, \dots, x_k)$. Apply $df = 0$ to $(b_j, x_1, \dots, x_k)$, multiply by $a_j$ on the left and sum over $j$. The first term is $f(x_1, \dots, x_k)$. The second is $-\sum_j a_j f(b_j x_1, x_2, \dots, x_k) = -x_1 g(x_2, \dots, x_k)$. The others are the other terms of $-(dg)(x_1, \dots, x_k)$. So $f = dg$ is a coboundary, and $HH^k = 0$ for $k \ge 1$. $\qquad\blacksquare$*

**Example ($n = 2, 3, 4$).** *An exact computation over $\mathbb{Q}(q)$ gives the following for $n = 3$. In cochain degree $0$, $E_1 = E_\infty$ has one class in each of the filtration degrees $0, -2, -3$, matching the rank-$3$ centre of $H_3$. In degree $1$, $E_1$ has classes in filtration degrees $0$ and $-2$. In degree $2$, $E_1$ is two-dimensional in filtration degree $2$. The differentials $d_1$ and $d_3$ vanish, while $d_2$ and $d_4$ each have rank $1$ from degree $1$ to degree $2$. So $E_5 = E_\infty$ and the sequence does not collapse at $E_2$. For $n = 2$, $d_2$ has rank $1$ and $E_3 = E_\infty$. For $n = 4$, in cochain degrees at most $2$, $d_2$ has rank $3$, $d_6$ has rank $1$, and $E_7 = E_\infty$; in degree $2$ the page is fixed by the abutment of part (3). For $n = 5$, in cochain degree $1$ (exact modulo two primes at two generic values of $q$), $E_1$ has classes in filtration degrees $-9$ (two), $-8$, $-7$, $-6$ (two) and $0$, and the differentials out of degree $1$ are $d_2$, $d_4$ and $d_{10}$; the last nonzero one is $d_{10}$, not $d_8$. So for $n = 2, 3, 4, 5$ the sequence does not collapse at $E_2$. What holds in general is the finite convergence of part (3), with $E_\infty$ the centre in degree $0$ and zero in positive degree.*

The case $n = 2$ and the degree-one row for $n = 3$ are also proved: $E_1$ in degree $1$ is spanned by the length derivation (filtration degree $0$) and by $\delta(T_1) = \delta(T_2) = T_{w_0}$ (filtration degree $-2$); the first is killed by $d_2$ exactly when $[2]_q \neq 0$, the second by $d_4$ exactly when $2[2]_q[3]_q \neq 0$. That $d_2$ kills the length derivation for every $n$ is also proved.
