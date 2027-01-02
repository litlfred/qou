*Let $\mathcal{H}_q$ be the :refterm[aether]{#meqou-annexes:aether} convolution Hopf algebra
([Frobenius–Hopf aether](#meqou-foundations:def:frobenius-hopf-aether)) and let
$G(\mathcal{H}_q)$ be its sub-Hopf-algebra of grouplikes. Filter
$G(\mathcal{H}_q)$ by **iterated-integral depth**:*

$$
  G^{(0)} \;\subseteq\; G^{(1)} \;\subseteq\; G^{(2)} \;\subseteq\; \cdots,
  \qquad
  G^{(n)} \;:=\; \langle\, \exp_q,\, \log_q,\, \mathrm{Li}_2^q,\, \ldots,\, \mathrm{Li}_n^q \,\rangle.
$$

*Let $\tau_{\mathrm{arch}}$ be the archimedean realization functor
([archimedean realization](#def:archimedean-realization-functor)) and
let $\mathcal{P}_\bullet \subset \mathbb{R}$ be Goncharov's period
filtration on the algebra of (real) periods. Then:*

$$
  \boxed{\;\tau_{\mathrm{arch}}\!\left( G^{(n)}(\mathcal{H}_q) \right)
         \;\subseteq\; \mathcal{P}_n,\;}
$$

*and the inclusion is sharp at every depth: for each $n \geq 1$
there exists a grouplike $g \in G^{(n)} \setminus G^{(n-1)}$ whose
$\tau_{\mathrm{arch}}$-image generates a non-trivial class in
$\mathcal{P}_n / \mathcal{P}_{n-1}$.*

The depth filtration on periods used here is the one induced from the
depth filtration $D$ of the motivic fundamental group of
$\mathbb{P}^1 \setminus \{0, \infty, \mu_N\}$, where $D^1$ is the kernel
of $\pi_1(X) \to \pi_1(\mathbb{G}_m)$ and $D^n$ is its lower central series
\cite{deligne-goncharov2005} (§6.1). The grading by $D$-degree exists only
in the $\omega$-realisation (§6.2 of the same reference).

**Stratification dictionary**

| Depth $n$ | Grouplike at depth $n$ | Goncharov class |
|---|---|---|
| 0 | $\exp_q$, scalars | algebraic numbers |
| 1 | $\log_q$ | $\log\alpha$, $\alpha \in \overline{\mathbb{Q}}$ (Baker class) |
| 2 | $\mathrm{Li}_2^q$ | hyperbolic 3-mfld volumes (Bloch–Wigner regulator) |
| $n$ | $\mathrm{Li}_n^q$ | weight-$n$ classical polylogs; all weight-$n$ multiple polylogs only for $n \leq 3$ |

The index $n$ in this table is the weight of the period, not its depth in the
filtration $D$ above: $\mathrm{Li}_n$ has weight $n$ and depth $1$. The last row
is exhaustive only up to weight $3$. Every multiple polylogarithm of weight $2$
is a combination of $\mathrm{Li}_2$ values and products of logarithms, for
example $\mathrm{Li}_{1,1}$ in terms of $\mathrm{Li}_2$; in weight $3$,
$\mathrm{Li}_{2,1}$ and $\mathrm{Li}_{1,1,1}$ reduce to $\mathrm{Li}_3$ modulo
products \cite[§1.1, §3.1, Prop. 1]{gangl2016-weight4} \cite[p. 309]{lewin1981}
\cite{goncharov1995}. In weight $4$ this stops: not every multiple
polylogarithm reduces to $\mathrm{Li}_4$, and a depth-$2$ function such as
$\mathrm{Li}_{3,1}$ is needed \cite[§3.3]{gangl2016-weight4}. So for
$n \geq 4$ the grouplikes $\mathrm{Li}_k^q$, $k \leq n$, can reach at most the
part of the weight-$n$ periods spanned by classical polylogarithms and their
products.

**What is known.** For $n = 1$ the number-theoretic input of sharpness is classical: $\log 2$ is transcendental by Lindemann, and
Baker's theorem gives the independence over $\overline{\mathbb{Q}}$ of logarithms of algebraic numbers that are
independent over $\mathbb{Q}$. For $n \ge 2$ sharpness is open. Not even the irrationality of most of the values is
known.

**An open point in the inclusion.** The filtration contains $\exp_q$. Its classical values at algebraic numbers
other than $0$ are transcendental, and $e$ is not expected to be a period. So the inclusion can hold only if
$\tau_{\mathrm{arch}}$ does not produce such values from $\exp_q$, and this has to be part of the definition.

**Structural content of the statement**

The classical Mikusiński operational calculus on $C[0,\infty)$ takes
$f * g \mapsto \tilde f \cdot \tilde g$ under Laplace, turning ODEs
into algebra. The categorical analog already in this paper ([Uniqueness of the categorical Laplace transform](#meqou-foundations:prop:categorical-laplace-unique),
[`q-resolvent`](#meqou-foundations:def:q-resolvent)) does exactly this for $\mathcal{H}_q$.
An algebraic identity over $\mathbb{Z}[q^{\pm 1}]$ holds in every realisation. A further question, not part of the
conjecture, is which relations among the real values come from relations in $\mathcal{H}_q$. Identities that look
archimedean can have such a source. The five-term relation of the dilogarithm is the limit $q \to 1$ of a
[pentagon that holds for generic $q$](#prop:dim-master-pentagon).

**Surreal envelope**

Lift the standard-part map $\mathrm{std} \colon \mathbf{No} \to \mathbb{R}$
to the level of grouplikes. The depth filtration extends:

$$
  G^{(n)}(\mathcal{H}_q^{\,\mathbf{No}})
  \;\xrightarrow{\;\mathrm{std}\;}\;
  \mathcal{P}_n.
$$

Surreal infinitesimals $1/\omega^k$ sit at depth $k$ as *literal*
infinitesimal scaling factors; there is no recourse to distributions
or limits. The "delta at depth $n$" of graded Mikusiński is the
surreal element $1/\omega^n$, and $\mathrm{std}$ collapses each layer
to its archimedean image.

**Existing depth-2 evidence**

The paper already records a depth-2 instance in
[Figure-8 knot $4_1$ as illustration of the algebraic / archimedean dichotomy](#rem:figure-8-archimedean-illustration):
the figure-8 knot, embedded in Bring's surface, has hyperbolic
volume $2\,\mathrm{Cl}_2(\pi/3) = 2\,\mathrm{Im}\,\mathrm{Li}_2(e^{i\pi/3})$.
One $\mathrm{Li}_2$ factor $\Rightarrow$ iterated-integral depth $2$,
matching the Bloch-regulator class of the archimedean image.

**Discharge targets**

**Open.** The conjecture is structural (no concrete computation
suffices to discharge it), but admits a clean reduction to known
period theory:

1. **Inclusion $\tau_{\mathrm{arch}}(G^{(n)}) \subseteq \mathcal{P}_n$:**
   reduces to showing $\tau_{\mathrm{arch}}$ commutes with iterated
   integration; the product rule of the categorical Laplace
   transform holds [on sequences of moments](#meqou-foundations:prop:categorical-laplace-dual),
   but not on endomorphisms of finite rank.
2. **Sharpness ($\mathcal{P}_n / \mathcal{P}_{n-1}$ non-trivial in
   image):** depth-2 case is the Bloch–Wigner regulator
   \cite{bloch2000,suslin1991} realised by hyperbolic 3-manifolds.
   Higher depths reduce to Goncharov's motivic-Galois action on
   multiple polylogs \cite{goncharov1995,deligne-goncharov2005}.

**Two related open questions:**

- *Cellular vs iterated-integral depth.* Defining cellular depth on
  $Z(H_n(q))$ directly by the partition maximum hook length
  $\max_{\square \in \lambda} h(\square)$ gives a filtration on central
  idempotents that is separate both from the word-level curvature rank,
  which [gives every standard basis word rank $\infty$](#meqou-geometry-and-mass:prop:bmw-section-infinite-curvature-rank)
  and so indexes no filtration of $H_n(q)$, and from the iterated-integral depth $G^{(n)}$ used
  here. Their precise relationship (for instance, whether amphichiral
  self-conjugate cells correspond to *even* iterated-integral depths)
  remains open.
- *Graded Titchmarsh.* At which iterated-integral depth does the
  $*_q$-product on $\mathcal{H}_q$ first acquire zero divisors?
  This bounds where the graded field-of-fractions tower
  $\mathcal{M}_q^{(0)} \hookrightarrow \mathcal{M}_q^{(1)} \hookrightarrow \cdots$
  is well-defined, and feeds the operational-calculus mechanism
  per the Mikusiński (1959) construction.
