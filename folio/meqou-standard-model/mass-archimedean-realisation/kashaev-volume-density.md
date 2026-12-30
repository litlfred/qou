> **Superseded.** The scalar :refterm[aether]{#meqou-annexes:aether} density $\rho_q = 1/\hbar_q^2$ used below is the structurally-wrong leading-order ansatz; the operator-valued form supersedes it ([`mass-endomorphism-tower`](mass-endomorphism-tower.md)).

The [vacuum volume scale](#def:vacuum-volume-scale) $\mathfrak{v}_q(K) = \mathrm{Vol}(K)/\hbar_q^2$ is a volume $\times$ density product.

**Aether density $\rho_q$**

*Define the **aether density** to be the inverse squared quantum Planck constant:*

$$
  \rho_q
  \;:=\;
  \frac{1}{\hbar_q^{2}}
  \;=\;
  \frac{q^{2}}{(q-1)^{2}}.
$$

It depends on $q$ alone, and the volume on the knot alone.

**The Kashaev bridge**

The [Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture) bridges the archimedean continuous volume and the algebraic discrete Markov trace: it identifies the continuous hyperbolic volume $\mathrm{Vol}(K)$ with the Kashaev limit $2\pi \lim_{N \to \infty} \log\lvert J_{N}(K;\,e^{2\pi i/N})\rvert / N$, an asymptotic limit of colored Markov traces evaluated within the Hecke algebra.

**Inverting the ontology**

The QOU framework reverses the classical priority: the discrete trace is fundamental, while the continuous volume is emergent. The colored Jones polynomials are finite algebraic evaluations of Markov traces. The hyperbolic volume describes the asymptotic scaling of these exact categorical evaluations. The macroscopic continuum shadow emerges from the accumulated algebraic drag of discrete crossing resolutions.

**Consequences for the vacuum volume scale**

If the volume conjecture holds for $K$, substituting it gives

$$
  \mathfrak{v}_q(K)
  \;=\;
  \rho_{q}\;\cdot\;
  \Bigl[
    2\pi\,\lim_{N \to \infty}
    \frac{\log\lvert J_{N}(K;\,e^{2\pi i/N})\rvert}{N}
  \Bigr].
$$

Every constituent of the bracket is a Hecke trace evaluated at a root of unity, and the volume is their limit. The vacuum volume scale is not a mass: the mass of the knot is a single trace at generic $q$, and [the two differ](#prop:vacuum-volume-scale-not-mass).
