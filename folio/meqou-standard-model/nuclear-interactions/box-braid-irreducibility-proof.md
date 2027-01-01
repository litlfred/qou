The proof reads three numbers off the HOMFLY-PT polynomial of a closed braid: the lowest power of $v$, the highest power of $v$, and the degree in $z$. Each of them is limited by the strands and crossings of the braid that is used to compute it. A positive braid with a full twist attains all three limits at once, so no other braid with the same closure can do better. The same limits hold for any diagram, with the circles that remain when all crossings are smoothed in the place of the strands. So no other diagram can do better either.

**The polynomial.** Let $z = q - q^{-1}$, and let the Hecke algebra $H_{n+1}(q)$ have generators with $\sigma_i^2 = z\,\sigma_i + 1$. Its Markov trace is fixed by $\operatorname{tr}(1) = 1$, $\operatorname{tr}(xy) = \operatorname{tr}(yx)$ and $\operatorname{tr}(x\,\sigma_n) = t \operatorname{tr}(x)$ for $x \in H_n(q)$. On $n + 1$ strands it is a polynomial of degree at most $n$ in $t$, so $\operatorname{tr}(\beta) = \sum_{k=0}^{n} p_k(\beta)\,t^k$. For a braid $\beta$ with exponent sum $e$ put

$$
P_\beta(v) = v^{e} \sum_{k=0}^{n} p_k(\beta)\, D^{\,n-k}\, v^{-k}, \qquad D = \frac{v^{-1} - v}{z}.
$$

