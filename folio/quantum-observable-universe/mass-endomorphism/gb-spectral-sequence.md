**Setting.** *Let $R$ be a commutative ring and $q \in R^\times$. The Hecke algebra $H_n(R, q)$ is free over $R$ with :refterm[standard basis]{#su2-basis} $\{T_w : w \in S_n\}$ \cite{geckpfeiffer2000}, and for a simple reflection $s$*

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
2. *In cochain degree $k$ the filtration is finite, with weights in $[-N, kN]$. Hence $E_r^{\bullet,k} = E_\infty^{\bullet,k}$ for $r > (k+2)N$, and*

$$
  E_\infty^{p,k} \;\cong\; \operatorname{gr}^p HH^k\bigl(H_n(R, q), H_n(R, q)\bigr).
$$

*When $R$ is a field over which $H_n(R, q)$ is split semisimple, the abutment is the centre $Z(H_n(R, q))$ in degree $0$, of rank the number of partitions of $n$, and $0$ in positive degree.*

*The filtration statements of part (1) and the weight window and page bound of part (2) are proved here. The existence of the spectral sequence of a filtered cochain complex, its convergence for a bounded filtration, the identity $d \circ d = 0$ for the Hochschild complex and the vanishing of Hochschild cohomology of a separable algebra are taken from \cite{weibel1994}, Theorem 5.4.1, the Classical Convergence Theorem 5.5.1, §9.1 and §9.2. The first page is described in [the first page of the length spectral sequence](#rem:gb-spectral-sequence-first-page).*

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

*The only property of $L$ the argument needs is $L_a L_b \subseteq L_{a+b}$, so it works for any multiplicatively filtered algebra (extend $L$ by $L_a = 0$ for $a < 0$, which keeps it multiplicative). Since $L_{a_1} \otimes \cdots \otimes L_{a_k}$ is spanned by elementary tensors, it is enough to test $f \in F^p C^k$ on tuples with $x_i \in L_{a_i}$. Let $f \in F^p C^k$, take $x_0, \dots, x_k$ with $x_i \in L_{a_i}$, and put $A = a_0 + \cdots + a_k$. In the first term $f(x_1 \otimes \cdots \otimes x_k) \in L_{A - a_0 - p}$, and multiplying by $x_0 \in L_{a_0}$ lands in $L_{A - p}$. In the $i$-th middle term the merged entry $x_i x_{i+1}$ lies in $L_{a_i + a_{i+1}}$, so the $k$ arguments of $f$ carry weights with the same total $A$, and the term lies in $L_{A - p}$. The last term is the first with the sides swapped. Signs do not matter, since each $L_c$ is a submodule. Hence $df \in F^p C^{k+1}$. Each $F^p C^k$ is an $R$-submodule, and $F^{p+1} C^k \subseteq F^p C^k$ because $L$ is increasing. With $d \circ d = 0$, which holds for the Hochschild complex of every associative algebra \cite{weibel1994}, this makes $(C^\bullet, d, F^\bullet)$ a filtered cochain complex, and such a complex has a spectral sequence with the stated $E_0$ and $E_1$ \cite{weibel1994}.*

*(2) Convergence.* *An elementary cochain in $C^k$ has weight between $0 - N = -N$ and $kN - 0 = kN$, because each input length lies in $[0, N]$ and so does the output length. So $F^{-N} C^k = C^k$ and $F^{kN+1} C^k = 0$. A differential $d_r$ out of $E_r^{p,k}$ lands in $E_r^{p+r,k+1}$, which is zero unless $p + r \le (k+1)N$; with $p \ge -N$ this forces $r \le (k+2)N$. So every differential out of cochain degree $k$ vanishes for $r > (k+2)N$, and every differential into it vanishes for $r > (k+1)N$, which gives $E_r^{\bullet,k} = E_\infty^{\bullet,k}$ for $r > (k+2)N$. The associated graded nil-Coxeter algebra has the cubic braid relations $s t s = t s t$ for $n \ge 3$, so it is not Koszul and collapse at $E_2$ cannot be assumed; the finite bound above is what holds in general \cite{lux-szoke2003,lux-pahlings2010}. A bounded filtration gives convergence $E_\infty^{p,k} \cong \operatorname{gr}^p H^k(C^\bullet)$ (Classical Convergence Theorem 5.5.1 of \cite{weibel1994}), and $H^k(C^\bullet) = HH^k(H_n, H_n)$ by definition. For a split semisimple algebra, $HH^0$ is the centre, whose rank is the number of simple modules, one for each partition of $n$ \cite{geckpfeiffer2000}; and $HH^k = 0$ for $k > 0$, since such an algebra is separable \cite{weibel1994}. $\qquad\blacksquare$*

**Example ($n = 2, 3, 4$).** *An exact computation over $\mathbb{Q}(q)$ gives the following for $n = 3$. In cochain degree $0$, $E_1 = E_\infty$ has one class in each of the filtration degrees $0, -2, -3$, matching the rank-$3$ centre of $H_3$. In degree $1$, $E_1$ has classes in filtration degrees $0$ and $-2$. In degree $2$, $E_1$ is two-dimensional in filtration degree $2$. The differentials $d_1$ and $d_3$ vanish, while $d_2$ and $d_4$ each have rank $1$ from degree $1$ to degree $2$. So $E_5 = E_\infty$ and the sequence does not collapse at $E_2$. For $n = 2$, $d_2$ has rank $1$ and $E_3 = E_\infty$. For $n = 4$, in cochain degrees at most $2$, $d_2$ has rank $3$, $d_6$ has rank $1$, and $E_7 = E_\infty$; in degree $2$ the page is fixed by the abutment of part (2). For $n = 5$, in cochain degree $1$ (exact modulo two primes at two generic values of $q$), $E_1$ has classes in filtration degrees $-9$ (two), $-8$, $-7$, $-6$ (two) and $0$, and the differentials out of degree $1$ are $d_2$, $d_4$ and $d_{10}$; the last nonzero one is $d_{10}$, not $d_8$. So for $n = 2, 3, 4, 5$ the sequence does not collapse at $E_2$. What holds in general is the finite convergence of part (2), with $E_\infty$ the centre in degree $0$ and zero in positive degree.*

The case $n = 2$ is formalised as `QOU.BraidKnot.LengthSpectralSequence.hecke2_lengthDerivation_no_lift`. The degree-one row for $n = 3$ is formalised as `QOU.BraidKnot.LengthSpectralSequence.H3.h3_degree_one_row`: $E_1$ in degree $1$ is spanned by the length derivation (filtration degree $0$) and by $\delta(T_1) = \delta(T_2) = T_{w_0}$ (filtration degree $-2$); the first is killed by $d_2$ exactly when $[2]_q \neq 0$, the second by $d_4$ exactly when $2[2]_q[3]_q \neq 0$. That $d_2$ kills the length derivation for every $n$ is `lengthClass_dies_any_n`.
