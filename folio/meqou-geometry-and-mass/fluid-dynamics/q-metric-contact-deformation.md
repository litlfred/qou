The Cardona–Miranda–Peralta-Salas–Presas \cite{cardona2021} procedure bridges steady Euler flow and contact-Reeb flow through a **conformal change of metric**. Given a non-vanishing rotational Beltrami field $X$ on $(M^3, g)$, a steady Euler field with $\operatorname{curl} X = f X$ for a function $f$ without zeros, the form $g(X, \cdot)$ is contact and the rescaling $X \mapsto X / |X|_g^2$ maps $X$ to its Reeb vector field, for a metric $\tilde g$ adapted to that form; conversely every Reeb field is such a Beltrami field for an adapted metric \cite{etnyre-ghrist2000}. The dynamical universality derives from the contact structure, not the initial metric.

The QOU executes exactly this operation via the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$. The [$q$-Navier–Stokes equation](#def:q-navier-stokes) replaces the classical Riemannian inner product with the $q$-deformed :refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing} ([Frobenius–Hopf aether](#meqou-foundations:def:frobenius-hopf-aether)). This gives a one-parameter family of metrics between:

- the **full Levi-Civita connection** (the "Euler-side" geometry representing Riemannian fluid flow), and
- its **Reeb projection** along $\xi_q$ (the "contact-side" geometry isolating pure Reeb flow).

Three regimes of $q$:

| Parameter limit | Geometric picture | Dynamical content |
|---|---|---|
| $q \to 1^+$ | Full Riemannian metric; $\varTheta_q$ degenerates | Inviscid Euler limit ($\nu_q \to 0$, or fixed-viscosity Navier--Stokes after $c_q$-rescaling); Reeb projection vanishes |
| $q > 1$ generic | Strict contact metric on $\mathcal{S}$ | $q$-NS conditionally regular ([global regularity](#conj:q-ns-wellposedness)); Reeb flow Turing-complete ([Reeb universal computer](#meqou-foundations:rem:reeb-contact-universal-computer)) |
| $q \to \infty$ | Pure Reeb (horizontal components vanish) | Hamiltonian first-return; bare tape-reading dynamics |

**A geometric reading of the $q$-NS obstruction.**
The [NS obstruction class](#def:ns-obstruction) gauges how the classical $q = 1$ contact form collapses at a vortex-collision locus. Through Miranda's framework, increasing $q$ past $1$ rescales the Riemannian metric so that the contact form stays away from degeneracy. Because the plane field $\ker\varTheta = \xi^\perp$ on the three-dimensional flow domain has Levi datum given by the single scalar $\xi\cdot\mathrm{curl}\,\xi$ rather than an eigenvalue pair or condition number ([core Levi form](#prop:core-levi-form)), this rescaling cannot be read as [quantum pressure](#rem:madelung-fluid) bounding a Levi condition number away from zero; how the $q$-deformation acts on $\xi\cdot\mathrm{curl}\,\xi$ is open.

**Location in the proof strategy.**
The [q-NS research programme](#rem:q-ns-research-programme) incorporates two implications:

1. Global well-posedness for $q > 1$ ([global $q$-NS well-posedness](#conj:q-ns-wellposedness)) versus breakdown at $q = 1$ is a feature of the smooth-vs-degenerate contact dichotomy, not an independent quantum effect.
2. The [Levi degeneracy conjecture](#conj:levi-degeneracy) asks whether vanishing of $\xi\cdot\mathrm{curl}\,\xi$ on the high-vorticity set prevents blow-up; that question is open, whereas the converse claim that preserving contact non-degeneracy forces blow-up is refuted by steady Beltrami flows. The [Biot–Savart](#rem:townsend-biot-savart-strain) and [hyperbolic overlap](#rem:hyperbolic-overlap-saturation) remarks give the core aspect ratio as the solution of ODEs; that ratio carries no Levi information.

In Cardona–Miranda terms, the parameter $q$ selects the contact metric, and that choice determines whether the Reeb dynamics persists.
