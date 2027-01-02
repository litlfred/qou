On the :refterm[thermal circle]{#meqou-foundations:reeb-thermal-circle} the Haar state of $\mathcal{O}_q(\mathrm{SU}(2))$ is [reflection positive](#meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity). That circle carries Euclidean time only. Space is added here as a set of sites, with the quantum group at each of them.

Let $K$ be a linearly ordered commutative ring in which products of positive elements are positive, let $q \in K^\times$ with $q^n - 1$ a unit for every $n \ge 1$, and let $A = \mathcal{O}_q(\mathrm{SU}(2))$ over $K$ with its star, its Haar state $h$ and its Reeb flow $\varphi_u$. Let $Z$ be a set of *sites* with weights $\nu_z \ge 0$ in $K$. An *insertion* $(u, f)$ is a unit $u \in K^\times$ with a map $f : Z \to A$ that is zero outside a finite set: the observable $f(z)$ is put at the site $z$ and at the point $u$ of the circle. The *connected function* of a non-empty word of insertions is the thermal function of the quantum group at one site, summed over the sites:
$$
  \bigl\langle (u_1, f_1)\cdots(u_n, f_n) \bigr\rangle_c \;=\; \sum_{z \in Z} \nu_z\, h\bigl(\varphi_{u_1}(f_1(z)) \cdots \varphi_{u_n}(f_n(z))\bigr).
$$

The *correlation functions* $S$ of the field are built from the connected ones. For a word $l$ let
$$
  S(l) \;=\; \sum_{\pi}\; \prod_{B \in \pi}\, \langle l_B \rangle_c ,
$$
the sum over all partitions $\pi$ of the positions in $l$ into non-empty blocks, where $l_B$ is the word of the letters at the positions in $B$, in the order of $l$. For the empty word $S = 1$.

*The functions $S$ have these properties.*

1. ***Reflection positivity.*** *With $\Theta$ the reflection of words, $(u, f) \mapsto (u^{-1}, f^*)$ in reverse order,* $\sum_{i,j} c_i c_j\, S(\Theta(l_i)\, l_j) \ge 0$ *for all words $l_i$ and all $c_i \in K$.*
2. ***The circle closes.*** *$S\bigl((u, f)\, l\bigr) = S\bigl(l\, (q^{-2}u, f)\bigr)$: an insertion taken once round the thermal circle passes from the front of the word to its end.*
3. ***Invariance.*** *$S$ does not change when all $u_i$ are multiplied by one unit, nor when the sites are permuted by a bijection that keeps the weights.*
4. ***Independence.*** *If no insertion of $l$ shares a site with an insertion of $l'$, then $S(l\,l') = S(l)\,S(l')$.*

For $K = \mathbb{R}$, $q > 1$ and insertions at distinct points $q^{-2} < u \le 1$ of the circle, the word is read in time order, that is with decreasing $u$. Items 2 and 3 then say that the functions are well defined on the circle and invariant under its rotations.

**What the field takes from the quantum group.** All of its thermal functions, and so its product: the connected function of $\beta$, $\gamma$ and $\beta\gamma$ at one site is $\nu_z\, h(\beta\gamma\beta\gamma) = \nu_z\, q^2\, h\bigl((\gamma^*\gamma)^2\bigr)$, which is positive when $\nu_z > 0$. In a Gaussian field all connected functions of three insertions vanish, so this field is not Gaussian.

**What it does not contain.** By item 4 nothing passes from one site to another. The field has a time evolution at each site and no propagation in space.

Over $\mathbb{C}$ the formula for $S$, its positivity and its thermal property are known for every von Neumann algebra with a normal faithful semifinite weight, on suitable elements, under the name *Poissonization* \cite{chen-junge2023}. The proof here is over an ordered ring, and it divides only by the $q^n - 1$.
