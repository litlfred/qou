Let $(X_n)_{n \ge 0}$ be sets with maps $\pi_n \colon X_{n+1} \to X_n$, let $B$ be a set with an element $0$, and let $\kappa_n \colon X_n \to B$ be maps such that $\kappa_n(x) = 0$ exactly when $x$ lies in the image of $\pi_n$. An element $y$ of $X_{n+1}$ with $\pi_n(y) = x$ is a *lift* of $x$. Let $v \in X_0$. Say that $v$ *lifts through the tower* if there is a sequence $v_0 = v, v_1, v_2, \dots$ in which every $v_{n+1}$ is a lift of $v_n$.

1. *(Criterion.)* $v$ lifts through the tower if and only if there is such a sequence with $\kappa_n(v_n) = 0$ for all $n$.
2. *(Independence of the choice.)* Suppose that, for every $n$, $\kappa_n$ takes one value $k_n$ on all elements of $X_n$ over $v$. Then $v$ lifts through the tower if and only if $k_n = 0$ for all $n$.
3. *(The choice matters.)* The hypothesis of item 2 can fail. There is a tower of central extensions of groups by $\mathbb{Z}/2$, and a homomorphism that lifts through the tower, with a lift to level $1$ that does not lift to level $2$.
4. *(Finite levels.)* Suppose that every element has only finitely many lifts. If $v$ has a lift to every finite level, then $v$ lifts through the tower.
5. *(The hypothesis of item 4 is needed.)* There is a tower with an element that has a lift to every finite level and does not lift through the tower.

For the objects of a tower of gerbes, up to isomorphism, $\kappa_n$ is the [obstruction class](#prop:yekutieli-lifting), and the lifts of a given object are permuted transitively by $H^1(\mathcal{S}, \mathcal{B})$. So item 4 applies when this group is finite.
