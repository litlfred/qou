*A :defterm[flavoured quantum observable universe]{#flavoured-quantum-observable-universe} is a
[quantum observable universe](#def:quantum-observable-universe) together with a second object
$W$ of its category, the :defterm[colour fundamental]{#colour-fundamental}, and the following
data:*

1. *an antisymmetrisation $\pi_3 \colon W \otimes W \otimes W \twoheadrightarrow \Lambda^3 W$,
   an epimorphism;*
2. *a flavour volume constraint, an isomorphism $\varepsilon_3 \colon \Lambda^3 W \cong \mathbf{1}$;*
3. *(generator observability, the quadratic case of condition 3(b) for $W$) for every non-degenerate coform
   $\eta_W \colon \mathbf{1} \to W \otimes W$, the vacuum algebra $R\langle \tau(W)\rangle/(\tau(\eta_W))$ is Noetherian;*
4. *(colour vacuum ring, the colour case of condition 3(b)) with $w = \tau(\varepsilon_3^{-1}) \in \tau(W)^{\otimes 3}$ the
   transcribed volume form, the :defterm[colour vacuum ring]{#colour-vacuum-ring}
   $R\langle \tau(W)\rangle/(\partial_1 w, \dots, \partial_n w)$, the derivation-quotient algebra of $w$
   \cite{dubois-violette2007-multilinear}, is Noetherian.*

*Condition (iii) of the definition of a quantum observable universe, $\Lambda^2 V \cong \mathbf{1}$,
is kept unchanged for the fundamental $V$.*

> **Scope.** This is an **axiom datum**, not a derivation. Nothing in the framework produces
> $W$; the block postulates it. Every $\mathrm{SU}(3)$ statement proved from it ---
> the :refterm[meson]{#categorical-meson} octet, the baryon octet and decuplet, the split-bundle hypercharge relations ---
> is a consequence of the *extended* axioms, and is labelled that way. In this paper
> $W$ is read as the colour triple, so the octet and decuplet statements are the arithmetic of a
> three-dimensional object with these weights and apply to the derived, approximate flavour triple;
> they count colour monomials when read on $W$ itself.

**Why each clause is there.** At the level of a fibre of dimension $n$, the volume constraint
$\Lambda^3 W \cong \mathbf{1}$ is consistent only with $n = 3$ under the classical count, as $\Lambda^2 V \cong \mathbf{1}$ is
with $\dim V = 2$ (for $V$ the rank is carried by the [Noetherian vacuum algebra](#def:quantum-observable-universe) (condition 3(b), former :refterm[N46]{#named-choice-n46}), for $W$ by clause 4, as explained below); the two constraints cannot hold on one fibre, so $V$ and $W$ are different
objects. The constraint alone is not enough: inside the fibre's own category the spin-$1$
object $\mathrm{Sym}^2 V$ is, at $q = 1$, three-dimensional with $\Lambda^3 \cong \mathbf{1}$, but it is
self-dual and yields $\mathrm{SO}(3)$, not $\mathrm{SU}(3)$. Non-self-duality, derived below from clause 3, excludes it, and since
every $\mathrm{SU}(2)$ irrep is self-dual, it excludes every object of the single-fibre
category. So the datum asks for
genuinely new structure, which is the content of the $N = 3$ problem.

**Non-self-duality from clause 3.** Clause 4 fixes $\mathrm{rank}_R\,\tau(W) = 3$. A non-degenerate coform $\eta_W$ would make $R\langle \tau(W)\rangle/(\tau(\eta_W))$ a cup algebra $R\langle x_1, x_2, x_3\rangle/(\sum E_{ij} x_i x_j)$, and over every non-zero commutative ring a cup algebra on three or more generators is neither left nor right Noetherian, whatever the coefficients: an isotropic flag, found over the algebraic closure of a residue field and pulled back, separates an infinite ascending chain of one-sided ideals; over a field this is \cite{zhang1998}, and the passage to a commutative base ring is the residue-field argument just given. So clause 3 holds only when $W$ carries no non-degenerate coform, and for the simple object $W$ every non-zero morphism $\mathbf{1} \to W \otimes W$ is one: $\mathrm{Hom}(\mathbf{1}, W \otimes W) = 0$. The spin-one object $\mathrm{Sym}^2 V$ satisfies clauses 1, 2 and 4 and is self-dual, so clause 4 alone does not give non-self-duality; clause 3 excludes it. The same clause read on $V$ is condition 3(b) itself, which holds at rank two, so clause 3 is the one observability condition applied to both generators.

**A model of non-self-duality.** The octonionic colour triple realises non-self-duality at the level of linear
algebra: the stabilizer $\mathfrak{su}(3) \subset \mathrm{Der}(\mathbb{O})$ of a unit imaginary
leaves no nonzero bilinear pairing $\mathbf{3} \otimes \mathbf{3} \to \mathbf{1}$ invariant.
One object $W$ serves both roles: it is read as the colour fundamental and as the carrier of the light flavour weights, and the two readings are not separated. With antisymmetric matter strands, three quarks on $W$ span only $\Lambda^3 W$, a single state; the decuplet as a colour singlet in $\mathrm{Sym}^3 F \otimes \Lambda^3 C$ \cite{greenberg1964} needs a separate flavour triple $F$, so the multiplet statements here count colour monomials on $W$ and an exact flavour object stays Open. Flavour $\mathrm{SU}(3)$ is approximate.

**Non-self-duality from a central phase.** Non-self-duality also follows from a reason of another kind. Let $z$ be a
monoidal natural automorphism of the identity functor that acts on $W$ by a scalar $\omega$.
Naturality on $\pi_3$ followed by $\varepsilon_3$ forces $(\omega^3 - 1)\cdot \mathrm{id}_{\mathbf{1}} = 0$,
so the volume form fixes the phase to be a cube root of unity; it is not chosen. On a morphism
$\mathbf{1} \to W \otimes W$ the same naturality gives $f = \omega^2 f$, so if $1 - \omega^2$ acts
without torsion on $\mathrm{Hom}(\mathbf{1}, W \otimes W)$, non-self-duality holds. For the fundamental $V$
the degree-2 volume form forces $\omega^2 = 1$, so a central phase never separates $V$ from its
dual; degree 3 is the first degree whose volume form admits a separating phase. This is a
reduction of the datum (the phase is the $N$-ality of $\mathrm{SU}(3)$), not a derivation of $W$:
the object and the phase are still supplied. The balancing twist does not provide the phase,
because it is natural but not monoidal. These statements hold over a generic commutative ring.

**The octonions supply the phase, but only after adjoining $\sqrt 3$.** The complex structure
$J$ on the colour triple (left multiplication by a unit imaginary octonion, $J^2 = -1$,
commuting with the $\mathfrak{su}(3)$ stabiliser) gives
$\Omega = \tfrac12(\sqrt 3\, J - 1)$, which satisfies $\Omega^2 + \Omega + 1 = 0$ and so $\Omega^3 = 1$,
over any commutative ring containing $\tfrac12$ and $\sqrt 3$; it commutes with everything that
commutes with $J$. Over $\mathbb{Q}$ no element $a + bJ$ is a nontrivial cube root of unity,
since $\mathbb{Q}(J) \cong \mathbb{Q}(i)$ does not contain $\omega$. This is a phase on the colour
triple; identifying it with flavour is still open.

**On the octonionic triple the phase is colour's, not flavour's.** Any rational
$6 \times 6$ operator that commutes with three explicit generators of the colour
$\mathfrak{su}(3) \subset \mathrm{Der}(\mathbb{O})$ has the form $a + bJ$. So the commutant of
colour on the octonionic triple is the commutative field $\mathbb{Q}(J)$. Two consequences follow.
First, the phase $\Omega$ above is a function of colour's own complex structure, i.e. it is the
centre of colour $\mathrm{SU}(3)$. Second, no non-abelian flavour algebra can act on the same
six-dimensional carrier while commuting with colour, and over $\mathbb{Q}$ the commutant contains
no nontrivial cube root of unity at all. A flavour $\mathrm{SU}(3)$ that commutes with colour
therefore needs a different carrier, such as a tensor factor or another fibre. What flavour and
colour share is the abstract $\mathbb{Z}/3$ grading forced by any degree-3 volume form, not an
operator. A flavour action that does not commute with colour is not excluded by this argument.

**A fibre label carries the phase, and shows how little the axioms ask.** Give each object
of $\mathbf{C}$ a label in $\mathbb{Z}/3$, with labels adding under $\otimes$ and no
morphisms between different labels. For $\omega$ with $\omega^3 = 1$ the assignment
$z_{(X,g)} = \omega^{g}\,\mathrm{id}_X$ is then a central phase, and $W = (V, 1)$ has no
morphism $\mathbb{1} \to W \otimes W$ because $W \otimes W$ carries label $2$. A volume form
on $V$ lifts to one on $W$ because $1 + 1 + 1 = 0$. This works for every $V$, including
$V = \mathbb{1}$: a one-dimensional $W$ satisfies both flavour conditions. So
$\Lambda^3 W \cong \mathbb{1}$ together with non-self-duality does not force $\dim W = 3$ or a
flavour $\mathrm{SU}(3)$; those need further axioms. The label here is put in by hand, and
deriving it from the :refterm[aether]{#aether} is still open.

**Where the dimension comes from.** At a fibre where the exterior cube is $\Lambda^3$ of an
$N$-dimensional space, $\Lambda^3 W \cong \mathbb{1}$ says $\binom{N}{3} = 1$, and that holds
only for $N = 3$; the weaker epimorphism reading gives only $N \ge 3$. The one-dimensional
$W$ above has $\binom{1}{3} = 0$ and is excluded there. It satisfies the categorical fields
only because the exterior cube is required to be some quotient of $W^{\otimes 3}$, not the
antisymmetric one. The fundamental $V$ has the same feature: $\binom{N}{2} = 1$ forces
$N = 2$ only once $\Lambda^2 V$ is pinned.

**The antisymmetric pin and the braiding scalar on $W$.** The structure now requires the exterior cube to be antisymmetric: the twist acts on $W$ by a scalar $t$, both adjacent crossings act on $\pi_3 \colon W^{\otimes 3} \twoheadrightarrow \Lambda^3 W$ by one scalar $c$, and $1 - c$ is regular on $\mathrm{End}(\mathbf{1})$. That last condition is what excludes the one-dimensional $W$, whose braiding is the identity. Balancing on $\Lambda^3 W \cong \mathbf{1}$ gives
$$
(c^2 t)^3 = 1 ,
$$
so the twist fixes the braiding scalar only up to a cube root of unity. That ambiguity is the $\mathbb{Z}/3$ phase above, and no field of the structure chooses the root. The Drinfeld–Jimbo normalisation is the choice $c^2 t = 1$.

**Rank three from the colour vacuum ring.** Clause 4 fixes $\mathrm{rank}_R\,\tau(W) = 3$ without the classical exterior count. Write $n$ for the rank and $a_k$ for the rank of the degree-$k$ part of the colour vacuum ring, which has $n$ generators and $n$ quadratic relations. Degree $k + 2$ is $\tau(W) \otimes A_{k+1}$ modulo the image of the relations tensored with $A_k$, so $a_{k+2} \ge n\,a_{k+1} - n\,a_k$, the count of Golod and Shafarevich. For $n \ge 4$ this forces $a_{k+1} \ge 2 a_k$, hence $a_k \ge 2^k$. A connected graded Noetherian algebra has subexponential growth \cite{stephenson-zhang1997}, so $n \le 3$. Rank two needs more than Noetherianity, and it is excluded by the colour chirality of :refterm[N34]{#named-choice-n34}: $W \otimes W$ is the direct sum of two non-isomorphic simple objects, so the braiding $c = \tau(\beta_{W,W})$ satisfies a quadratic equation, and after normalisation it is a Hecke symmetry, $(c - q)(c + q^{-1}) = 0$. Its $(-q^{-1})$-eigenspace $\Lambda^2_c W$ is, through the volume form, spanned by $\partial_1 w, \dots, \partial_n w$, so the colour vacuum ring is the quantum symmetric algebra of $c$. The volume form $\Lambda^3 W \cong \mathbf 1$ makes the Hecke rank three, and the Poincaré series of $\Lambda_c W$ is then $1 + nt + nt^2 + t^3$. For an even Hecke symmetry over a field, with $q$ not a root of unity, the quantum symmetric algebra is Koszul and Gorenstein of global dimension equal to the Hecke rank, with Hilbert series $1/P_\Lambda(-t)$ \cite{gurevich1991} \cite{gurevich-saponov2012-braided-algebras} \cite{phung-ho-hai2003-homological-determinant}. So the trivial module has the minimal resolution $0 \to A \otimes w \to A \otimes \mathrm{Rel} \to A \otimes \tau(W) \to A \to R \to 0$, where $\mathrm{Rel} \subset \tau(W)^{\otimes 2}$ is the span of the $n$ quadratic relations \cite{dubois-violette2007-multilinear} \cite{artin-tate-vandenbergh1991}, whose Euler characteristic in each degree is the Hilbert series $1/((1-t)(1 - (n-1)t + t^2))$. At $n = 1$ the ring vanishes in degree two, and at $n = 2$ its ranks run $1, 2, 2, 1, 0, 0, 1$, so a zero degree is followed by a non-zero one, which is impossible for an algebra generated in degree one; Dubois-Violette makes this observation \cite{dubois-violette2007-multilinear}. Koszulity alone would not do: the cubic form $x^3 + y^3$ gives the relations $x^2 = y^2 = 0$, a Noetherian Koszul algebra of infinite global dimension; what the chirality supplies is Koszulity with a resolution of length three. So $n = 3$, and the ranks $a_k = \binom{k+2}{2}$ are those of a polynomial ring in three variables. Conversely, the antisymmetric form $\varepsilon$ on $R^3$ is nondegenerate, cyclic and 3-regular over every commutative ring, and its derivation-quotient algebra is the polynomial ring, which is Noetherian and Koszul, so clause 4 is satisfiable at rank three. The same holds for the $q$-antisymmetric form $w_q = \sum_\sigma (-q)^{\ell(\sigma)} x_{\sigma(1)} x_{\sigma(2)} x_{\sigma(3)}$ whenever $q$ is a unit: it is nondegenerate, twisted cyclic with twist $\mathrm{diag}(q^2, 1, q^{-2})$, and 3-regular, and its derivation-quotient algebra is quantum three-space $x_j x_k = q\,x_k x_j$ ($j < k$), an iterated Ore extension with a PBW basis, hence Noetherian and Koszul. In Lean its colour vacuum ring is built as a quotient of the free algebra, its three relations are shown to be the $q$-commutations, and it is shown to be left Noetherian over every Noetherian commutative ring (`epsqW_isNoetherianRing`); the exponential bound for $n \ge 4$ is `le_three_of_presentation`, the Golod–Shafarevich inequality for the graded pieces of a quadratic presentation over a field is `golodShafarevich`, and the Hecke identity giving the Hilbert series is `cubicHilbert_of_heckeKoszul3`.

**Noetherianity in clause 4 is a premise.** Given the chirality and the volume form of :refterm[N34]{#named-choice-n34}, clause 4 holds exactly when $\mathrm{rank}_R\,\tau(W)$ equals the Hecke rank of $c$. At rank three the colour vacuum ring is Artin–Schelter regular of dimension three, hence Noetherian \cite{artin-tate-vandenbergh1991}; conversely, a Noetherian colour vacuum ring forces $n = 3$, as above. The two ranks are not tied together by the rest of the structure. The Markov trace of the strand algebra sees only the Hecke rank, through $z_3 = q^3/[3]$, while $\tau$ sees only $\mathrm{rank}_R\,\tau(W)$, and a Hecke symmetry of rank three exists on a free module of rank four. Take a Hecke symmetry of rank two on $R^3$ of the Gurevich type, $\hat R = q^2 + q\,e$ with $e = \lvert B\rangle\langle qB^{-1}\rvert$ for $B = \left(\begin{smallmatrix} 0 & 0 & -1 \\ -1 & 0 & 0 \\ q & -q & -1 \end{smallmatrix}\right)$, so that $e^2 = -(q^2+1)\,e$ and $e_1 e_2 e_1 = q^2 e_1$, and glue it to the rank-one symmetry $q^2$ on $R$ by the glueing of Majid and Markl \cite{majid-markl1996-glueing}. The entries of the resulting $16 \times 16$ matrix are polynomials in $q$ with integer coefficients. An exact symbolic computation in $\mathbb Z[q]$ confirms that it satisfies the Hecke and braid relations, and that its exterior powers have ranks $\dim \Lambda^2 = 4$ and $\dim \Lambda^3 = 1$ at $q = 2$. In Lean the Hecke and braid relations hold over every commutative ring with no condition on $q$ (`hecke`, `braid`), and when $q$ and $q^2 + 1$ are units the degree-three part of the quantum exterior algebra is free of rank one (`ker_phi_eq`, `phi_surjective`); the condition on $q^2 + 1$ is needed, since without it that quotient has torsion. So a rank-four colour fundamental carries every other datum of :refterm[N34]{#named-choice-n34}, and only the Noetherian clause excludes it.

**The structure has a model.** The weight-graded ribbon category that realises the [quantum observable universe](#def:quantum-observable-universe) also carries a colour fundamental, once its weight lattice gains a colour plane. Add to the two-dimensional Lorentzian weight lattice of $V$ a second plane with the $A_2$ Cartan form $\left(\begin{smallmatrix} 2 & -1 \\ -1 & 2 \end{smallmatrix}\right)$, and let $W$ have the three weights $(1,0)$, $(0,1)$, $(-1,-1)$ there: each pairs with itself to $2$, distinct ones pair to $-1$, and they sum to zero. Take $\Lambda^3 W = \mathbf{1}$ and let $\pi_3$ be the cross product $W \otimes W \to W^*$ followed by evaluation $W^* \otimes W \to \mathbf{1}$, the determinant of three colour vectors; it is an epimorphism over every commutative ring. The twist acts on $W$ by $t = q^2$, each adjacent crossing acts on $\pi_3$ by $c = -q^{-1}$, so $c^2 t = 1$ is the Drinfeld–Jimbo normalisation, and $1 - c = q^{-1}(q + 1)$ is a unit whenever $q - q^{-1} = q^{-1}(q-1)(q+1)$ is. No two colour weights sum to zero, so $\mathrm{Hom}(\mathbf{1}, W \otimes W) = 0$ and clause 3 holds with no coform to test. The colour plane cannot be left out: in the Lorentzian plane alone, three weights summing to zero with equal self-pairings and equal mutual pairings have every pairing zero, because their Gram matrix would have determinant $3b^2 \ge 0$ while every Gram matrix of that plane has determinant $\le 0$. The model shows that the flavoured structure is consistent with the axioms of a quantum observable universe; it does not derive $W$, which enters through the choice of colour plane.
