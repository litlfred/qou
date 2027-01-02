The computation is one line once $C_{\dim_q}$ is written in the basis of central primitive idempotents: each coefficient was chosen to cancel the block's own trace, so each block contributes $1/\dim_q(\lambda)$. The rest of the block records what this does and does not determine, and evaluates the sum in examples.

*Since $p_\lambda$ is central and primitive in $Z(A)$, and each
$p_\lambda$ is $\tau$-dual to itself up to the scalar
$\tau(p_\lambda)$, linearity of $\tau$ gives*

$$
  \tau(C_{\dim_q})
  \;=\;
  \sum_\lambda \frac{1}{\dim_q(\lambda) \cdot \tau(p_\lambda)}
    \cdot \tau(p_\lambda)
  \;=\;
  \sum_\lambda \frac{1}{\dim_q(\lambda)}.
$$

**$C_{\dim_q}$ is not forced by its trace.**
*The element $C_{\dim_q}$ is not the unique central element with trace $\sum_\lambda 1/\dim_q(\lambda)$ whenever $A$ has at least two blocks: $\tau$ is a single linear functional on $Z(A)$, which has dimension $|\widehat{A}| = p(n) \geq 2$ for $n \geq 2$, so every $z = \sum_\lambda c_\lambda p_\lambda$ with $\sum_\lambda c_\lambda\,\tau(p_\lambda) = \sum_\lambda 1/\dim_q(\lambda)$ has the same trace. The coefficients $c_\lambda = 1/(\dim_q(\lambda)\,\tau(p_\lambda))$ are a block-by-block definition, not forced by the trace.*

*$C_{\dim_q}$ is categorical in three distinct senses:*

