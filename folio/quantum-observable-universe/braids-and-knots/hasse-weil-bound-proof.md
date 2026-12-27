The proof is Bombieri's. It uses the Riemann--Roch theorem on the curve and no geometry of surfaces. The idea is to build one function that vanishes to high order at every rational point and has a single pole of small order: a function has as many zeros as poles, so there cannot be too many rational points. Galois theory turns this upper bound into a lower bound, and the lower bound over large extensions of $\mathbb{F}_q$ forces the size of the $\alpha_i$.

**Notation.** Let $k$ be a finite field and $F$ the function field of a smooth projective geometrically irreducible curve of genus $g$ over $k$. The closed points of the curve are the places $P$ of $F$; the degree $\deg P$ is the degree over $k$ of the residue field. For a divisor $D$ let $L(D)$ be the space of functions $f$ with $f = 0$ or $(f) + D \ge 0$, and $l(D)$ its dimension over $k$. The Riemann--Roch theorem \cite{rosen2002} gives a divisor $W$ of degree $2g-2$ with

$$
l(D) - l(W - D) = \deg D + 1 - g \qquad \text{for every } D .
$$

Hence $l(D) \ge \deg D + 1 - g$, with equality when $\deg D \ge 2g - 1$. Also $l(0) = 1$, and $\deg (f) = 0$ for every function $f \ne 0$.

**Step 1: the zeta function is rational, and $\alpha \mapsto q/\alpha$ permutes the $\alpha_i$.** Let $k = \mathbb{F}_q$. There are finitely many places of each degree. Let $A_n$ be the number of effective divisors of degree $n$. A point of $X$ over $\mathbb{F}_{q^r}$ lies on a closed point $P$ with $\deg P \mid r$, and each such $P$ carries $\deg P$ of them. Taking the logarithm of the Euler product therefore gives

$$
Z(X, t) = \exp\Bigl(\sum_{r \ge 1} \frac{N_r}{r} t^r\Bigr) = \prod_P \bigl(1 - t^{\deg P}\bigr)^{-1} = \sum_{n \ge 0} A_n t^n .
$$

Let $\delta$ be the least positive degree of a divisor and $h$ the number of divisor classes of degree $0$. This number is finite and positive: the classes of degree $n$ correspond to those of degree $0$ whenever $\delta \mid n$, and for $n \ge g$ each of them contains an effective divisor. The effective divisors in the class of $D$ are the divisors $D + (f)$ with $f \in L(D)$ nonzero, and $f$ is determined up to a factor in $k^\times$, so there are $(q^{l(D)} - 1)/(q-1)$ of them. Put $S(n) = \sum_{c} q^{l(c)}$, the sum over the classes $c$ of degree $n$. Then $(q-1)A_n = S(n) - h$ if $\delta \mid n$, and $A_n = 0$ otherwise.

Suppose first that $g \ge 1$. For $n > 2g-2$ with $\delta \mid n$ Riemann--Roch gives $S(n) = h\,q^{n+1-g}$. Since $\delta \mid 2g - 2$, summing the geometric series gives

$$
(q-1)\,Z(X, t) = \sum_{n=0}^{2g-2} S(n)\,t^n + \frac{h\, q^{g-1+\delta}\, t^{2g-2+\delta}}{1 - q^\delta t^\delta} - \frac{h}{1 - t^\delta} .
$$

The substitution $c \mapsto W - c$ on classes gives $S(n) = q^{n+1-g} S(2g-2-n)$. So replacing $t$ by $1/(qt)$ multiplies the first sum by $q^{1-g}t^{2-2g}$; it exchanges the other two terms up to the same factor. Therefore

$$
Z\bigl(X, 1/(qt)\bigr) = q^{1-g}\, t^{2-2g}\, Z(X, t) .
$$

*The number $\delta$ is $1$.* The formula shows that $Z(X, t)$ has a simple pole at $t = 1$. Let $X'$ be the same curve over $\mathbb{F}_{q^\delta}$. A place of degree $d$ of $F$, where $\delta \mid d$, splits over $\mathbb{F}_{q^\delta}$ into $\delta$ places of degree $d/\delta$, so the Euler products satisfy $Z(X', t^\delta) = Z(X, t)^\delta$. The left side has a simple pole at $t = 1$, by the same formula for $X'$, and the right side has a pole of order $\delta$. So $\delta = 1$.

