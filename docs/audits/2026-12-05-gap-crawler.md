# Gap-targeted literature crawler (2026-12-05)

Issue litlfred/qou#12196. Owner: "need good crawlers", then "focused on finding closure for our open gaps". Scope (a): a hit is a candidate, never an exclusion. No empirical value enters any proof. Light-ingest rule applies (bib plus ACCESS line, no third-party full text in public qou).

## What was built

`scripts/gap-crawler/` (standard library only, tests in `test_gap_crawl.py`, 6 pass):

| Piece | What it does |
|---|---|
| `gap_profiles.json` | one profile per open gap (9): edge share, pairing scale, shell gaps and spin-orbit factor, bond length d, Q_beta factor and QED part, electron mass and m_s/m-hat, Coulomb mirror and heavy drift, contact budget, surface term. Each has queries, topic terms, seed ids from the gap table, the missing quantity, and a preregistration template. |
| `gap_crawl.py local` | scans all `library/` documents (abstract plus first 60k characters of sections) per gap. Ranking: distinct topic terms first, then derivation-rule phrases minus fit phrases (capped, so a fit paper never outranks a rule paper at equal topic). About 95 s for 918 documents. |
| `gap_crawl.py online / expand` | INSPIRE, arXiv, Semantic Scholar, Crossref, OpenAlex queries, plus forward and backward citations of each gap's seed papers. 3 s per host, robots.txt checked, on-disk cache, generic client name, no personal data. Dedupes against library ids, bibliography DOIs and arXiv ids, and the qou-private inventory. On a proxy 403 it stops and names the host to allowlist. |
| `gap_crawl.py ladder ARXIV[,DOI]` | per-paper fallback order, with which rung gives full text and which gives only metadata (table below). |
| `gap_crawl.py plan` | query pack (WebSearch, INSPIRE and arXiv URLs, seed-citation URLs) for agents that can only use WebSearch and WebFetch. |
| `gap_crawl.py score FILE --gap ID` | scores text an agent saved from WebFetch, or a PDF the owner downloaded. |
| `gap_crawl.py emit` | candidates.md with a preregistered test sketch per gap, and `bib-stubs/*.json` (folio-reference/v1, ACCESS and UNVERIFIED lines). Stubs go to the output directory, not into `folio/references/`. |

## Host reachability (measured 2026-12-05)

From scripts in the sandbox (curl and urllib): everything is a proxy 403 (`no rule or network setting allows this host`) except `api.github.com` (200), `raw.githubusercontent.com` (301), `pypi.org` (200). Blocked: arxiv.org, export.arxiv.org, inspirehep.net, api.semanticscholar.org, api.crossref.org, api.openalex.org, doi.org, europepmc.org, zenodo.org, core.ac.uk, www.osti.gov, ui.adsabs.harvard.edu, scholar.archive.org. So the online backends cannot run here. They run on the owner's machine or any environment that allowlists the hosts; inside this sandbox only the WebFetch tool reaches the web, and it cannot be called from a script, so the `ladder` and `plan` commands drive it by hand.

Through the WebFetch tool (arxiv.org need not be unblocked):

| Rung | Result | Yields |
|---|---|---|
| `ar5iv.labs.arxiv.org/html/<id>` | works (1801.00191) | full text, paged 100k characters per call (`offset`) |
| `arxiv.org/pdf/<id>` | works (1309.3796, 120k characters) | full text, same paging |
| `arxiv.org/abs/<id>` | works (stored copy, dated 2026-10) | title, authors, abstract, journal-ref, DOI link |
| `api.openalex.org/works/doi:<doi>` | works | title, OA status (not abstract text reliably) |
| `api.crossref.org/works/<doi>` | works after one rate-limit retry | volume, pages, container |
| `api.unpaywall.org/v2/<doi>?email=` | works (needs a contact address; owner must supply a generic one) | OA location URL |
| `doi.org/<doi>` | 302 to publisher, must be followed once | publisher page, often paywalled |
| `inspirehep.net/api/literature` | returns an empty hit list for 1801.00191 | do not trust an empty result |
| `export.arxiv.org`, `core.ac.uk` | refused: robots.txt | nothing |
| `api.semanticscholar.org`, `europepmc.org` | client error | nothing |
| `hal.science` | bot wall (Anubis) | nothing |

Copies come with a "stored copy" date (October 2026), so very new papers may be missing. Owner cannot unblock arxiv.org, so the standing route is: ar5iv or arxiv.org/pdf through WebFetch, else the owner downloads a PDF into qou-private `uploads/` and `score` or the normal intake reads it.

## First local run: what it already finds (library only, nothing new fetched)

Candidates held but ranked by the profiles, to be read, not trusted: Q_beta QED part: arXiv 1907.05459 (Cottingham formula and the proton-neutron mass difference) and 2501.08619 (Compton subtraction function) at top; Coulomb mirror: nucl-th/0103005 and CD-Bonn nucl-th/0006014; contact budget: 2407.04744. Precision is limited: generic terms (`knot`, `braid`, `contact`) still pull in unrelated math for the electron-mass and surface-term profiles, and the edge-share, pairing and shell profiles returned no document with three topic terms, which is itself information: the library holds no paper matching those profiles as written. Absence here is a lower bound (the scan is lexical over abstracts and section text, not the `ocr/` tier).

## Morrison list (owner's paste), abstract level only

