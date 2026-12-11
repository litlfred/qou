# Intake & Bibliography Registration Audit — `qou-1q3m`, `qou-hrz3`, & `qou-jl8h` (2026-11-28)

## 1. Open-Access Search & Held-Source Verification (`qou-1q3m`, `qou-hrz3`)

### 1.1 OA Availability Check (OpenAlex, Semantic Scholar, Crossref)

| Key | Citation | DOI | OA Status | Action Taken |
|---|---|---|---|---|
| `freedman-he1991` | M. H. Freedman & Z.-X. He, *Divergence-Free Fields: Energy and Asymptotic Crossing Number*, *Ann. of Math.* (2) **134**(1), 189–229 (1991) | `10.2307/2944336` | **CLOSED** (`OpenAlex: is_oa=false`, `SemanticScholar: status=CLOSED`, no repository PDF) | Registered Crossref-verified CSL entry `folio/references/freedman-he1991.json`; verified `ac(L_k, L)` domain against held sources below |
| `laurence-stredulinsky2000` | P. Laurence & E. Stredulinsky, *Asymptotic Massey products, induced currents and Borromean torus links*, *J. Math. Phys.* **41**(5), 3170–3191 (2000) | `10.1063/1.533299` | **CLOSED** (`OpenAlex: is_oa=false`, `SemanticScholar: status=CLOSED`, Sapienza IRIS metadata-only) | Registered Crossref-verified CSL entry `folio/references/laurence-stredulinsky2000.json` |
| `laurence-stredulinsky2000cras` | P. Laurence & E. Stredulinsky, *A lower bound for the energy of magnetic fields supported in linked tori*, *C. R. Acad. Sci. Paris Sér. I Math.* **331**(3), 201–206 (2000) | `10.1016/S0764-4442(00)01598-6` | Elsevier ScienceDirect landing wall (not scraped per anti-bot policy) | Registered Crossref-verified CSL entry `folio/references/laurence-stredulinsky2000cras.json` (the exact `[@Laurence-Stredulinsky00a]` energy-bound companion cited in `komendarczyk2008` §6) |
| `komendarczyk2010` | R. Komendarczyk, *The third order helicity of magnetic fields via link maps. II*, *J. Math. Phys.* **51**(12), `122702` (2010) (`arXiv:0906.3494v2`) | `10.1063/1.3516611` | **OPEN ACCESS** (`arXiv:0906.3494v2`, 19 pp., 13 sections) | Ingested full L1 entry at `library/arxiv-0906.3494v2/` (`0` `.pdf` committed) and registered `folio/references/komendarczyk2010.json` (closes the un-uploaded JMP 2010 sequel gap noted in `docs/audits/2026-08-01-em-linking-reads-round1.md:60–63, 338–340`) |

### 1.2 Verification of `ac(L_k, L)` and Borromean Energy Bounds in Held Primary Sources

1. **Indexing and complement-genus lower bound of `ac(L_k, L)` (`qou-1q3m`):**
   - Held `library/arxiv-0808.1533v1/sections/sec-005-energy-bound.md:62–63` (`[komendarczyk2008]` §6, published as *Commun. Math. Phys.* **292**(2), 431–456, 2009, DOI `10.1007/s00220-009-0896-z`) states Freedman–He's multi-component link inequality verbatim:
     $$E_{3/2}(X) \ge \left(\frac{\pi}{16}\right)^{1/4} \left(\sum_{k=1}^n \mathrm{ac}(L_k, L)\,|\mathrm{Flux}(X_k)|\right) \cdot \min_{1 \le k \le n} |\mathrm{Flux}(X_k)|,$$
     and specifies that for Borromean links $\mathrm{ac}(L_k, L)$ is bounded below by the **smallest genus among oriented surfaces in $\mathbb{R}^3 \setminus (L_1 \cup \cdots \cup \hat{L}_k \cup \cdots \cup L_n)$ with single boundary component $L_k$**.
   - Held `library/helicity03mmj/sections/sec-004-32-energy-estimates.md:66–97` (`[khesin2003]` Rem. 3.5 & Thm. 3.6) confirms separately that the $(16/(\pi\,\mathrm{Vol}(T)))^{1/3}|\mathrm{Flux}_\xi|^2 (2\,\mathrm{genus}(K)-1)$ bound applies to a *single knotted torus* $T$, whereas the link $L^{3/2}$-bound carries the pure constant $(\pi/16)^{1/4}$ and no volume factor.
