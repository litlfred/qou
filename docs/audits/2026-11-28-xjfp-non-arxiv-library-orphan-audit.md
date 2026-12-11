# Non-arXiv `library/` Orphan Audit & Bibliography Registration (`qou-xjfp`, 2026-11-28)

## Summary of Inventory (`247` Non-arXiv Directories in `library/`)

Scanning all `247` non-`arxiv-*` document directories in `library/` on `origin/main` (after PR `#10229`) found `62` non-duplicate, non-container directories not yet referenced by any `folio/references/*.json` `library` block (plus `0803219` and `28` `Ingested 2026-... as library/<dir>/` entries missing their derived `library` blocks):

1. **Linked to existing `folio/references/*.json` as primary `library` block (`27` non-arXiv + `28` `Ingested ... as library/` entries):** populated exact `sync-references-library.py` blocks (`docId`, `dir`, `pdf`, `stage`, `pages`, `sections`, `alternates`) and Crossref/OpenAlex journal DOIs.
2. **Linked to existing `folio/references/*.json` via `library.alternates` (`5` published/alternate copies):** recorded secondary journal/preprint copies alongside canonical holdings and enriched `rawdon-simon2001` (*Topology Appl.* **125**, 97–109, 2002) and `tolmachov-zhylinskyi2025` (*Glasgow Math. J.*, 2026).
3. **Registered in `folio/references/` + `folio/schema/references.ts` (`20` `core` & `supporting` works):** `3` `core` (`barrett-westbury1996`, `birman-menasco1993-iii`, `ohtsuki2002problems`) and `17` `supporting` entries with Crossref/OpenAlex-verified metadata and `library` blocks.
4. **Adjudicated `tangential` (`9`) or `not-relevant` (`2`) (`11` total):** documented below per `paper-relevance-triage` (`0` unlinked `core` or `supporting` non-arXiv directories remain in `library/`).

---

## 1. Existing Bibliography Entries Wired to Primary Non-arXiv Holdings (`27`)

