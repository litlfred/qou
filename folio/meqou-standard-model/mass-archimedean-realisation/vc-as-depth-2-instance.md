The Kashaev–Murakami–Murakami volume conjecture
([Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture))
has a place in the [depth dictionary](#def:depth-dictionary):
*it is about values of step 2.*

**One-line statement**

The volume conjecture says that the growth rate of the coloured Jones polynomials of a hyperbolic knot is its volume. A volume is a sum of
values of the Bloch–Wigner dilogarithm at algebraic numbers, so it lies in $\mathcal{P}_2$.

**Justification of the reading**

The Volume Conjecture asserts that the asymptotic growth of the
coloured Jones polynomial $J_K^{(N)}(q)$ at $q = e^{2\pi i / N}$ as
$N \to \infty$ equals $\mathrm{Vol}(S^3 \setminus K)$. The
algebraic side ($J_K \in \mathbb{Z}[q^{\pm 1}]$) is field-polymorphic
and lives in the aether. The
geometric side is a real number, expected to be transcendental.

In graded-Mikusiński terms:

- $J_K^{(N)}$ is built by repeated application of the depth-2
  grouplike $\mathrm{Li}_2^q$ (Faddeev–Kashaev quantum-dilogarithm
  decomposition).
- The asymptotic limit at $q = e^{2\pi i / N}$, $N \to \infty$, is
  the classical limit of the dictionary.
- Single-$\mathrm{Li}_2$ factor $\Rightarrow$ iterated-integral
  depth 2 $\Rightarrow$ Goncharov period-class
  $\mathcal{P}_2 / \mathcal{P}_1$ (Bloch regulator
  $K_3^{\mathrm{ind}}(\overline{\mathbb{Q}}) \otimes \mathbb{Q}
  \to \mathbb{R} / \pi^2 \mathbb{Q}$).

The dictionary sorts the volume and does not prove anything about it. The volume conjecture stays open for a general knot, and whether the
volume of a hyperbolic knot lies outside $\mathcal{P}_1$ is open too.

**Cross-reference**

For an explicit depth-2 canonical witness on the figure-8 knot
embedded in Bring's genus-4 surface, see
[Bring figure-8 volume as depth-2 grouplike value (50-digit numerical witness)](#rem:bring-figure-eight-depth-2-witness).
The 50-digit value $2\,\mathrm{Cl}_2(\pi/3) \approx {{ qou.computations.hyperbolic-volumes.data.vol_4_1_decimal_50 | precision: 6 }}\ldots$
is the Bloch regulator class incarnated as a hyperbolic volume.
