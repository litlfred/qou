*Let $\mathbf{G}$ be a [gauge action groupoid](#def:gauge-action-groupoid) of topological states equipped with an orbit-invariant primary weight $Q \colon \mathrm{Ob}(\mathbf{G}) \to \mathbb{Q}$ and the integer [writhe character](#def:writhe-character) $w \colon \mathrm{Ob}(\mathbf{G}) \to \mathbb{Z}$. There exist orbit-invariant functions $I_3, Y \colon \mathrm{Ob}(\mathbf{G}) \to \mathbb{Q}$—an adjoint Cartan weight $I_3$ and a **balanced Levi grading** $Y$, constant along morphisms of $\mathbf{G}$—satisfying the additive split*

$$
  Q(X) \;=\; I_3(X) + \tfrac{1}{2}\,Y(X)
  \qquad \bigl(X \in \mathrm{Ob}(\mathbf{G})\bigr)
$$

*such that $Y$ does **not** factor through $w$ ($\neg \exists f \colon \mathbb{Z} \to \mathbb{Q},\; \forall X,\; Y(X) = f(w(X))$).*

By the proved fibre-factorization criterion ($Y$ factors through $w$ if and only if $w(X) = w(X') \implies Y(X) = Y(X')$), the non-factorization clause is equivalent to the existence of a **writhe-degenerate pair** of states $X, X'$ with $w(X) = w(X')$ and $Y(X) \neq Y(X')$: the state groupoid must carry at least one independent $\mathrm{U}(1)$-type orbit invariant beyond the writhe character. (When $I_3$ is left unconstrained, setting $I_3 := Q - \tfrac{1}{2} Y$ satisfies the minimal class whenever two distinct $\mathbf{G}$-orbits share a writhe value, so substantive instantiations require pinning $I_3$ independently and matching a target split-bundle $\mathbb{Z}_6$ weight spectrum without fitted parameters \cite{bilson-thompson2005, finkelstein2008, baez-huerta2010, todorov2018}, for example against a [per-strand framing datum](#def:per-strand-framing-datum).)
