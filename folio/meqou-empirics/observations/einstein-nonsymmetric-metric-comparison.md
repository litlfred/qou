Einstein's non-symmetric field theory \cite{einstein1925, einstein1946, einstein1955}, pursued in parallel by Schrödinger \cite{schrodinger1950}, sought to unify gravitation and electromagnetism by discarding the symmetry of the metric:

$$
  g_{\mu\nu}
  \;=\;
  g_{(\mu\nu)} + g_{[\mu\nu]},
$$

with the symmetric part $g_{(\mu\nu)}$ carrying gravitation and the antisymmetric part $g_{[\mu\nu]}$ intended to carry the Maxwell field. The programme did not succeed: $g_{[\mu\nu]}$ never reproduced Maxwell's equations, and the geometric nonsymmetric theories of this type, Einstein's included, violate ghost-freedom or degree-of-freedom continuity in the antisymmetric sector \cite{damour1993}; its modern descendant is Moffat's nonsymmetric gravitational theory \cite{moffat1995}.

**Position of the QOU construction.**
The QOU :refterm[aether]{#meqou-annexes:aether} carries a symmetric–antisymmetric decomposition with the same force assignment Einstein sought, but the decomposition is not carried by a metric. It is the eigenvalue decomposition of the braiding.

By the [Hecke relation](#meqou-foundations:ex:braid-group-su2), the braiding $c_{V,V}$ splits $V \otimes V$ into $\mathrm{Sym}^2_q(V) \oplus \Lambda^2_q(V)$ and acts on the two summands by the scalars $q$ and $-q^{-1}$. Writing $\lambda = \ln q$, the two [crossing energy](#meqou-standard-model:def:crossing-energy) weights resolve as

$$
  q = \cosh\lambda + \sinh\lambda,
  \qquad -q^{-1} = -\cosh\lambda + \sinh\lambda.
$$

Reversing a crossing negates its $\cosh$ part and leaves its $\sinh$ part unchanged. For a composite carrying $p$ positive and $m$ negative crossings the [decomposition](#meqou-standard-model:prop:crossing-energy-decomposition) therefore reads

$$
  \mathfrak{E}_{\mathrm{cross}}
  =
  (p - m)\cosh\lambda + (p + m)\sinh\lambda,
$$

so the mirror operation $\sigma$, which exchanges $p$ and $m$, negates the symmetric total and fixes the antisymmetric total. The $\cosh$ channel binds independently of charge; the sign-blind $\sinh$ channel distinguishes charge ([channel identification](#rem:crossing-energy-interpretation)), and is what survives when a composite is paired with its mirror. The [electromagnetic coupling](#meqou-standard-model:prop:em-coupling-projection) has the numerator $q^{-1}$ by assumption; it is not derived from the antisymmetric eigenvalue $-q^{-1}$.

**Comparison.**

| | Non-symmetric field theory | QOU |
|---|---|---|
| Carrier of the decomposition | metric $g_{\mu\nu}$ on spacetime | braiding $c_{V,V}$ on $\mathbf{C}$ |
| Symmetric part | gravitation | strong binding, $\cosh\lambda$ |
| Antisymmetric part | electromagnetism (intended) | Coulomb interaction, $\sinh\lambda$ |
| Origin of the decomposition | postulated | forced by the Hecke quadratic |
| Behaviour at $q = 1$ | no analogue | antisymmetric channel vanishes identically |

**Two structural differences.**

1. *The QOU metric is symmetric and emergent.* No antisymmetric part of a metric appears anywhere in the construction. The asymmetry is located upstream of spacetime, in the braided category; the metric is downstream and emergent.

2. *The instability results do not transfer.* The inconsistency theorems of \cite{damour1993} concern a propagating antisymmetric tensor field with its own field equations. The QOU antisymmetric channel is an eigenvalue of a braiding morphism in a :refterm[rigid monoidal category]{#meqou-foundations:rigid-monoidal-category} and satisfies no field equations, so those results have no target here. The framework is correspondingly not a competing theory of non-symmetric gravitation; it is compared with the canonical quantum-gravity programmes in the [preceding section](#meqou-geometry-and-mass:rem:lqg-adm-ashtekar-comparison), not with this one.

