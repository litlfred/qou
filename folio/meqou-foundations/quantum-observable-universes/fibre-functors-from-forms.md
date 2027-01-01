Let $R$ be a commutative ring and $\delta \in R$. Let $\mathcal{T}_\delta$ be the Temperley–Lieb category over $R$ with loop value $\delta$: its objects are the numbers of strands, its maps are the linear combinations of planar diagrams of non-crossing arcs, and each closed loop in a composition is replaced by $\delta$. Let $V$ be one strand, $\cap \colon V \otimes V \to \emptystrand$ the cap and $\cup \colon \emptystrand \to V \otimes V$ the cup.

1. *Every invertible form gives a functor.* Let $E \in \mathrm{GL}_n(R)$ with $n \ge 1$ and $\operatorname{Tr}(E^{-1}E^{\mathsf T}) = \delta$. Then there is an $R$-linear monoidal functor $F_E$ from $\mathcal{T}_\delta$ to the $R$-modules with $F_E(V) = R^n$ and
$$
  F_E(\cap)(e_a \otimes e_b) = E_{ab}, \qquad F_E(\cup)(1) = \sum_{a,b} (E^{-1})_{ab}\, e_a \otimes e_b .
$$
2. *Every rank $n \ge 3$ occurs,* for every $R$ and every $\delta$.
3. *Every rank $n \ge 2$ occurs, with a faithful functor,* if the equation $q^2 + (\delta - n + 2)\,q + 1 = 0$ has a solution in $R$. This is so for every $\delta$ over the complex numbers. Over the real numbers it is so if $\delta \le n - 4$, in particular for $\delta = -(q + q^{-1})$ with $q > 0$ and all $n \ge 2$.
4. *A unitary functor has small rank.* Let $R = \mathbb{C}$, and let $F_E(\cup)$ be a multiple of the adjoint of $F_E(\cap)$ for the standard inner products. Then $n \le |\delta|$. The bound holds for every $R$-linear monoidal functor $F$ with $F(V) = \mathbb{C}^n$ and this property, because the values of $F$ on the cap and the cup are an invertible form and its inverse.

So the rank of the fibre is not determined by the category $\mathcal{T}_\delta$. Over an algebraically closed field Bichon \cite{bichon2003} also classifies these functors: up to isomorphism they correspond to the forms $E$ up to linear congruence ($\mathrm{GL}$-equivalence).