1. *The :refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing} $\tau \colon A \otimes A \to \mathbb{C}$
   is a morphism in the :refterm[monoidal category]{#meqou-annexes:monoidal-category} of $A$-bimodules;
   $C_{\dim_q}$ is built from it by universal constructions
   (central idempotents + duality).*
2. *The $q$-dimension $\dim_q(\lambda)$ is the categorical
   **quantum trace** of the identity on the simple module
   $V_\lambda$, defined by the ribbon (rigid-monoidal)
   structure.*
3. *In the equivalence between Frobenius algebras and 2D TQFTs
   (Atiyah–Segal / Abrams 1996 / Kock 2004 §2), every element of
   $A$ corresponds to a decorated 2-cobordism.  The standard
   Casimir $\Omega = \sum e_i \cdot e^i$ corresponds to the
   **torus with puncture**; $C_{\dim_q}$ corresponds to the torus
   with a **$\dim_q$-labelled puncture**, i.e., the torus twisted
   by the ribbon-category structure.*

**TQFT / handle-element interpretation.**
*For a 2-dimensional TQFT with state-space $A$, the
**handle element** of the torus-with-one-puncture is
$\mathrm{HE}_A := \sum_\lambda p_\lambda / \tau(p_\lambda)$
and its trace $\tau(\mathrm{HE}_A) = \sum_\lambda \tau(p_\lambda)/\tau(p_\lambda) = |\widehat{A}|$,
the number of blocks.  The element $C_{\dim_q}$ is the **quantum
refinement** of the handle: an additional factor $1/\dim_q(\lambda)$
per block rescales by the block's quantum dimension rather than
its classical one.*

*In Reshetikhin–Turaev language: if the MTC associated with $A$
has $S$-matrix $S_{\lambda\mu}$, then
$\tau(C_{\dim_q}) = S_{\mathbf{1}, \mathbf{0}}^{-1}
\cdot \sum_\lambda \dim_q(\lambda)^{-1}$ (modulo normalisation),
which is a reciprocal of the global dimension weighted by
self-duality.*

**Specialisations.**

1. *$A = H_n(R, q)$ with Markov trace $\tau = \mathrm{tr}_M$,
   $\dim_q = q$-hook-length dimension.
   $\widehat{A} = \{\lambda \vdash n\}$.  Then
   $\mathrm{tr}_M(C_{\dim_q}) = \sum_{\lambda \vdash n}
   1/\dim_q(\lambda)$.
   At $n = 3$: $= 2 + 1/[2]_q$.*
2. *$A = $ Temperley–Lieb $\mathrm{TL}_n(q)$ with Markov trace.
   $\widehat{A} = \{\text{Jones–Wenzl idempotents}\}$.  The
   co-Casimir trace is a $q$-weighted sum over Jones–Wenzl
   blocks.*
3. *$A = $ group algebra $\mathbb{C}[G]$ with $\tau = $ uniform
   (Haar) trace.  $\dim_q = \dim$ (classical). Then
   $\tau(C_{\dim_q}) = \sum_\lambda 1/\dim(\lambda)$, the
   reciprocal-dimension character sum, a known group-theoretic
   invariant related to the number of conjugacy classes via the
   first-orthogonality identity.*

**GB-filtration (confinement) decomposition.**
*When $A = H_n(R, q)$ is filtered by the confinement filtration
$J^\bullet(q)$
([confinement level](#meqou-geometry-and-mass:def:confinement-level)), the partitions
$\lambda$ sort by level
$\ell(\lambda) = \mathrm{height}(\lambda) - 1$.  The Frobenius
co-Casimir trace decomposes*

$$
  \tau(C_{\dim_q})
  \;=\;
  \sum_{\ell = 0}^{n-1} \;
    \sum_{\lambda :\; \ell(\lambda) = \ell}
      \frac{1}{\dim_q(\lambda)},
$$

*with the self-dual pairing under Young-diagram transpose
($\lambda \leftrightarrow \lambda'$) preserving $\dim_q$ (on hooks it identifies level $\ell$ with level
$n - 1 - \ell$; off hooks the levels need not pair this way: $(2,2)$ at
$n = 4$ is self-conjugate at level $1$).  Each self-dual pair contributes an
**equal** $1/\dim_q$ value (since $\dim_q(\lambda) = \dim_q(\lambda')$
for any $q$).  At the extremes $\ell = 0$ and $\ell = n-1$:*

$$
  \dim_q\bigl((n)\bigr) \;=\; 1 \;=\; \dim_q\bigl((1^n)\bigr),
$$

*so, when both blocks are included, levels $0$ and $n-1$ contribute exactly $1$ each, giving
the bound*

$$
  \tau(C_{\dim_q}) \;\geq\; 2 \qquad \text{for all } n \geq 2
$$

*Middle levels carry all the $q$-dependence.  For $n = 3$ only
one middle level exists (level $1$, $\lambda = (2,1)$), giving
$\tau(C_{\dim_q}) = 2 + 1/[2]_q$ when every block is included.
At the Markov parameter $z = q^3/(q^2+1)$, the block $(1^n)$ has $\tau(p_{(1^n)}) = 0$ for $n \geq 3$
and must be dropped, so the bound $\geq 2$ does not hold there; at $n = 3$
the sum over $\widehat{A}^{\circ} = \{(3), (2,1)\}$ is $1 + 1/[2]_q$.*

**Independence of the vortex $\varrho$.**
*$\tau(C_{\dim_q}^{(A)})$ does not depend on the
vortex $\varrho$: it depends only on the algebra
$A$ (equivalently on $n$ and $q$), not on the braid word
$\sigma_w$ representing $\varrho$.  This has two consequences:*

* *Feature (universality):* *Every vortex on $H_3(R, q)$, whether
  :refterm[proton]{#categorical-proton} $(uud)$, :refterm[neutron]{#categorical-neutron} $(udd)$ or any other nucleon-like trefoil,
  inherits the same additive offset, $(2 + 1/[2]_q) \cdot m_e$ with
  every block included (not available at $z = q^3/(q^2+1)$, see above).  Mass differences between nucleons come entirely
  from the descended $|\mathrm{tr}_M|$ and brane-tower pieces,
  not from the Frobenius correction.*
* *Limitation (vortex-blind):* *The Frobenius correction cannot
  by itself distinguish $\varrho_{\mathfrak{p}}$ from
  $\varrho_{\mathfrak{n}}$ or any other trefoil-like vortex.
  Vortex-dependent corrections, such as the chirality factors
  $\{1+h, 1-h^2, (1-h^2)^2\}$ per
  ([figure-eight BW coefficients](#def:six-term-mass-expression))
  or knot-factor Frobenius pairings per
  ([knot-factor Frobenius pairing](#def:knot-factor-frobenius-pairing))
  are separate structural terms beyond $\tau(C_{\dim_q})$.*

*The terms of the [six-term mass expression](#def:six-term-mass-expression) therefore fall into
three tiers:*

1. *Vortex-specific: descended $|\mathrm{tr}_M(\sigma_w)|$ and :refterm[brane]{#meqou-annexes:brane}
   tower $-\sum_i \mathrm{Li}_2^q(-|\hat V_i|) - z^2 \sum_{i<j} \mathrm{Li}_2^q(-|\hat V_i \hat V_j|)$.*
2. *Algebra-specific (but vortex-independent): Frobenius
   co-Casimir $\tau(C_{\dim_q}^{(A)})$.*
3. *Isotope-specific (vortex-dependent but structural):
   chirality / knot-factor coefficients from
   the [six-term mass expression](#def:six-term-mass-expression).*

**Consistency.**

1. *At $q = 1$ (:refterm[classical limit]{#meqou-foundations:classical-limit-functor}): $\dim_q \to d_\lambda$ and
   $\tau(p_\lambda) \to d_\lambda^2/|G|$ (normalised group-algebra trace), so
   $C_{\dim_q}$ reduces to $\sum_\lambda |G|/d_\lambda^3 \cdot p_\lambda$
   and its trace is $\sum_\lambda 1/d_\lambda$, the classical
   reciprocal-dimension sum.*
2. *In the "single-vortex" case $A = H_3(R, q)$, three blocks
   $\{(3), (2,1), (1,1,1)\}$ with $q$-dims $\{1, [2]_q, 1\}$
   give $\tau(C_{\dim_q}) = 2 + 1/[2]_q$ when all three blocks are
   included. At $z = q^3/(q^2+1)$, $\tau(p_{(1,1,1)}) = 0$, so the
   $(1,1,1)$ term is undefined and the sum over the surviving blocks
   is $1 + 1/[2]_q$.*
3. *The self-duality $\lambda \leftrightarrow \lambda'$ comes from the Young-diagram transpose
   symmetry of the Hecke algebra, which in turn descends from
   the Hecke relation $\sigma_i^2 = (q - q^{-1}) \sigma_i + 1$ admitting
   two eigenvalues $(q, -q^{-1})$.*

**Explicit closures by partition count $n$**

For each $n$, the Frobenius co-Casimir trace
$\tau(C_{\dim_q}^{(n)}) = \sum_{\lambda \vdash n} 1/\dim_q(\lambda)$
admits an explicit closed form by enumerating the $p(n)$ partitions
once $\dim_q(\lambda)$ is written out for each partition. The convention used throughout is the **quantum
hook-length formula** $\dim_q(\lambda) = [n]_q!\,/\,\prod_{x \in \lambda} [h_x]_q$,
which reduces to the classical $S_n$-irrep dimension at $q = 1$.

The partition counts:

| $n$ | $p(n)$ | conj. pairs | self-conj. | nucleus covered |
|----:|-------:|------------:|-----------:|-------------------|
| $3$ | $3$ | $1$ | $1$ ((2,1)) | $\mathfrak{p}, \mathfrak{n}$ (single-vortex) |
| $6$ | $11$ | $5$ | $1$ ((3,2,1)) | ${}^{4}$He ($H_{12}$ block) |
| $7$ | $15$ | $7$ | $1$ ((4,1,1,1)) | A $\ge$ 5 nuclei |
| $8$ | $22$ | $10$ | $2$ ((4,2,1,1), (3,3,2)) | ${}^4$He / ${}^{16}$O / ${}^{20}$Ne |

Each closure follows the same proof scheme: (i) a decomposition of the
sum into its $p(n)$ summands, one per partition; (ii) per-partition
expansion of $\dim_q(\lambda)$ into its product-of-$q$-integers form;
(iii) the trace identity itself, an identity of rational functions after
the conjugate-pair grouping.

At $n = 8$ every $\dim_q(\lambda)$ is again a Laurent polynomial in $q$
(the quantum hook-length quotient is exact), so no residual $1/[2]_q$
factors occur. Self-conjugates at $n = 8$ are (4,2,1,1) and (3,3,2).

Beyond $n = 8$, the same scheme extends mechanically to $n = 9$
(partitions of $9$, $p(9) = 30$, needed for triton and ${}^{3}$He at
$H_9$) and $n = 12$ ($p(12) = 77$, needed for ${}^{4}$He's $H_{12}$
aether when not yet decomposed). Above $n = 8$ only the size of the
explicit $\dim_q$ table grows; the proof scheme is unchanged. $\square$
