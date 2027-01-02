For a hyperbolic knot $K \subseteq S^3$, the resurgent Stokes constant of the
state integral of $S^3 \setminus K$ on its distinguished (geometric Borel) ray
is a **Donaldson--Thomas invariant / BPS degeneracy** of the associated
$3$d $\mathcal{N}=2$ theory $T[K]$:

$$
  \mathfrak{S}(K) \;=\; \Omega_{\mathrm{DT}}(K) \;=\; \dim \mathcal{H}_{\mathrm{BPS}}(T[K]),
$$

where $\mathfrak{S}(K)$ is the Stokes constant, $\Omega_{\mathrm{DT}}(K)$ the
Donaldson--Thomas / Kontsevich--Soibelman invariant of the $q$-difference
structure, and $\mathcal{H}_{\mathrm{BPS}}(T[K])$ the space of BPS states whose
graded dimension categorifies the $3$d index.

**The sign.** Here $\dim$ is the graded dimension $\sum_k (-1)^k \dim \mathcal{H}^k$, an Euler characteristic that can be negative. As an ordinary
dimension the second equality would be false for some Stokes constants. For the knot $5_2$ the Stokes matrix $S^+$ of Garoufalidis, Gu and Mariño at
$q \to 0$ and $x = 1$ is a product of three elementary factors, and the Stokes constants in them are $-3$, $3$ and $4$
\cite{garoufalidis-gu-marino2023peacock}. No space has the dimension $-3$.

**What is missing.** Every integer is an Euler characteristic of some graded space. So the two equalities have content only once
$\Omega_{\mathrm{DT}}(K)$ and $\mathcal{H}_{\mathrm{BPS}}(T[K])$ are defined without the Stokes constant, and for a general hyperbolic knot no such
definition is given here.