This is the HOMFLY-PT polynomial \cite{freyd-etal1985}; the letters PT stand for Przytycki and Traczyk, who found it independently \cite{przytycki-traczyk1987}. It does not change under conjugation, nor when a strand is added with one crossing, so by [Markov's theorem](#meqou-foundations:prop:markov-theorem) it depends only on the link type of the closure of $\beta$.

**Limit 1: powers of $v$.** Every summand $D^{\,n-k} v^{-k}$ has its powers of $v$ between $-n$ and $n$. Hence the powers of $v$ in $P_\beta$ lie between $e - n$ and $e + n$ \cite{franks1987,morton1986}.

**Limit 2: degree in $z$.** Let $w$ be a word with $c$ letters. The relation $\sigma_i^2 = z\,\sigma_i + 1$ replaces two letters by one letter and one factor $z$, or by nothing, so letters and factors $z$ together never exceed $c$. Each factor $t$ in the trace uses up one letter $\sigma_n$. Therefore $p_k(w)$ has degree at most $c - k$ in $z$. The factor $D^{\,n-k}$ has degree $-(n-k)$, and the sum is $c - n$ for every $k$. So every coefficient of $P_w$ has degree at most $c - n$ in $z$ \cite{morton1986}.

**A positive braid attains the lower end.** At $v = q^{-1}$ one has $D = 1$, so $P_\beta(q^{-1}) = q^{-e} \operatorname{tr}(\beta)$ with $t = q$. The one-dimensional representation $\sigma_i \mapsto q$ obeys the rules of the trace with $t = q$, so it is that trace, and it sends $\beta$ to $q^{e}$. Hence $P_\beta(q^{-1}) = 1$ for every braid. Now let $\beta$ be positive with $c$ letters, so $e = c$, and write $P_\beta = \sum_{i \ge c - n} a_i v^i$. By limit 2, the term $a_i q^{-i}$ has degree at most $(c - n) - i$, which is negative for $i > c - n$. The sum is $1$, which has degree $0$, so the first term has degree at least $0$: the coefficient $a_{c-n}$ is nonzero and has degree exactly $c - n$ in $z$.

**A full twist attains the upper end.** Only the summand $k = 0$ reaches the power $v^{n}$, so the coefficient of $v^{e+n}$ in $P_\beta$ is $(-z^{-1})^n\, p_0(\beta)$. The number $p_0(\beta)$ is the trace with $t = 0$. This is the symmetrising trace $\tau$, which takes the coefficient of $1$ in the standard basis $T_w$, $w \in S_{n+1}$. The half twist $\Delta$ is the basis element $T_{w_0}$ of the longest permutation $w_0$. Since $w_0^{-1} = w_0$, the number $\tau(\alpha\,\Delta\,\Delta)$ is the coefficient of $T_{w_0}$ in $\alpha\,T_{w_0}$. Every generator shortens $w_0$, so $\sigma_i T_{w_0} = z\,T_{w_0} + T_{s_i w_0}$, and products of generators with basis elements have coefficients $0$, $1$ or $z$. For $z > 0$ nothing cancels, and each letter of $\alpha$ keeps a positive multiple of $T_{w_0}$. So $p_0(\alpha\,\Delta^2) > 0$, and the coefficient of $v^{e+n}$ is nonzero.

**Comparison with closed braids.** Choose $q = -\tfrac12$. Then $z = \tfrac32$ is positive, and the degree in $z$ can be measured by the power of $2$ in the denominator: $q$ and $z$ have degree $1$, $q^{-1}$ and $z^{-1}$ have degree $-1$, and $1$ does not have degree $-1$. Both arguments above hold for these numbers. Let $\beta = \alpha\,\Delta^2$ be positive with $c$ letters on $n + 1$ strands, and let $w'$ be a word with $c'$ letters and exponent sum $e'$ on $n' + 1$ strands with the same closure. Then $P_{w'} = P_\beta$ contains the powers $v^{c-n}$ and $v^{c+n}$, so limit 1 gives

$$
e' - n' \le c - n, \qquad c + n \le e' + n',
$$

and therefore $n \le n'$. The coefficient of $v^{c-n}$ has degree exactly $c - n$, so limit 2 gives $c - n \le c' - n'$. Adding the two inequalities gives $c \le c'$. This proves part 1.

**The skein relation.** Write $P(L)$ for the polynomial of a braid whose closure has the type of the link $L$. Multiplying $\sigma_i - \sigma_i^{-1} = z$ by the powers of $v$ that belong to the three exponent sums gives

$$
v^{-1} P(L_+) - v\,P(L_-) = z\,P(L_0)
$$

for three links that agree outside of one crossing, which is positive in $L_+$, negative in $L_-$ and smoothed in $L_0$. An unlink with $m$ components is the closure of the trivial braid on $m$ strands, and its polynomial is $D^{\,m-1}$. It has degree $1 - m$ in $z$, and its highest power of $v$ is $v^{m-1}$.

**States of a diagram.** Let $\mathcal D$ be a diagram. A *state* keeps a set $A$ of its crossings, each with a chosen sign, and smooths the others. When all crossings are smoothed, $s$ circles remain, the Seifert circles of $\mathcal D$; they are the same for all states. Let $w$ be the sum of the signs in a state. The claim is that the polynomial of the state has

$$
\text{degree at most } |A| - s + 1 \text{ in } z, \qquad \text{powers of } v \text{ at most } w + s - 1.
$$

This is an induction on $|A|$ \cite{morton1986,franks1987}, in two steps.

*Changing one sign keeps the claim.* Solved for $P(L_+)$, the skein relation is $P(L_+) = v^2 P(L_-) + v z\,P(L_0)$. From $L_-$ to $L_+$ the sum of the signs grows by $2$, and so does the bound for the powers of $v$. The state $L_0$ keeps one crossing less and its sum of signs is one less than that of $L_+$, which leaves room for the factor $v z$. The same holds when the relation is solved for $P(L_-)$. So for a fixed $A$ it is enough to prove the claim for one choice of the signs.

*Some choice of signs gives an unlink.* Let the state have $m$ components. Go along them one after the other and let the height fall all the way. At each crossing the strand that is met first is then the upper one. Each component lies above the next one, and each is a descending curve closed by one edge. Its vertices can be removed one by one, because the triangle that is swept meets nothing else, until a triangle is left; and $m$ triangles in separate layers are the unlink with $m$ components. Letting the height rise instead gives the opposite signs, and again the unlink. The two choices have opposite sums of signs, so one of them has $w \ge 0$. For this one the claim says

$$
1 - m \le |A| - s + 1, \qquad m - 1 \le w + s - 1 .
$$

The first inequality holds because smoothing one crossing changes the number of components by exactly one, so $s \le m + |A|$. The second follows from $m \le s$: *a diagram has at least as many Seifert circles as components.* To see this, smooth first a crossing at which a component crosses itself, which splits it in two. If no component crosses itself, two different components that cross do so at least twice, since two closed curves in the plane cross an even number of times. Smoothing one of these crossings joins them, and another common crossing is now a crossing of the joined curve with itself; smoothing it splits the curve again. So the number of components never ends below its start.

**Comparison with diagrams.** Let $\mathcal D$ be a diagram with $c'$ crossings of the closure of $\beta = \alpha\,\Delta^2$, with $s$ Seifert circles and sum of signs $w \le c'$. At $q = -\tfrac12$ the coefficient of $v^{c-n}$ in $P_\beta$ has degree exactly $c - n$ and the coefficient of $v^{c+n}$ is not zero. The two limits for $\mathcal D$ give

$$
c - n \le c' - s + 1, \qquad c + n \le w + s - 1 \le c' + s - 1,
$$

and the sum is $2c \le 2c'$.

It remains to pass from a regular projection to a diagram on which these moves can be made. The projection has finitely many double points. On both sides of each of them a new vertex is put on the edge, so close that the four ends around a double point span a small region that no other edge enters. Smoothing and changing a crossing then happen inside this region.

**A diagram with $c$ crossings.** Draw a word for $\beta$ from left to right, with each letter $\sigma_i$ in a strip of its own. In this strip two strands change places and all others run straight, and the closing arcs run around the picture without meeting it. The two strands of a letter meet once in the plane, in the middle of the strip. Their bends, which separate them in height, are moved along the strands away from the middle; this does not change the link type. Now no vertex lies over a crossing, the projection is regular, and there is at most one double point for each letter. So there are at most $c$ double points, and by the lower bound exactly $c$. This proves part 2.

**Torus links.** Let $\delta_n = \sigma_0\sigma_1\cdots\sigma_{n-1}$. The braid relations give $\sigma_{j+1}\,\delta_n = \delta_n\,\sigma_j$. Moving the last letter of each factor to the right with this rule gives $\delta_n^{\,k} = \delta_{n-1}^{\,k}\,\sigma_{n-1}\sigma_{n-2}\cdots\sigma_{n-k}$ for $k \le n$, and so

$$
\delta_n^{\,n+1} = \delta_{n-1}^{\,n}\cdot(\sigma_{n-1}\cdots\sigma_0)(\sigma_0\cdots\sigma_{n-1}).
$$

The same recursion defines the full twist $\Delta^2$ on $n + 1$ strands, so $\delta_n^{\,n+1} = \Delta^2$. For $k \ge n + 1$ the braid $\delta_n^{\,k} = \delta_n^{\,k-n-1}\Delta^2$ is positive and contains the full twist, and it has $nk$ letters. For $n = 2$ and $k = 5$ these are $3$ strands and $10$ crossings.

**Why reduction in the Hecke algebra does not lower the count.** In $H_3(q)$, of dimension $|S_3| = 6$, the word $(\sigma_0\sigma_1)^5$ reduces to a combination of the six standard basis elements $T_w$, each of length at most $3$. This reduction rewrites the image of the braid in an algebra, and the Markov trace of the result is the Jones polynomial of $T_{3,5}$. It does not produce a diagram of the knot with fewer crossings: the ten generators of the braid word are the ten crossings of a diagram, and no diagram has fewer. The algebra evaluates the ten crossings and leaves their number unchanged.

**From the knot to the readings of the remark.** Each of its claims adds one identification.

1. Claim 1 uses two: that the process $\gamma\gamma \to \nu\nu^{\sigma}$ is realised by a diagram of $T_{3,5}$, and that each crossing of the realising diagram takes one Planck step. Given both, the process needs at least as many steps as $T_{3,5}$ has crossings, which is $10$ by part 2 of the proposition.
2. Claim 2 uses the classification of the torus-knot generators on Bring's surface in [the unmapped torus knots](#rem:unmapped-torus-knots): it asks that no other admissible knot can connect the photon sector to the neutrino sector. The crossing numbers of the alternatives are then compared with $10$.
3. Claim 3 uses the further identification that every $\gamma$–$\nu$ interaction passes through charged intermediaries and hence through the mediator of claim 2. The photon $1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}$ couples through the antisymmetric part of the crossing energy, which vanishes on objects of charge $0$ such as the neutrino; under this identification the cheapest route is the one through $T_{3,5}$, and its cost is the crossing number above.

The proposition is the statement about links and their diagrams. The claims of the remark hold conditionally on the modelling identifications listed for each. $\square$
