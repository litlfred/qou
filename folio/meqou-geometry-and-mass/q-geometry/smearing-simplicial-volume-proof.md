A cycle with small norm must consist of simplices on which $\Phi$ is almost as large as possible, all with the same sign. Thurston's idea \cite{thurston1978} is to take all translates $g v$ of one good simplex $v$ at once, with the measure on $G$ as weights, and to cancel their faces against those of the translates of the mirror image $v'$. This gives a cycle made of a continuous family of simplices. To get a finite singular cycle, one moves the vertices of each translate to the nearest points, roughly speaking, of one orbit of $\Gamma$. This moves them by a bounded distance only, and robustness says that such a move does not spoil the value of $s$.

**Step 1: rounding.** There is a map $\kappa \colon Y \to \Gamma$ with $\kappa(\gamma y) = \gamma \kappa(y)$ and with Borel level sets, such that for a fixed point $x_0 \in Y$ all points $y$ satisfy $d(y, \kappa(y) x_0) \le C$ for one constant $C$. To define it, choose finitely many open balls $B_1, \dots, B_m$ on each of which $p$ is injective and whose images cover the compact space $M$. For a point $y$ take the first ball that meets the orbit $\Gamma y$. It contains exactly one point $\gamma^{-1} y$ of the orbit, because $p$ is injective on the ball, and $\gamma$ is unique because $\Gamma$ acts freely. Put $\kappa(y) = \gamma$. The rule depends on the orbit only, so $\kappa$ is equivariant. The set where $\kappa = \gamma$ is the union over $i$ of the sets $\gamma B_i \setminus \bigcup_{j < i} \Gamma B_j$. It is a Borel set, because $\gamma B_i$ and $\Gamma B_j$ are open. The points $y$ and $\kappa(y) x_0$ are as far apart as a point of one of the finitely many balls is from $x_0$, and this is bounded.

**Step 2: weights.** For a tuple $v = (v_0, \dots, v_r)$ of points of $Y$ and a tuple $\gamma = (\gamma_0, \dots, \gamma_r)$ in $\Gamma$ let
$$
m_v(\gamma) = \mu \{ g \in G : \kappa(g v_i) = \gamma_i \text{ for all } i \} .
$$
This is the amount of translates of $v$ that round to $\gamma$. It is finite, since $g v_0$ stays within $C$ of $\gamma_0 x_0$. The weights have three properties, one for each kind of invariance.

- *Left invariance* gives $m_v(\gamma' \gamma) = m_v(\gamma)$ for $\gamma' \in \Gamma$, since $\gamma'$ acts as an element of $G$ and $\kappa$ is equivariant. So $m_v$ is a function on the orbits of tuples under $\Gamma$. It is nonzero on finitely many orbits only: if $\kappa(g v_i) = \gamma_i$ for all $i$, then $\gamma_0^{-1} \gamma_i x_0$ is within a bounded distance of $x_0$. Only finitely many elements of $\Gamma$ do this, because closed balls of $Y$ are compact and $p$ is injective on small balls.
- *Additivity* of $\mu$ gives that the sum of $m_v(\gamma)$ over all values of the entry $\gamma_i$, with the other entries fixed, is the weight of the remaining entries for the tuple $v$ without $v_i$. So a face of the family of weights of $v$ is the family of weights of the face of $v$.
- *Right invariance* gives $m_{g_0 v} = m_v$ for $g_0 \in G$. The weights depend only on the congruence class of $v$.

**Step 3: the smeared cycle.** The simplex $\sigma_\gamma = p \circ \operatorname{str}(\gamma_0 x_0, \dots, \gamma_d x_0)$ of $M$ depends only on the orbit of $\gamma$. For the tuples $v$, $v'$ of the robustness condition, with the constant $C$ of Step 1 and some $b$ with $0 < b < V$, put
$$
z = \sum_{[\gamma]} \bigl( m_v(\gamma) - m_{v'}(\gamma) \bigr) \, \sigma_\gamma ,
$$
a finite sum over orbits. It is a cycle. To see this, fix $i$ and an orbit of $d$-tuples, represented by $\delta$. The orbits of $(d+1)$-tuples with this $i$-th face correspond to the values in $\Gamma$ of the dropped entry, put into $\delta$ at the place $i$: they are different orbits because an element of $\Gamma$ that fixes the tuple $\delta$ is $1$. So by additivity the $i$-th faces of the simplices in $z$ contribute the difference of the weights of the $i$-th faces of $v$ and $v'$. These two faces are related by an element of $G$, so by right invariance their weights are equal.

**Step 4: norm and value.** Let $W = \mu\{g : \kappa(g v_0) = 1\}$. The sum of $m_v(\gamma)$ over all orbits is $W$, since each orbit contains one tuple with $\gamma_0 = 1$. The sum for $v'$ is $\mu\{g : \kappa(g v'_0) = 1\}$, which is $W$ too, because $v'_0$ is a translate of $v_0$. Hence $\lVert z \rVert_1 \le 2W$, where $\lVert \cdot \rVert_1$ is the sum of the absolute values of the coefficients.

If $g$ rounds $v$ to $\gamma$, then $\Phi(\sigma_\gamma) = s(\gamma_0 x_0, \dots, \gamma_d x_0) = s(g^{-1} \gamma_0 x_0, \dots, g^{-1} \gamma_d x_0)$, and $g^{-1} \gamma_i x_0$ is within $C$ of $v_i$, because $\gamma_i x_0$ is within $C$ of $g v_i$. By robustness $\Phi(\sigma_\gamma) \ge b$. In the same way $\Phi(\sigma_\gamma) \le -b$ if $g$ rounds $v'$ to $\gamma$. The negative sign of $m_{v'}$ in $z$ turns both into positive contributions, so $\Phi(z) \ge 2 W b$.

The number $W$ is positive. Otherwise all sets $\{g : \kappa(g v_0) = \gamma\}$ would have measure zero, by left invariance. These sets cover $G$. There are countably many of them, because for each $n$ only finitely many $\gamma \in \Gamma$ move $x_0$ by at most $n$, as in Step 2. So $\mu$ would be zero.

**Step 5: comparison with $\alpha$.** Since $\alpha$ spans $H_d(M; \mathbb{R})$, the class of $z$ is $r \alpha$ for a real number $r$. The functional $\Phi$ vanishes on boundaries, so $r \Phi(\alpha) = \Phi(z) \ge 2 W b > 0$. In particular $r \ne 0$. On the other hand $\lvert r \rvert \, \lVert \alpha \rVert \le \lVert z \rVert_1 \le 2W$. Together
$$
\lvert r \rvert \, b \, \lVert \alpha \rVert \;\le\; 2 W b \;\le\; \lvert r \rvert \, \lvert \Phi(\alpha) \rvert ,
$$
so $b \lVert \alpha \rVert \le \lvert \Phi(\alpha) \rvert$ for all $b$ with $0 < b < V$, and the claim follows. If $V \le 0$ there is nothing to prove. ∎