For the general setting of the middle term: a BPS structure $(Z, \Gamma, \Omega)$ carries Donaldson--Thomas invariants $\Omega(\gamma)$, and to it is attached a Riemann--Hilbert problem \cite[§2, §4]{bridgeland2016}. For finite, uncoupled, integral BPS structures that problem has an explicit solution in products of gamma functions \cite[§3.2]{bridgeland2016}. The knot BPS structures in this conjecture are not shown to be uncoupled, so that result is context, not a case of the conjecture. On the state-integral side, one-dimensional state integrals of products of Faddeev quantum dilogarithms, including those of $4_1$ and $5_2$, are finite sums of products of a $q$-series and a $\tilde q$-series, and the generating $q$-series is admissible in the sense of Kontsevich--Soibelman \cite[§1.1, §1.3--1.4]{garoufalidis-kashaev2017}. The theorem there is proved for a family of one-dimensional state integrals; the multi-dimensional statement is described as well known to experts but is not proved in that source, so any use of the factorisation beyond one-dimensional integrals rests on the unproved case \cite[§1.1]{garoufalidis-kashaev2017}. The same one-dimensional state integrals have been evaluated at rational points, that is at $q$ a root of unity, in terms of the Rogers dilogarithm, the cyclic quantum dilogarithm and truncated state sums \cite[§1.3]{garoufalidis-kashaev2015}. The :refterm[aether]{#meqou-annexes:aether} value $q_0$ is real and greater than $1$, not a root of unity, so those evaluations bear on the fibre-level state integral and not directly on its archimedean evaluation at $q_0$; a numerical agreement there would be a cross-check, not an input.

The first equality is
\cite[Conj.~3(d)]{garoufalidis-gu-marino2023peacock}, *"the Stokes
constants are integers corresponding to the Donaldson--Thomas invariants and the
BPS degeneracies"*, which Garoufalidis--Gu--Mariño state as a **conjecture and
do not prove for any knot**, $4_1$ included. What they prove is their
Conjecture 5 for $4_1$ and $5_2$ (their Theorem 6, via Theorems 17 and 25), and
they verify Conjecture 4 for both knots by computation (§5.2, §6.2). The second is the \cite{gukov-pei-putrov-vafa2017} (GPPV) realisation of the
DT/BPS count as the graded dimension of the fivebrane BPS Hilbert space of
$T[M_3]$ on $M_3 \times D^2$, categorifying the $3$d $\mathcal{N}=2$ indices. The
$3$d--$3$d dictionary itself, namely the assignment of a $3$d $\mathcal{N}=2$ theory
$T[M]$ to an ideally triangulated $3$-manifold, with $S^3 \setminus 4_1$ worked
explicitly, and the assembly of its $S^3_b$ partition function (the state integral
whose Stokes constants appear above) from tetrahedron factors, is
\cite[§4.1, §4.6, §6.3]{dimofte-gaiotto2011}. The $3$d index of that theory is
\cite{dimofte-gaiotto-gukov2013} (DGG).

Part of the second equality is a theorem on a restricted class: \cite{murakami-y2022}
proves that for plumbed $3$-manifolds with negative-definite linking matrix the
Witten--Reshetikhin--Turaev invariant is the radial limit of the homological block
$\hat{Z}$. That class consists of closed manifolds; $S^3 \setminus K$ for a
hyperbolic knot is cusped and not plumbed, so the result does not reach the objects
this conjecture quantifies over, and the identification $\Omega_{\mathrm{DT}}(K) = \dim \mathcal{H}_{\mathrm{BPS}}(T[K])$
stays an assumption rather than a citation.

The integrality of the knot invariants is not settled in the adjacent literature either. Stavros Garoufalidis and Don Zagier construct a matrix of periodic holomorphic $q$-series from the factorisation of the Andersen--Kashaev state integral whose radial asymptotics match the Kashaev invariant and relate to the rotated $3$d index $\mathrm{Ind}_K(q)$ on $4_1$ and $5_2$ \cite[§1, §2.3, §4]{garoufalidis-zagier2023}; that matrix-valued $q$-series supplies holomorphic-block background rather than a proof of Conjecture 3(d). Likewise, for the figure-eight and three-twist knots, Mariño and Rella study the resummed WKB wave function of complex Chern--Simons theory at rational points; conjectured integrality of its holomorphic blocks makes apparent singularities at roots of unity cancel against the anti-holomorphic blocks, and they list the interpretation of that integrality as an enumerative or BPS-counting problem in the dual supersymmetric theory as an open question \cite[§3.2, §6]{mario2023}. Those integers belong to a convergent $q$-series, not to the resurgent Stokes constants $\mathfrak{S}(K)$ above, so this is adjacent context and neither supports nor refutes the first equality. Whether the holomorphic-block integers and the Stokes constants of the same knot are related is not checked here.

**The BPS sector: the non-degeneracy result**

Two published knot-homology/BPS bridges live in the literature, and they identify
**different** BPS spaces:

| Bridge | BPS sector | $4_1$ count |
|--------|-----------|-------------|
| Gukov--Stošić \cite{gukov-stosic2012} | **open** BPS states (conormal $L_K \subset T^*S^3$; colored HOMFLY-PT homology) | $\det(4_1) = 5$ |
| GPPV \cite{gukov-pei-putrov-vafa2017} + GGM Conj 3(d) | **closed** / state-integral ($\hat{Z}$; resurgent Stokes) | $3$ |

The closed-sector entry is the $4_1$ Stokes integer of GGM eq. (60) (§3.1, *the
$4_1$ knot when $u = 0$*). The integer $4$ in GGM eqs. (96)/(98) is
**$5_2$ data** (§3.2), not $4_1$ data.

The **open**-HOMFLY-PT count is fixed by the knots--quivers correspondence
\cite{kucharski-reineke-stosic-sulkowski2017}: the quiver of a knot has one node per
HOMFLY-PT homology generator, so the $4_1$ open-BPS count is $\det(4_1) = 5$.

That count is **read off a published quiver, not inferred from the determinant**.
Singh et al. \cite{singh-physrevd108106023} give the figure-eight explicitly, as a
motivic sum over $d_1 + \cdots + d_5 = r$ with a symmetric $5 \times 5$ matrix
$C_{4_1}$: five nodes, directly. The correspondence's rule, that node count equals
determinant, is itself confirmed at four knots rather than at one, so the
identification is not a coincidence of the figure-eight:

| knot | published quiver | $\det$ |
|---|---|---|
| $3_1$ | $3 \times 3$ (worked trefoil of \cite{kucharski-reineke-stosic-sulkowski2017}) | $3$ |
| $4_1$ | $5 \times 5$ | $5$ |
| $6_1$ | $9 \times 9$ | $9$ |
| $8_1$ | $13 \times 13$ | $13$ |

All four counts equal $1 + 4pm$, the determinant of the double twist knot
$K(p, -m)$ implied by the Alexander polynomial of \cite{singh-physrevd108106023}.
Since $5 \neq 3$, the **open**-HOMFLY-PT Gukov--Stošić bridge does *not* reproduce
the $4_1$ Stokes integer $3$ of GGM eq. (60) and does *not* license
$A_\omega = 3$. Only the **closed**-sector bridge stated above relates to that
integer; its $q \to 0$ anchor $S^+(0)_{01} = 3$ is proved
unconditionally.

The **closed**-sector bridge is therefore adopted. It is *not* the open-HOMFLY-PT bridge.

**The hypothesis**

The bridge consists of two identifications between integers, for every knot $K$:
$\mathfrak{S}(K) = \Omega_{\mathrm{DT}}(K)$ (GGM Conjecture 3(d)) and
$\Omega_{\mathrm{DT}}(K) = \dim \mathcal{H}_{\mathrm{BPS}}(T[K])$ (GPPV).
These are the conjecture's *inputs*; neither asserts a value of $A_\omega$.
Neither is established (the general statement is open for every knot, $4_1$
included). Downstream results take the bridge as an explicit hypothesis and are
proved conditionally on it, following the same pattern as the
[Kashaev–Murakami–Murakami volume conjecture](kashaev-volume-conjecture.md).