Read from arxiv.org/abs pages; none read in full, so verdicts are abstract-depth. None states a rule for a gap quantity at that depth.

| Paper | Gap relevance | Verdict |
|---|---|---|
| 1210.6437 Webs and quantum skew Howe duality | U_q(sl_n) web category; the quantum side of Schur-Weyl for the ribbon-twist question | context; full text needed for the twist |
| 1003.0022 Knot polynomial identities and quantum group coincidences | coincidences between small modular categories (D_2n, G_2) | context |
| 0907.0256 Braid group surjects onto G_2 tensor space | surjectivity of braid algebra onto End(V^n) | none for a gap |
| 1004.0665 Cyclotomic integers, fusion categories, subfactors | Galois conjugate dimensions; relevant to the sqrt5 flag | context |
| 2108.06561 Kashaev-Reshetikhin invariants | root-of-unity holonomy invariants versus real q | context (q0 > 1 is real) |
| 1710.07362 Field guide to A_n fusion rules | TL realisation, braided structures | context |
| 1503.00384 Jones-Wenzl projection formula | coefficients of the TL projectors | possible aid to Markov trace weights; unread |
| 0704.1503 Morrison thesis, U_q(sl_n) diagrams | generators of the web kernel | context |
| 2101.02602 Schemes in Lean | for group-scheme work, not a physics gap | not assessed |

## Ribbon twist request (binding review thread)

Asked: an open source stating that the U_q(gl_N) ribbon twist on shape lambda is q^<lambda,lambda+2rho> and its Schur-Weyl match with the Hecke full twist. Searched; fetched arXiv 1309.3796 (Webster, Knot invariants and higher representation theory) in both pages that fit: the visible text names the ribbon element and the full twist but gives no formula, and its Section 7.2 was truncated in the fetch. Not found yet. Elias-Hogancamp 1801.00191 Section 1.2 (full twist acts by v^(2 x(lambda))) covers only the Hecke side. Suggested downloads (owner): 1005.4559 and 1309.3796 as PDFs, then read the ribbon section in full.

## What more literature is needed and why

1. Quantum Schur-Weyl with the ribbon twist as a Casimir exponent (Jimbo, Drinfeld, Chari-Pressley, Kassel are books): converts the Hecke full twist into a Casimir for the pairing and binding shapes; today the Casimir ratio is conditional on the Schur-Weyl identification.
2. Jones/Ocneanu trace weights for cabled words: the contact-budget and weight questions.
3. A forward-only or non-Hermitian spin-orbit derivation: the 1/2 premise is already unsupported by recorded fractions.
4. A derived (not fitted) saturation density or bond length: d = 3/2 lambda_pi is consistent, not derived.
5. Lattice QCD+QED n-p mass difference (2021 onward) and Cottingham-type results: the scored QED part is zero.
6. Verification of the 13 recalled bibliography entries (UNVERIFIED fields): needs Crossref/OpenAlex through WebFetch, one paper at a time.

## Limits

Lexical scoring only; a phrase count is not a reading. Derivation-rule language in a paper does not mean it derives the gap quantity: each top candidate needs the preregistration sketch completed after reading and before any run. The online backends have not been run, because every host is blocked from scripts here.

## Addendum: ribbon twist found (owner-supplied PDFs, 2026-12-05)

Source: Webster, arXiv 1309.3796v3 (bib `webster2013knot-invariants-hrt`), section 7.2, printed pp. 74-75, after Definition 7.12: the ribbon element of U_q(g) acts on the simple module of highest weight lambda by (-1)^(2 rho-vee(lambda)) q^(<lambda,lambda> + 2<lambda,rho>). It is the ST ribbon element, the inverse of Snyder-Tingley 2009 (Theorem 4.6 there) because the coproduct convention is opposite. Proposition 7.11 and the line after Definition 7.12 give the full twist B^2 L_lambda = L_lambda[-4 rho-vee(lambda)](-4<lambda,rho> - 2<lambda,lambda>). 1005.4559v7 (bib `webster2010knot-invariants-hrt-ii`) repeats only the torsor remark.

**Sign and torsor caveat.** Ribbon elements form a torsor over characters Y/X -> {+-1}; the standard positive-quantum-dimension choice differs from Webster's by such a character. So the q-power <lambda, lambda+2rho> is convention-free and the overall sign is not.

**Contents check (exact, integer arithmetic, `scripts/gap-crawler/casimir_content_check.py`).** For gl_N, with 2 rho_i = N+1-2i and c(lambda) the content sum, <lambda, lambda+2rho> = 2 c(lambda) + N |lambda|. Verified for 1247 partitions (N <= 8, |lambda| <= 12), 0 failures; it also follows by hand: c = (1/2) sum lambda_i^2 + (1/2)|lambda| - sum i lambda_i. So Webster's twist q^(<lambda,lambda+2rho>) equals q^(2c) times q^(N|lambda|), and Elias-Hogancamp's Hecke full twist v^(2 x(lambda)) (1801.00191 section 1.2, x = content sum) matches with v = q up to the factor q^(N|lambda|), which depends only on N and |lambda| (the gl_N versus sl_N centre; it is constant on shapes of fixed size). Not checked: that Webster's q and Elias-Hogancamp's v are the same variable (conventions q versus q^2 are common), and the Schur-Weyl identification itself is quoted from the literature, not re-derived.