Now $P(t) = (1-t)(1-qt)Z(X,t)$ is a polynomial of degree at most $2g$. It has integer coefficients, $P(0) = A_0 = 1$, and the equation for $Z$ becomes

$$
P(t) = q^g\, t^{2g}\, P\bigl(1/(qt)\bigr) .
$$

Comparing leading terms, $P$ has degree exactly $2g$ and leading coefficient $q^g$. Write $P(t) = \prod_{i=1}^{2g}(1 - \alpha_i t)$ with $\alpha_i \in \mathbb{C}$, all nonzero. The equation says that $\alpha \mapsto q/\alpha$ permutes the family of the $\alpha_i$, which is (2). The logarithmic derivative of $Z(X,t) = P(t)/\bigl((1-t)(1-qt)\bigr)$ is $\sum_{r \ge 1} N_r t^{r-1}$, and comparing coefficients gives (1).

If $g = 0$, then $l(c) = n + 1$ for every class of degree $n \ge -1$. So $S(n) = h\,q^{n+1}$ for all $n \ge 0$ with $\delta \mid n$, and $Z(X,t)$ again has a simple pole at $t = 1$, which gives $\delta = 1$ as before. A divisor of degree $0$ has $l = 1$ and is principal, so $h = 1$, and $Z(X,t) = 1/\bigl((1-t)(1-qt)\bigr)$. All four statements hold with $P = 1$.

**Step 2: a lower bound for $N_r$ is enough.** *Suppose there are an integer $m \ge 1$ and a constant $C$ with $N_{2mr} \ge q^{2mr} - C q^{mr}$ for all large $r$. Then $|\alpha_i|^2 = q$ for every $i$.*

Put $\beta_i = \alpha_i^{2m}$. By (1) the hypothesis says that $\mathrm{Re} \sum_i \beta_i^r \le 1 + C q^{mr}$ for all large $r$. Suppose the largest modulus $\rho$ of the $\beta_i$ were greater than $q^m$. The numbers $\beta_i/\rho$ with $|\beta_i| = \rho$ lie on the unit circle, so by the pigeonhole principle there are infinitely many $r$ for which all the powers $(\beta_i/\rho)^r$ are within $1/2$ of $1$. For these $r$ the terms of modulus $\rho^r$ contribute at least $\rho^r/2$ to the real part, and the remaining terms are smaller than $\rho^r/4$ once $r$ is large. So $\mathrm{Re} \sum_i \beta_i^r \ge \rho^r/4$ for infinitely many $r$, which contradicts the bound $1 + Cq^{mr}$ because $\rho > q^m$. Hence $|\alpha_i|^{2m} \le q^m$, that is $|\alpha_i|^2 \le q$, for every $i$. By (2) the number $q/\alpha_i$ is also one of the family, so $|q/\alpha_i|^2 \le q$, that is $|\alpha_i|^2 \ge q$.

**Step 3: Bombieri's function.** Let $k$ have $Q = q_0^2$ elements, where $q_0$ is a power of the characteristic. Let $E$ be a finite Galois extension of $k(x)$ with field of constants $k$ and genus $\gamma$, let $(\gamma+1)^2 < q_0$, and let $E$ have a place $P_0$ of degree $1$. Say that $\sigma \in \mathrm{Gal}(E/k(x))$ is a *Frobenius at* the place $P$ if $\sigma(y) \equiv y^Q \pmod P$ for every $y$ regular at $P$. Let $n(\sigma)$ be the sum of the degrees of the places at which $\sigma$ is a Frobenius. *Then*

$$
n(\sigma) \le Q + (2\gamma + 1)\, q_0 .
$$

Let $J$ be the set of $j \in \{0, \ldots, q_0 - 1\}$ for which there is a function $u_j$ with a pole of order exactly $j$ at $P_0$ and no other pole. When $j$ goes up by one, $l(jP_0)$ goes up by $1$ if $j \in J$ and does not change otherwise, so $|J| = l\bigl((q_0-1)P_0\bigr) \ge q_0 - \gamma$. Consider the $k$-linear map

