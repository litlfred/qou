**Brane tower and regularity**

Let $\{A_n\}_{n \geq 0}$ be the [recursive brane tower](#def:recursive-brane-tower) with jet prolongations $A_n \hookrightarrow A_{n+1}$. The tower does not supply central extensions ([tangent torsor lifting](#prop:tangent-torsor-lifting)); assume given, as further data, a sequence of central extensions of gerbes whose objects of level $n$ represent velocity fields at level $A_n$,
$$
  1 \to \mathcal{B}
  \to \mathfrak{G}_{n+1}
  \to \mathfrak{G}_n
  \to 1,
$$
each with obstruction class $\kappa_n \in H^2(\mathcal{S}, \mathcal{B})$ ([quantum characteristic classes](#def:quantum-characteristic-classes)).

A velocity field $v$ on the state bundle $\mathcal{S}$ is **smooth through the tower** if it lifts through the entire tower, that is, if it admits a compatible representative at every level $A_n$. The **obstruction level** of $v$ is
$$
  n^*(v) = \min\{\, n \geq 0 : \kappa_n(v) \neq 0 \,\},
$$
with $n^*(v) = \infty$ when no such $n$ exists. By [quantum lifting](#prop:yekutieli-lifting), applied level by level, $v$ is smooth through the tower exactly when $\kappa_n(v) = 0$ for all $n \geq 0$, that is, when $n^*(v) = \infty$:
$$
  v \text{ smooth through the tower}
  \quad\Longleftrightarrow\quad
  \kappa_n(v) = 0 \ \ \forall n \geq 0.
$$
