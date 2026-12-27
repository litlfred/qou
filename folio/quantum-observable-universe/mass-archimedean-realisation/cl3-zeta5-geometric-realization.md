The depth-3 canonical witness
[Bring trilog at $\zeta_5$ as depth-3 grouplike value (50-digit functional-equation cross-validated witness)](#conj:bring-trilog-depth-3-witness)
established that

$$
  \mathrm{Cl}_3\!\left(\tfrac{2\pi}{5}\right) \;=\; \mathrm{Re}\,\mathrm{Li}_3(\zeta_5)
  \;=\; 0.18936791501083168387944480476641361363127422974423\ldots
$$

is a depth-3 grouplike value of $\mathcal{H}_q$ at the
$S_5$-Bring-natural input $\zeta_5$ — i.e. an element of
$\mathcal{P}_3 / \mathcal{P}_2$ in Goncharov's period filtration.
**Open question**: which geometric or topological invariant
realises this number on the archimedean side?

**Two candidate identifications, in order of plausibility**

**Candidate 1: hyperbolic 4-manifold volume on a Bring-natural cusped quotient**

Goncharov (1995, 2002) and Beilinson–Levin connect $\mathrm{Li}_3$
values at algebraic points to volumes of hyperbolic 4-manifolds
via the regulator $K_5^{\mathrm{ind}}(\overline{\mathbb{Q}}) \otimes \mathbb{Q}
\to \mathbb{R}/\pi^4 \mathbb{Q}$. A specific 4-manifold is needed:

- **Cusped 4-manifold with $S_5$-cuspidal monodromy.** Compactified
  moduli space $\overline{\mathcal{M}}_{0,5}/S_5$ — a 2-dim
  complex, 4-dim real space — has cusps shaped on the $S_5$-orbit
  of $\zeta_5$. Its hyperbolic volume should be a
  $\mathbb{Q}$-linear combination of $\{\mathrm{Cl}_3(2\pi a/5) :
  \gcd(a, 5) = 1\}$ values.

**What would settle it**: identify the specific 4-manifold and its
$\mathbb{Q}$-coefficient in $\mathrm{Cl}_3(2\pi/5)$.

**Candidate 2: iterated integral on $\overline{\mathcal{M}}_{0, 5}$**

Goncharov's motivic fundamental groupoid of $\mathbb{P}^1 \setminus \{0, 1, \infty\}$
generalises to $\overline{\mathcal{M}}_{0, 5}$, the moduli of 5
ordered marked points on $\mathbb{P}^1$. Iterated integrals there
generate weight-3 multiple polylogs at 5th-root-of-unity values;
specifically, at the $S_5$-orbit of base points, the integrals
realise

$$
  \mathrm{Li}_3(\zeta_5),\; \mathrm{Li}_3(\zeta_5^2),\;
  \mathrm{Li}_3(\zeta_5^3),\; \mathrm{Li}_3(\zeta_5^4) \;\in\; \mathcal{P}_3.
$$

These values lie in $\mathrm{MPV}(3,5)$, the $\mathbb{Q}$-span of the multiple
polylogarithm values of weight $3$ and level $5$. Its dimension $d(3,5)$ obeys the
Deligne–Goncharov motivic upper bound $D(3,5) = 3^3 = 27$, tightened by finite and
regularized double-shuffle standard relations to $d(3,5) \le \mathrm{SR}(3,5) = 22$,
with no unconditional lower bound known, so a $\mathbb{Q}$-linear identification of
$\mathrm{Cl}_3(2\pi/5)$ inside this span comes with no proved independence of the
spanning values; for prime levels $p \ge 5$, including $N = 5$, the standard
relations are conjectured to generate all $\mathbb{Q}$-linear relations, attaining
$d(3,5) = 22$ \cite[§1.1, §6, §7.4, §9 Table~2, Conj.~9.2]{zhao2010-standard-relations}.

**What would settle it**: write down the explicit iterated integral
$\int_\gamma \omega$ on $\overline{\mathcal{M}}_{0, 5}$ whose
period evaluates to $\mathrm{Cl}_3(2\pi/5)$ for the right contour
$\gamma$ and form $\omega$.

**Not a candidate: Chern–Simons invariants of knots**

For a hyperbolic knot $K$ the number $i(\mathrm{Vol}(K) + i\,\mathrm{CS}(K))$ is a single value of the Rogers dilogarithm on the extended Bloch group \cite{neumann2004}, [proved when the complement has a geometric ideal triangulation](#thm:complex-volume-rogers).
Its real part, the Chern–Simons invariant, therefore has weight 2, the same as
the volume, whatever the shape parameters are; for torus knots it is a rational
multiple of $\pi^2$. Since periods of different weights are expected to be
linearly independent, no Chern–Simons invariant is expected to realise the
weight-3 number $\mathrm{Cl}_3(2\pi/5)$.

**Comparison: the two candidates are conjecturally equivalent**

The two candidates above are conjecturally **the same**
mathematical content viewed through two lenses:

- **Candidate 1** (hyperbolic 4-manifold volume) is the geometric image
  of the Beilinson regulator on $K_5^{\mathrm{ind}}$.
- **Candidate 2** (iterated integral) is the motivic source, of which
  Candidate 1 is a special evaluation.

The geometric realisation question is then: *which is the canonical
representative for this paper's purposes?* Candidate 1 is
the more geometric; Candidate 2 is the more general.

**Consequences of an explicit identification**

Identifying *either* of the two candidates explicitly would:

1. **Close the depth-3 row of the depth correspondence.** The correspondence ([GS-depth $\leftrightarrow$ Goncharov period-depth correspondence](#conj:gb-depth-period-correspondence))
   currently has the figure-8 row at depth 2 verified and the trilog
   canonical witness at depth 3, but no geometric image for the
   trilog value. Identification would make the depth-3 prediction
   *as concrete as the depth-2 prediction*.
2. **Test joint-action commutativity at depth 3.** The Galois action
   on $\mathrm{Cl}_3(2\pi/5)$ via $\zeta_5 \mapsto \zeta_5^a$ should
   match the action on the geometric side (4-manifold cusps
   or marked-point permutations) — a sharp test of
   [Joint motivic-Galois $\times$ braid-group action on the bi-filtration $\mathcal{H}_q^{(n, K)}$](#conj:joint-galois-braid-action).
3. **Provide the Bring-natural depth-3 witness target.** The witness
   formalism
   currently records the algebraic value; geometric identification
   would let it record a *measurement target* (e.g. the volume
   of a specific 4-manifold) and verify equality at 50 dps.