$$
(y_j)_{j \in J} \longmapsto \sum_{j \in J} u_j^{q_0}\, \sigma(y_j), \qquad y_j \in L\bigl((q_0 + 2\gamma)P_0\bigr) .
$$

Its source has dimension at least $(q_0 - \gamma)(q_0 + \gamma + 1) = Q + q_0 - \gamma(\gamma+1)$. Its values lie in $L\bigl(q_0(q_0-1)P_0 + (q_0+2\gamma)\sigma(P_0)\bigr)$, a space of dimension $Q + \gamma + 1$. The source is larger, because $q_0 > (\gamma+1)^2$. So there are $y_j$, not all zero, with $\sum_j u_j^{q_0}\sigma(y_j) = 0$. Put

$$
f = \sum_{j \in J} u_j^{q_0}\, y_j^{Q} .
$$

- *$f$ is not zero.* The terms with $y_j \ne 0$ have orders $-q_0 j + Q\,\mathrm{ord}_{P_0}(y_j)$ at $P_0$. These are distinct, since the numbers $q_0 j$ are distinct and lie in $[0, Q)$.
- *$f$ has a zero of order at least $q_0$ at every place $P \ne P_0$ at which $\sigma$ is a Frobenius.* By the relation, $f = \sum_j u_j^{q_0}\bigl(y_j^Q - \sigma(y_j)\bigr)$. The $u_j$ and $y_j$ are regular at $P$, so $f$ vanishes at $P$. But $f = \bigl(\sum_j u_j y_j^{q_0}\bigr)^{q_0}$ is a $q_0$-th power, so the order of the zero is a multiple of $q_0$.
- *The only pole of $f$ is $P_0$,* of order at most $q_0(q_0 - 1) + Q(q_0 + 2\gamma)$.

Since $f$ has as many zeros as poles, counted with degree, the places $P \ne P_0$ at which $\sigma$ is a Frobenius have total degree at most $q_0 - 1 + q_0(q_0 + 2\gamma) = Q + (2\gamma+1)q_0 - 1$. The place $P_0$ adds at most $1$.

**Step 4: from the upper bound to a lower bound.** Keep $k$ and $E$ from Step 3, and let $F$ be a field with $k(x) \subseteq F \subseteq E$. Put $G = \mathrm{Gal}(E/k(x))$, $H = \mathrm{Gal}(E/F)$ and $d = [F : k(x)] = |G|/|H|$. Let $N(F)$ be the number of places of degree $1$ of $F$. *Then*

$$
N(F) \ge Q + 1 - (d-1)\bigl((2\gamma+1)q_0 - 1\bigr) .
$$

Count the pairs of an element of $G$ and a place at which it is a Frobenius, each with the degree of the place. Let $p$ be a place of $k(x)$ of degree $1$ and $P$ a place of $E$ over it, with ramification index $e$ and degree $f$. The Frobenius elements at $P$ form a coset of the inertia group, so there are $e$ of them, and they contribute $ef$. There are $|G|/(ef)$ places over $p$, so $p$ contributes $|G|$ in total, whether it ramifies or not. A place of $k(x)$ of degree greater than $1$ contributes nothing: an element of $G$ fixes $k(x)$, so a Frobenius at $P$ forces $y^Q = y$ on the residue field below. Since $k(x)$ has $Q + 1$ places of degree $1$, and the same count applies to $H$ and $F$,

$$
\sum_{\sigma \in G} n(\sigma) = |G|\,(Q+1), \qquad \sum_{\tau \in H} n(\tau) = |H|\, N(F) .
$$

Subtract, and bound each of the $|G| - |H|$ terms with $\sigma \notin H$ by $M = Q + (2\gamma+1)q_0$ from Step 3. This gives $|G|(Q+1) - |H|N(F) \le (|G| - |H|)M$. Dividing by $|H|$, $N(F) \ge d(Q+1) - (d-1)M$, which is the claim.