2. **Euclidean $\mathbb{R}^3$ Borromean $L^2$-energy bound (`qou-hrz3`, newly ingested `komendarczyk2010`):**
   - Newly ingested `library/arxiv-0906.3494v2/` (`[komendarczyk2010]`, Theorem 2.1, Key Lemma 2.3, and Theorem 2.6) extends `[laurence-stredulinsky2000]` and `[laurence-stredulinsky2000cras]` from special Borromean torus fields to arbitrary volume-preserving fields on pairwise disjoint unlinked handlebodies $\mathcal{T}_1 \cup \mathcal{T}_2 \cup \mathcal{T}_3 \subset \mathbb{R}^3$ via configuration-space Green forms on $\mathrm{Conf}_3(\mathbb{R}^3)$, proving:
     - $\mathsf{H}_{123}(B; \mathcal{T})$ is cubic in fluxes (Rem. 2.4) and $\mathrm{SDiff}_0(\mathbb{R}^3)$-invariant using Freedman–He's frozen-$2$-form transport (`[freedman-he1991, p. 224]`, cited at `whitehead-helicity-JMP-final.tex:416`);
     - the flat-space $L^2$-energy lower bound (Theorem 2.6) depends on minimal inter-tube Euclidean distance $r_{\mathcal{T}}$ and first Neumann eigenvalue $\lambda_{1,N}$, confirming in flat $\mathbb{R}^3$ the same geometric proximity degeneration ($r_{\mathcal{T}} \to 0$) previously observed on $S^3$ in `[komendarczyk2008]`.

---

## 2. `qou-jl8h` Core & Supporting `library/arxiv-*` Registration Ledger

- **Pre-existing core / high-citation holdings verified:**
  - `garoufalidis-scholze-wheeler-zagier2024` (`library/arxiv-2412.04241v2`, *The Habiro ring of a number field*, 73 pp., 35 sections) — registered with `library` block intact.
  - `garoufalidis-hodgson-rubinstein-segerman2015` (`library/arxiv-1303.5278v1` / `topologicalinvariance3dindex`, *Geom. Topol.* **19**, 2619–2689, 2015) — registered with `library` block intact.
  - `faddeevniemi1997` (`library/arxiv-hep-th-9610193v1`) and `cohn-elkies2003` (`library/arxiv-math-0110009v3`) — registered.
- **22 `qou-jl8h` `core` + Lean-cited entries repaired & enriched:** populated missing `library` blocks (`Held in full at` -> `Held at` so `sync-references-library.py` joins all 22) and added Crossref-verified journal/DOI metadata where published.
- **86 `supporting` `library/arxiv-*` holdings newly registered:** all `82` held `supporting` directories from `docs/audits/2026-11-22-uncited-library-relevance-verdicts.md` plus `4` post-2026-11-22 `supporting` uploads (`arxiv-1607.01632v2`, `arxiv-2202.03067v4`, `arxiv-2202.06733v1`, `arxiv-2403.00360v2`).
- **Remaining unregistered `library/arxiv-*` directories (`73`):** `72` rated `tangential` + `15` rated `not-relevant` in `2026-11-22-uncited-library-relevance-verdicts.md` (less `15` already accounted / `1` post-2026-11-22 `arxiv-1205.4619v1` Pushpa–Bisht–Li–Negi 2012 adjudicated `not-relevant` alongside its companions `1107.1559v1` and `1205.4617v1`). Zero `core` or `supporting` `library/arxiv-*` directories remain unregistered.

