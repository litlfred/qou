**Brane tower and regularity**

Let $\{A_n\}_{n \geq 0}$ be the [recursive brane tower](#def:recursive-brane-tower) with jet prolongations $A_n \hookrightarrow A_{n+1}$. The tower does not supply central extensions ([tangent torsor lifting](#prop:tangent-torsor-lifting)); assume given, as further data, a sequence of central extensions of gerbes whose objects of level $n$ represent velocity fields at level $A_n$,
$$
  1 \to \mathcal{B}
  \to \mathfrak{G}_{n+1}
  \to \mathfrak{G}_n
  \to 1,
$$
so that every object $x$ of level $n$ has an obstruction class $\kappa_n(x) \in H^2(\mathcal{S}, \mathcal{B})$ ([quantum characteristic classes](#def:quantum-characteristic-classes)). By [quantum lifting](#prop:yekutieli-lifting), $\kappa_n(x) = 0$ exactly when $x$ lifts to an object of level $n+1$.

A velocity field $v$ on the state bundle $\mathcal{S}$, that is, an object of level $0$, is **smooth through the tower** if there is a compatible sequence $v = v_0, v_1, v_2, \dots$ in which $v_{n+1}$ is a lift of $v_n$ for every $n$. The **obstruction level** of $v$ is
$$
  n^*(v) = \min\{\, n \geq 0 : v \text{ has no lift to level } n+1 \,\},
$$
with $n^*(v) = \infty$ when no such $n$ exists.

The class $\kappa_n(v_n)$ is a function of $v_n$, that is, of $v$ and of the lifts chosen at the levels $1, \dots, n$. It can vanish for one choice and not for another. [Lifting through a tower](#prop:tower-lifting-obstruction) says when the classes decide smoothness, and when $n^*(v) = \infty$ implies it.
