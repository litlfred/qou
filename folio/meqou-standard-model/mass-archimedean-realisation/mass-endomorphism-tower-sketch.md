**Derivation sketch.** The Hecke mass element $\Phi_{\mathrm{mass}}(\beta) \in H_n(R, q)$
([Hecke mass element](#def:hecke-mass-element)) decomposes via the
:refterm[descent projection]{#meqou-foundations:descent-involution} into descended and transient contributions.  The
transient trace localises to blow-up centres $p$ in the :refterm[brane]{#meqou-annexes:brane} tower
([localisation of the transient trace](#meqou-geometry-and-mass:lem:topological-mass-cat-transient)); integrating the
$q$-deformed expansion flow $\ln_q(1+t)/t$ along the radial
coordinate of the Briggs--Klein chart
([Briggs--Klein chart](#meqou-geometry-and-mass:def:briggs-klein-chart)) over each resolved
defect $E_i \cong \mathbb{P}^1(\mathbb{C})$ yields the symmetric
q-dilogarithm:

$$
  \int_0^{V} \frac{\ln_q(1+t)}{t}\,dt
  \;=\; -\mathrm{Li}_2^q(-V),
  \qquad
  \mathrm{Li}_2^q(z) := \sum_{n \geq 1} \frac{z^n}{n \cdot [n]_q},
$$

*where $[n]_q = (q^n - q^{-n})/(q - q^{-1})$ is the symmetric
q-integer.*

*Subproof.*  The q-deformed natural log has Taylor series
$\ln_q(1-z) = -\sum_{n\geq 1} z^n/[n]_q$ (\[definition of q-log]).
Termwise differentiation of $\mathrm{Li}_2^q$ gives\*

$$
  \frac{d}{dz}\mathrm{Li}_2^q(z)
  = \sum_{n \geq 1} \frac{z^{n-1}}{[n]_q}
  = -\frac{\ln_q(1-z)}{z}.
$$

*Integrating from $0$ to $z$ (with $\mathrm{Li}_2^q(0) = 0$):
$\mathrm{Li}_2^q(z) = -\int_0^z (\ln_q(1-u)/u)\,du$.  Substituting
$u = -t$, $z = -V$:*

$$
  \mathrm{Li}_2^q(-V)
  = -\int_0^{-V}\!\frac{\ln_q(1-u)}{u}du
  = -\int_0^{V}\!\frac{\ln_q(1+t)}{t}dt
$$

*so $\int_0^V (\ln_q(1+t)/t)\,dt = -\mathrm{Li}_2^q(-V)$.  $\square_{\text{sub}}$*

*The integral is not the compact quantum dilogarithm
$\Phi_q(V) = \prod_{k\geq 1}(1 - q^{-k}V)^{-1}$, whose logarithm uses
asymmetric q-integers $(q^n - 1)$.  Both $\mathrm{Li}_2^q$ and
$\log\Phi_q$ are q-deformations of the classical dilogarithm, but they
use different q-integer conventions; the Hecke setting requires the
symmetric form $[n]_q$, so $\mathrm{Li}_2^q$ is the correct
identification.*

The formula attaches a blow-up centre to each non-empty subset
$S \subseteq \{0,\dots,n-2\}$ of generators, with spectral coordinate
$\prod_{i\in S}\hat{V}_i$ and weight $z^{|S|}$, and keeps the subsets of
size one and two. This is a choice of the model:

- *Pairs.* For $i < j$, $\mathrm{tr}_M(\sigma_i\sigma_j) = z^2$. When
  $|i-j| \geq 2$ the two generators commute and there is one element
  $\sigma_i\sigma_j$. When $j = i+1$ there are two distinct elements
  $\sigma_i\sigma_{i+1}$ and $\sigma_{i+1}\sigma_i$, each of trace $z^2$;
  the model counts them as one centre, because their spectral coordinates agree.
- *Triples and larger subsets.* The elements they give, such as
  $\sigma_0\sigma_1\sigma_2$, belong to the standard basis of $H_n(R, q)$ and
  are linearly independent of the shorter ones. The model leaves them out. They would be
  accounted for at level $n+1$ if the pentagon identity of the quantum
  dilogarithm absorbed them, as proposed in the
  [jet-tower reformulation](#rem:mass-endomorphism-jet-tower); that is not proved.

Only the integral identity is proved. The evaluation of $\mathfrak{m}(\varrho)$ additionally needs three things: that the transient part splits over the blow-up centres, which is hypothesis (K) of [the localisation lemma](#meqou-geometry-and-mass:lem:topological-mass-cat-transient); that the mass of $\varrho$ is the value of this trace, which [fails for some cycles](#meqou-geometry-and-mass:prop:topological-mass); and a proof that generator subsets of size at least $3$ contribute nothing at level $n$. The formula is at best conditional on all three.
