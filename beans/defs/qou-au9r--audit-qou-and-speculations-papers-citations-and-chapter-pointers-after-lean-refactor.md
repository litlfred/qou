---
# qou-au9r
$schema: bean/1.0.0
title: 'Audit the QOU and Speculations papers: citations right, and each relevant section points to its library chapters'
status: in-progress
type: task
priority: normal
tags:
    - lean-hierarchy
    - citations
created_at: 2026-12-28T04:30:00Z
updated_at: 2026-12-30T04:38:00Z
parent: qou-tcvs
# unblocked 2026-12-29 (core #1028, sci #386, qou #21091 merged)
---

Owner, verbatim (2026-12-28T04:24:46Z): "after lean refactor completes, then the QOU and
spectulations papers need audits to make sure citations are right and that in the begining of each
relevenat section the reader is referred to the requiste chapters."

Start only after the refactor trio has merged (core #1028, then sci #386, then qou #21091).

Done when:
- every citation in the QOU and Speculations papers resolves to a `folio/references` entry and
  supports the sentence it is attached to (blind round-trip QA);
- each section whose results use a moved library (ElectricalNetworks, MathlibContrib, the theme
  packages) opens by pointing the reader to the library chapter(s) it needs, for example
  `folio/lean-electrical-networks/chapter-NN-*.md`;
- the sixteen citation keys the Electrical Networks volume still lacks are added (listed in qou
  commits 4661444691 and 3822988433).

## 2026-12-29 10:3xZ claimed (part)
Thread "Drain work items on epics" (session_01VQDpPgC7vfZYWKm3GpA2b3). Unblocked: qou #21091 merged 09:29Z. Item 3 done in PR litlfred/qou#21526 (16 references). Items 1 (citation round-trip QA of both papers) and 2 (section pointers to library chapters) are next; item 2 changes paper text, so it needs an owner card before a PR.

## 2026-12-29 11:0xZ
Item 2: only the Electrical Networks volume exists; 13 QOU blocks (networks section, Bring Ihara run, colour-tower-ladder) have Lean in it, none in Speculations. Proposal /mnt/project-files/citation-audit-2026-12-29/section-pointers-proposal.md, owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMGbyRMKnqF6h1d6hMXbY2sT.
Item 1: 4,453 \cite uses in the two papers; check-citation-keys.py finds no dangling key in either paper. Sample 1 (60 uses, sha256 order): 4 doubtful attributions, all in physics blocks (/mnt/project-files/citation-audit-2026-12-29/sample-1.md). Scope card cmsg_01CLiYvjTLE97k3bqmy2GDQMJmrcHNrmu6S2EC9mf75JWv.

## 2026-12-30 01:49Z — Read-only 5-gate bibliography audit + Sample 2 (`[60:180]`, 120 `\cite` occurrences) (`origin/main` @ `6e5cfaac6633`)

Ran all five repository bibliography/citation gates read-only on `origin/main` @ `6e5cfaac6633ef78351df2c6806714e3587112ec` (resolving `library/` against the full local `793`-document `/Users/litlfred/space_cats/qou/library` tree; zero `folio/` edits while PR `#21664` is open):

1. **`scripts/check-citation-keys.py`:**
   - **QOU + Speculations (`folio/quantum-observable-universe/` + `folio/speculative-open-problems/`):** `entry = 20,919` (`md-cite = 4,737` [QOU `4,388`, Speculations `349`; `4,709` external `\cite` key uses excluding `leitner2026`/`manuscript` and `lean/`], `ts-cites = 5,920`, `lean-ref = 10,262`); `sentinel = 36`; `block-label = 11`; `cross-paper = 6`; `in-repo-pointer = 17`; **`dangling = 908` (`0` `md-cite`, `0` `ts-cites`, `908` `lean-ref` comments — top keys: `0406276v1` [681], `arxiv-math-0408078v2` [29], `conj:pentagon-uv-commutation` [10], `reyes-carocca-2022` [9], `arxiv-math-0102098v1` [9], `arxiv-math-0305113v3` [7], `birmanwenzl1989` [6])**.
   - **Corpus-wide (`folio/`):** `entry = 21,501` (`md-cite = 4,864`, `ts-cites = 6,232`, `lean-ref = 10,405`), `dangling = 910` (`0` `md-cite`, `0` `ts-cites`, `910` `lean-ref`).
2. **`scripts/audit-open-access-bibliography.py --check` & `--summary`:**
   - `--check` exits **`1` (DRIFT)** on generated non-OA tables in `authors-note/authors-note-open-access.md` and `appendix-closed-access-index/closed-access-reference-index.md` (tracked for post-`#21664` `--write-md` refresh in **`qou-au2d`**).
   - `--summary`: `3,228` total corpus entries; `1,865` cited (`monograph = 1,560`, `lean-only = 305`); `475` Open Access; `1,390` Non-Open-Access (Springer Nature `343` [`no-preprint = 250`], Elsevier `246` [`181`], APS `234` [`188`], AMS `87` [`63`], Other `73` [`62`], CUP `70` [`63`]).
3. **`scripts/data-source-cite-audit.py --check`:**
   - Exits **`0`**: `0 finding(s), 0 unknown edition(s)`.
4. **`scripts/cited-source-availability-audit.py` (resolved against full `793`-doc `library/`):**
   - `2,136` cited bibliography keys (`3,469` self-reference citations to `leitner2026`, `manuscript` excluded); source ledger `571` rows across `538` files in `test/attestations/bib-verification/`.
   - Breakdown: `reachable = 285` keys (`3,687` cites), `recovered = 2` keys (`7` cites), `ledger-external = 139` keys (`3,075` cites), `ledger-file-missing = 18` keys (`139` cites), `ledger-absent = 1,692` keys (`7,236` cites).
5. **`scripts/library-claim-citation-audit.py --scan folio/quantum-observable-universe --scan folio/speculative-open-problems --overview`:**
   - `defect = 0`, `not-held = 1,612`, `unknown-reference = 181`, `paper-only = 272`, `not-extracted = 26`, `extracted = 12`, `stated = 5`, `partial = 5`, `proved = 321`; `building on an external result = 13`.

### Item 1 — Sample 2 (`[60:180]`, `120` `\cite` uses across `104` distinct keys) Cold Round-Trip Verification
- **Reproducible sampling formula:** All `4,709` external `\cite[tp]?\*?(?:\[[^\]]*\])*\{...\}` key occurrences in `.md` files of `folio/quantum-observable-universe/` and `folio/speculative-open-problems/` (excluding `/lean/` and self-keys `leitner2026`, `manuscript`), sorted by `(sha256(f"{rel_path}:{occ_idx_in_file}:{cite_key}").hexdigest(), rel_path, occ_idx_in_file)`, slicing `[60:180]` (Sample 3 will continue cleanly at `[180:300]`).
- **Verdict breakdown (`120` uses = `112` QOU + `8` Speculations):**
  - **`115 / 120` (`95.8%`) `supported`** (including direct held-library verification on `gavrilik2001` §2 p. 2 `[125]`, `futer-kalfagianni-purcell2010` §§2.3 & 5.3 `[165]`, `habiro2000` §3 eq. (6) `[167]`, `yekutieli2010` Thm. 4.17 `[123]`, `taylor-woodward2005` Prop. 4.1.1 `[126]`, `beardon1983` Thms. 7.13.1 & 10.4.3 `[111]`, `lawler-limic2010` Ch. 4 `[137]`, `kostant1999` rank-1 cubic Dirac `[107]`, `garoufalidis-gu-marino2023peacock` `[122,132,173]`, `dimofte-garoufalidis-2013` `[85]`, `aiston-morton-1997` `[98]`, `mathas1999` `[159]`, `bach2013` `[163]`, `gasser-leutwyler-rusetsky-2020-epjc` `[130]`).
  - **`1 / 120` (`0.8%`) `misattributed / false-without-hypothesis`:**
    1. `[75]` `notation/glossary-fourier-mukai-transform.md:1` (`\cite{orlov1997}` + `folio/references/orlov1997.json` `note`) — states *"every fully faithful exact functor between such categories is a Fourier–Mukai transform with a unique kernel"*, omitting **over a field**, omitting **admitting right and left adjoints** (counterexamples without adjoints: Canonaco–Stellari 2007), and writing *unique kernel* instead of *unique up to isomorphism* (knock-on of Q126, which updated `brings-surface/fourier-mukai-and-orlov.md:3`).
  - **`4 / 120` (`3.3%`) `narrow / attribution-scope-drift`:**
    2. `[60]` `observations/isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md:3` (`\cite{thomas1927-tf}`, plus companion knock-on at `nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md:4` seen in `[95]`) — attaches `\cite{thomas1927-tf}` to the variational trial constant $c_{\mathrm{TF}}^{\mathrm{var}} = \frac{1225}{144(12\pi)^{2/3}} = 0.756635$ (Thomas 1927 formulates the functional/ODE, exact constant $\approx 0.768745$), and in `lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md:4` cites `\cite{thomas1927-tf}` alone for the full `TFSD` expression including Scott's $-\tfrac{1}{2}Z^2$ (`scott1952`) and Dirac–Schwinger $+\tfrac{22}{9\pi^2}(4/3)^{1/3}Z^{5/3}$ (knock-on of Q82).
    3. `[143]` `introduction/intro-named-choices.md:163` (`\cite{walton-wang2016}` / `\cite{zhang1998}`, plus companion `quantum-observable-universes/qou-axioms-notes.md:7`) — omits **$n \ge 2$** ($n = 1$ gives $k[x]/(x^2)$, Noetherian of infinite global dimension) and calls all $n \ge 2$ cases "Artin–Schelter regular algebras of global dimension two" (Artin–Schelter regularity requires polynomial growth, holding only at $n = 2$; for $n \ge 3$ they are Zhang's and Walton–Wang's *non-Noetherian global-dimension-two regular algebras*).
    4. `[177]` `observations/sdp-regime-switch-interpretation.md:15` (`\cite{codata2022}`) — surviving retired muon-anchor prose equating `#aether-parameter` $q_0$ with `SnapPy Vol(4_1) and CODATA m_\mu/m_e` instead of the proton Borromean calibration (`m_p/m_e`, F35) or distinguishing a legacy muon-anchored table evaluation point.
    5. `[179]` `q-geometry/huygens-q-geodesic-caustic-and-belt-folding.md:36` (`\cite{mayer1949,haxel-jensen-suess1949}`) — citation placed after `with heavy belt carriers (T_{2,9}, T_{3,4}) at 82 and (T_{2,9}, T_{3,5}) at 126`, visually attributing torus-knot belt carriers to Mayer and Haxel–Jensen–Suess instead of placing the citation immediately after `$[2, 8, 20, 28, 50, 82, 126]$`.
  - **Defect bean filed:** **`qou-au2c`** (plus **`qou-au2d`** for post-`#21664` OA table sync).

## 2026-12-30 02:02Z — Sample 3 (`[180:300]`, 120 `\cite` occurrences) + Complete `910`-Site (`144`-Key) Dangling `.lean` Citation Map (`origin/main` @ `6e5cfaac6633`)

### Item 1 — Sample 3 (`[180:300]`, `120` `\cite` uses across `115` distinct keys) Cold Round-Trip Verification
- **Sampling slice:** `[180:300]` of the exact same `4,709`-element `sha256(f"{rel_path}:{occ_idx_in_file}:{cite_key}")` array (`111` QOU + `9` Speculations; cumulative cold-audited across Samples 1–3 = **`300 / 4,709` occurrences**; Sample 4 continues at `[300:420]`).
- **Verdict breakdown (`120` uses):**
  - **`117 / 120` (`97.5%`) `supported`** (including direct held-library verification on `hikami2001` §5.3 eq. `(5.20)` `[225]`, `yekutieli2014-descent` Def. 1.2 & Rem. 1.3 `[295]`, `donagi1997` §§2–3 `[299]`, `geck-lambropoulou-2004` [Crelle 1997] + `orellana1998` [Crelle 1999] `[224]`, `hadji-morton-2009` `[190]`, `bigelow2001` `[186]`, `garoufalidis-thurston-zickert2011` `[193]`, `fock-goncharov2009` `[198]`, `garoufalidis-zagier-2024` `[200]`, `yekutieli2008` `[205]`, `garoufalidis2013` `[206]`, `kenyon2002` `[212]`, `baseilhac-benedetti2007` `[220]`, `furey2016` `[222]`, `deturck-gluck-electrodynamics2008` `[234]`, `yekutieli2015` `[247]`, `bghl-2017` `[250]`, `fothleitner2003` `[251]`, `reshetikhin-turaev1990` `[260]`, `wu1957parity` `[277]`, `gorbounov-talalaev2019` `[283]`, `francaviglia2003` `[285]`).
  - **`1 / 120` (`0.8%`) `misattributed / CR-rank-and-structure-group-error`:**
    1. `[276]` `quantum-observable-universes/archimedean-realisations.md:3` (`\cite{webster1978,dragomir-tomassini2006}`) — claims $L_\varTheta$ is non-degenerate on a **rank-$4$** distribution $H = \ker\varTheta$ and that *"the induced Hodge star forces the structure group to be $\mathrm{SU}(2)$"*, whereas every `ex:c-quantum-observable-universe` CR model in the paper (`brings-qou-4tuple.md:13`, `ale.md:3`, `calabi-yau.md:3`) is $3$-dimensional with real **rank-$2$** $H$ (knock-on of Q23), and even in real rank $4$ ($n = 2$) a positive-definite Levi form reduces the frame group to $\mathrm{U}(2)$, not $\mathrm{SU}(2)$.
  - **`2 / 120` (`1.7%`) `narrow / scope-drift`:**
    2. `[204]` `mechanics-of-the-aether/classical-shadow-of-the-substrate.md:3` (`\cite{cartan1956}`) — parenthetical `(or its dual, the coordinate ring of the group)` before $HH^n(\mathcal{U}(\mathfrak{g}), M) \cong H^n(\mathfrak{g}, M^{\mathrm{ad}})$ is false for algebra Hochschild cohomology of $\mathcal{O}(G)$ ($HH^2(\mathcal{O}(G), \mathcal{O}(G)) \cong \Gamma(G, \bigwedge^2 TG) \neq 0$ by HKR; for $\mathcal{O}(G)$ it is coalgebra/Cartier cohomology that vanishes).
    3. `[269]` `speculative-open-problems/p-vs-np-framing/pnp-cost-model-identification.md:4` (`\cite{freedman2003, aharonov2009}`) — omits plat-closure / $d^{n/2}$ additive-error normalisation and primitive root of unity $e^{2\pi i/k}$ with $k \ge 5, k \ne 6$ (knock-on of Q38).
  - **Defect bean filed:** **`qou-au3c`** (plus two Sample-3 context-window knock-on sites appended to **`qou-au2c`** Items 2 & 4: `nuclear-interactions/isobaric-qbeta-wigner-tfs-conjecture.md:3` and `information-theory/swampland-island-of-consistency.md:14`).

### Complete `910`-Site (`144`-Distinct-Key) Dangling `.lean` Citation Diagnosis
- Filed complete execution-ready `144`-row mapping table in **`qou-au3d`** (`parent: qou-5vkl`):
  - **Category A (`18` keys, `750` sites = `82.4%`):** Already in `folio/references/` under canonical keys (`0406276v1` [`681`] -> `deturck-gluck2008`, `arxiv-math-0408078v2` [`29`] -> `hadji-morton-2009`, `arxiv-math-0102098v1` [`9`] -> `morton-2001-skein-murphy`, `reyes-carocca-2022` [`9`] -> `reyescarocca2022`, `arxiv-math-0305113v3` [`7`] -> `taylor-woodward2005`, `feng-rowell-ming2022` [`2`] -> `feng-rowell-ming2022-braided-su-n-k`, `sumino2009` [`2`] -> `sumino2009family`, plus `11` 1-site keys).
  - **Category C (`1` key, `10` sites = `1.1%`):** Promoted internal block label `conj:pentagon-uv-commutation` [`10`] -> `prop:pentagon-uv-commutation`.
  - **Category B (`125` keys, `150` sites = `16.5%`):** Genuinely missing `folio/references/<key>.json` entries (with all `-- Ref:` bibliographic metadata extracted and `13` false-friend near-collision guards documented).

## 2026-12-30 02:44Z — Sample 4 (`[300:420]`, 120 `\cite` occurrences) + Ready PR `#21697` Draining `760 / 910` Dangling `.lean` Keys

### Item 1 — Sample 4 (`[300:420]`, `120` `\cite` uses across `112` distinct keys) Cold Round-Trip Verification
- **Sampling slice:** `[300:420]` of the exact same `4,709`-element `sha256(f"{rel_path}:{occ_idx_in_file}:{cite_key}")` array (`115` QOU + `5` Speculations; cumulative cold-audited across Samples 1–4 = **`420 / 4,709` occurrences**; Sample 5 continues at `[420:540]`).
- **Verdict breakdown (`120` uses):**
  - **`118 / 120` (`98.3%`) `supported`** (including direct held-library primary-source verification on `gueritaud2006` `[301]`, `ram1991` `[307]`, `riera-rodriguez-1992` `[319]`, `habiro2000` §6 $t(e_n) = (-1)^n A^{n(n+2)} e_n$ `[336]`, `yekutieli2015` `[348]`, `murakami2006` `[351]`, `takata2004` Thm 2.2 & §4 `[358]`, `bettin-drappeau2019` `[361]`, `habiro2008` `[368]`, `yekutieli2009` `[369]`, `faddeev-kashaev-volkov2000` §6.1 eq. 20 & §6.5 `[379]`, `dimofte-gaiotto-gukov2013` `[383]`, `arxiv-hep-th-0306165v1` §5.2 eqs. 5.12–5.13 `[384]`, `garoufalidis-kashaev2015` `[385]`, `faddeev_kashaev1994` `[391]`, `baseilhac-benedetti-fibred` `[392]`, `mathas1999` `[406]`, `neumann-reid` §3.2 Prop. 3.4 `[411]`, `murakami-murakami-okamoto-takata-yokota2002` `[412]`).
  - **`1 / 120` (`0.8%`) `misattributed`:**
    1. `[317]` `introduction/accuracy-dashboard.md:34` (`\cite{pauling1931}`) — Experimental Reference column attributes modern SI gas-phase bond dissociation energies $D_{298}^\circ(\mathrm{C{-}C}/\mathrm{C{=}C}/\mathrm{C{\equiv}C}) = 377 / 728 / 965\;\mathrm{kJ/mol}$ and homologous $n$-alkane increment $\Delta_f H^\circ(\mathrm{CH_2}) = -20.6 \pm 0.3\;\mathrm{kJ/mol}$ (`NIST_GAS_PHASE_COMPARATORS` in `computations/chemistry/organic_toolbox_95dps.py`) to Pauling's 1931 JACS hybridisation paper (plus companion missing thermochemistry citation on `observations/organic-gb-confinement-toolbox-comparison.md` at `[376]`).
  - **`1 / 120` (`0.8%`) `narrow / attribution-and-dimension-vacuity`:**
    2. `[350]` `quantum-observable-universes/levi-generalisation.md:2` (`\cite{kohn-rossi1965, dragomir-tomassini2006}`) — cites `kohn-rossi1965` (boundary $bM$ of a complex $(n+1)$-manifold) for abstract compact CR $(2n+1)$-manifold tangential cohomology finite-dimensionality in $0 < j < n$ (Kohn 1965 Minneapolis / `dragomir-tomassini2006` Ch. 5, $n \ge 2$) and states $0 < j < n$ as required by *"The QOU framework"*, whereas every explicit CR model of `ex:c-quantum-observable-universe` in the paper has $2n + 1 = 3$ ($n = 1$), where $0 < j < 1$ is empty (companion to `qou-au3c` Item 1).
  - **Defect bean filed:** **`qou-au4c`** (including `folio/references/takata2004.json` missing `issued` / ALL-CAPS normalization; plus companion `brings-surface/fourier-mukai-and-orlov.md:3` appended to **`qou-au2c`** Item 1).

### Dangling `.lean` Citation Drain (`qou-au3d` Category A + C)
- Opened Ready Non-Math PR **[`litlfred/qou#21697`](https://github.com/litlfred/qou/pull/21697)** (`Closes #21693`, `ca31cae62b1ed25e433dd0b52961cd9573e1bd0b`, `9/9 PASS` on `merge-guard`) repointing all `760` Category A+C `-- Ref:` comments across `752` disjoint library `.lean` files (`check-citation-keys.py` unresolved **`910 -> 150`, `-83.5%`**; `0` code edits; `0` `#21664` overlap).

## 2026-12-30 03:05Z — Sample 5 (`[420:540]`, 120 `\cite` occurrences) Cold Round-Trip Verification (`origin/main` @ `6e5cfaac6633`)

### Item 1 — Sample 5 (`[420:540]`, `120` `\cite` uses across `104` distinct keys; `[420]` `173221378b955554` .. `[539]` `1de8bdd95199ecd9`)
- **Sampling slice:** `[420:540]` of the exact same `4,709`-element `sha256(f"{rel_path}:{occ_idx_in_file}:{cite_key}")` array (`111` QOU + `9` Speculations; cumulative cold-audited across Samples 1–5 = **`540 / 4,709` occurrences [`11.5%`]**; Sample 6 continues at `[540:660]`).
- **Verdict breakdown (`120` uses):**
  - **`116 / 120` (`96.7%`) `supported`** (including direct held-library primary-source verification on `murakami2006` Conj. 2.1 & eq. `(2.3)` `[429]`, `hikami2006` Faddeev quantum dilogarithm `[436]`, `shoji2019` Thm. 2.1 Springer correspondence `[441]`, `morita2011` §1 Hahn–Exton $q$-Bessel connection formula `[458]`, `neumann2004` §1 extended Bloch group `[479]`, `morita2012` p. 6 Ramanujan/$q$-Airy connection formula `[482]`, `kimlee2018` §3 Prop. 3.1 `[525]`, `thurston1978` Ch. 6 Gromov invariant `[529]`, `goerner2015` `[533]`, `ito-rosengren-terwilliger2014` Thm. 16.33 & Cor. 16.34 `[534]`, `fortierbourque2023` `[537]`).
  - **`2 / 120` (`1.7%`) `misattributed / CR-rank-and-Levi-form-error`:**
    1. `[539]` `q-geometry/brings-qou-axiom-map.md:10` (`\cite{dragomir-tomassini2006}`) — calls $L_\varTheta = -i\,d\varTheta|_{H \times H}$ alternating on the real rank-$2$ distribution $H = \ker\varTheta$ (conflating the real alternating $2$-form $d\varTheta|_H$ with the Hermitian Levi form $L_\varTheta(Z, W) = -i\,d\varTheta(Z, \overline{W})$) and asserts an alternating $2$-form on complex-rank-$1$ $(H, J)$ ($H_{1,0} \cong \mathbb{C}^1$, structure group $\mathrm{U}(1)$) furnishes the $\mathrm{SL}(2, \mathbb{C})$ symplectic pairing selecting $\mathrm{SU}(2) \subset \mathrm{GL}(2, \mathbb{C})$ on the rank-$2$ complex state bundle $\mathcal{S}_p \cong \mathbb{C}^2$.
    2. `[444]` `quantum-observable-universes/archimedean-realisations.md:3` (`\cite{webster1978,dragomir-tomassini2006}`, second key `dragomir-tomassini2006`) — companion second-key occurrence of the CR rank-$4$ vs rank-$2$ / $\mathrm{U}(2)$ vs $\mathrm{SU}(2)$ sentence already filed at `[276]` (`webster1978`) in **`qou-au3c` Item 1**.
  - **`2 / 120` (`1.7%`) `narrow / mathematical-and-dataset-scope-drift`:**
    3. `[490]` `models-of-qous/self-dual-curvature.md:3` (`\cite{blair2010,dragomir-tomassini2006}`) — cites Blair and Dragomir–Tomassini on the $5\mathrm{D}$ horizontal Yang–Mills functional ($\dim_{\mathbb{R}} H = 4$) and asserts on line 5 that $\int \lVert F_A^+ \rVert^2$ is a topological invariant equal to the second Chern number $c_2(P)$ (even in $4\mathrm{D}$ the topological invariant is $\int (\lVert F_A^+ \rVert^2 - \lVert F_A^- \rVert^2)$, while on a $5$-manifold $c_2(P) \in H^4(M^5; \mathbb{Z})$ is a $4$-class and $d(\mathrm{tr}(F_A \wedge F_A) \wedge \varTheta) = \mathrm{tr}(F_A \wedge F_A) \wedge d\varTheta \neq 0$ without the basic contact-instanton condition).
    4. `[520]` `introduction/accuracy-dashboard.md:37` (`\cite{pdg2024}`) — cites `\cite{pdg2024}` alone for `$+5.419 / -23.740\;\mathrm{fm}; 11.2 / 2.5$`: PDG 2024 tabulates proton polarizabilities $(11.2, 2.5)$, whereas $(a_t, a_s) = (+5.419, -23.740)\;\mathrm{fm}$ are the Nijmegen / Klarsfeld–Martorell–Sprung (1984) / Machleidt (2001) empirical $np$ scattering lengths (`nijmegen_a_t_np_fm` / `nijmegen_a_s_np_fm` in `miyazawa_mu_twostage_mb_and_cat6_scales_probe.py:78-81`, also uncited in `miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison.md:7`).
  - **Defect bean filed:** **`qou-au5c`** (also recording `[536]` `rho-k-graded-expansion-accuracy.md:15` stale muon-anchor prose and missing `issued`/ALL-CAPS metadata in `murakami2004a.json`, `morita2011.json`, `morita2012.json`).

## 2026-12-30 04:04Z — Sample 6 (`[540:660]`, 120 `\cite` occurrences) Cold Round-Trip Verification (`origin/main` @ `0eccf6c10841`)

### Item 1 — Sample 6 (`[540:660]`, `120` `\cite` uses across `108` distinct keys; `[540]` `1e33be898b44b886` .. `[659]` `241d3ee0fb5710fa`)
- **Sampling slice:** `[540:660]` of the deterministic `sha256(f"{rel_path}:{occ_idx_in_file}:{cite_key}")` array on `origin/main @ 0eccf6c10841` (`4,706` total external `\cite` uses across QOU + Speculations after PR `#21640` moved FluidDynamics to Volume I; `0` overlap with Samples 1–5; `113` QOU + `7` Speculations; cumulative cold-audited across Samples 1–6 = **`660 / 4,706` occurrences [`14.0%`]**; Sample 7 continues at `[660:780]`).
- **Verdict breakdown (`120` uses):**
  - **`116 / 120` (`96.7%`) `supported`** (including direct held-library primary-source verification on `blanes-casas-oteo-ros2009` §2.7 Magnus `< \pi` convergence `[541]`, `thurston1978` `[555,562,584,633]`, `komendarczyk2008` `[556]`, `morita2011` §1 p. 3 Hankel $p \to 1^-$ limit `[565]`, `morita2012` §2 p. 7 $0 < |q| < 1$ `[572]`, `sniady2006asymptotics` §4.5 Thms. 4.13–4.14 `[579]`, `yekutieli2014-descent` Def. 1.2 & Rem. 1.3 `[588]`, `jing-liu-2021` §4 Thm. 4.1 & Cor. 4.2 `[590]`, `rosso1988` `[594]`, `wenzl1988` `[601]`, `bhattacharyya2008` `[608]`, `neumann-reid` §3.2 Prop. 3.4 `[609]`, `narvaez-macarro2009` `[610]`, `finkelstein2008` `[611]`, `reshetikhin-turaev1990` `[612]`, `furey2016` `[615]`, `geer-patureau-mirand-turaev-2009` `[617]`, `wu1957parity` `[631]`, `crew2023` `[642]`, `evans-berger1992` eqs. `(21)`–`(22)` p. 6 `[655]`).
  - **`4 / 120` (`3.3%`) `narrow / prose-sign-and-attribution-drift`:**
    1. `[634]` `predicted-spectra/hadron-half-life-fermi.md:34` (`\cite{codata2022}`) — Sentence 1 calls $q$ *"fixed by the muon-electron mass ratio"* while Sentence 3 of the same paragraph says *"at the proton-pinned $q_0$"*, and Sentence 2 attaches `sits -0.155% from CODATA` directly to $\alpha = q^{-1}/([9]_q \cdot [10]_q)$ (at $q_0$, $\alpha_{\mathrm{bare}}^{-1} = 136.82321$ is $-0.1553\%$ below CODATA $\alpha^{-1}$, so $\alpha_{\mathrm{bare}}$ itself is $+0.1555\%$ above CODATA $\alpha$).
    2. `[602]` `eightfold-way/chiral-relations-leave-pion-decay-constant-free.md:16` (`\cite{ericson-weise1988}`) — cites the 1988 monograph `ericson-weise1988` instead of Goldberger–Treiman (1958) for the Goldberger–Treiman relation and writes raw inline parenthetical `(Witten, Nucl. Phys. B 156 (1979) 269; Veneziano, Nucl. Phys. B 159 (1979) 213)` in the same hypothesis list (companion raw parenthetical `(Watson 1939; Inoue 1974; Mano 1974; Joyce 1998)` also noted at `[639]` `observations/fcc-discrete-poisson-coulomb.md:3`, where `watson1939-triple` and `joyce1998` already exist in `folio/references/`).
    3. `[641]` `quantum-observable-universes/qou-axioms-notes.md:7` (`\cite{zhang1998}`, plus `folio/references/zhang1998.json` `note`) — companion occurrence of **`qou-au2c` Item 3** (`zhang1998.json` `note` itself calls $n \ge 2$ Artin–Schelter regular, whereas Artin–Schelter regularity requires polynomial growth by definition, holding only at $n = 2$).
    4. `[548]` `speculative-open-problems/p-vs-np-framing/pnp-cost-model-identification.md:4` (`\cite{freedman2003, aharonov2009}`, second key `freedman2003`) — second-key occurrence of **`qou-au3c` Item 3**.
  - **Defect bean filed:** **`qou-au6c`** (also recording metadata cleanups on `nogga2003.json`, `crampe-poulain-dandecy2020.json`, and `sniady2006asymptotics.json`, plus confirming `dumbrajs1983` and `ericson-weise1988` exist in `folio/references/` to close `qou-au5c` Item 3).

## 2026-12-30 Wave-11 Sample 7 (`[660:780]` of `4,706`, Cumulative `780 / 4,706` = `16.6%`) + Post-`#21664` OA-Audit Root Fix (`#21709`)
- **Post-`#21664` `meqou-*` hash-continuity check:** Normalizing `folio/meqou-<vol>/<rest>` to `folio/quantum-observable-universe/<rest>` in the deterministic `sha256(f"{canonical_rel}:{occ_idx}:{cite_key}")` key preserves **100% continuity** across `#21664` (`4,706` total external `\cite` occurrences on `origin/main @ 1416b836a58`, `[540] = 1e33be898b44b886` and `[659] = 241d3ee0fb5710fa` bit-for-bit identical to Sample 6, `0` overlap with `[0:660]`). Also updated `scripts/audit-open-access-bibliography.py` in Ready PR **`#21709`** (`a2b06defe881`, `9/9 PASS`) to scan all 5 `folio/meqou-*` paper roots (`1,865` cited references).
- **Sample 7 (`[660:780]`, `120` occurrences: `QOU = 112`, `Speculations = 8`, `105` distinct keys):**
  - **`116 / 120` (`96.7%`) verified as supported** (including held primary-source checks on `garoufalidis-gu-marino2023peacock` §3.1 eqs. `(51), (59a), (60)` `[690]`, `kangleeleeoh2002` §4 Prop. 4.3 `[691]`, `garoufalidis-kashaev-descendants2023` Abstract & §3 `[697]`, `bezdek-reid2013` Thm. 1(i) `[698]`, `ito-rosengren-terwilliger2014` Def. 4.1 `[712]`, `yekutieli2015-twisted-dq` Thms. 0.10.1 & 11.1 `[721]`, `malkin2021` Ch. 1 `[728]`, `dimofte-gukov2010` §2.2 eqs. `(2.15)`–`(2.17)` `[732]`, `squier1984` Theorem p. 199 & §3 eq. `(6)` p. 201 `[747]`, `taylor-woodward2005` Thm. 9.0.6 `[752]`, `arxiv-hep-th-0306165v1` §5.3 `[773]`, `garoufalidis2013` §1.1 & §1.3–1.4 `[774]`).
  - **`4 / 120` (`3.3%`) `narrow / calibration-pole-duplicate-and-attribution-drift`:**
    1. `[703]` `meqou-standard-model/mass-archimedean-realisation/atomic-mass-gb-nf-interpretation.md:10` (`\cite{codata2022}`, plus lines `9, 69, 103-107, 116, 123-124`) — presents retired muon-anchored calibration (`m_\mu` as input) as active *"Exact canonical derivation matching CODATA \cite{codata2022}"* / *"The definitive resolution"*, plus raw unlinked `\[Wenzl 1988]` on line 69.
    2. `[746]` `meqou-standard-model/mass-archimedean-realisation/state-integral-residue-holomorphic-blocks.md:3` (`\cite{beem-dimofte-pasquetti2014,garoufalidis-kashaev2017}`) — describes the two-tetrahedron $4_1$ Andersen–Kashaev contour evaluation as *"a sum of simple-pole residues at $X = q^{-m}$"*, whereas in `library/arxiv-1304.2705v1` (§1.3 Cor. 1.2 & §2.1 eq. `(eq.FABmn)` at $(A,B)=(1,2)$) $\Phi_b(x)^2$ has **double poles** `(1 - e^{b^{-1}w})^{-2}` on $c_b + i b\mathbb{N} + i b^{-1}\mathbb{N}$ (producing the derivative block $G(q)$ alongside $g(q)$).
    3. `[774]` `meqou-standard-model/mass-archimedean-realisation/stokes-dt-bps-bridge.md:15` (`\cite{garoufalidis2013}`) — `folio/references/garoufalidis2013.json` (`arXiv:1304.2705`) is an incomplete ALL-CAPS duplicate of `folio/references/garoufalidis-kashaev2017.json` (*Math. Res. Lett.* 24(3), 781–801, 2017, `arXiv:1304.2705`; 2 blocks to repoint).
    4. `[706]` / `[739]` (`isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md:3`, `isobaric-qbeta-wigner-tfs-conjecture.md:3`, companion to `qou-au2c` Item 3) — cites `\cite{thomas1927-tf}` alone for Roberts's 1968 variational trial constant $c_{\mathrm{TF}}^{\mathrm{var}} = rac{1225}{144(12\pi)^{2/3}}$ (*Phys. Rev.* 170, 8–11, 1968).
  - **Defect bean filed:** **`qou-au7c`** (also recording metadata/raw-cite cleanups on `kashaev-tirkkonen2014.json`, `klein1888.json`, `an-juno2016.json`, `pdg2024.json`, `garoufalidis-gu-marino2023peacock.json`, and `observations/fine-structure-data.md:5-6`).
