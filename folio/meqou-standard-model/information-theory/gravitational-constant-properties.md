The [gravitational constant $G_q$](#meqou-geometry-and-mass:def:gravitational-constant) is
defined from the jet-tower content of a Planck cell.  The key ingredient is the **in-progress braid content**
of a Planck cell: the sections of the jet tower that are partially
evaluated but not yet resolved to observable knots.  This remark
records the intended variational role, the in-progress-braid counting, the
quadratic suppression that produces $S_{\mathrm{cell}}$, and the
numerical values at $q_0$.

**The intended variational role of $G$.**
The field equation $\mathrm{Ric}_{g_\varTheta} = T^{(q)}$
([GR aether geometry](#meqou-foundations:rem:gr-aether-geometry)) is postulated as
the variation of the $q$-Yang--Mills--Levi functional
([$q$-YM-Levi](#meqou-foundations:def:q-yang-mills-levi))

$$
  \mathfrak{S}_q[A, \varTheta]
  =  \int_M q(p)\lVert F_A^+|_H \rVert^2
  \varTheta \wedge (d\varTheta)^n
$$

with respect to the Levi form $L_\varTheta$.  A gravitational
coupling would set the ratio of curvature ($\mathrm{Ric}_{g_\varTheta}$) to
stress-energy ($T^{(q)}$).  That equation carries no coupling, and the
functional contains no term from which one could be read off, so
the identification of $G_q$ with such a coupling is open
([the gravitational-coupling conjecture](#conj:gravitational-coupling-fefferman)).
What follows motivates $S_{\mathrm{cell}}$ from the information
content of the :refterm[brane]{#meqou-annexes:brane} tower at each fibre.

**In-progress braids: sections that gravitate.**
At any fibre over a point $p \in M$, the jet tower
$A_0 \hookrightarrow A_1 \hookrightarrow \cdots$
([jet-Planck steps](#rem:jet-planck-steps)) carries sections at
every level.  In one :refterm[Planck time]{#meqou-geometry-and-mass:planck-time}, $n_R(q) \approx 10$ jet
prolongations complete.  But the tower does not stop at level
$n_R$: **braids with crossing number $c > n_R$ are partially
evaluated**.

A :refterm[proton]{#categorical-proton} ($c \sim 18$ for its Borromean linking) at jet level $10$
is an in-progress section: its braid word $\beta \in B_n$ has
been partially resolved ($10$ of $\sim 18$ $R$-matrix evaluations
complete) but not yet descended to an observable knot.  These
in-progress braids are **real sections of $J^k\mathcal{S}$ over
$p$**: they carry partial :refterm[crossing energy]{#crossing-energy}, they couple to the
$q$-connection, and they contribute to $T^{(q)}$.

This is the categorical analog of virtual particles: the vacuum at
$p$ is populated by all braids "in transit" through the jet tower,
each contributing to the gravitational source term.

**Counting in-progress braids.**
At jet level $k$ over a point $p$, the number of distinct
in-progress braids is the dimension of the section space
$\Gamma(J^k\mathcal{S}|_p)$.  For the $\mathrm{SU}_q(2)$ Frobenius--Hopf
object, this grows with $k$: each jet prolongation adds new
polynomial coefficients (new Taylor data of the energy function $E$).

The total information content of a Planck cell is not the
single-operation entropy $\eta_q$ but the **cumulative jet tower
entropy**:

$$
  S_{\mathrm{cell}}(q)
  =  \sum_{k=1}^{\infty}
  \eta_q^{(k)},
$$

where $\eta_q^{(k)}$ is the entropy contributed by sections at jet
level $k$.  The sum converges because sections at level $k$ are
exponentially suppressed by the :refterm[descent projection]{#meqou-foundations:descent-involution} $\hat{\tau}_k$
([:refterm[descent]{#meqou-foundations:descent} eigenspaces](#meqou-foundations:prop:descent-eigenspaces)): the transient
component at each level has support localised to exceptional
divisors of codimension $\geq 2$.

**Quadratic suppression from surface area.**
The :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor} $\mathcal{S}_c \cong \mathbb{P}^1(\mathbb{C})$
is a $2$-sphere.  Each jet level $k$ adds a shell of in-progress
braids whose **information surface area** scales as $\hbar_q^2$
(the square of the linear Reeb dimension), not $\hbar_q$.  Read
heuristically, information on the exceptional divisor lives on
$2$-surfaces, and area is quadratic in the linear scale; this is an
analogy with area-law entropy, not a holographic statement proved
about the :refterm[descent projection]{#meqou-foundations:descent-involution}.

Concretely, the entropy at jet level $k$ is suppressed by the
**area** of the transient shell, not its radius:

$$
  \eta_q^{(k)}
  =  \eta_q \cdot \hbar_q^{2k},
$$

where the exponent $2k$ reflects that the codimension-$2$
localisation of transient sections
([:refterm[descent]{#meqou-foundations:descent} eigenspaces](#meqou-foundations:prop:descent-eigenspaces)) projects onto a
surface, and the surface area at level $k$ scales as the
**square** of the displacement $\hbar_q^k$.  Summing the geometric
series:

$$
  S_{\mathrm{cell}}(q)
  =  \eta_q \sum_{k=1}^{\infty} \hbar_q^{2k}
  =  \frac{\eta_q \cdot \hbar_q^2}{1 - \hbar_q^2}.
$$

**Exact algebraic closure.**
With the operational entropy $\eta_q = (2q-1)/q^3$
([operational entropy](#meqou-geometry-and-mass:def:operational-entropy)) and
$1 - \hbar_q^2 = (2q-1)/q^2$, the series evaluates to

$$
  S_{\mathrm{cell}}
  =  \frac{(2q-1)/q^3 \cdot (q-1)^2/q^2}{(2q-1)/q^2}
  =  \frac{(q-1)^2}{q^3}.
$$

This is exactly the value $c_q\hbar_q^3$ for which
$G_q(\hbar_q/c_q)^2 = 1$.  The sum is proved; the summand
$\eta_q\hbar_q^{2k}$ is the area-scaling ansatz above, and the
ansatz is not derived.

**The gravitational constant.**
The definition gives

$$
  G_q =  \frac{c_q^3 \cdot \hbar_q}{S_{\mathrm{cell}}(q)}
  =  \frac{c_q^3 \cdot \hbar_q \cdot (1 - \hbar_q^2)}
             {\eta_q \cdot \hbar_q^2}
  =  \frac{c_q^3 \cdot (2q - 1)}{q^2 \cdot \eta_q \cdot \hbar_q},
$$

where $c_q = 1/(q-1)$ is the speed of light
([speed of light](#meqou-foundations:def:information-speed-of-light)) and
$\hbar_q = (q-1)/q$.  Converting to Planck units:

$$
  G_{\mathrm{Planck}}
  =  G_q \cdot \left(\frac{\hbar_q}{c_q}\right)^2
  =  1
$$

identically for all $q > 1$.

**Numerical values at $q = q_0$.**

| Quantity              | Formula        | Value              |
| --------------------- | -------------- | ------------------ |
| $\eta_q$              | $(2q-1)/q^3$   | $0.892$ $q$-bits   |
| $\chi_q$              | $1/(2q-1)$     | $0.820$            |
| $S_{\mathrm{cell}}$   | $(q-1)^2/q^3$  | $0.00881$ $q$-bits |
| $G_{\mathrm{Planck}}$ | $1$            | $1.000$ (exact)    |

**Quadratic versus linear suppression.**
The $\hbar_q^{2k}$ (not $\hbar_q^k$) exponent has a direct
geometric origin: the exceptional divisor
$\mathcal{S}_c \cong \mathbb{P}^1(\mathbb{C}) \cong S^2$ is a
**surface**.  Information on $S^2$ is proportional to area, and
area is the **square** of the linear dimension.  Each :refterm[descent]{#meqou-foundations:descent} from
level $k+1$ to level $k$ projects out a codimension-$2$ shell
whose area is $\hbar_q^2$ times the previous level.  The linear
suppression $\hbar_q^k$ would correspond to information on a line
(codimension $1$), but the transient sections are localised to
exceptional divisors of codimension $\geq 2$, giving the quadratic
exponent.

This is the same reason that the Bekenstein--Hawking entropy scales
as area (not volume): the information content of a region is
determined by its boundary surface, and surfaces have area $\sim r^2$.  In the QOU the area scaling is
motivated by the codimension-$2$ structure of the exceptional
divisors in the brane tower; it is an ansatz, not a theorem.

**Relation to the three fundamental constants.**

| Constant  | QOU formula                         | Depends on                |
| --------- | ----------------------------------- | ------------------------- |
| $c_q$     | $1/(q-1)$                           | $q$ only                  |
| $\hbar_q$ | $(q-1)/q$                           | $q$ only                  |
| $G_q$    | $c_q^3 \hbar_q / S_{\mathrm{cell}}$ | $q$ and jet tower entropy |

The speed of light and Planck constant are algebraic in $q$.  The
gravitational constant requires the full jet tower information
content, through the cell entropy.  In the units of this table
$G_q = q^2/(q-1)^4$ is large, not small, at $q_0$, so these units say
nothing about the weakness of gravity; the measured hierarchy
$m_P/m_e$ is not derived in this paper.
