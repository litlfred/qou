Let $W$ be an object of a monoidal category $\mathbf{C}$ and let $W'$ be a two-sided dual of $W$, with cups and caps

$$
  \eta \colon \emptystrand \to W \otimes W', \quad \epsilon \colon W' \otimes W \to \emptystrand, \qquad
  \eta' \colon \emptystrand \to W' \otimes W, \quad \epsilon' \colon W \otimes W' \to \emptystrand.
$$

The *closed trace* of an endomorphism $f$ of $W$ is $\operatorname{tr}(f) = \epsilon' \circ (f \otimes 1) \circ \eta \in \mathrm{End}(\emptystrand)$. Its *name* is the morphism $\ulcorner f \urcorner = (f \otimes 1) \circ \eta \colon \emptystrand \to W \otimes W'$.

**Statement**

*Put $A = W \otimes W'$.*

1. *With the product $1 \otimes \epsilon \otimes 1$, the unit $\eta$, the coproduct $1 \otimes \eta' \otimes 1$ and the counit $\epsilon'$, the object $A$ is a Frobenius algebra. The map $f \mapsto \ulcorner f \urcorner$ is a bijection from $\mathrm{End}(W)$ to $\mathrm{Hom}(\emptystrand, A)$, and $\ulcorner f \urcorner \cdot \ulcorner g \urcorner = \ulcorner f \circ g \urcorner$.*
2. *For the integral $\int_A = \epsilon'$ the [mass integrand](#def:mass-identity) is the identity of $A$, and the mass of a cycle is the closed trace of the endomorphism it names:*
$$
  \mathfrak{m}(\ulcorner f \urcorner) = \operatorname{tr}(f).
$$
3. *Every morphism $A \to \emptystrand$ is $\epsilon'_g = \epsilon' \circ (g \otimes 1)$ for exactly one $g \in \mathrm{End}(W)$, and $\epsilon'_g(\ulcorner f \urcorner) = \operatorname{tr}(g \circ f)$. The pairing $(x, y) \mapsto \epsilon'_g(x \cdot y)$ is perfect, that is, the cap of a duality of $A$ with itself, if and only if $g$ is an isomorphism.*

*Now let $\mathbf{C}$ be linear over a commutative ring $R$, with a tensor product that is $R$-bilinear on morphisms. Let $V$ have a two-sided dual $V'$, let $\epsilon'_V$ be its cap $V \otimes V' \to \emptystrand$, and let $\operatorname{tr}(1_V) = d \cdot 1$ with $d \in R$. For each $n \geq 0$ take $W = V^{\otimes n}$ with the dual $W' = V'^{\otimes n}$, whose cups and caps are nested, the last strand of $W$ being paired with the first factor of $W'$. Take a morphism $\lambda_n \colon W \otimes W' \to \emptystrand$ such that $\lambda_n(\ulcorner 1 \urcorner) = 1$, and such that $\lambda_{n+1}$ closes the last strand by a morphism $\kappa_n \colon V \otimes V' \to \emptystrand$ and then the first $n$ strands by $\lambda_n$.*

4. *If every endomorphism of $V$ is a scalar $c \cdot 1$ with $c \in R$, then every morphism $V \otimes V' \to \emptystrand$ is a scalar multiple of $\epsilon'_V$. If every $\kappa_n$ is a scalar multiple of $\epsilon'_V$, then for every $n$ and every endomorphism $f$ of $V^{\otimes n}$, $d^{\,n}\, \lambda_n(\ulcorner f \urcorner) = \operatorname{tr}(f)$.*

The Frobenius algebra in item 1 is that of Michael Müger's Lemma 3.4 \cite{mueger2003}, stated there for two-sided duals in a 2-category. Items 2 and 3 say what the integral measures: the counit $\epsilon'$ closes the strands of $W$, and any other integral closes them with an endomorphism $g$ inserted. Item 4 says that, when $V$ has only scalar endomorphisms, nothing can be inserted once the integrals on different numbers of strands have to agree. On $V^{\otimes n}$ the normalised integral is then the closed trace divided by $d^{\,n}$, whenever $d$ is a unit.
