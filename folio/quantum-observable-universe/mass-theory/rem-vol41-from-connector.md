The CAL-2 relation $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^{2}$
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
3. **The bundle's volume (maximisation proved, two facts cited).** The
   two-tetrahedron triangulation of the figure-eight complement has a
   volume functional whose unique strict maximum is the regular angle
   structure, with value $6\Lambda(\pi/3) = 2\,\mathrm{Cl}_2(\pi/3)
   \approx 2.02988$. That is proved. Two topological facts are also
   proved. First, conjugate monodromies give homeomorphic bundles: if
   $B = PAP^{-1}$, the action of $P$ on the punctured torus carries the
   gluing by $A$ to the gluing by $B$, so it induces a homeomorphism of
   the mapping tori. Second, the layered triangulation of the word $RL$
   is the figure-eight gluing. Each letter flips one edge of a Farey
   triangle and adds one tetrahedron, so $RL$ gives two tetrahedra, and
   counting which of their edges lie on which edge of the bundle gives
   the same two edge equations as the figure-eight triangulation, after
   relabelling the angles of each tetrahedron. Two facts remain cited:
   that this layered complex is an ideal triangulation of the bundle
   \cite{gueritaud2006}, and the Casson–Rivin theorem, that the maximal
   angle structure is the complete hyperbolic structure. Under these two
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
[Markov's theorem](#prop:markov-theorem). The closure of $V^{2}$, which is conjugate to $g^{2}$,
is the knot $4_1$ itself. So the connector wraps into $4_1$ in two ways:
its mapping torus is the knot complement, and two passes of it close up
to the knot.

**What is not derived.**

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
- **No extension to $\tau$.** For $\tau = \sigma_0^{2}\sigma_1^{-1}\sigma_0\sigma_1^{-1}$,
  $\rho(\tau e^{-1})$ has trace $2$ (parabolic) and $\rho(\tau\mu^{-1})$
  has trace $1$ (elliptic). Under a further cited hyperbolisation
  criterion, both bundles have volume $0$. The same mechanism therefore
  gives no volume for the $\tau$ ratios.

No measured value and no $q_0$ enter any step above.