### 2.1 Repaired & Enriched `core` / Lean-Cited Entries (`22`)

| Reference ID | Library Dir | arXiv | DOI | Venue |
|---|---|---|---|---|
| `aishwarya-rotem2023` | `library/arxiv-2311.05446v3` | `2311.05446` | `10.1016/j.aim.2026.110841` | Advances in Mathematics |
| `bettin-drappeau2019` | `library/arxiv-1905.02045v3` | `1905.02045` | `—` | Mathematische Annalen |
| `black2010` | `library/arxiv-1002.4860v2` | `1002.4860` | `10.1142/S0218216511009741` | Journal of Knot Theory and Its Ramifications |
| `brundan2017` | `library/arxiv-1712.08953v1` | `1712.08953` | `—` | arXiv preprint |
| `chattopadhyay-dutta-mukherjee-neetu2019` | `library/arxiv-1909.06797v5` | `1909.06797` | `—` | arXiv preprint |
| `dutta-mukherjee-neetu-parihar2021` | `library/arxiv-2105.09342v1` | `2105.09342` | `10.1016/j.nuclphysb.2021.115531` | Nuclear Physics B |
| `etingof-nikshych-ostrik2002` | `library/arxiv-math-0203060v11` | `math/0203060` | `—` | arXiv preprint |
| `garoufalidis-thurston-zickert2011` | `library/arxiv-1111.2828v2` | `1111.2828` | `10.1215/00127094-3121185` | Duke Mathematical Journal |
| `giambrone2014` | `library/arxiv-1406.7337v4` | `1406.7337` | `—` | arXiv preprint |
| `gresnigt-marciano-zappala2021` | `library/arxiv-2106.01332v4` | `2106.01332` | `10.1103/PhysRevD.104.086021` | Physical Review D |
| `hikami-kirillov2003` | `library/arxiv-hep-th-0308152v1` | `hep-th/0308152` | `10.1016/j.physletb.2003.09.007` | Physics Letters B |
| `jing-liu2025` | `library/arxiv-2504.18825v2` | `2504.18825` | `—` | arXiv preprint |
| `lasy2012` | `library/arxiv-1202.5547v1` | `1202.5547` | `—` | arXiv preprint |
| `lentner-mombelli2023` | `library/arxiv-2311.14221v2` | `2311.14221` | `10.4153/S0008414X24000531` | Canadian Journal of Mathematics |
| `marin-wagner2014` | `library/arxiv-1403.4021v2` | `1403.4021` | `—` | arXiv preprint |
| `murakami2000yokota` | `library/arxiv-math-0008027v1` | `math/0008027` | `10.1142/9789812810199_0008` | Physics and Combinatorics |
| `parkinson2011` | `library/arxiv-1110.6212v2` | `1110.6212` | `—` | arXiv preprint |
| `tolmachov-zhylinskyi2025` | `library/arxiv-2507.19896v1` | `2507.19896` | `—` | arXiv preprint |
| `tonini2014` | `library/arxiv-1409.4073v1` | `1409.4073` | `—` | arXiv preprint |
| `tonini2020` | `library/arxiv-2010.12445v1` | `2010.12445` | `—` | arXiv preprint |
| `vanderveen2008cabling` | `library/arxiv-0807.2679v1` | `0807.2679` | `—` | arXiv preprint |
| `zhao2024markov` | `library/arxiv-2409.09372v4` | `2409.09372` | `—` | arXiv preprint |

### 2.2 Newly Registered `supporting` Entries (`86`)

