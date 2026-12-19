Let $(\mathbf{C}, A, \tau)$ be a quantum observable universe ([Definition](#def:quantum-observable-universe)) with aether deformation parameter $q$ ([Definition](#def:aether-parameter)), categorical action $\mathfrak{S}_q$ ([Definition](#def:categorical-action)), and $q$-Hodge star $\star_q$ ([Definition](#def:q-hodge-star)).

Let $\varrho \colon S^1 \to \tau(A)$ be a smooth closed curve (a knot embedding) and let $\mathfrak{m}(\varrho)$ denote the categorical mass ([Definition](#def:mass-identity)).

Define the *categorical Möbius energy* by

$$
  E_{\mathrm{cat}}(\varrho)
  = 
  \int_A \!\circ \mathrm{tr}_A \!\iint_{S^1 \times S^1 \setminus \mathrm{diag}}
  \!\!\Bigl(
    \Delta(\varrho(s)) \otimes \Delta(\varrho(t))
  \Bigr)
  \star_q
  \Bigl\lVert
    \frac{d\varrho}{ds} \wedge_q \frac{d\varrho}{dt}
  \Bigr\rVert
  ds dt,
$$

where $\Delta$ is the Hopf comultiplication, $\int_A$ is the Frobenius form ([Remark](#rem:frobenius-simplification)), and the integration excludes the diagonal $\mathrm{diag} \subset S^1 \times S^1$.

Assume the two kernel reductions of [the Frobenius--Hopf kernel lemma](#lem:mobius-energy-frobenius-kernel) (the Hodge-star reduction and the Killing-form reduction), and the following three hypotheses on the classical limit:

- **(R) Regularisation.** As $q \to 1$, the antipode self-pairing $\int_A\bigl(\varrho(s)^* \cdot S(\varrho(s))\bigr)$ contributes $-1/D(\varrho(s), \varrho(t))^2$ to the two-point integrand, up to terms whose integral over $S^1 \times S^1$ does not depend on $\varrho$; here $D$ is the arc-length distance defined below.
- **(N) Normalisation.** At $q = 1$ the trace normalisation and the line-element factor $\lVert d\varrho/ds \wedge_q d\varrho/dt \rVert$ together contribute $\tfrac14 \lvert \varrho'(s) \rvert \lvert \varrho'(t) \rvert$. The wedge factor alone is not $\lvert \varrho'(s) \rvert \lvert \varrho'(t) \rvert$, so this is a separate hypothesis.
- **(L) Limit under the integral.** As $q \to 1$, $E_{\mathrm{cat}}(\varrho)$ tends to the double integral over $S^1 \times S^1$ of the limiting two-point integrand, that is, the limit $q \to 1$ may be taken under the integral.

Under these hypotheses, in the :refterm[classical limit]{#classical-limit-functor} $q \to 1$, the categorical Möbius energy recovers the classical Möbius energy up to a topological normalization:

$$
  \lim_{q \to 1} E_{\mathrm{cat}}(\varrho)
  = 
  \frac{1}{4} E(\varrho)
  +  \text{const}.
$$

The additive constant is not determined by the construction. Shifting
$E_{\mathrm{cat}}$ by any real $a$ shifts $\text{const}$ by $a$ while
preserving both the Möbius invariance of $E_{\mathrm{cat}}$ and the relation
itself, so every real value of $\text{const}$ is realised and no single value
holds across instances. Reading $\text{const}$ as a topological
normalisation, a quantity determined by the knot type of $\varrho$ alone,
requires further structure fixing the additive zero of $E_{\mathrm{cat}}$,
which the definition above does not supply. What is established here is the
*shape* of the classical limit: the categorical energy is an affine function of
the classical Möbius energy with slope $1/4$.

Here $E(\varrho)$ is the classical Möbius energy

$$
  E(\varrho)
  = 
  \iint_{S^1 \times S^1}
  \Bigl(
    \frac{1}{\lvert \varrho(s) - \varrho(t) \rvert^2}
    - 
    \frac{1}{D(\varrho(s), \varrho(t))^2}
  \Bigr)
  \lvert \varrho'(s) \rvert  \lvert \varrho'(t) \rvert
  ds dt,
$$

where $D(\varrho(s), \varrho(t))$ denotes the intrinsic arc-length distance along $\varrho$.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs—real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the aether deformation parameter $q_0$. Any generic categorical/$q$-deformation identities it relies upon remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
