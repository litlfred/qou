Classical hyperbolic geometry on a cusped $3$-manifold $M = \mathbf{S}^3 \setminus K$ is intrinsically of Lie rank $1$: the complete finite-volume hyperbolic structure of Thurston \cite{thurston1978} and Neumann--Zagier \cite{neumann-zagier1985} determines a discrete faithful holonomy representation $\rho : \pi_1(M) \to \mathrm{PSL}(2,\mathbb{C})$ whose peripheral restriction maps meridian and longitude into a Borel subgroup of $\mathrm{PSL}(2,\mathbb{C})$. The resulting eigenvalue locus cuts out the classical $A$-polynomial curve, and its $q$-holonomic colored-Jones quantization acts through peripheral-torus Kauffman-bracket skein modules \cite{garoufalidis2004,garoufalidis-le-2005,le2006,arxiv-hep-th-0306165v1,gelca-nagasato}. Likewise, the quantum-dilogarithm and quantum-Teichmüller state-integral invariants constructed on ideal triangulations \cite{faddeev_kashaev1994,kashaev1997,hikami2006,baseilhac-benedetti2007,baseilhac-benedetti-fibred,dimofte-gukov-lenells-zagier-2009,dimofte-garoufalidis-2013,andersen-kashaev2014}, together with the triangulated $3\mathrm{d}$--$3\mathrm{d}$ gauge theories $T^{\mathrm{DGG}}[M]$ of [Conjecture](#conj:mirror-3d-3d-correspondence) \cite{dimofte-gaiotto-gukov2014,arxiv-1803.04009v2}, quantize flat $\mathrm{SL}(2,\mathbb{C})$ or $\mathrm{PGL}(2,\mathbb{C})$ connections and their [quantum Bloch group](#quantum-observable-universe:def:quantum-bloch-group) classes. Geometric invariants read solely from the rank-$1$ hyperbolic holonomy therefore remain confined to the [quantum $\mathrm{SU}(2)$](#quantum-observable-universe:def:quantum-su2) sector ($\dim V = 2$) on a [braid group](#quantum-observable-universe:def:braid-group) closure and cannot by themselves generate a rank-$2$ $\mathrm{SU}(3)$ colour symmetry.

**Higher-rank Ptolemy and $\mathrm{PGL}(n,\mathbb{C})$ gluing varieties**

Passing from rank $1$ to rank $n - 1$ on an ordered ideal triangulation $\mathcal{T}$ of $M$ replaces Thurston's single edge-midpoint parameter by the discrete simplex $\Delta^3_n(\mathbb{Z}) = \{(x_0,x_1,x_2,x_3) \in \mathbb{Z}_{\ge 0}^4 \mid x_0 + x_1 + x_2 + x_3 = n\}$ introduced by Garoufalidis, Thurston, and Zickert \cite{garoufalidis-thurston-zickert2011} (for $n = 2$ see \cite{zickert2009}) and developed for $\mathrm{PGL}(n,\mathbb{C})$ gluing by Garoufalidis, Goerner, and Zickert \cite{garoufalidis-goerner-zickert2012,garoufalidis-goerner-zickert2015} (and, for $n = 2$, by Goerner and Zickert \cite{goerner2015}) as three-dimensional analogues of Fock--Goncharov cluster coordinates on framed local systems. Deleting the four vertices leaves $\lvert\dot{\Delta}^3_n(\mathbb{Z})\rvert = \binom{n+3}{3} - 4$ non-vertex integral points per ideal tetrahedron, coupled across $\lvert\Delta^3_{n-2}(\mathbb{Z})\rvert = \binom{n+1}{3}$ overlapping subsimplices:

- **Rank $1$ ($n = 2$).** Each triangular face $\Delta^2_2$ carries $\binom{4}{2} - 3 = 3$ edge midpoints and zero interior face coordinates; each tetrahedron $\Delta^3_2$ carries $\binom{5}{3} - 4 = 6$ edge coordinates governed by $\binom{3}{3} = 1$ subsimplex.
- **Rank $2$ ($n = 3$).** Matching the $A_2$ root rank of [Proposition](#quantum-observable-universe:prop:a2-from-three-strands) and the $\mathfrak{sl}_3$ framing of [Proposition](#quantum-observable-universe:prop:sl-n-color-framing), each triangular face $\Delta^2_3$ carries $\binom{5}{2} - 3 = 7$ non-vertex coordinates --- $2$ oriented internal coordinates along each of the $3$ edges plus $\binom{2}{2} = 1$ interior face coordinate --- while each tetrahedron $\Delta^3_3$ carries $\binom{6}{3} - 4 = 16$ non-vertex coordinates ($6 \times 2 = 12$ edge points, $4 \times 1 = 4$ face points, and $\binom{2}{3} = 0$ strict tetrahedron-interior points) governed by $\binom{4}{3} = 4$ subsimplices.

On each subsimplex $s \in \Delta^3_{n-2}(\mathbb{Z})$, the Ptolemy variety $P_n(\mathcal{T})$ imposes the homogeneous three-term Plücker--Ptolemy relation

$$
c_{s+1001}\,c_{s+0110} + c_{s+1100}\,c_{s+0011} = c_{s+1010}\,c_{s+0101},
$$

which parametrizes boundary-unipotent $\mathrm{SL}(n,\mathbb{C})$ representations via $2 \times 2$ determinant identities \cite{garoufalidis-thurston-zickert2011} (for $n = 2$, \cite{goerner2015}).

**Three-dimensional $\mathrm{SL}(n,\mathbb{C}) \leftrightarrow \mathrm{PGL}(n,\mathbb{C})$ coordinate-relation duality**

Alongside $P_n(\mathcal{T})$ (the three-dimensional counterpart of Fock--Goncharov $\mathcal{A}$-coordinates), Garoufalidis, Goerner, and Zickert construct the $\mathrm{PGL}(n,\mathbb{C})$ gluing variety $V_n(\mathcal{T})$ (the counterpart of Fock--Goncharov $\mathcal{X}$-coordinates) with one cross-ratio shape variable $z_s \in \mathbb{C} \setminus \{0,1\}$ per subsimplex $s \in \mathrm{sub}_n(\mathcal{T})$ and generalized Neumann--Zagier gluing equations

$$
\prod_{s \in \mathrm{sub}_n(\mathcal{T})} z_s^{A_{p,s}} \prod_{s \in \mathrm{sub}_n(\mathcal{T})} (1 - z_s)^{B_{p,s}} = 1
$$

indexed by non-vertex integral points $p \in \dot{\mathcal{T}}_n(\mathbb{Z})$, whose exponent matrix $(A \mid B)$ has pairwise symplectically orthogonal rows \cite{garoufalidis-goerner-zickert2012}. Passing from $\mathrm{SL}(n,\mathbb{C})$ to its Langlands dual group $\mathrm{PGL}(n,\mathbb{C})$ transposes generators and relations: $P_n(\mathcal{T})$ assigns generators to $\dot{\mathcal{T}}_n(\mathbb{Z})$ and relations to $\mathrm{sub}_n(\mathcal{T})$, whereas $V_n(\mathcal{T})$ assigns generators to $\mathrm{sub}_n(\mathcal{T})$ and relations to $\dot{\mathcal{T}}_n(\mathbb{Z})$, linked by a canonical monomial map $\mu : P_n(\mathcal{T}) \to V_n(\mathcal{T})$ \cite{garoufalidis-goerner-zickert2012}. Whenever every boundary component of $M$ is a torus and $\mathcal{T}$ has $t$ tetrahedra, Euler-characteristic cancellation equalizes all four counts at $\binom{n+1}{3}t$, expanding from $t$ parameters at $n = 2$ to $4t$ parameters at $n = 3$. This coordinate-relation transpose provides a triangulated three-dimensional counterpart to the :refterm[$q$-Langlands dual]{#q-langlands-dual} and the Cartan-folding duality of [Conjecture](#conj:quantum-langlands-dual).

**Quantum torus Weyl algebras and $q$-binomial mutation**

Symplectic orthogonality of the generalized Neumann--Zagier rows permits division-free quantization of the cross-ratio algebra over any commutative ring $R$ carrying an invertible [aether deformation parameter](#quantum-observable-universe:def:aether-parameter) $q \in R^\times$ (with [bar involution](#quantum-observable-universe:def:bar-involution) $q \mapsto q^{-1}$) by Chekhov--Fock--Kashaev quantum torus pairs satisfying the $q$-Weyl commutation law \cite{faddeev_kashaev1994,kashaev1997,dimofte-garoufalidis-2013,andersen-kashaev2014}

$$
U V = q^2 V U.
$$

Within this noncommutative torus, linear sums $U + V$ that drive quantum cluster and Ptolemy mutations expand via Gauss $q$-binomial coefficients without denominators:

$$
(U + V)^2 = U^2 + (1 + q^2) V U + V^2, \qquad (U + V)^3 = U^3 + (1 + q^2 + q^4)(V U^2 + V^2 U) + V^3.
$$

At roots satisfying $1 + q^2 + q^4 = 0$, the cubic expansion collapses to the Frobenius-additive form $U^3 + V^3$ realized on finite three-dimensional clock-and-shift matrices; at generic non-torsion $q$, the middle $(1 + q^2 + q^4)$ terms remain active and encode noncommutative rank-$2$ braiding cross-terms.

**Scope boundary as an open direction**

Although $P_3(\mathcal{T})$, $V_3(\mathcal{T})$, and their symplectic $q$-Weyl quantization furnish a canonical rank-$2$ algebraic gluing and peripheral-skein architecture on triangulated $3$-manifolds, **deriving the framework's $\mathrm{SU}(3)$ colour sector from $\mathrm{PGL}(3,\mathbb{C})$ Ptolemy quantization remains an open structural direction rather than an established result**. Three specific gaps separate existing theorems from a colour closure:

1. **Quantization beyond rank $1$.** Published quantum-Teichmüller and state-integral invariants establish triangulation independence primarily for rank-$1$ $\mathrm{PSL}(2,\mathbb{C})$ / $\mathrm{PGL}(2,\mathbb{C})$ data \cite{baseilhac-benedetti2007,dimofte-garoufalidis-2013,andersen-kashaev2014}; an analytic higher-rank state-integral invariant on $V_3(\mathcal{T})$ evaluated on the real non-torsion locus $q_0 > 1$ has not yet been constructed.
2. **Irreducible versus reducible $\mathrm{PGL}(3,\mathbb{C})$ branches.** Composing the classical hyperbolic holonomy $\pi_1(M) \to \mathrm{PSL}(2,\mathbb{C})$ with the principal representation $\mathrm{PSL}(2,\mathbb{C}) \hookrightarrow \mathrm{PGL}(3,\mathbb{C})$ produces a canonical point of $V_3(\mathcal{T})$ whose invariants factor completely through the $n = 2$ geometry; genuine rank-$2$ content requires non-principal boundary-unipotent $\mathrm{SL}(3,\mathbb{C})$ branches \cite{garoufalidis-thurston-zickert2011,garoufalidis-goerner-zickert2015}.
3. **Intertwining with the three-strand Hecke sector.** No isomorphism has been proved connecting quantized $P_3(\mathcal{T})$ or peripheral $\mathfrak{sl}_3$-skein modules of knot complements to the three-strand Iwahori--Hecke $A_2$ representation of [Proposition](#quantum-observable-universe:prop:a2-from-three-strands) or the framed exchange exponents of [Proposition](#quantum-observable-universe:prop:sl-n-color-framing).