| Reference ID | `library/` Dir | Alternates | DOI | Title |
|---|---|---|---|---|
| `gueritaud2006` | `library/0406242v4` | — | `10.2140/gt.2006.10.1239` | On canonical triangulations of once-punctured torus bundles and two-bridge link complements |
| `tubbenhauer-vaz-2023` | `library/104171-rmi-1356` | — | `10.4171/RMI/1356` | Handlebody diagram algebras |
| `deloera-hemmecke-koeppe2013` | `library/19781611972443fm` | — | `10.1137/1.9781611972443` | Algebraic and Geometric Ideas in the Theory of Discrete Optimization |
| `grimus1993lr` | `library/9305356` | — | `—` | Introduction to Left-Right Symmetric Models |
| `pimsner-popa-1986` | `library/asens-1986-4-19-1-57-0` | — | `10.24033/asens.1504` | Entropy and index for subfactors |
| `gellmannoakesrenner1968` | `library/behavior-of-current-divergences-undersu3su3` | — | `10.1103/PhysRev.175.2195` | Behavior of Current Divergences under SU(3) x SU(3) |
| `walker-loud-2019` | `library/cd2018-045` | `arxiv-1907.05459v1` | `—` | On the Cottingham formula and the electromagnetic contribution to the proton-neutron mass splitting |
| `du1995weyl` | `library/du-1995-algebra-colloq-2-363` | — | `—` | A note on quantized Weyl reciprocity at roots of unity |
| `du-fu-qschur-survey` | `library/du-fu-quantum-gln-qschur-survey` | — | `—` | Quantum gl_n, q-Schur algebras and their infinite/infinitesimal counterparts |
| `erlijman-wenzl-2007` | `library/erlijman-wenzl-pjm-231-2` | — | `10.2140/pjm.2007.231.361` | Subfactors from braided C* tensor categories |
| `furey2018` | `library/furey-2018-epjc-78-375` | — | `10.1140/epjc/s10052-018-5844-7` | $SU(3)_C\times SU(2)_L\times U(1)_Y(\times U(1)_X)$ as a symmetry of division algebraic ladder operators |
| `aiston-morton-1997` | `library/hecidem` | `arxiv-q-alg-9702017v2` | `10.1142/S0218216598000243` | Idempotents of Hecke algebras of type A |
| `kuperberg1996spiders` | `library/kuperberg-1996-cmp-180-109-spiders` | — | `—` | Spiders for Rank 2 Lie Algebras |
| `kwiat2024` | `library/kwiat-2024-jhepgc-elementary-fermions` | — | `—` | Elementary Fermions: Strings, Planck Constant, Preons and Hypergluons |
| `romiti-2022` | `library/lattice2021-543` | `arxiv-2202.01613v1` | `—` | The neutron-proton mass difference |
| `lee-yang-1956` | `library/lee-yang-1956-physrev-104-254` | — | `10.1103/PhysRev.104.254` | Question of Parity Conservation in Weak Interactions |
| `geer-patureau-mirand-turaev-2009` | `library/modified-quantum-dimensions-and-re-normalized-link-invariant` | — | `10.1112/S0010437X08003795` | Modified quantum dimensions and re-normalized link invariants |
| `can-qcdsf-2025` | `library/physrevd111094513` | `arxiv-2501.08619v2` | `10.1103/PhysRevD.111.094513` | Lattice QCD calculation of the Compton amplitude subtraction function |
| `lickorish1993skeins` | `library/pjm-v159-n2-p06-s` | — | `10.2140/pjm.1993.159.337` | Skeins and handlebodies |
| `proctor1988` | `library/proctor1988` | — | `10.1007/BF01404455` | Odd symplectic groups |
| `gasser-leutwyler-rusetsky-2020-epjc` | `library/s10052-020-08615-2` | `arxiv-2008.05806v2` | `10.1140/epjc/s10052-020-08615-2` | Sum rule for the Compton amplitude and implications for the proton–neutron mass difference |
| `kauffman-tlcat` | `library/tlcat` | — | `—` | The Temperley-Lieb Category |
| `turaev1988` | `library/turaev1988` | — | `10.1007/BF01393746` | The Yang-Baxter equation and invariants of links |
| `jones2015vonneumann` | `library/vonneumann2015` | — | `—` | Von Neumann Algebras |
| `woronowicz1987-twisted-su2` | `library/woronowicz1987-twisted-su2` | — | `10.2977/prims/1195176848` | Twisted SU(2) group. An example of a non-commutative differential calculus |
| `wu1957parity` | `library/wu-1957-physrev-105-1413` | — | `10.1103/PhysRev.105.1413` | Experimental Test of Parity Conservation in Beta Decay |
| `murakami-murakami-okamoto-takata-yokota2002` | `library/0803219` | — | `10.1080/10586458.2002.10504485` | Kashaev's Conjecture and the Chern-Simons Invariants of Knots and Links |

### 1b. Additional `Ingested ... as library/` Entries Wired (`28`)