| Reference ID | Library Dir | arXiv | DOI | Triage Scope |
|---|---|---|---|---|
| `sutcliffe2007` | `library/arxiv-0705.1468v1` | `0705.1468` | `10.1098/rspa.2007.0038` | Skyrme-Faddeev Hopf solitons up to charge 16 (knotted solitons); background for knots-as-particles |
| `birman-menasco2008` | `library/arxiv-0802.1072v2` | `0802.1072` | `—` | review of closed 3-braids; tools for B3 words (electron is sigma0 sigma1 sigma0 in B3) |
| `ferreira2009` | `library/arxiv-0809.4303v2` | `0809.4303` | `10.1088/1126-6708/2009/05/001` | exact vortex solutions in extended Skyrme-Faddeev |
| `liu2008` | `library/arxiv-0810.1697v1` | `0810.1697` | `—` | generalised Morton cabling formula for colored Jones |
| `do-ega-sniady2012` | `library/arxiv-0911.1038v2` | `0911.1038` | `10.1016/j.jcta.2012.02.008` | Kerov character polynomials, asymptotics of S_n characters |
| `morrison-snyder2012` | `library/arxiv-1002.0168v2` | `1002.0168` | `10.1090/S0002-9947-2012-05498-5` | non-cyclotomic fusion categories (Haagerup); answers an ENO question |
| `gillard-sutcliffe2010` | `library/arxiv-1007.2335v1` | `1007.2335` | `10.1063/1.3525805` | Hopf solitons in the Nicole model |
| `meliot2010` | `library/arxiv-1009.4034v1` | `1009.4034` | `—` | Kerov CLT for Schur-Weyl measures (Plancherel fluctuations) |
| `opdam-solleveld2010` | `library/arxiv-1011.0679v2` | `1011.0679` | `—` | Euler-Poincare pairing of tempered reps of affine Hecke algebras |
| `lobo-ward2011` | `library/arxiv-1012.4090v1` | `1012.4090` | `10.1016/j.physletb.2010.12.037` | Skyrme crystals on squashed 3-sphere |
| `bodi-herr-joswig2011` | `library/arxiv-1012.4941v2` | `1012.4941` | `10.1007/s10107-011-0487-6` | symmetry reduction for LP/ILP; relevant to the operator-selection LP |
| `meliot2011` | `library/arxiv-1105.0091v1` | `1105.0091` | `—` | CLT for characters of S_infinity and infinite Hecke algebra |
| `benkart-et-al2011` | `library/arxiv-1108.1048v3` | `1108.1048` | `—` | irreducible KLR modules via crystals (AGENTS.md section 7b KLR guidance) |
| `blatt-reiter2011` | `library/arxiv-1111.6782v2` | `1111.6782` | `—` | regularity of stationary points of O'Hara knot energies |
| `evseev-paget-wildon2012` | `library/arxiv-1202.0067v3` | `1202.0067` | `—` | character deflations, generalised Murnaghan-Nakayama |
| `blatt-reiter-schikorra2015` | `library/arxiv-1202.5426v2` | `1202.5426` | `10.1090/tran/6603` | stationary points of Mobius energy are smooth |
| `andruskiewitsch-et-al2012` | `library/arxiv-1204.5807v1` | `1204.5807` | `—` | survey of spherical Hopf algebras and fusion subcategories |
| `vasselli2014` | `library/arxiv-1211.1812v5` | `1211.1812` | `10.1007/s00220-014-2251-2` | superselection as Tannaka duals of presheaves of symmetric tensor categories |
| `tate2013` | `library/arxiv-1303.6444v3` | `1303.6444` | `10.1007/s10955-013-0831-8` | virial-expansion bounds from cluster expansions (Mayer/Ursell b3 work) |
| `kang-kashiwara-kim2017` | `library/arxiv-1304.0323v3` | `1304.0323` | `10.1007/s00222-017-0754-0` | symmetric quiver Hecke algebras and R-matrices |
| `kobayashi-nitta2013` | `library/arxiv-1304.4737v1` | `1304.4737` | `—` | toroidal domain walls as Hopfions |
| `regev2013` | `library/arxiv-1306.3655v1` | `1306.3655` | `—` | virtual S_n characters via Murnaghan-Nakayama |
| `falbel-koseleff-rouillier2013` | `library/arxiv-1307.6697v2` | `1307.6697` | `—` | PGL(3,C) reps of 3-manifold groups via decorated tetrahedra |
| `blatt-reiter2013` | `library/arxiv-1308.2499v1` | `1308.2499` | `—` | integral Menger curvature knot energies |
| `garoufalidis-goerner-zickert2015` | `library/arxiv-1401.5542v1` | `1401.5542` | `10.2140/agt.2015.15.371` | Ptolemy field equals trace field of PSL(2,C) reps |
| `de-loera-hemmecke-lee2015` | `library/arxiv-1408.3518v3` | `1408.3518` | `10.1137/151002915` | augmentation algorithms for LP/ILP |
| `falbel-et-al2014` | `library/arxiv-1412.4711v1` | `1412.4711` | `—` | SL(3,C) character varieties of the figure-eight knot complement (4_1 is the muon anchor) |
| `kalfagianni-tran2015` | `library/arxiv-1501.01574v3` | `1501.01574` | `—` | colored Jones degree and slopes under cabling |
| `kalfagianni-tran2015b` | `library/arxiv-1501.04614v1` | `1501.04614` | `—` | colored Jones degree under cabling, 3-braid 2-fusion knots |
| `bartlett2015` | `library/arxiv-1502.02882v2` | `1502.02882` | `—` | string-diagram proofs of ENO fusion-category results |
| `dimofte2017` | `library/arxiv-1608.02961v3` | `1608.02961` | `10.1088/1751-8121/aa6a5b` | complex Chern-Simons review, 3d-3d correspondence, complex volume |
| `gilles-huston2016` | `library/arxiv-1609.08719v1` | `1609.08719` | `—` | experimental test of Neumann's Bloch-group conjecture, exotic volumes |
| `libedinsky2017` | `library/arxiv-1702.00039v1` | `1702.00039` | `—` | introduction to Soergel bimodules (Hecke categorification) |
| `korber-berkowitz-luu2017` | `library/arxiv-1706.06494v2` | `1706.06494` | `10.1209/0295-5075/119/60006` | auxiliary-field sampling of N-body nuclear interactions (many-body binding context) |
| `samoilenka-shnir2017` | `library/arxiv-1707.06608v1` | `1707.06608` | `10.1007/JHEP09(2017)029` | fractional Hopfions in Faddeev-Skyrme with symmetry-breaking potential |
| `kang-et-al2018` | `library/arxiv-1801.05145v1` | `1801.05145` | `—` | monoidal categorification of quantum cluster algebras via KLR algebras |
| `jaco-et-al2019` | `library/arxiv-1808.02836v2` | `1808.02836` | `10.1112/topo.12127` | minimal ideal triangulations of cusped hyperbolic 3-manifolds |
| `goerner2020` | `library/arxiv-1904.12095v2` | `1904.12095` | `10.1112/blms.12445` | verified hyperbolic structures on closed triangulations (interval arithmetic) |
| `vorderobermeier2020` | `library/arxiv-1904.13129v1` | `1904.13129` | `10.1142/S0219199720500455` | analyticity of critical points of O'Hara knot energies |
| `blatt-reiter-schikorra2019` | `library/arxiv-1905.06064v1` | `1905.06064` | `—` | regularity for critical knots of O'Hara energies |
| `kawakami-nagasawa2019` | `library/arxiv-1908.11677v1` | `1908.11677` | `—` | variational formulae of O'Hara knot energies |
| `kashiwara-et-al2020` | `library/arxiv-2004.04939v1` | `2004.04939` | `—` | braid group action on quantum Grothendieck rings of quantum affine modules |
| `halacheva-et-al2021` | `library/arxiv-2101.05931v3` | `2101.05931` | `—` | categorical braid group actions via Rickard complexes |
| `steenebrugge-vorderobermeier2022` | `library/arxiv-2103.07383v1` | `2103.07383` | `10.1016/j.na.2022.112858` | analyticity of critical points of Menger curvature energies |
| `gilles2021` | `library/arxiv-2104.04941v2` | `2104.04941` | `—` | Fock-Goncharov coordinates for semisimple groups (Ptolemy-coordinate background) |
| `gu-marino2022` | `library/arxiv-2104.07437v4` | `2104.07437` | `10.21468/SciPostPhys.12.2.058` | peacock patterns and integer Stokes constants (resurgence; Stokes-constant work) |
| `anokhina-morozov-popolitov2021` | `library/arxiv-2104.14491v1` | `2104.14491` | `10.1142/S0217751X21502432` | Khovanov polynomials of Whitehead doubles and 2-strand cables |
| `nimershiem2023` | `library/arxiv-2108.09349v2` | `2108.09349` | `10.2140/agt.2023.23.4309` | geometric triangulations of (-2,3,n) pretzel complements, hyperbolic 3-braids |
| `tseng-lai-yu2023` | `library/arxiv-2203.06568v4` | `2203.06568` | `10.1007/s10623-023-01250-4` | SDP bounds from a split Terwilliger algebra (SDP-with-algebra technique) |
| `meusburger2022` | `library/arxiv-2205.06874v2` | `2205.06874` | `—` | Turaev-Viro-Barrett-Westbury state sums with defects over spherical fusion categories |
| `chen2022` | `library/arxiv-2207.07246v2` | `2207.07246` | `—` | path-integral QMC for light nuclei (d, t, 3He, 4He) binding comparisons |
| `ebert2022` | `library/arxiv-2210.09583v1` | `2210.09583` | `—` | osp(1/2) link invariant via a Kauffman-type skein relation |
| `chae2024` | `library/arxiv-2303.08330v2` | `2303.08330` | `10.1080/10586458.2023.2300432` | BPS q-series for cables of the figure-eight knot |
| `gnech-fore-lovato2023` | `library/arxiv-2308.16266v1` | `2308.16266` | `—` | essential elements of nuclear binding via neural-network states (binding-energy context) |
| `kikuchi2023` | `library/arxiv-2311.15631v3` | `2311.15631` | `—` | connected etale algebras in pre-modular fusion categories of rank <= 3 |
| `mcphail-snyder2025` | `library/arxiv-2404.19155v2` | `2404.19155` | `10.1007/s10711-025-01012-7` | octahedral coordinates from Wirtinger presentations (hyperbolic structure of knot complements) |
| `hahn-et-al2024` | `library/arxiv-2406.02111v3` | `2406.02111` | `10.1103/PhysRevD.110.086013` | categorical quantum volume operator (loop quantum gravity, fusion categories) |
| `chambers-wall-et-al2024` | `library/arxiv-2407.04744v2` | `2407.04744` | `10.1103/PhysRevC.110.054316` | magnetic structure of A <= 10 nuclei by QMC (comparison data) |
| `gao-jing2024` | `library/arxiv-2408.04921v2` | `2408.04921` | `—` | characters of generalised symmetric groups C_k wr S_n |
| `wynner2025` | `library/arxiv-2501.03424v1` | `2501.03424` | `—` | exposition of Soergel bimodules and Kazhdan-Lusztig |
| `nuiten-toen2025` | `library/arxiv-2508.03145v1` | `2508.03145` | `—` | Theta-categories and Tannakian duality |
| `saito-zappala2026` | `library/arxiv-2509.04267v3` | `2509.04267` | `10.1016/j.geomphys.2026.105985` | quantum cocycle invariants from Yang-Baxter cohomology |
| `bajnok-boldis-le-plat2025` | `library/arxiv-2509.20302v1` | `2509.20302` | `—` | resurgence of generalised Tracy-Widom distributions (resurgence methods) |
| `colaco-et-al2026` | `library/arxiv-2602.15276v1` | `2602.15276` | `—` | compact Q-balls in a CP^N Skyrme-Faddeev model |
| `van-der-hulst2026` | `library/arxiv-2603.12136v1` | `2603.12136` | `—` | folding symmetric LPs and MILPs (symmetry reduction for the operator-selection LP) |
| `galindo-gallego-morales2026` | `library/arxiv-2607.10525v1` | `2607.10525` | `—` | fibre functors on equivariantizations of finite tensor categories |
| `cho2001` | `library/arxiv-cond-mat-0112325v6` | `cond-mat/0112325` | `—` | knot solitons in condensed matter |
| `rawdon-simon2001` | `library/arxiv-math-0108215v1` | `math/0108215` | `—` | related representation theory |
| `mueger2001` | `library/arxiv-math-0111205v1` | `math/0111205` | `—` | Muger centre, Drinfeld double |
| `etingof-moura2002` | `library/arxiv-math-0203003v2` | `math/0203003` | `—` | quantum Kazhdan-Lusztig functor |
| `mueger-roberts-tuset2002` | `library/arxiv-math-0203206v1` | `math/0203206` | `—` | Tannaka-Krein for quantum groups |
| `sniady2005` | `library/arxiv-math-0501112v3` | `math/0501112` | `10.1007/s00440-005-0483-y` | Gaussian fluctuations of S_n characters |
| `fulman2005` | `library/arxiv-math-0508291v1` | `math/0508291` | `—` | character ratios |
| `stoimenow2006` | `library/arxiv-math-0606435v2` | `math/0606435` | `—` | 3-braid links with given Jones/Alexander polynomial |
| `feray-sniady2011` | `library/arxiv-math-0701051v4` | `math/0701051` | `10.4007/annals.2011.173.2.6` | related representation theory |
| `furlan-ganchev-petkova1999` | `library/arxiv-math-9807106v2` | `math/9807106` | `10.1007/s002200050602` | related quantum-group theory |
| `buffenoir-roche2000` | `library/arxiv-math-9910147v1` | `math/9910147` | `10.1063/1.1289828` | quantum Lorentz group, 6j symbols |
| `fernandez-procacci2007` | `library/arxiv-math-ph-0605041v2` | `math-ph/0605041` | `10.1007/s00220-007-0279-2` | cluster expansion, polymer models (b3 work) |
| `pieper-wiringa2001` | `library/arxiv-nucl-th-0103005v2` | `nucl-th/0103005` | `10.1146/annurev.nucl.51.101701.132506` | QMC for light p-shell nuclei |
| `cho2004` | `library/arxiv-nucl-th-0309051v5` | `nucl-th/0309051` | `10.1016/j.physletb.2004.09.077` | nuclear structure |
| `horowitz-schwenk2006` | `library/arxiv-nucl-th-0507033v2` | `nucl-th/0507033` | `10.1016/j.nuclphysa.2006.05.009` | virial equation of state |
| `horowitz-schwenk2006b` | `library/arxiv-nucl-th-0507064v2` | `nucl-th/0507064` | `10.1016/j.physletb.2006.05.055` | virial equation of state |
| `gresnigt2016` | `library/arxiv-1607.01632v2` | `1607.01632` | `10.1140/epja/i2016-16321-9` | q-deformed SU_q(3) baryon mass relations (companion to gresnigt2017/2018) |
| `majid-simao2022` | `library/arxiv-2202.03067v4` | `2202.03067` | `—` | noncommutative quantum jet bundles over torsion-free connections (CategoricalPolyJets background) |
| `lasenby2022` | `library/arxiv-2202.06733v1` | `2202.06733` | `—` | SU(3) and octonions in geometric algebra (division-algebra Standard Model background) |
| `finster-et-al2024` | `library/arxiv-2403.00360v2` | `2403.00360` | `10.1002/prop.202400055` | causal fermion systems and octonions (division-algebra Standard Model background) |
