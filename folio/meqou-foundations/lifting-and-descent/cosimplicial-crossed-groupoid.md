Let $R$ be a commutative ring. Let $\mathcal{S}$ be the category of all $R$-algebras, or the category of commutative ones. For $S$ in $\mathcal{S}$ write $S[\epsilon_1, \dots, \epsilon_n]$ for $S$ with $n$ central elements adjoined, each of square zero.

A gerbe on a cover is given as follows \cite[Def. 1.2, 1.4, 1.5]{yekutieli2014-descent}. There is a functor $\mathcal{G}$ from $\mathcal{S}$ to crossed groupoids: over an overlap with functions $S$, the crossed groupoid $\mathcal{G}(S)$ has the local objects, the $1$-morphisms between them, and at each object a group of $2$-morphisms, with a feedback $D$ and a twisting $\mathrm{Ad}$. The functions on the overlaps of the cover form a cosimplicial object $K$ of $\mathcal{S}$. The gerbe is a descent datum $(x, g, a)$: an object $x$ over the cover, a $1$-morphism $g \colon x_{(0)} \to x_{(1)}$ over the double overlaps and a $2$-morphism $a$ over the triple overlaps, with

$$
  g_{02}^{-1} \circ g_{12} \circ g_{01} = D(a),
  \qquad
  a_{013}^{-1}\, a_{023}\, a_{012} = \mathrm{Ad}(g_{01}^{-1})(a_{123}).
$$

For $n \ge 0$ let $\mathcal{G}_n(S) = \mathcal{G}(S[\epsilon_1, \dots, \epsilon_n])$, so that $\mathcal{G}_0 = \mathcal{G}$. Then:

1. *Structure maps.* The assignment $[n] \mapsto \mathcal{G}_{n+1}$ satisfies the [cosimplicial identities](#def:ccg-cosimplicial-identities). The coface $\delta^i \colon \mathcal{G}_{n+1} \to \mathcal{G}_{n+2}$, $0 \le i \le n+1$, inserts a new direction at place $i$ with tangent vector zero. The codegeneracy $\sigma^j \colon \mathcal{G}_{n+2} \to \mathcal{G}_{n+1}$, $0 \le j \le n$, adds the tangent vectors at the places $j$ and $j+1$. The inclusion $S \to S[\epsilon]$ gives a coaugmentation $\mathcal{G}_0 \to \mathcal{G}_1$. All these maps are morphisms of crossed groupoids: they respect composition, the feedback and the twisting.
2. *Every gerbe lifts.* Every descent datum $d$ for $\mathcal{G}_0$ has descent data $d_n$ for $\mathcal{G}_{n+1}$, $n \ge 0$, such that the coaugmentation carries $d$ to $d_0$, every $\delta^i$ carries $d_n$ to $d_{n+1}$, and every $\sigma^j$ carries $d_{n+1}$ to $d_n$.
3. *The strict lift is unique.* If descent data $d_n$ for $\mathcal{G}_{n+1}$, $n \ge 0$, satisfy $\delta^i(d_n) = d_{n+1}$ for all $0 \le i \le n+1$, then there is exactly one descent datum for $\mathcal{G}_0$ whose images are the $d_n$.

**The brane tower.** Let $A$ be a commutative Hopf algebra and $G = \operatorname{Spec} A$. Then $G(S[\epsilon_1, \dots, \epsilon_n])$ is the group of points of $T^n G$ over $S$, and item 1 is the [cosimplicial group of iterated tangent groups](#prop:tangent-cosimplicial-group), with the order of the directions reversed. So for a [recursive brane tower](#def:recursive-brane-tower) the gerbes $\mathfrak{G}_n$ with $1$-morphisms in $T^n G$ form a cosimplicial crossed groupoid. In the [lifting triples](#def:yekutieli-triple) one takes at level $n+1$ the image of level $n$, and the $2$-morphism $a^{(n)}_{ij}$ that compares the two levels is the identity.

**Quantum structure groups.** Nothing above asks the structure group to have a commutative algebra of functions. Let $A$ be any $R$-algebra, for example $\mathcal{O}_q(\mathrm{SU}(2))$, and let $S$ be commutative. The units of $A \otimes S$, with the units of $S$ as [central scalars](#lem:ccg-crossed-module-structure), form a crossed module that is functorial in $S$. So gerbes with this structure group lift too, and here the twisting is trivial. The recursive brane tower is defined only for commutative $A$. For other $A$ the level $\mathcal{G}_n$ takes its place.

**What the levels do not add.** By item 3 the strictly compatible lift is the constant one, in which every tangent direction is zero. Families that are compatible only up to $2$-morphisms are not classified here.