`alvarado-aranda-2018` (`library/arxiv-1807.01453v2`), `bakshi-gupta-2020` (`library/arxiv-1904.05612v3`), `borsanyi-et-al-2015` (`library/arxiv-1406.4088v2`), `chamseddine-connes-2008-why-sm` (`library/arxiv-0706.3688v1`), `chamseddine-connes-marcolli-2007` (`library/arxiv-hep-th-0610241v1`), `crivellin-matias-2022` (`library/arxiv-2204.12175v1`), `czakon-gluza-hejczyk-2003` (`library/arxiv-hep-ph-0210230v2`), `doty-giaquinto-2002` (`library/arxiv-math-0108046v3`), `dudek-edwards-thomas-2012` (`library/arxiv-1203.6041v2`), `fileviezperez-ohmer-2017` (`library/arxiv-1612.07165v2`), `gasser-hoferichter-leutwyler-rusetsky-2020` (`library/arxiv-1506.06747v3`), `gasser-leutwyler-rusetsky-2021` (`library/arxiv-2003.13612v3`), `geer-patureau-mirand-turaev-2013` (`library/arxiv-0711.4229v2`), `giusti-et-al-2017` (`library/arxiv-1704.06561v2`), `hadji-morton-2009` (`library/arxiv-math-0408078v2`), `horsley-et-al-2012-octet-baryon` (`library/arxiv-1206.3156v2`), `horsley-et-al-2016-qcd-qed` (`library/arxiv-1508.06401v2`), `kauffman-lomonaco-2007` (`library/arxiv-quant-ph-0606114v3`), `kuperberg1991g2` (`library/arxiv-math-9201302v1`), `li-zhou-zhou-2019` (`library/arxiv-1903.10084v2`), `lukac-2001` (`library/arxiv-math-0110119v1`), `morton-2001-skein-murphy` (`library/arxiv-math-0102098v1`), `pati2017` (`library/arxiv-1706.09531v1`), `senjanovic2011` (`library/arxiv-1107.5322v1`), `sutton-tubbenhauer-wedrich-zhu-2023` (`library/arxiv-2105.07724v2`), `walker-loud-carlson-miller-2012` (`library/arxiv-1210.7777v1`), `zhao-tang-wan-2021` (`library/arxiv-2111.13842v1`), `zhao-wu-ababekri-2023` (`library/arxiv-2304.04367v1`).

## 2. Published / Alternate Copies Added to `library.alternates` (`5`)

| Reference ID | Primary `docId` | Added Alternate `docId` | DOI | Title |
|---|---|---|---|---|
| `barrett1993` | `library/arxiv-hep-th-9310164v2` | `library/1-s20-s000187089891800x-main` | `10.1006/aima.1999.1800` | Spherical categories |
| `rawdon-simon2001` | `library/arxiv-math-0108215v1` | `library/1-s20-s0166864101002632-main` | `10.1016/S0166-8641(01)00263-2` | Moebius energy of thick knots |
| `zagier-dilogarithm` | `library/zagier-the-dilogarithm-function` | `library/fulltext` | `10.1007/978-3-540-30308-4_1` | The dilogarithm function |
| `tolmachov-zhylinskyi2025` | `library/arxiv-2507.19896v1` | `library/generalised-markov-traces-and-jucys-murphy-element` | `10.1017/S0017089526101050` | Generalized Markov traces and Jucys-Murphy elements |
| `borodin-okounkov-olshanski2000` | `library/arxiv-math-9905032v2` | `library/s0894-0347-00-00337-4` | `10.1090/S0894-0347-00-00337-4` | Asymptotics of Plancherel measures for symmetric groups |

## 3. Newly Registered `core` & `supporting` Non-arXiv Entries (`20`)

