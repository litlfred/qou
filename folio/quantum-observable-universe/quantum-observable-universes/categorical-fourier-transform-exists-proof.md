**Proof sketch.** The argument produces $\mathcal{F}$ as a Wick rotation of the categorical Laplace transform, which is a different construction from the Peter--Weyl one in the statement, and it does not verify the defining property $\mathcal{F}(f \ast_q g) = \mathcal{F}(f)\cdot\mathcal{F}(g)$; what is missing is a proof that the transform diagonalises the $q$-convolution on each irreducible component, together with an identification of the Laplace-based $\mathcal{F}$ with the Peter--Weyl one.

By [existence of the categorical Laplace transform](#prop:categorical-laplace-exists)
under the substitution $s \mapsto -i\xi$, the grouplike
$\exp_q(i\xi\cdot)$ exists for every categorical spectrum value
$\xi \in \mathrm{Hom}_{\mathbf{C}}(\mathbf{1}, A^\vee)$, and pairing
against the Markov trace yields a well-defined :refterm[monoidal functor]{#monoidal-functor} defining the :refterm[categorical Fourier transform]{#categorical-fourier}.
Equivalently, $\mathcal{F}[f](\xi) = \mathcal{L}[f](-i\xi)$ (Wick
rotation) inherits existence directly from $\mathcal{L}$.
