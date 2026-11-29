*Proof.* The substitution $q \mapsto q^{-1}$ in the Weierstrass coefficients $p(q)$ and $r(q)$ yields rational functions $p^*(q) = p(q^{-1})$ and $r^*(q) = r(q^{-1})$, defining the curve $\mathcal{E}_{q^{-1}} : y^2 = x^3 + p^*(q)\,x + r^*(q)$. The map $\iota_* \colon \mathcal{E}_q \to \mathcal{E}_{q^{-1}}$ is defined by $(x, y, q) \mapsto (x, y, q^{-1})$ on the total space $\mathcal{X} = \{(x, y, q) : y^2 = x^3 + p(q)x + r(q)\}$ and is an involution since $\iota \circ \iota = \mathrm{id}$.

(1) With $s = \sqrt{q}$, $s^3 r(q)$ carries the factor $s^2 + s - 1$, which vanishes at $s = 1/\varphi$, that is, $q = 1/\varphi^2$. There $\Delta(\mathcal{E}_q) = -4p(q)^3 - 27r(q)^2 = -4p(q)^3 \neq 0$, so $j(\mathcal{E}_q) = 1728$. The coefficient $r(q^{-1})$ of $\mathcal{E}_{q^{-1}}$ vanishes when $q^{-1} = 1/\varphi^2$, meaning $q = \varphi^2$.

(2) The $j$-invariant $j(\mathcal{E}_q) = -1728 \cdot 4\,p(q)^3 / \Delta(q)$ pulls back along $\iota$ to $j^*(q) := j(\mathcal{E}_{1/q}) = j(q^{-1})$, a well-defined rational function of $q$.

(3) Clearing denominators in $s = \sqrt{q}$ gives $s^6\,\Delta(\mathcal{E}_q) = -N(s)$ with
$$
  N(s) = 16s^{12} + 24s^{11} - 61s^{10} - 70s^9 + 135s^8 + 114s^7 - 164s^6 - 114s^5 + 135s^4 + 70s^3 - 61s^2 - 24s + 16 .
$$
In the variable $w = s - s^{-1}$, which ranges over $\mathbb{R}$ as $s$ ranges over $\mathbb{R}_{>0}$, one has $N(s) = s^6 M(w)$ with $M(w) = 16w^6 + 24w^5 + 35w^4 + 50w^3 + 35w^2 + 24w + 16$. For $w \geq 0$ every term is non-negative and $M(w) \geq 16$. For $w = -v < 0$, $M$ is palindromic, and with $u = v + v^{-1} \geq 2$,
$$
  v^{-3} M(-v) = 16(v^3 + v^{-3}) - 24(v^2 + v^{-2}) + 35(v + v^{-1}) - 50 = 16u^3 - 24u^2 - 13u - 2,
$$
which equals $4$ at $u = 2$ and is increasing on $u \geq 2$ since its derivative $48u^2 - 48u - 13$ is positive there. Hence $N(s) > 0$ and $\Delta(\mathcal{E}_q) < 0$ for every $q > 0$. By [bar-self-dual confinement band](#prop:bar-self-dual-confinement-band), the open interval $\mathcal{B} = (1/\varphi^2, \varphi^2)$ is the maximal $\iota$-invariant open subset of $\mathbb{R}_{>0}$ avoiding the golden nodes. Since $\iota$ maps $(1/\varphi^2, 1)$ onto $(1, \varphi^2)$, it fixes $\mathcal{B}$ setwise.

This property implies that any statement of the form "$\mathcal{E}_q$ has property $P$ for $q \in I \subset \mathcal{B}$" automatically yields its bar conjugate: "$\mathcal{E}_{1/q}$ has property $P$ for $q \in \iota(I)$." Proofs extend about the elliptic family from the sub-classical wing $(1/\varphi^2,\,1)$ to the super-classical wing $(1,\,\varphi^2)$ by composing with $\iota_*$. Thus, a deconfinement statement such as "$q < 1/\varphi^2 \Rightarrow$ deconfined" yields the bar companion "$q > \varphi^2 \Rightarrow$ deconfined" directly.

Aether-level bar T-duality is the geometric shadow of the Iwahori–Hecke :refterm[bar involution]{#bar-involution} $\overline{\,\cdot\,} \colon H_n(q) \to H_n(q^{-1})$ given by $\sigma_i \mapsto \sigma_i^{-1}$. Because the Descartes elliptic curve $\mathcal{E}_q$ arises from the Markov trace ([Descartes elliptic curve](#prop:descartes-elliptic-curve)), the Hecke bar involution descends to $\iota$ on the moduli parameter. $\square$