| Reference ID | `library/` Dir | Verdict | DOI | Title | Triage Scope |
|---|---|---|---|---|---|
| `barrett-westbury1996` | `library/s0002-9947-96-01660-1` | `core` | `10.1090/S0002-9947-96-01660-1` | Invariants of piecewise-linear 3-manifolds | Barrett–Westbury state-sum 3-manifold invariant over spherical categories |
| `birman-menasco1993-iii` | `library/pjm-v161-n1-p02-p` | `core` | `10.2140/pjm.1993.161.25` | Studying links via closed braids. III. Classifying links which are closed 3-braids | classification of oriented links representable as closed 3-braids (B_3 particle sector) |
| `ohtsuki2002problems` | `library/m4-24` | `core` | `10.2140/gtm.2002.4.377` | Problems on invariants of knots and 3-manifolds | RIMS problem list on Jones, Kashaev, Volume Conjecture, Ohtsuki, and Habiro invariants |
| `halverson1995` | `library/1-s2-0-0097316595900136-main` | `supporting` | `10.1016/0097-3165(95)90013-6` | A q-rational Murnaghan-Nakayama rule | q-rational Murnaghan-Nakayama character formula for Iwahori-Hecke / quantum GL_n |
| `kim-kusner1993` | `library/52036` | `supporting` | `10.1080/10586458.1993.10504264` | Torus Knots Extremizing the Möbius Energy | symmetric criticality and Möbius energy of torus knots and links |
| `pemantle-wilson-melczer2024` | `library/acsv231201` | `supporting` | `10.1017/9781108874144` | Analytic Combinatorics in Several Variables | multivariate saddle-point asymptotics for rational/holonomic generating functions |
| `boden-shimoda2023` | `library/amc-2730` | `supporting` | `10.26493/1855-3974.2730.6ac` | Braid representatives minimizing the number of simple walks | walk models on braids for the colored Jones polynomial |
| `black2010thesis` | `library/black-samson-phd2010sp` | `supporting` | `—` | Representations of Hecke Algebras and the Alexander Polynomial | Ph.D. dissertation companion to [black2010] on Hecke seminormal reps and Markov traces |
| `bravyi-gosset-havlicek-schatzki2025` | `library/bq28-r2r7` | `supporting` | `10.1103/bq28-r2r7` | Classical and Quantum Algorithms for Characters of the Symmetric Group | complexity and quantum algorithms for symmetric-group character evaluation |
| `chinta-jorgenson-karlsson-smajlovic2025` | `library/chinta-2025-j-phys-a-math-theor-58-035203` | `supporting` | `10.1088/1751-8121/ada64b` | The discrete analogue of the Gaussian | discrete lattice heat kernel and theta/Bessel discrete Gaussian analogues |
| `chen-chen-zhong2010` | `library/czechmathj-60-2010-1-4` | `supporting` | `—` | Composition-diamond lemma for modules | Gröbner-Shirshov composition-diamond lemma for modules over associative algebras |
| `gresnigt2019sedenions` | `library/eps-hep2019-615` | `supporting` | `10.22323/1.364.0615` | Sedenions, the Clifford algebra Cl(8), and three fermion generations | division-algebra and Clifford-algebra three-generation fermion lineage |
| `langeloh2024` | `library/exploring-the-geometric-buchberger-algorithm-in-integer-prog` | `supporting` | `10.1145/3666000.3669706` | Exploring the Geometric Buchberger Algorithm in Integer Programming | toric Gröbner bases and geometric Buchberger integer programming |
| `funaba-ohara2014` | `library/funaba-2014-j-phys-conf-ser-544-012019` | `supporting` | `10.1088/1742-6596/544/1/012019` | Möbius invariant energy of tori of revolution | Möbius-invariant conformal surface and knot energies |
| `feray-sniady2011zonal` | `library/hal-01215114` | `supporting` | `—` | Dual combinatorics of zonal polynomials | combinatorial character / zonal spherical function asymptotics |
| `li2025braid` | `library/li-braid-closures` | `supporting` | `—` | Knot polynomials on braid closures | Jones and Alexander polynomial evaluations on 3-braid closures |
| `mfo2012-knot-invariants` | `library/oberwolfachreports1223-v20120708-9-40` | `supporting` | `10.4171/OWR/2012/28` | Invariants in Low-Dimensional Topology and Knot Theory (Oberwolfach Report No. 28/2012) | MFO workshop proceedings on quantum and low-dimensional knot invariants |
| `cui2016thesis` | `library/qt2pf5d0mn` | `supporting` | `—` | Higher Categories and Topological Quantum Field Theories | G-crossed braided spherical fusion categories and Turaev-Viro state-sum TQFTs |
| `blatt-vorderobermeier2019` | `library/s00526-018-1443-6` | `supporting` | `10.1007/s00526-018-1443-6` | On the analyticity of critical points of the Möbius energy | real-analyticity of smooth critical knots of O'Hara's Möbius energy |
| `silliman1963` | `library/silliman1963-smoke-rings` | `supporting` | `10.1086/349764` | William Thomson: Smoke Rings and Nineteenth-Century Atomism | history of Kelvin's vortex-ring atomism (1867–1906) |