**Step 5: the end of the proof.** Let $F$ be the function field of $X$ over $\mathbb{F}_q$. Choose $x \in F$ with $F/\mathbb{F}_q(x)$ finite and separable, of degree $d$, and let $E$ be the Galois closure of $F$ over $\mathbb{F}_q(x)$. Its field of constants may be larger than $\mathbb{F}_q$; let $\gamma$ be its genus over that field. Choose $m \ge 1$ such that $\mathbb{F}_{q^{2m}}$ contains the residue field of some place of $E$, hence also the constants of $E$, and such that $(\gamma+1)^2 < q^m$.

For $r \ge 1$ extend the constants of $F$ and $E$ to $k_r = \mathbb{F}_{q^{2mr}}$, and call the new fields $F_r \subseteq E_r$. Then $E_r$ is Galois over $k_r(x)$, has field of constants $k_r$, has a place of degree $1$, and still has genus $\gamma$, because an extension of finite fields of constants does not change the genus. Also $[F_r : k_r(x)] = d$, and the places of degree $1$ of $F_r$ are the points of $X$ over $k_r$. Step 4 with $q_0 = q^{mr}$ gives

$$
N_{2mr} \ge q^{2mr} + 1 - (d-1)\bigl((2\gamma+1)q^{mr} - 1\bigr) \ge q^{2mr} - (d-1)(2\gamma+1)\,q^{mr} .
$$

The constant $(d-1)(2\gamma+1)$ does not depend on $r$, so Step 2 applies and proves (3).

For (4), the Cauchy--Schwarz inequality and (3) give $\bigl|\sum_i \alpha_i^r\bigr|^2 \le 2g \sum_i |\alpha_i|^{2r} = (2g)^2 q^r$, and by (1) the left side is $(N_r - q^r - 1)^2$.

**Step 6: Bring's curve.** Let $q$ be prime to $10$. The curve $\mathcal{B}$ consists of the points $z = [z_0 : \cdots : z_4]$ of $\mathbb{P}^4$ whose first three elementary symmetric functions $e_1, e_2, e_3$ vanish. So the $z_i$ are the roots of the polynomial $T^5 + e_4 T - e_5$.

*The curve is smooth.* On $\mathcal{B}$ the partial derivatives of $e_1, e_2, e_3$ with respect to $z_i$ are $1$, $-z_i$ and $z_i^2$, in every characteristic. By the Vandermonde determinant the three gradients are independent when the $z_i$ take at least three distinct values. If they took at most two, some value $a$ would be a root of $T^5 + e_4T - e_5$ of multiplicity at least $3$. The second derivative $20T^3$ would vanish at $a$, so $a = 0$, then $e_4 = e_5 = 0$, and all $z_i$ would be zero.

*The genus is $4$.* Extending the constants, which changes neither the genus nor the smoothness, one may assume that $\mathbb{F}_q$ contains a primitive fifth root of unity $\zeta$. Put $u_j = \sum_i \zeta^{ij} z_i$. Then $e_1 = u_0$, and on $u_0 = 0$ the functions $e_2$ and $e_3$ are, up to the units $-1/5$ and $1/25$,

$$
u_1u_4 + u_2u_3 \qquad\text{and}\qquad u_1^2u_3 + u_2^2u_1 + u_3^2u_4 + u_4^2u_2 .
$$

Setting $u_1 = 0$, or $u_2 = 0$, in these two equations leaves only finitely many points. Elsewhere put $s = u_2/u_1$ and $w = u_3u_1/u_2^2$. The first equation gives $u_4/u_1 = -s^3w$, and the second becomes

$$
s^5\, w^2 (w - 1) = w + 1 .
$$

So the function field of $\mathcal{B}$ is obtained from the field of rational functions in $w$ by adjoining a fifth root of $(w+1)/\bigl(w^2(w-1)\bigr)$. This function has orders $1, -2, -1, 2$ at $w = -1, 0, 1, \infty$ and order $0$ elsewhere. The orders are prime to $5$, over every extension of the constants, so the extension has degree $5$ and $\mathcal{B}$ is geometrically irreducible. The four places are totally ramified, and tamely, because $q$ is prime to $5$; no other place ramifies. The Riemann--Hurwitz formula gives $2g - 2 = 5 \cdot (-2) + 4 \cdot 4 = 6$, so $g = 4$, and (3) is the asserted equality for the $2g = 8$ eigenvalues. $\square$
