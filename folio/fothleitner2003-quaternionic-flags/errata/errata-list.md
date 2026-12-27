Every correction made in this edition is listed here. None is silent: each block keeps the paper's text as printed and states the correction beside it. An entry marked *settled* was adjudicated by the author; one marked *proposed* awaits the author. Entries without a mark are checked computations (in Lean where it says so).

**Quaternionic matrices and flags**

E2.1. [The strict Bruhat normal form](#strict-bruhat-normal-form): the Dieudonné determinant is the residue in $\mathbb{H}^*/[\mathbb{H}^*,\mathbb{H}^*]\cong\mathbb{R}_+$, not in $\mathbb{H}/[\mathbb{H},\mathbb{H}]$; the latter is the additive quotient, which is $\mathbb{R}$.

E2.2. [Sp(n) and its Lie algebra](#sp-in-sl): Gap: "matrices in $\mathrm{Sp}(n)$ have Dieudonné determinant 1" is stated without proof or citation. It holds; a reference is wanted.

E2.3. The Iwasawa decomposition $\mathrm{GL}_n(\mathbb{H})=\mathcal{R}\,\mathcal{U}\,\mathrm{Sp}(n)$ in §7 is stated without proof or citation. In Lean it is `FothLeitner2003.iwasawa_exists`, a `sorry` citing the paper itself.

**Quatrisson and tetraplectic structures**

E3.1 *(settled)*. [Lemma 3.6](#rem:rank-divisible-by-four-withdrawn): false. $\xi=e_{0123}+e_{2345}$ on $\mathbb{R}^8$ is quatrisson of rank $6$. **Settled 2026-12-04 by the author:** false as stated; the lemma is withdrawn. **Corrected 2026-12-15 by the author:** [the rank is $0$, $4$ (exactly when decomposable) or at least $6$](#prop:fl-rank-corrected), and [for Nambu–Poisson structures it is $0$ or $4$](#rem:fl-rank-nambu), so the lemma holds as printed in that case.

**Quatrisson structures on $\mathbb{HP}^1$**

E4.1. [The commutator relations of $\mathfrak{sp}_2$](#sp2-commutator-table): $[S_x,E]=-2H_x$ (printed $2H_x$) and $[S_x,H_x]=2E$ (printed $-2E$). Proposition 4.1 is unaffected.

E4.2 *(settled)*. [The radial factor](#hp1-radial-factor): the sentence before Proposition 4.2 gives $g(\rho)=\frac{1+3\rho^4}{(1+\rho^2)^3}$, which is $\aleph/\chi$; Proposition 4.2 gives $g(\rho)=(1+\rho^2)(1+3\rho^4)$. **Settled 2026-12-04 by the author:** Proposition 4.2 is right; the sentence before it is corrected. The ratio $\aleph/\chi$ in Proposition 4.2 is proved in this edition (`FothLeitner2003.HP1.prop_4_2`); the paper found it by a computer calculation.

E4.3 *(settled)*. [Proposition 4.1](#prf:fl-bruhat-quatrisson-hp1): the proof takes $[\kappa,\kappa]=0$ from $\bigwedge^7\chi(\mathrm{Sp}(2))=0$, but $\dim\mathrm{Sp}(2)=10$. The proposition holds: every term of $[\Lambda,\Lambda]$ has six factors taken from four vectors. A proof is supplied. Lean proves the statement translated to the identity: $\mathrm{Ad}_g[\Lambda,\Lambda]-[\Lambda,\Lambda]=0$, and the invariance of $\kappa$ under $\Sigma$ on both sides (`FothLeitner2003.BruhatQuatrisson.prop_4_1`), and the proposition itself on the Lie group $\mathrm{Sp}(2)$ and the manifold $\Sigma\backslash\mathrm{Sp}(2)$ (`FothLeitner2003.FlagManifold.prop_4_1`). **Settled 2026-12-22 by the author.**

**Quatrisson structures on flag manifolds**

E5.1. [Lemma 5.3](#lem:fl-kappa-multiplicative) has no proof and [Proposition 5.4](#prf:fl-action-multiplicative) is "straightforward": both proofs are supplied. Proposition 5.4 is read with the right action $\Sigma h\cdot g=\Sigma hg$, since $\mathrm{Sp}(n)$ does not act on the left on $\Sigma\backslash\mathrm{Sp}(n)$.

E5.2 *(accepted by the author, 2026-12-18)*. [Lemma 5.5](#rem:fl-embeddings-respect-withdrawn): false for $n\ge3$. For $A$ a real rotation by $\theta$ in $\mathrm{Sp}(2)$, $\kappa(f_{r,r+1}(A))-f_{r,r+1*}\kappa(A)$ has a coefficient $\tfrac14\sin4\theta$. The sum of two quaternionic line volumes on $\mathbb{H}^2$ is not $\mathrm{Sp}(2)$-invariant, unlike the symplectic form in the Poisson case. [Proposition 5.6](#rem:fl-leaves-in-cells-known) and Theorem 5.7 rely on the lemma; see E5.3 and E5.5. The lemma has a [Lean pair](#rem:erratum-e5-2-lean): `FothLeitner2003.BruhatQuatrisson.lemma_5_5_as_printed` (with `sorry`) and `lemma_5_5_false` (proved for every $n\ge3$ and every pair of rows, at $c=3/5$, $s=4/5$).
No change of $\Lambda$ repairs the lemma: for $n=3$ there is no $4$-vector $\Lambda\in\bigwedge^4\mathfrak{sp}_3$ for which both $f_{1,2}$ and $f_{2,3}$ respect $\kappa$ (the linear conditions have full rank and no solution).

E5.3 *(settled)*. [Theorem 5.7](#rem:fl-leaves-are-cells-withdrawn): false for $n=3$. At $\Sigma f_{1,2}(A)$, with $A$ a real rotation by $\theta\notin\tfrac{\pi}{2}\mathbb{Z}$, a point of the $4$-dimensional Bruhat cell of the transposition $(1\,2)$, the Bruhat $4$-vector field $\aleph$ on $\Sigma\backslash\mathrm{Sp}(3)$ has rank $12$ (the image of $\aleph^\sharp\colon\bigwedge^3T^*\to T$ is the whole tangent space), while at the Weyl point of that cell it has rank $4$. So the tetraplectic leaf through such a point is open and is not the cell. In the Poisson case of \cite{lu1999} the same computation gives rank $2$, the cell dimension, on the corresponding cell of $\mathrm{SU}(3)$. **Settled 2026-12-19 by the author:** recorded as an erratum with a [Lean pair](#rem:erratum-e5-3-lean): `FothLeitner2003.LeavesErratum.theorem_5_7_as_printed` (with `sorry`) and `theorem_5_7_false` (proved, rank $12$ at $c=3/5$, $s=4/5$). The same failure holds for every $n\ge3$ and every pair of neighbouring rows: `FothLeitner2003.LeafRank.theorem_5_7_false`. A [corrected theorem](#thm:fl-leaves-are-cells-corrected), with another $4$-vector field and proved in Lean for every $n$, was added on 2026-12-23.

E5.4 *(settled)*. [Proposition 5.1](#prf:fl-bruhat-quatrisson-flag): $\kappa$ descends to $\Sigma\backslash\mathrm{Sp}(n)$ and $\aleph$ is $\Sigma$-invariant, but $[\aleph,\aleph]\ne0$ for every $n\ge3$, so $\aleph$ is a quatrisson structure only for $n\le2$. At the permutation matrix $w$ of $(1\,2)$ the bracket contains $-4[\omega_{12},\omega_{13}]$, where $\omega_{pq}$ is the term of $\Lambda$ that belongs to $p<q$. **Settled 2026-12-22 by the author:** recorded as an erratum with a [Lean pair](#rem:erratum-e5-4-lean) for every $n$: `FothLeitner2003.BruhatQuatrisson.prop_5_1_as_printed` (with `sorry`) and `prop_5_1_false` (proved); `prop_5_1_corrected` proves the part that holds, for every $n$. The proposition is stated in its corrected form, which is proved on the manifold $\Sigma\backslash\mathrm{Sp}(n)$ for every $n$: `FothLeitner2003.FlagManifold.prop_5_1`.

E5.5 *(settled)*. [Proposition 5.6](#rem:fl-leaves-in-cells-known): the tetraplectic leaves do not fill $\mathrm{Sp}(n)$ for any $n\ge2$. At the image under $f_{1,2}$ of a real rotation by $\theta\notin\tfrac{\pi}{2}\mathbb{Z}$ the field $\kappa$ has rank $7+8(n-2)$, which is odd, so no leaf passes through this point. The proposition itself stays without a proof. The same computation gives $\aleph$ the rank $4+8(n-2)$ at a point of a $4$-dimensional cell, so Theorem 5.7 fails for every $n\ge3$. Both ranks are proved in Lean, for a rotation in any two rows: `FothLeitner2003.LeafRank.rank_kappaR_rotG_of_ordered` and `rank_alephR_rotG_of_ordered`. **Settled 2026-12-22 by the author.**

**The dressing action**

E7.1 *(settled)*. [Theorem 7.2](#rem:fl-leaves-are-dressing-orbits-withdrawn): false for every $n\ge2$. The orbits of the dressing action cover $\mathrm{Sp}(n)$, and by E5.5 the leaves do not. **Settled 2026-12-22 by the author.**

**References**

E-R.1. Draxl, *Skew Fields*, LMS Lecture Note Series 81, is dated 1993 in the bibliography; it was published in 1983.
