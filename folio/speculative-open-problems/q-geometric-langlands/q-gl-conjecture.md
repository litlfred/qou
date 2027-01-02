Let $(\mathbf{C}, A, \tau)$ be a [quantum observable universe](#meqou-foundations:def:quantum-observable-universe) with
[brane](#meqou-annexes:rem:glossary-brane) curve $X$, [quantum gauge group](#meqou-foundations:def:quantum-gauge-group) $G_q$, and $q$-Langlands dual
$\check{G}_q$ ([q-Langlands dual](#def:q-langlands-dual)).

The correspondence below is the aether-level analogue of geometric
Langlands: it relates $\mathcal{D}_q$-modules on the quantum bundle
stack to quasi-coherent sheaves on the moduli of local systems for the
$q$-dual, so that spectral data on one side controls automorphic data
on the other.  At the classical value $q = 1$ it specialises to the
ordinary geometric Langlands equivalence (property 5 below), which
fixes the target that the deformed statement must recover; the parameter
$q$ then deforms that equivalence across the non-torsion locus of the
[aether](#meqou-annexes:rem:glossary-aether).  With this anchor in hand, the
**$q$-Geometric Langlands correspondence** asserts the existence of
an equivalence of $\infty$-categories:

$$
  \mathbb{L}_q \colon
  \mathcal{D}_q\text{-}\mathrm{mod}(\mathrm{Bun}_{G_q}(X))
  \xrightarrow{ \sim }
  \mathrm{QCoh}(\mathrm{LocSys}_{\check{G}_q}(X)).
$$

This equivalence is parametrised by the non-torsion locus $q \in \mathbb{G}_m^{\mathrm{nt}}(k)$ and satisfies five properties:

1. **Hecke compatibility**: Let $\kappa$ be the level of the [$\mathcal{D}_q$-modules](#def:dq-module-bun-g), $\Lambda$ the cocharacter lattice, and
   $$
     \Lambda^\sharp(q, \kappa) = \{\lambda \in \Lambda : q^{\kappa(\lambda, \mu)} = 1 \text{ for all } \mu \in \Lambda\}.
   $$
   For every point $x$ and every dominant $\lambda \in \Lambda^\sharp(q, \kappa)$, $\mathbb{L}_q$ intertwines the Hecke functor $\mathbf{T}_{x,\lambda}^{(q)}$ ([q-Hecke operator](#def:q-hecke-operator)), with kernel the twisted intersection complex of the stratum $\lambda$ of the affine Grassmannian, with tensoring by the tautological bundle $V_\lambda^\sharp(-)_x$ of the metaplectic dual group $H$, whose weight lattice is $\Lambda^\sharp(q, \kappa)$ \cite{finkelberg-lysenko2010-twisted-satake, gaitsgory-lysenko2018-metaplectic}:
   $$
     \mathbb{L}_q \circ \mathbf{T}_{x,\lambda}^{(q)}
     \simeq
     V_\lambda^\sharp(-)_x \otimes \mathbb{L}_q.
   $$
   This presupposes that $\mathrm{Rep}(H)$ acts on the spectral side. Only these $\lambda$ give Hecke functors: twisted intersection complexes exist exactly on the strata with $\lambda \in \Lambda^\sharp(q, \kappa)$ \cite{finkelberg-lysenko2010-twisted-satake}. The same lattice governs the stalks on $\mathrm{Bun}_G(X)$: at a bundle induced from a degree $\lambda$ every $\mathcal{D}_q$-module has stalk zero as soon as $q^{\kappa(\lambda, \mu)} - 1$ is a unit for some $\mu$ ([support](#prop:dq-module-support)), which over a field means $\lambda \notin \Lambda^\sharp(q, \kappa)$. If $q^n - 1$ is a unit for every $n \neq 0$, then $\Lambda^\sharp(q, \kappa)$ is the radical of $\kappa$, so for a non-degenerate level only $\lambda = 0$ is left and the condition is empty. For comparison, outside the locus of the conjecture: if $q$ has finite order $N$, then $\Lambda^\sharp(q, \kappa)$ consists of the $\lambda$ with $N \mid \kappa(\lambda, \mu)$ for all $\mu$.

   **Normalisation.** Where the Hecke condition is empty, it is completed by a Whittaker normalisation: $\mathbb{L}_q$ sends the Poincaré sheaf to the structure sheaf \cite{benzvi-nadler2016-betti, bogdanova2026-quantum-betti}. If, in addition, a monoidal category of spectral origin acts on the automorphic side and $\mathbb{L}_q$ is linear for that action, then an equivalence normalised in this way is unique, by the [uniqueness of a normalised linear equivalence](#prop:normalised-linear-equivalence); at generic $q$ the Hecke functors do not supply such an action, so it is a further presupposition.

2. **Fibre-functor factorisation**: the equivalence factors through
   the fibre functor $\tau$:
   $$
     \mathbb{L}_q = \tau^* \circ \mathbb{L}_q^{\mathrm{Tannakian}}.
   $$
   where $\mathbb{L}_q^{\mathrm{Tannakian}}$ is determined by
   Tannaka--Krein reconstruction for $\check{G}_q$.  Routing the
   equivalence through $\tau$ keeps it compatible with the observation
   frame, so that the dual group is recovered from its representation
   category rather than posited independently.

3. **$q$-Oper locus**: the equivalence $\mathbb{L}_q$ restricts to
   a bijection between $q$-opers ([q-oper](#def:q-oper)) and
   $q$-Hecke eigensheaves
   ([q-Hecke eigensheaf](#def:q-hecke-eigensheaf)):
   $$
     \mathrm{Op}_{\check{G}_q}(X)  \hookrightarrow 
     \mathrm{LocSys}_{\check{G}_q}(X)
     \quad\xrightarrow{\mathbb{L}_q^{-1}}\quad
     \{\text{$q$-Hecke eigensheaves}\}.
   $$
   This pins down which local systems arise as $q$-Hecke
   eigensheaves: the $q$-opers cut out the distinguished spectral
   parameters that the eigensheaves correspond to under $\mathbb{L}_q$.

4. **Kummer constraint**: the equivalence $\mathbb{L}_q$ is
   well-defined as a $\mathbb{G}_m$-family on the non-torsion
   locus $\mathbb{G}_m^{\mathrm{nt}}$.  At roots of unity
   $q \in \mu_n$ the quantum dimension $[n]_q = 0$ vanishes,
   the [Frobenius pairing](#meqou-foundations:def:frobenius-pairing) degenerates, and $\mathbb{L}_q$
   degenerates.  The obstruction
   ([Kummer filtration](#meqou-foundations:rem:kummer-filtration-obstruction))
   persists at all Kummer levels $n \nmid \chi(A)$.

5. **[Classical limit](#meqou-foundations:def:classical-limit-functor)**: as $q \to 1$, $\mathbb{L}_q$ recovers the
   classical Geometric Langlands equivalence \cite{frenkel2007}, proved in the series beginning with \cite{gaitsgory-raskin2024-glc1}.

**Relation to the quantum $q$-Langlands correspondence of Aganagic, Frenkel, and Okounkov.**
Mina Aganagic, Edward Frenkel, and Andrei Okounkov \cite{aganagic2018} establish, for simply-laced $\mathfrak{g}$ and generic parameters, a *quantum $q$-Langlands correspondence* on genus-zero curves ($\mathbb{P}^1$ and $\mathbb{C}^\times$ with tame ramification), relating conformal blocks of the quantum affine algebra $U_\hbar(\widehat{{}^L\mathfrak{g}})$ to deformed $\mathcal{W}_{q,t}(\mathfrak{g})$-algebra blocks across a **two-parameter** deformation $(q, t)$ whose $q \to 1$ limit (at fixed level parameter $\beta$ with $t = q^\beta$) recovers the quantum geometric Langlands correspondence. The conjecture stated above is a different single-parameter formulation rather than a special case of that theorem: it is posed on a compact higher-genus brane curve $X$ (principally Bring's curve of genus $g = 4$, which admits no global multiplicative shift $z \mapsto qz$), deforms the differential along the contact-Reeb splitting $d_q$ via the single [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q \in \mathbb{G}_m^{\mathrm{nt}}$, and specializes directly at $q \to 1$ to the classical (non-quantum) geometric Langlands equivalence.
