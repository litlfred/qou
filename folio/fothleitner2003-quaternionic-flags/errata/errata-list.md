Every correction made in this edition is listed here. None is silent: each block keeps the paper's text as printed and states the correction beside it. An entry marked *settled* was adjudicated by the author; one marked *proposed* awaits the author. Entries without a mark are checked computations (in Lean where it says so).

**Quaternionic matrices and flags**

E2.1. [The strict Bruhat normal form](#strict-bruhat-normal-form): the Dieudonné determinant is the residue in $\mathbb{H}^*/[\mathbb{H}^*,\mathbb{H}^*]\cong\mathbb{R}_+$, not in $\mathbb{H}/[\mathbb{H},\mathbb{H}]$; the latter is the additive quotient, which is $\mathbb{R}$.

E2.2. [Sp(n) and its Lie algebra](#sp-in-sl): Gap: "matrices in $\mathrm{Sp}(n)$ have Dieudonné determinant 1" is stated without proof or citation. It holds; a reference is wanted.

E2.3. The Iwasawa decomposition $\mathrm{GL}_n(\mathbb{H})=\mathcal{R}\,\mathcal{U}\,\mathrm{Sp}(n)$ in §7 is stated without proof or citation. In Lean it is `FothLeitner2003.iwasawa_exists`, a `sorry` citing the paper itself.

**Quatrisson and tetraplectic structures**

E3.1 *(settled)*. [Lemma 3.6](#rem:rank-divisible-by-four-withdrawn): false. $\xi=e_{0123}+e_{2345}$ on $\mathbb{R}^8$ is quatrisson of rank $6$. **Settled 2026-12-04 by the author:** false as stated; the lemma is withdrawn. **Corrected 2026-12-15 by the author:** [the rank is $0$, $4$ (exactly when decomposable) or at least $6$](#prop:fl-rank-corrected), and [for Nambu–Poisson structures it is $0$ or $4$](#rem:fl-rank-nambu), so the lemma holds as printed in that case.

**Quatrisson structures on $\mathbb{HP}^1$**

E4.1. [The commutator relations of $\mathfrak{sp}_2$](#sp2-commutator-table): $[S_x,E]=-2H_x$ (printed $2H_x$) and $[S_x,H_x]=2E$ (printed $-2E$). Proposition 4.1 is unaffected.

E4.2 *(settled)*. [The radial factor](#hp1-radial-factor): the sentence before Proposition 4.2 gives $g(\rho)=\frac{1+3\rho^4}{(1+\rho^2)^3}$, which is $\aleph/\chi$; Proposition 4.2 gives $g(\rho)=(1+\rho^2)(1+3\rho^4)$. **Settled 2026-12-04 by the author:** Proposition 4.2 is right; the sentence before it is corrected.

**Quatrisson structures on flag manifolds**

E5.1. [Lemma 5.3](#lem:fl-kappa-multiplicative) has no proof and [Proposition 5.4](#prf:fl-action-multiplicative) is "straightforward": both proofs are supplied. Proposition 5.4 is read with the right action $\Sigma h\cdot g=\Sigma hg$, since $\mathrm{Sp}(n)$ does not act on the left on $\Sigma\backslash\mathrm{Sp}(n)$.

E5.2 *(proposed)*. [Lemma 5.5](#prf:fl-embeddings-respect): false for $n\ge3$. For $A$ a real rotation by $\theta$ in $\mathrm{Sp}(2)$, $\kappa(f_{r,r+1}(A))-f_{r,r+1*}\kappa(A)$ has a coefficient $\tfrac14\sin4\theta$. The sum of two quaternionic line volumes on $\mathbb{H}^2$ is not $\mathrm{Sp}(2)$-invariant, unlike the symplectic form in the Poisson case. [Proposition 5.6](#prf:fl-leaves-in-cells) and Theorem 5.7 rely on the lemma and stay unproved here.

**References**

E-R.1. Draxl, *Skew Fields*, LMS Lecture Note Series 81, is dated 1993 in the bibliography; it was published in 1983.