## 4. `tangential` & `not-relevant` Non-arXiv Directories (`11`)

| `library/` Dir | Verdict | Identification & Rationale |
|---|---|---|
| `library/1-s20-s002212362200012x-main` | tangential (published copy of `arxiv-2007.13108v1`) | R. Eldan & O. Shamir, *Log concavity and concentration of Lipschitz functions on the Boolean hypercube*, *J. Funct. Anal.* **282**, `109392` (2022) — same work adjudicated `tangential` in `2026-11-22-uncited-library-relevance-verdicts.md` |
| `library/s00209-021-02825-4` | tangential (published copy of `arxiv-1706.06168v3`) | J. Leake, *A representation theoretic explanation of the Borcea–Brändén characterization*, *Math. Z.* **300**, 1393–1434 (2022) — same work adjudicated `tangential` in `2026-11-22-uncited-library-relevance-verdicts.md` |
| `library/s0894-0347-08-00618-8` | tangential (published copy of `arxiv-0707.2340v2`) | J. Borcea, P. Brändén, & T. M. Liggett, *Negative dependence and the geometry of polynomials*, *J. Amer. Math. Soc.* **22**(2), 521–567 (2009) — same work adjudicated `tangential` in `2026-11-22-uncited-library-relevance-verdicts.md` |
| `library/mod-phi-convergence-approximation-of-discrete-measures-and-2` | tangential | R. Chhaibi, F. Delbaen, P.-L. Méliot, & A. Nikeghbali, *Mod-φ convergence, approximation of discrete measures and Markov chains*, *Ann. Inst. Fourier* — companion to `arxiv-1304.2934v4` / `arxiv-1705.10485v2` (`tangential` probability background) |
| `library/72-4-841` | tangential | K.-I. Kondo, *Euclidean quantum gravity on a flat lattice*, *Prog. Theor. Phys.* **72**(4), 841–852 (1984) — hypercubic lattice Regge/gravity formulation, no braid/Hecke/hyperbolic content |
| `library/akemann-2022-j-phys-a-math-theor-55-194002` | tangential | G. Akemann, V. Gorski, & M. Kieburg, *Consecutive level spacings in the chiral Gaussian unitary ensemble*, *J. Phys. A* **55**, `194002` (2022) — chiral RMT spacing distributions |
| `library/download` | tangential | S. G. Bobkov & F. Götze, *Concentration of empirical distribution functions with applications to non-i.i.d. models*, *Bernoulli* **16**(4), 1385–1414 (2010) — general Kolmogorov/Wasserstein concentration |
| `library/download-1` | tangential | K. Funano, *Central and L^p-concentration of 1-Lipschitz maps into ℝ-trees*, *J. Math. Soc. Japan* **61**(2), 483–506 (2009) — metric-measure concentration into ℝ-trees |
| `library/s00453-026-01372-w` | tangential | S. Duppala, G. Z. Li, J. Luque, A. Srinivasan, & R. Valieva, *Concentration of submodular functions and read-k families under negative dependence*, *Algorithmica* (2026) — discrete probability concentration |
| `library/07243231` | not-relevant (5-pp. zbMATH review snippet) | 5-page zbMATH review printout (`Zbl 07243231`) of Elias–Makisumi–Thiel–Williamson *Introduction to Soergel Bimodules* (2020), not the 588-page monograph itself |
| `library/2023unat1343` | not-relevant (administrative legal PDF) | United Nations Appeals Tribunal judgment `2023-UNAT-1343` (*Raschdorf*) — unrelated administrative employment ruling |
