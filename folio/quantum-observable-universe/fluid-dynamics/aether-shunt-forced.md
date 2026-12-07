Let $V$ be a finite set, $K$ a commutative ring, $\kappa : V \times V \to K$ edge weights, $L = -\Delta$ the graph Laplacian of [the discrete quantum pressure](#prop:discrete-quantum-pressure), $(La)_A = \sum_B \kappa_{AB}(a_A - a_B)$, and $\deg A = \sum_B \kappa_{AB}$. A *shunt* $m^2 \in K$ grounds every vertex, giving the operator $L + m^2$. Call $a$ *source-free at $A$* when $((L + m^2)a)_A = 0$. Let $\kappa_{AB} = N_{AB}$ be the multiplicities of $- \otimes X$ on the simple objects of a tensor category and $d$ an amplitude obeying the fusion rule $\sum_B N_{AB}\, d_B = d_X\, d_A$, as in part (e) of the discrete proposition.

**Proposition.**

*(a)* For every shunt $m^2$ and every vertex $A$,
$$
  \bigl((L + m^2)\,d\bigr)_A = \bigl(\deg A + m^2 - d_X\bigr)\, d_A .
$$

*(b)* If $d_A$ is not a zero divisor, then $d$ is source-free at $A$ if and only if $m^2 = d_X - \deg A$. One shunt makes $d$ source-free at two such vertices only if they have the same degree.

*(c)* Let $q, t \in K$ with $qt = 1$, and take the fusion graph $V_0 - V_1 - V_2 - \cdots$ of $X = V_1$ for $U_q(\mathfrak{sl}_2)$, with $d_0 = 1$, $d_1 = [2]_q = q + t$ and $d_{n+2} = [2]_q\, d_{n+1} - d_n$. Every $V_n$ with $n \geq 1$ has degree $2$, so the shunt that makes $d$ source-free there is
$$
  m^2 = [2]_q - 2 = t\,(q - 1)^2 ,
$$
and with it $(L + m^2)\, d = -\,\delta_{V_0}$: the unit object $V_0$ is the only source, with charge $-1$.

*(d)* With the shunt of (c) and $c\,(q - 1) = 1$, the profile $g_n = c\, t^n$ satisfies $(L + m^2)\, g = \delta_{V_0}$. Its value at $V_0$ is $c = 1/(q - 1)$, and it falls by the factor $t = q^{-1}$ per colour step.

*(e)* With the shunt of (c), let $P$ satisfy $(L + m^2)\,P = J$ on the half-line, and suppose $P_n = C\, t^n$ for $n = N$ and $n = N + 1$. Then
$$
  \sum_{n = 0}^{N} d_n\, J_n \;=\; q\, C - P_0 .
$$

*(f)* Let $k \geq 1$ and take the fusion graph of $X = V_k$, which joins $V_n$ to $V_{n+k-2j}$ for $0 \leq j \leq \min(n, k)$, with $d_n = [n+1]_q$. Then $V_n$ has degree $\min(n, k) + 1$, and $\sum_{j} d_{n+k-2j} = [k+1]_q\, d_n$. If $d_n$ is not a zero divisor for some $n \geq k$, the shunt that makes $d$ source-free at $V_n$ is
$$
  m^2 = [k+1]_q - (k + 1) = \dim_q V_k - \dim V_k ,
$$
and with it $V_n$ carries the charge $-(k - n)\,[n+1]_q$ for $n < k$ and none for $n \geq k$. At $q = 1$ this shunt is $0$.

**Proof.** (a): $(Ld)_A = \deg A \cdot d_A - \sum_B N_{AB} d_B = (\deg A - d_X)\, d_A$; add $m^2 d_A$. (b): by (a), source-freeness at $A$ says $(\deg A + m^2 - d_X)\, d_A = 0$, and $d_A$ is not a zero divisor. Two such vertices give $m^2 = d_X - \deg A = d_X - \deg A'$. (c): $d_X - 2 = q + t - 2$, and $t(q - 1)^2 = q^2 t - 2qt + t = q - 2 + t$ since $qt = 1$. At $V_0$, of degree $1$, (a) gives $(1 + m^2 - d_X)\, d_0 = -1$; at $V_n$, $n \geq 1$, it gives $0$. (d): at $V_0$, $c - ct + (q + t - 2)\,c = c\,(q - 1) = 1$. At $V_{n+1}$ the row is $c\,t^{n}\bigl(2t - 1 - t^2 + (q + t - 2)\,t\bigr) = c\,t^n (qt - 1) = 0$. (e): the operator is symmetric with off-diagonal $-1$, so for any two profiles $u, v$ the sum $\sum_{n \le N} \bigl(u_n ((L + m^2)v)_n - v_n ((L + m^2)u)_n\bigr)$ telescopes to the Casoratian $v_N u_{N+1} - u_N v_{N+1}$ at the cut: each coupling inside the range appears once with each sign. Take $u = d$ and $v = P$. By (c), $(L + m^2)d = -\delta_{V_0}$, so the left side is $\sum_{n \le N} d_n J_n + P_0$. The three-term rule gives $d_{n+2} - t\, d_{n+1} = q\,(d_{n+1} - t\, d_n)$, and $d_1 - t\, d_0 = q$, so $d_{N+1} - t\, d_N = q^{N+1}$. The Casoratian is therefore $C\, t^N (d_{N+1} - t\, d_N) = C\, t^N q^{N+1} = q\, C$. (f): the dimension identity is the $q$-Clebsch–Gordan rule. Write $[n+1]_q = \sum_{i=0}^{n} q^{n-i}t^i$; the splitting $[a+b+2]_q = q^{b+1}[a+1]_q + t^{a+1}[b+1]_q$ lets an induction on $k$ peel one factor of $V_1$ at a time, using $qt = 1$ and no cancellation of $q - t$. Then (a) holds verbatim on this graph: the operator acts at $V_n$ by $\min(n,k) + 1 + m^2 - [k+1]_q$. For $n \geq k$ the degree is $k + 1$, so the factor vanishes exactly when $m^2 = [k+1]_q - (k+1)$; for $n < k$ it is then $\min(n,k) - k = -(k - n)$. At $q = t = 1$ every term $q^{k-i}t^i$ is $1$, so $[k+1]_q = k + 1$. $\square$

The field-sum pressure of the aether is the solution of $(L + m^2)P = J$ for a source $J$ of particles, on a network and with a shunt that the definition leaves free. Part (b) removes the second freedom once the network is a fusion graph: the shunt is the unique one for which the categorical amplitude carries no source in empty aether. Equivalently, the Madelung pressure $-m^2$ of empty aether equals the bulk value $\deg - d_X$ of part (e) of the discrete proposition. For $\mathfrak{sl}_2$ this derives the mass term $[2]_q - 2$ of [the colour ladder](#prop:colour-ladder-massive-kenyon-chain), which there is read off the ladder's diagonal. Part (f) says the same for every generator: deep in the fusion graph each vertex has degree $\dim X$, so the forced shunt is the excess $\dim_q X - \dim X$ of the quantum over the classical dimension. It vanishes at $q = 1$ and is $0$ to first order in $q - 1$. For $V_1$ and $V_2$, the two- and three-dimensional generators, it is $t(q-1)^2$ and $(q - t)^2$. A generator of dimension $k + 1$ grounds the first $k$ colours, which carry the only sources. The same law holds on the fusion graph of the three-dimensional fundamental of $U_q(\mathfrak{sl}_3)$. Its quantum dimensions $[a+1]_q[b+1]_q[a+b+2]_q/[2]_q$ satisfy the fusion rule with $d_X = [3]_q$, so the forced shunt is $[3]_q - 3 = (q - t)^2$: the bulk is source-free, each wall vertex carries $-d_A$, and the unit object carries $-2$.

Part (e) says what a source shows to the outside. If $J_n = \chi_n(x)$ is the colour content of an element $x$ of the Temperley–Lieb algebra on $M$ strands, the left side of (e) is $[2]_q^{M}\,\mathrm{tr}_M(x)$, by Jones's formula for the Markov trace as the sum of characters weighted by quantum dimensions \cite{jones1985}. The weights in that formula are forced by the same mechanism as the shunt. Let the cell characters branch along the half-line, $\mathrm{Res}\,W_j = W_{j-1} \oplus W_{j+1}$. A weighted sum $\sum_j c_j\,\chi_j$ is then multiplied by $[2]_q$ under every inclusion exactly when $c$ is an eigenvector of the half-line for the eigenvalue $[2]_q$. That eigenvector is $c_j = c_0\,[j+1]_q$, which is $c_0$ times the amplitude of (c). For $x = 1$ the colour content counts the walks of $M$ steps from $V_0$ to $V_n$, and the formula reads $\sum_n (\text{walks to } V_n)\,[n+1]_q = [2]_q^M$, which is the fusion rule of $V_1$ applied $M$ times. So the trace of a configuration is fixed by two numbers of its field: its value $P_0$ at $V_0$ and its amplitude $C$ far out on the ladder. Neither alone determines it: $d$ grows like $q^n$ while $P$ decays like $q^{-n}$, so their Casoratian at the cut does not vanish.

A hop of this network is one colour level, not a distance. Part (d) gives a decay per colour step, so the proposition fixes no spatial length. The colour ladder can be realised as a critical planar strip whose mass is the transverse conductance to grounded rows (item 5 of the colour-ladder proposition), but item 8 there shows that the lattice class of such a strip is a choice. So the corpus determines the shunt on the fusion graph and does not determine a spatial aether network.

In the language of electrical networks \cite{lyons-peres2016}, $d$ is the vector of potentials for which every vertex of the bulk draws no current once each vertex leaks to ground through $m^2$. Dividing the walk on the fusion graph by $d$ is Doob's transform by this harmonic function. The value $1/(q - 1)$ in (d) is the driving-point resistance from $V_0$ to ground.
