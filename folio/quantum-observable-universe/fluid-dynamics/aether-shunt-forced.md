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
and with it $(L + m^2)\, d = -\,\delta_{V_0}$: the vacuum is the only source, with charge $-1$.

*(d)* With the shunt of (c) and $c\,(q - 1) = 1$, the profile $g_n = c\, t^n$ satisfies $(L + m^2)\, g = \delta_{V_0}$. Its value at the vacuum is $c = 1/(q - 1)$, and it falls by the factor $t = q^{-1}$ per colour step.

*(e)* With the shunt of (c), let $P$ satisfy $(L + m^2)\,P = J$ on the half-line, and suppose $P_n = C\, t^n$ for $n = N$ and $n = N + 1$. Then
$$
  \sum_{n = 0}^{N} d_n\, J_n \;=\; q\, C - P_0 .
$$

**Proof.** (a): $(Ld)_A = \deg A \cdot d_A - \sum_B N_{AB} d_B = (\deg A - d_X)\, d_A$; add $m^2 d_A$. (b): by (a), source-freeness at $A$ says $(\deg A + m^2 - d_X)\, d_A = 0$, and $d_A$ is not a zero divisor. Two such vertices give $m^2 = d_X - \deg A = d_X - \deg A'$. (c): $d_X - 2 = q + t - 2$, and $t(q - 1)^2 = q^2 t - 2qt + t = q - 2 + t$ since $qt = 1$. At $V_0$, of degree $1$, (a) gives $(1 + m^2 - d_X)\, d_0 = -1$; at $V_n$, $n \geq 1$, it gives $0$. (d): at $V_0$, $c - ct + (q + t - 2)\,c = c\,(q - 1) = 1$. At $V_{n+1}$ the row is $c\,t^{n}\bigl(2t - 1 - t^2 + (q + t - 2)\,t\bigr) = c\,t^n (qt - 1) = 0$. (e): the operator is symmetric with off-diagonal $-1$, so for any two profiles $u, v$ the sum $\sum_{n \le N} \bigl(u_n ((L + m^2)v)_n - v_n ((L + m^2)u)_n\bigr)$ telescopes to the Casoratian $v_N u_{N+1} - u_N v_{N+1}$ at the cut: each coupling inside the range appears once with each sign. Take $u = d$ and $v = P$. By (c), $(L + m^2)d = -\delta_{V_0}$, so the left side is $\sum_{n \le N} d_n J_n + P_0$. The three-term rule gives $d_{n+2} - t\, d_{n+1} = q\,(d_{n+1} - t\, d_n)$, and $d_1 - t\, d_0 = q$, so $d_{N+1} - t\, d_N = q^{N+1}$. The Casoratian is therefore $C\, t^N (d_{N+1} - t\, d_N) = C\, t^N q^{N+1} = q\, C$. $\square$

The field-sum pressure of the aether is the solution of $(L + m^2)P = J$ for a source $J$ of particles, on a network and with a shunt that the definition leaves free. Part (b) removes the second freedom once the network is a fusion graph: the shunt is the unique one for which the categorical amplitude carries no source in empty aether. Equivalently, the Madelung pressure $-m^2$ of empty aether equals the bulk value $\deg - d_X$ of part (e) of the discrete proposition. For $\mathfrak{sl}_2$ this derives the mass term $[2]_q - 2$ of [the colour ladder](#prop:colour-ladder-massive-kenyon-chain), which there is read off the ladder's diagonal. For the fusion graph of the fundamental representation of $U_q(\mathfrak{sl}_3)$, the bulk degree is $3$ and $d_X = [3]_q$, so the forced shunt is $[3]_q - 3 = (q - q^{-1})^2$. There the vacuum is not the only source: each vertex on a wall of the Weyl chamber has degree $2$ and carries the charge $-d_A$, and the vacuum, of degree $1$, carries $-2$.

Part (e) says what a source shows to the outside. If $J_n = \chi_n(x)$ is the colour content of an element $x$ of the Temperley–Lieb algebra on $M$ strands, the left side of (e) is $[2]_q^{M}\,\mathrm{tr}_M(x)$, by Jones's formula for the Markov trace as the sum of characters weighted by quantum dimensions \cite{jones1985}. So the trace of a configuration is fixed by two numbers of its field: its value $P_0$ at the vacuum and its amplitude $C$ far out on the ladder. Neither alone determines it: $d$ grows like $q^n$ while $P$ decays like $q^{-n}$, so their Casoratian at the cut does not vanish.

A hop of this network is one colour level, not a distance. Part (d) gives a decay per colour step, so the proposition fixes no spatial length. The colour ladder can be realised as a critical planar strip whose mass is the transverse conductance to grounded rows (item 5 of the colour-ladder proposition), but item 8 there shows that the lattice class of such a strip is a choice. So the corpus determines the shunt on the fusion graph and does not determine a spatial aether network.

In the language of electrical networks \cite{lyons-peres2016}, $d$ is the vector of potentials for which every vertex of the bulk draws no current once each vertex leaks to ground through $m^2$. Dividing the walk on the fusion graph by $d$ is Doob's transform by this harmonic function. The value $1/(q - 1)$ in (d) is the driving-point resistance from the vacuum to ground.
