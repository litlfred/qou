The muon relation $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^{2}$, the alternative
pin for $\mathrm{Cal}_q$, which is on hold
([calibration inputs](#rem:calibration-inputs)) contains the hyperbolic
volume of the figure-eight knot complement. This remark explains where
that volume comes from, and separates the parts that are proved from the
parts that are cited or still open.

**The connector wraps into $4_1$.** The ruled words in $B_3$ are
$e = \sigma_0\sigma_1\sigma_0$ and $\mu = \sigma_0^{4}\sigma_1^{-1}$.
The connector is the braid $g = \mu e^{-1}$ that turns the electron into
the muon. Use it as a monodromy: take a once-punctured torus, carry it
once around a circle, and glue the end back to the start by $g$. The
resulting 3-manifold, the mapping torus of $g$, is the figure-eight knot
complement. Its hyperbolic volume is the $\mathrm{Vol}(4_1)$ of the muon
relation. The steps are below, each marked as proved or cited.

1. **The connector is a photon-pair vertex (proved).** In $B_3$,

   $$
     g = \sigma_0^{2}\, V\, \sigma_0^{-2}, \qquad V = \sigma_0\sigma_1^{-1},
   $$

   so $g$ is conjugate to $V$, the chiral vertex in the fourth term of the
   [photon](#def:photon).
2. **The vertex is the cat map (proved).** The representation
   $\rho: B_3 \to \mathrm{SL}(2,\mathbb{Z})$ with
   $\sigma_0 \mapsto R = \left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)$
   and $\sigma_1 \mapsto L^{-1}$ sends $V$ to the Arnold cat map
   $RL = \left(\begin{smallmatrix}2&1\\1&1\end{smallmatrix}\right)$, and
   sends $g$ to $R^{2}(RL)R^{-2}$. Both have trace $3$.
3. **The bundle's volume (shapes proved, two facts cited).** Conjugate
   monodromies give homeomorphic bundles: if $B = PAP^{-1}$, the action
   of $P$ on the punctured torus carries the gluing by $A$ to the gluing
   by $B$, so it induces a homeomorphism of the mapping tori. That is
   proved. The bundle of $RL$ has a layered triangulation: each letter
   flips one edge of a Farey triangle and adds one tetrahedron, so $RL$
   gives two tetrahedra. Counting which of their edges lie on which edge
   of the bundle gives one edge equation, $z_0 z_1 (1-z_0)(1-z_1) = 1$, and
   the cusp gives two completeness equations, $z_0 (1 - z_1) = 1$ and
   $z_0 (1 - z_0) = z_1 (1 - z_1)$. In the upper half plane these have
   exactly one solution, $z_0 = z_1 = e^{i\pi/3}$, the regular ideal
   tetrahedron. That is proved, and so is the value of its volume,
   $2D(e^{i\pi/3}) = 6\Lambda(\pi/3) = 2\,\mathrm{Cl}_2(\pi/3)
   \approx 2.02988$. The same regular structure is the unique maximum of
   the volume functional on the angle structures, as the Casson–Rivin
   theorem predicts. Two facts remain cited: that the layered complex is
   an ideal triangulation of the bundle \cite{gueritaud2006}, and
   Thurston's gluing theorem, that shapes solving the edge and
   completeness equations glue to the complete hyperbolic metric, whose
   volume is the sum of the tetrahedra's volumes. Under these two
   citations, the bundle of $\rho(g)$ has volume
   $2\,\mathrm{Cl}_2(\pi/3) = \mathrm{Vol}(4_1)$.

**The reverse connector $g^{-1}$.** The braid $g^{-1} = e\mu^{-1}$ turns
the muon back into the electron. It is conjugate to $V^{-1}$ in $B_3$, and
it maps to $R^{2}(RL)^{-1}R^{-2}$. Reversing a monodromy reverses the
orientation of its mapping torus, so the bundle of $g^{-1}$ is the
figure-eight complement with the opposite orientation, and it has the same
volume. In this case nothing distinguishes the two directions: $RL$ and
$(RL)^{-1}$ are conjugate in $\mathrm{SL}(2,\mathbb{Z})$ by $\rho(e)$,
which is proved. This reflects the fact that $4_1$ is amphichiral, so
its Chern–Simons invariant vanishes, and neither the volume nor the
Chern–Simons term records the direction of the transition. The same
volume holds for $e^{-1}\mu$, which is conjugate to $g$.

**Bundle versus closure.** The figure-eight appears as the *mapping
torus* of the connector, not as the closure of a lepton word. The braid
closure of $g$ (or of $V$) is the unknot, by a destabilisation in
[Markov's theorem](#meqou-foundations:prop:markov-theorem). The closure of $V^{2}$, which is conjugate to $g^{2}$,
is the knot $4_1$ itself. So the connector wraps into $4_1$ in two ways:
its mapping torus is the knot complement, and two passes of it close up
to the knot.

**Underived inputs.**

- **The prefactor $1/\hbar_q^{2}$.** The connector does not produce
  it; the Stokes picture explains its shape. The two ideal tetrahedra of
  $4_1$ give the volume, the quantum-dilogarithm asymptotics give a
  leading exponent $\mathrm{Vol}(4_1)/s$, and the mass, as the derivative
  of that exponent, gives $\mathrm{Vol}(4_1)/s^{2}$. With $s = \hbar_q$
  this is the carrier; with $s = \ln q$ it is the Stokes form. The two are
  the lattice sum and the integral of the same data, and differ by the
  factor $\widehat A(\ln q)^{2}$
  ([two carriers](#rem:cal2-carrier-stokes-relation)). Open: why the mass
  is that derivative, and why it reads the lattice.
- **The step from braid to bundle.** That $\rho$ is the Birman–Hilden map
  to the mapping class group of the punctured torus is the reading that
  makes "the bundle of a braid" meaningful. It is cited, not proved.
- **The $\tau$ connectors.** For $\tau = \sigma_0^{6}\sigma_1^{-1}$, the
  tau–electron connector is conjugate to $\sigma_0^{3}\sigma_1^{-1}$, and
  $\rho(\tau e^{-1}) = R^{2}(R^{3}L)R^{-2}$ has trace $5$, so it is Anosov
  and its bundle is hyperbolic ([connector monodromies](#prop:lepton-connector-monodromy));
  the tau–muon connector is $\tau\mu^{-1} = \sigma_0^{2}$, sent to the
  parabolic $R^{2}$ (trace $2$), whose bundle has no volume. The mass of
  the $\tau$ does not read the volume of the $\tau e^{-1}$ bundle as the
  muon reads $\mathrm{Vol}(4_1)$: the same rule would force
  $m_\tau \le 2\,m_\mu$, far below the measured ratio. Why the muon
  reads a volume and the $\tau$ does not is open.

No $q_0$ enters any step above, and no measured value except in the
comparison for the $\tau$.
