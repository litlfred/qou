The Tier-B pure-mathematics layer decomposes into six standalone `[[lean_lib]]` targets (`1,465` `.lean` modules in `lakefile.toml`, sharing `srcDir = "."` alongside `MathlibExt` and cross-paper `ugb`) engineered for independent publication on the Lean Reservoir index. Every package compiles with `autoImplicit = false`, depends exclusively on `Mathlib4` and preceding pure-mathematics targets, and carries zero upward imports into `QOU.*`:

```mermaid
flowchart TD
  M0["Mathlib4 + ugb (HeckeGS, 47 modules)"]
  MA["Tier-A: MathlibExt (295 modules: LaurentUnits, CategoricalPolyJets, DividedPowerHurwitzRing, MotivicPeriodFiltration, PagedSpectralSequence, HomotopyLifting, CechGerbe, StackGerbe)"]
  L5["QCalculus (75 modules: Thomae-Jackson q-Calculus, Habiro Cyclotomic Rings, Faddeev Modular Double)"]
  L2["TwistedFrobeniusHopf (24 modules: Nakayama Twist, Sweedler H_4 & Jet Iso, Star-Frobenius Cones)"]
  L3["ToricConicOpt (19 modules: Ordered-Field LP/SDP Duality, SymmetryReducedDualCertificate, NuclearChamberGS)"]
  L4["CompactQuantumMetrics (37 modules: Finite Rieffel Metrics, O_q(SU(2)) Haar/Little-q-Jacobi, Block SDP Rank)"]
  L1["HeckeTemperleyLieb (532 modules: H_n(q) Rewriting, Markov Radical & TL_n, Integral Jucys-Murphy & Hoefsmit)"]
  L6["BraidKnotOctonion (778 modules: Artin Braids, q-Zeilberger Bar Parity, Vassiliev 4T, Bring Sigma_4, Octonion G_2/SU(3))"]

  M0 --> MA
  MA --> L5
  MA --> L2
  MA --> L3
  L3 --> L4
  L2 --> L1
  L4 --> L1
  L5 --> L6
  L4 --> L6
  L1 --> L6
```

| Reservoir `[[lean_lib]]` target | Modules | Root namespace & key sub-namespaces | Core mathematical scope | Ground-ring generality |
|---|---:|---|---|---|
| **HeckeTemperleyLieb** | $532$ | `HeckeTemperleyLieb.*` (*Mathlib*, *BraidKnot*) | Type-$A_{n-1}$ Iwahori--Hecke algebras, Kang--Lee--Lee--Oh Gröbner--Shirshov normal forms, Markov trace radical and $TL_n(q)$ Catalan quotient, integral Jucys--Murphy symmetric centers, Young--Hoefsmit seminormal matrices and $q$-factorial Schur products | `[CommRing R]`, $q \in R^\times$ (field for seminormal blocks) |
| **TwistedFrobeniusHopf** | $24$ | `TwistedFrobeniusHopf.*` | Nakayama-twisted ambidextrous Frobenius adjunctions, Sweedler $H_4$ Frobenius and jet isomorphisms, splay bialgebras, positive $\ast$-Frobenius Gram cones | `[CommRing R]` / $\ast$-ordered ring $R$ |
| **ToricConicOpt** | $19$ | `ToricConicOpt.*` | Exact Farkas, LP, and SDP weak/strong duality over ordered fields, group-averaged symmetry-reduced dual certificates, hyperbolic angle-structure polytopes, Sturmfels--Thomas toric/chamber Gröbner bases | `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` & `ℕ^k` |
| **CompactQuantumMetrics** | $37$ | `CompactQuantumMetrics.*` | Finite Rieffel compact quantum metric spaces, GNS radical quotients, Woronowicz $O_q(\mathrm{SU}(2))$ PBW basis, Haar state positivity, Hankel moment kernels, little-$q$-Jacobi orthogonal polynomials, ordered-field SDP rank equality | `[CommRing R]` & ordered fields |
| **QCalculus** | $75$ | `QCalculus.*` (*BraidKnot*) | Thomae--Jackson $q$-derivatives and $q$-integrals, Gaussian binomials, Habiro cyclotomic ring homomorphisms and Newton ladders, Faddeev modular-double quantum dilogarithm uniqueness and cyclic $\zeta(4)$ ring bridges | `[CommRing R]` / ordered rings, $q \neq 1$ |
| **BraidKnotOctonion** | $778$ | `BraidKnotOctonion.*` (*Vassiliev*, *AlphaShiftTorus*) | Artin braid towers, $A$-polynomial and $q$-Zeilberger bar-parity recurrences, Vassiliev chord diagrams and Bar-Natan four-term ($4T$) weight systems, Bring's genus-$4$ curve $\Sigma_4$ ($\chi_{\mathrm{eu}} = -6$, $S_5/A_5$), octonionic $G_2 / \mathrm{SU}(3)$ stabilizer algebra | `[CommRing R]` |
