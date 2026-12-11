# Literature inventory (2026-12-05)

Issue: litlfred/qou#12166. Rule applied: owner 2026-12-04 "Light ingest unless a particular result then snapshot" (non-open third-party papers: bib entry plus ACCESS line, no full text in public qou). Companion: [prior-art coverage audit](2026-12-05-prior-art-coverage-audit.md).

Full machine-readable tables (every row, nothing truncated):
- [`2026-12-05-literature-inventory-library.csv`](2026-12-05-literature-inventory-library.csv): all 918 ingested library documents.
- [`2026-12-05-literature-inventory-bib-only.csv`](2026-12-05-literature-inventory-bib-only.csv): all bibliography entries with no library document.

## 1. What exists, measured 2026-12-05

| Store | Count | Method |
|---|---|---|
| `library/<doc>/structure.json` (qou, ingested text, sections, KG) | 918 | `ls`, parse of each structure.json |
| PDFs held in `litlfred/qou-private` main, under `library/` | 818 | `git ls-tree origin/main`, same paths as qou |
| PDFs in public qou working tree | 1 | `arxiv-math-0104104v3` (Foth-Leitner, author permission 2026-12-04) |
| Library documents with no PDF anywhere I can see | 100 | text-only ingests, source file not held |
| `folio/references/*.json` bibliography entries | 1773 | file count, after adding three below |
| of which linked to a library document (`library.docId`) | 770 | JSON field |
| of which bibliography only (no library text) | 1003 | JSON field absent |
| Bibliography entries carrying an `ACCESS` line | 14 | grep of note field (the 2026-12-04 qou-zghj pass) |
| Library documents cited at least once in `folio/**` | 317 | `\cite{}` in .md, `cites:` in .ts, `-- Ref: [key]` in .lean |
| Library documents with no citation found | 601 | same method; absence of a hit is a lower bound on use, not proof |

Method caveats. The citation count misses prose that names a paper without a key, and counts a key once per occurrence, so treat "uncited" as "no machine-visible citation". Gap tags are keyword matches on title plus the first 600 characters of the abstract, so they over- and under-tag; the four reviewer threads should confirm relevance themselves. I did not read the papers.

## 2. Where the files live

- **qou (public)**: the derived library (structure.json, sections/, candidates.json, manifest.jsonld). Only one PDF. `uploads/PDFS-IN-QOU-PRIVATE.md` lists the third-party PDFs moved out on 2026-11-25.
- **qou-private**: a stale full mirror of the qou tree (last commit 2026-12-04 18:32 +0100, 80a37ade3, against qou main at 2026-12-05 22:09; 132,514 tracked files, 1.5 GB .git). It holds the third-party PDFs at the same paths as qou: 818 under `library/` (matching library directories in qou) and **134 under `uploads/`** (the not-yet-processed queue, plus `uploads/ws18-s3-backup.patch`). Its non-PDF files are an older layout of qou (6,107 paths qou no longer has, 23,744 qou paths it lacks), so do not read it for content; read it only for the PDFs. qou itself keeps only `uploads/PDFS-IN-QOU-PRIVATE.md`, `uploads/leitner2005-thesis/intake.json` and `uploads/arxiv-source/{math0302130,math0111114}`. The thesis PDF is gitignored and not yet in qou-private (sha256 in the pointer file).
- **qou-private `uploads/` queue**: 134 PDFs, of which 35 are byte-identical (sha256) to a PDF already ingested into `library/` and 99 match none. The 99 are the candidates for "put into uploads, not yet ingested". First lines extracted for every one in [`2026-12-05-literature-inventory-qou-private-uploads.csv`](2026-12-05-literature-inventory-qou-private-uploads.csv) (pdftotext page 1; some 'title' cells are PDF metadata junk, trust `first_lines`). A byte mismatch can still be the same paper from another source, so the 99 may include duplicates by content.
- **/mnt/project-files**: working files of threads (surveys, preregistrations, findings), not literature. The literature-relevant ones are surveys: `strand-tracking-survey/`, `discrete-analogs/`, `algebra-dispersion-survey/`, `electron-mass-origin/`, `nuclear-literature/`, `pion-em-reeb-lit/`, `energy-bridge-decay-phase/`. Not redone here.

## 3. Access status of library documents (by recorded licence)

| Access class | Count | Meaning for ingest |
|---|---|---|

| arXiv-hosted (PDF redistribution needs permission) | 441 | arXiv non-exclusive or assumed licence: citing and light ingest fine, PDF stays private |
| unknown (publisher/paywall unless checked) | 415 | no licence record; treat as paywalled unless an ACCESS line says otherwise |
| open (CC) | 61 | text and PDF may be redistributed under the stated CC licence (check -NC/-ND variants) |
| author-permission | 1 | PDF in public qou only with the author's written permission (Foth-Leitner) |

The three DEC papers below are not in the library; they are bibliography-only.

## 4. Added in this PR: three DEC papers (bibliography only)

Requested by the coordinator (capacitor thread fetched them, they were not in the library). Tagged Coulomb / bond length / geometry. Related entry already present: `regge1961`.

| Key | Citation | arXiv | DOI | Access | Unverified |
|---|---|---|---|---|---|
| `chen-chew2017` | S. Chen, W. C. Chew, Numerical Electromagnetic Frequency Domain Analysis with Discrete Exterior Calculus (2017) | 1704.05145 | 10.1016/j.jcp.2017.08.068 | arXiv page open; journal copy subscription | journal name inferred from DOI prefix; volume, pages |
| `stern-tong-desbrun-marsden2007` | A. Stern, Y. Tong, M. Desbrun, J. E. Marsden, Geometric Computational Electrodynamics with Variational Integrators and Discrete Differential Forms (arXiv 2007, book chapter) | 0707.4470 | 10.1007/978-1-4939-2441-7_19 | arXiv page open; chapter subscription | book-chapter year, editors, pages |
| `zhang-na-jiao-chew2022` | B. Zhang, D.-Y. Na, D. Jiao, W. C. Chew, An A-Phi Formulation Solver in Electromagnetics Based on Discrete Exterior Calculus (2022) | 2207.02260 | none found | arXiv page open | journal (ADS bibcode 2023IJMMC...8...11Z suggests a 2023 journal version), DOI |

arxiv.org itself is blocked from this container (403 from the proxy), so the metadata came from search-engine copies of the abstract pages (cached 2026-10-07 by the fetch tool). I did not open the PDFs. `references.bib` is generated by a platform script that is not mounted here, so it is not regenerated in this PR.

## 5. Papers cited in recent audits but missing from the bibliography

65 arXiv identifiers appear as links in audit documents dated 2026-11-20 to 2026-12-05 (`docs/audits/`) but match no bibliography entry and no library directory. Full list with the audit that cites each is in [`2026-12-05-literature-inventory-audit-cited-missing.csv`](2026-12-05-literature-inventory-audit-cited-missing.csv). Titles not fetched. This is the largest documentation gap I found; the new work in those audits (beta-decay conjecture tests, Form C, qns, uqsl2, Dirac-induced characters, n14 isospin, g5 exchange sign) relies on them. Non-arXiv citations in the same audits (for example Moshinsky and Szczepaniak 1989, the Thomas half) were not enumerated.

## 6. Documents tagged to each gap area and not yet cited

Sorted by id. "Where": qp = PDF in qou-private, none = text-only. Access: open / arXiv / unknown as in section 3. A document can appear under several areas. These are the first lists for the reviewer threads; the cited documents tagged to each area are in the CSV.


### Binding (strong term, pairing, shell, many-body): 21 uncited

| doc id | title | authors | year/arXiv | access | where |
|---|---|---|---|---|---|
| `104171-rmi-1408` | From octonions to composition superalgebras via tensor categories | Published by EMS Press and licensed |  | unknown | qp |
| `arxiv-0811.1338v1` | Modern Theory of Nuclear Forces | Forschungszentrum Jülich, Institut  | 2008 | arXiv | qp |
| `arxiv-0907.4143v1` | Soft and Supersoft X-ray Sources in Symbiotic Stars 1 | Chunhua Zhua,b, Guoliang Lüb, Zhaoj | {'id': '0907.4143', 'version': '1', 'primary_class': 'astro-ph.SR', 'stamp_date': '23 Jul 2009'} | arXiv | qp |
| `arxiv-0908.3425v1` | Chiral Perturbation Theory: Introduction and Recent Results in the One-Nucleon Sector | S. Scherer | 2009 | arXiv | qp |
| `arxiv-1011.0679v2` | A FORMULA OF ARTHUR AND AFFINE HECKE ALGEBRAS | ERIC OPDAM AND MAARTEN SOLLEVELD | 2010 | arXiv | qp |
| `arxiv-1011.1343v1` | Chiral symmetry, nuclear forces and all that | Ulf-G. Meißner | 2010 | arXiv | qp |
| `arxiv-1105.2919v1` | Chiral eﬀective ﬁeld theory and nuclear forces | R. Machleidta,∗, D. R. Entemb | {'id': '1105.2919', 'version': '1', 'primary_class': 'nucl-th', 'stamp_date': '15 May 2011'} | arXiv | qp |
| `arxiv-1206.3156v2` | Isospin breaking in octet baryon mass splittings | December 20, 2012 | 2012 | unknown | qp |
| `arxiv-1502.02882v2` | Fusion categories via string diagrams | Bruce Bartlett | 2015 | arXiv | qp |
| `arxiv-1506.06747v3` | Cottingham formula and nucleon polarizabilities | J. Gasser1, M. Hoferichter1,2,3,4,  | 2020 | unknown | qp |
| `arxiv-1508.06401v2` | Isospin splittings of meson and baryon masses from three-flavor lattice QCD + QED | R. Horsleya, Y. Nakamurab, H. Perlt | 2016 | unknown | qp |
| `arxiv-2007.15570v1` | A quantum Monte Carlo based approach to intranuclear cascades | Joshua Isaacson a, William I. Jay a | {'id': '2007.15570', 'version': '1', 'primary_class': 'hep-ph', 'stamp_date': '30 Jul 2020'} | open | qp |
| `arxiv-2207.07246v2` | Path Integral Quantum Monte Carlo Method for Light Nuclei | Rong Chen | 2022 | arXiv | qp |
| `arxiv-2308.16266v1` | Distilling the essential elements of nuclear binding via neural-network quantum states | Alex Gnech,1, 2 Bryce Fore,3 and Al | 2023 | arXiv | qp |
| `arxiv-2407.04744v2` | Magnetic structure of A ≤ 10 nuclei using the Norfolk nuclear models with quantum Monte Ca | Pastore1,4,§ M. Piarulli1,4,¶ R. Sc | 2024 | arXiv | qp |
| `arxiv-2510.21576v1` | Relativistic corrections for lepton-nucleus scattering in the short-time approximation | L. Andreoli1,2,∗R. Weiss3,† G. Cham | {'id': '2510.21576', 'version': '1', 'primary_class': 'nucl-th', 'stamp_date': '24 Oct 2025'} | arXiv | qp |
| `arxiv-2602.15276v1` | Compact Q-balls and Q-shells within a $CP^N$ Skyrme-Faddeev type model | E. L. Cola¸co,1, ∗P. Klimas,1, † L. | 2026 | arXiv | qp |
| `arxiv-hep-ph-9511320v1` | Chiral Lagrangians for Baryons Coupled to Massive Spin-1 Fields | B. Borasoy a 1 , Ulf-G. Meißner a 2 | 1995 | arXiv | qp |
| `arxiv-nucl-th-0103005v2` | arXiv:nucl-th/0103005v2 6 Mar 2001 | Steven C. Pieper and R. B. Wiringa | 2001 | arXiv | qp |
| `arxiv-nucl-th-0507033v2` | Cluster Formation and The Virial Equation of State of Low-Density Nuclear Matter | C.J. Horowitz∗and A. Schwenk† | 2006 | unknown | qp |
| `s00601-022-01745-1` | Celebrating 30 Years of Steven Weinberg's Paper Nuclear Forces from Chiral Lagrangians - a |  |  | unknown | qp |

### Beta decay (Q_beta, g_A, V_ud, tau_n): 50 uncited

| doc id | title | authors | year/arXiv | access | where |
|---|---|---|---|---|---|
| `1-s20-s009731651830061x-main` | Constant term formulas for refined enumerations of Gog and Magog trapezoids | Fakultät für Mathematik, Universitä |  | unknown | qp |
| `arxiv-0706.3688v1` | WHY THE STANDARD MODEL | ALI H. CHAMSEDDINE AND ALAIN CONNES | 2008 | unknown | qp |
| `arxiv-0709.3157v1` | Chiral Lagrangians with tensor sources | V. Mateu | 2007 | unknown | qp |
| `arxiv-0810.2361v2` | 2-VECTOR SPACES AND GROUPOIDS | JEFFREY C. MORTON | 2011 | arXiv | qp |
| `arxiv-0907.4143v1` | Soft and Supersoft X-ray Sources in Symbiotic Stars 1 | Chunhua Zhua,b, Guoliang Lüb, Zhaoj | {'id': '0907.4143', 'version': '1', 'primary_class': 'astro-ph.SR', 'stamp_date': '23 Jul 2009'} | arXiv | qp |
| `arxiv-1010.4386v5` | ON THE HOMOLOGY OF COMPLETION AND TORSION | MARCO PORTA, LIRAN SHAUL AND AMNON  | 2014 | arXiv | qp |
| `arxiv-1107.5322v1` | Probing the Origin of Neutrino Mass: from GUT to LHC Contents Introduction: from Majorana  | Goran Senjanović | 2011 | unknown | qp |
| `arxiv-1108.3035v2` | Random Matrix Theory for the Hermitian Wilson Dirac Operator and the chGUE – GUE Transitio | Gernot Akemann1 and Taro Nagao2 | {'id': '1108.3035', 'version': '2', 'primary_class': 'math-ph', 'stamp_date': '2 Nov 2011'} | arXiv | qp |
| `arxiv-1202.0461v1` | Draft version October 11, 2018 DOUBLE DEGENERATE MERGERS AS PROGENITORS OF HIGH-FIELD MAGN | Enrique Garc´ıa–Berro1,2, Pablo Lor | {'id': '1202.0461', 'version': '1', 'primary_class': 'astro-ph.SR', 'stamp_date': '2 Feb 2012'} | arXiv | qp |
| `arxiv-1304.2934v4` | MOD-φ CONVERGENCE, I: NORMALITY ZONES AND PRECISE DEVIATIONS | VALENTIN FÉRAY, PIERRE-LOÏC MÉLIOT, | {'id': '1304.2934', 'version': '4', 'primary_class': 'math.PR', 'stamp_date': '23 Nov 2015'} | arXiv | qp |
| `arxiv-1506.06747v3` | Cottingham formula and nucleon polarizabilities | J. Gasser1, M. Hoferichter1,2,3,4,  | 2020 | unknown | qp |
| `arxiv-1510.00971v4` | AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS | PETER KUCHMENT | 2016 | unknown | none |
| `arxiv-1606.01832v3` | FLATNESS AND COMPLETION REVISITED | AMNON YEKUTIELI | 2018 | arXiv | qp |
| `arxiv-1704.06561v2` | Leading isospin-breaking corrections to pion, kaon and charmed-meson masses with Twisted-M | D. Giusti, V. Lubicz, and C. Tarant | 2017 | unknown | qp |
| `arxiv-1706.09531v1` | Advantages of Unity With SU(4)-Color | Baryogenesis and Proton Decay1 | 2017 | unknown | qp |
| `arxiv-1807.01453v2` | Standard Model Extension with Flipped Generations | Carlos Alvaradoa,b, Alfredo Arandac | 2018 | unknown | qp |
| `arxiv-1901.01312v1` | Braided fermions from Hurwitz algebras | Niels G Gresnigt | 2019 | arXiv | qp |
| `arxiv-1907.05459v1` | On the Cottingham formula and the electromagnetic contribution to the proton-neutron mass  | André Walker-Loud∗† | 2019 | unknown | qp |
| `arxiv-1909.06797v5` | Quantum Mechanics of Plancherel Growth | Arghya Chattopadhyaya,b, Suvankar D | 2019 | arXiv | qp |
| `arxiv-2002.04901v5` | Weak Proregularity, Derived Completion, Adic Flatness, and Prisms | AND PRISMS | 2020 | arXiv | qp |
| `arxiv-2003.13612v3` | On the mass difference between proton and neutron | J. Gasser, H. Leutwyler | 2021 | unknown | qp |
| `arxiv-2008.05806v2` | Sum rule for the Compton amplitude and implications for the proton-neutron mass difference | J. Gasser1, H. Leutwyler1, A. Ruset | {'id': '2008.05806', 'version': '2', 'primary_class': 'hep-ph', 'stamp_date': '9 Dec 2020'} | unknown | qp |
| `arxiv-2101.10016v16` | Unitary coboundary weak quasi-Hopf algebras in the Kazhdan-Lusztig-Finkelberg theorem | Sergio Ciamprone, Marco Valerio Gia | 2021 | unknown | none |
| `arxiv-2104.01786v1` | Spin(11, 3), particles and octonions | Kirill Krasnov | 2021 | open | qp |
| `arxiv-2202.01613v1` | The neutron-proton mass difference | Rome, Italy | 2022 | unknown | qp |
| `arxiv-2204.12175v1` | Beyond the Standard Model with Lepton Flavor Universality Violation | Andreas Crivellin | 2022 | unknown | qp |
| `arxiv-2212.04436v1` | Dilute neutron star matter from neural-network quantum states | Bryce Fore,1 Jane M. Kim,2 Giuseppe | {'id': '2212.04436', 'version': '1', 'primary_class': 'nucl-th', 'stamp_date': '8 Dec 2022'} | arXiv | qp |
| `arxiv-2306.13098v2` | Three generations of colored fermions with S 3 family symmetry from Cayley-Dickson sedenio | Niels G. Gresnigt1⋆, Liam Gourlay1  | 2023 | open | qp |
| `arxiv-2403.00360v2` | CAUSAL FERMION SYSTEMS AND OCTONIONS | FELIX FINSTER, NIELS G. GRESNIGT, J | 2024 | arXiv | qp |
| `arxiv-2510.21576v1` | Relativistic corrections for lepton-nucleus scattering in the short-time approximation | L. Andreoli1,2,∗R. Weiss3,† G. Cham | {'id': '2510.21576', 'version': '1', 'primary_class': 'nucl-th', 'stamp_date': '24 Oct 2025'} | arXiv | qp |
| `arxiv-2604.05244v1` | Edge universality in Floquet sideband spectra | Miguel Tierz | {'id': '2604.05244', 'version': '1', 'primary_class': 'cond-mat.mes-hall', 'stamp_date': '6 Apr 2026'} | arXiv | qp |
| `arxiv-2607.03827v1` | Affine cellular algebras and asymptotic algebras | PAULA A.A.B. CARVALHO, STEFFEN KOEN | {'id': '2607.03827', 'version': '1', 'primary_class': 'math.RT', 'stamp_date': '4 Jul 2026'} | open | qp |
| `arxiv-hep-ph-0210230v2` | The Minimal Left-Right Symmetric Model and Radiative Corrections to the Muon Decay | M. Czakona, J. Gluzab, J. Hejczykc | 2003 | unknown | qp |
| `arxiv-hep-ph-0702263v1` | Chiral Low-Energy Constants ∗ | Gerhard Ecker | 2007 | unknown | qp |
| `arxiv-hep-ph-9308276v1` | The Electroweak Chiral Lagrangian for the Standard Model with a heavy Higgs | Maria J. Herrero∗and Ester Ruiz Mor | 1993 | arXiv | qp |
| `arxiv-hep-ph-9502366v1` | Chiral Perturbation Theory | Departament de F´ısica Teòrica and  | 1995 | arXiv | qp |
| `arxiv-hep-th-9408045v1` | Constrained analysis of topologically massive gravity | J. Barcelos-Neto ∗and T.G. Dargam | {'id': 'hep-th/9408045', 'version': '1', 'primary_class': None, 'stamp_date': '8 Aug 1994'} | arXiv | qp |
| `arxiv-math-0006057v2` | Finite Quantum Groupoids and Their Applications | DMITRI NIKSHYCH AND LEONID VAINERMA | 2002 | arXiv | qp |
| `arxiv-math-0203060v10` | ON FUSION CATEGORIES | PAVEL ETINGOF, DMITRI NIKSHYCH, AND | {'id': 'math/0203060', 'version': '10', 'primary_class': None, 'stamp_date': '1 Feb 2011'} | arXiv | qp |
| `arxiv-math-0203060v11` | ON FUSION CATEGORIES | PAVEL ETINGOF, DMITRI NIKSHYCH, AND | 2002 | arXiv | qp |
| `arxiv-math-0608414v1` | Exponential Asymptotics, Transseries, and Generalized Borel Summation for Analytic, Nonlin |  | 1995 | unknown | qp |
| `arxiv-nucl-th-0507064v2` | The Virial Equation of State of Low-Density Neutron Matter | C.J. Horowitz∗and A. Schwenk† | 2006 | unknown | qp |
| `cd2018-045` | On the Cottingham formula and the electromagnetic contribution to the proton-neutron mass  | On the Cottingham formula and the e |  | unknown | qp |
| `jensen-nenciu2006a` | The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions | Odd Dimensions | 2006 | unknown | none |
| `jensen-nenciu2006b` | ON THE FERMI GOLDEN RULE: DEGENERATE EIGENVALUES | ARNE JENSEN AND GHEORGHE NENCIU | 2008 | unknown | none |
| `kwiat-2024-jhepgc-elementary-fermions` | Elementary Fermions: Strings, Planck Constant, Preons and Hypergluons | Elementary Fermions: Strings, Planc | 2024 | unknown | qp |
| `lattice2021-543` | The neutron-proton mass difference | Rome, Italy |  | unknown | qp |
| `s10052-020-08615-2` | Sum rule for the Compton amplitude and implications for the proton–neutron mass difference | J. Gasser1, H. Leutwyler1, A. Ruset | 2020 | unknown | qp |
| `s10052-023-11923-y-a` | Three generations of colored fermions with S3 family symmetry from Cayley-Dickson sedenion | Niels Gresnigta |  | unknown | qp |
| `symmetry-11-01298` | Braids, 3-Manifolds, Elementary Particles: Number Theory and Symmetry in Particle Physics | Torsten Asselmeyer-Maluga |  | unknown | qp |

### Mass tower (leptons, hadrons, Koide, E0): 41 uncited

| doc id | title | authors | year/arXiv | access | where |
|---|---|---|---|---|---|
| `161008425v1` | Nature does not rely on long-lived electronic quantum coherence for photosynthetic energy  |  | 2017 | unknown | none |
| `arxiv-0709.3157v1` | Chiral Lagrangians with tensor sources | V. Mateu | 2007 | unknown | qp |
| `arxiv-1001.2937v3` | Microscopic Spectrum of the Wilson Dirac Operator | P.H. Damgaard,1 K. Splittorff,2 and | {'id': '1001.2937', 'version': '3', 'primary_class': 'hep-th', 'stamp_date': '20 Sep 2010'} | arXiv | qp |
| `arxiv-1107.1559v1` | Quaternion-Octonion SU (3) Flavor Symmetry | Pushpa(1), P. S. Bisht(1,2), Tianju | {'id': '1107.1559', 'version': '1', 'primary_class': 'physics.gen-ph', 'stamp_date': '8 Jul 2011'} | arXiv | qp |
| `arxiv-1107.5322v1` | Probing the Origin of Neutrino Mass: from GUT to LHC Contents Introduction: from Majorana  | Goran Senjanović | 2011 | unknown | qp |
| `arxiv-1206.3156v2` | Isospin breaking in octet baryon mass splittings | December 20, 2012 | 2012 | unknown | qp |
| `arxiv-1208.3475v2` | Poisson - Random Matrix transition in the QCD Dirac spectrum | Tamás G. Kovács | {'id': '1208.3475', 'version': '2', 'primary_class': 'hep-lat', 'stamp_date': '12 Sep 2012'} | arXiv | qp |
| `arxiv-1211.7094v2` | Solid-state electronic spin coherence time approaching one second | N. Bar-Gill,1, 2 L. M. Pham,3 A. Ja | 2013 | unknown | none |
| `arxiv-1309.3313v1` | Hadron Structure in Chiral Perturbation Theory | Grenfell campus of Memorial Univers | 2013 | arXiv | qp |
| `arxiv-1508.01627v4` | REPRESENTATION THEORY An Electronic Journal of the American Mathematical Society (Xxxx XX, |  | {'id': '1508.01627', 'version': '4', 'primary_class': 'math.RT', 'stamp_date': '25 Oct 2016'} | arXiv | qp |
| `arxiv-1508.06401v2` | Isospin splittings of meson and baryon masses from three-flavor lattice QCD + QED | R. Horsleya, Y. Nakamurab, H. Perlt | 2016 | unknown | qp |
| `arxiv-1607.01632v2` | Charge speciﬁc baryon mass relations with deformed SU q (3) ﬂavor symmetry | Niels G. Gresnigt | 2016 | unknown | qp |
| `arxiv-1704.06561v2` | Leading isospin-breaking corrections to pion, kaon and charmed-meson masses with Twisted-M | D. Giusti, V. Lubicz, and C. Tarant | 2017 | unknown | qp |
| `arxiv-1706.09531v1` | Advantages of Unity With SU(4)-Color | Baryogenesis and Proton Decay1 | 2017 | unknown | qp |
| `arxiv-1707.06608v1` | Fractional Hopﬁons in the Faddeev-Skyrme model with a symmetry breaking potential | A. Samoilenka† and Ya. Shnir†⋆ | 2017 | arXiv | qp |
| `arxiv-1907.05459v1` | On the Cottingham formula and the electromagnetic contribution to the proton-neutron mass  | André Walker-Loud∗† | 2019 | unknown | qp |
| `arxiv-2003.13612v3` | On the mass difference between proton and neutron | J. Gasser, H. Leutwyler | 2021 | unknown | qp |
| `arxiv-2008.05806v2` | Sum rule for the Compton amplitude and implications for the proton-neutron mass difference | J. Gasser1, H. Leutwyler1, A. Ruset | {'id': '2008.05806', 'version': '2', 'primary_class': 'hep-ph', 'stamp_date': '9 Dec 2020'} | unknown | qp |
| `arxiv-2012.12159v3` | A FUNK PERSPECTIVE ON BILLIARDS, PROJECTIVE GEOMETRY AND MAHLER VOLUME | DMITRY FAIFMAN | {'id': '2012.12159', 'version': '3', 'primary_class': 'math.DG', 'stamp_date': '22 Apr 2021'} | open | qp |
| `arxiv-2202.01613v1` | The neutron-proton mass difference | Rome, Italy | 2022 | unknown | qp |
| `arxiv-2204.12175v1` | Beyond the Standard Model with Lepton Flavor Universality Violation | Andreas Crivellin | 2022 | unknown | qp |
| `arxiv-2306.13098v2` | Three generations of colored fermions with S 3 family symmetry from Cayley-Dickson sedenio | Niels G. Gresnigt1⋆, Liam Gourlay1  | 2023 | open | qp |
| `arxiv-2311.02632v2` | SPECTRUM OF THE LAPLACIAN ON THE FRICKE-MACBEATH SURFACE | CHUL-HEE LEE | {'id': '2311.02632', 'version': '2', 'primary_class': 'math.RT', 'stamp_date': '17 Dec 2023'} | open | qp |
| `arxiv-2607.03827v1` | Affine cellular algebras and asymptotic algebras | PAULA A.A.B. CARVALHO, STEFFEN KOEN | {'id': '2607.03827', 'version': '1', 'primary_class': 'math.RT', 'stamp_date': '4 Jul 2026'} | open | qp |
| `arxiv-2608.15898v1` | Universality and Kinematic Dependence of Hadronization Effects in DIS Global Event Shapes | Radja Boughezal,1, ∗Haotian Cao,1,  | {'id': '2608.15898', 'version': '1', 'primary_class': 'hep-ph', 'stamp_date': '16 Aug 2026'} | arXiv | qp |
| `arxiv-hep-lat-0003021v3` | arXiv:hep-lat/0003021v3 19 May 2000 | P.H. Damgaarda, U.M. Hellerb, R. Ni | {'id': 'hep-lat/0003021', 'version': '3', 'primary_class': None, 'stamp_date': '19 May 2000'} | arXiv | qp |
| `arxiv-hep-ph-0003017v2` | arXiv:hep-ph/0003017v2 26 Jun 2000 | J.J.M. Verbaarschot | {'id': 'hep-ph/0003017', 'version': '2', 'primary_class': None, 'stamp_date': '26 Jun 2000'} | arXiv | qp |
| `arxiv-hep-ph-0210230v2` | The Minimal Left-Right Symmetric Model and Radiative Corrections to the Muon Decay | M. Czakona, J. Gluzab, J. Hejczykc | 2003 | unknown | qp |
| `arxiv-hep-ph-9302246v1` | Massive Spin-1 Field Chiral Lagrangian from an Extended Nambu-Jona-Lasinio Model of QCD | Joaquim Prades | 1993 | arXiv | qp |
| `arxiv-hep-ph-9308276v1` | The Electroweak Chiral Lagrangian for the Standard Model with a heavy Higgs | Maria J. Herrero∗and Ester Ruiz Mor | 1993 | arXiv | qp |
| `arxiv-hep-th-0610241v1` | arXiv:hep-th/0610241v1 23 Oct 2006 | ALI H. CHAMSEDDINE, ALAIN CONNES, A | 2007 | unknown | qp |
| `arxiv-hep-th-9408045v1` | Constrained analysis of topologically massive gravity | J. Barcelos-Neto ∗and T.G. Dargam | {'id': 'hep-th/9408045', 'version': '1', 'primary_class': None, 'stamp_date': '8 Aug 1994'} | arXiv | qp |
| `arxiv-hep-th-9609174v2` | arXiv:hep-th/9609174v2 23 Sep 1996 | G. Akemann∗, P. H. Damgaard†, U. Ma | {'id': 'hep-th/9609174', 'version': '2', 'primary_class': None, 'stamp_date': '23 Sep 1996'} | arXiv | qp |
| `arxiv-math-0508291v1` | Stein’s Method and Random Character Ratios Running head: Stein’s Method and Random Charact | By Jason Fulman | 2005 | unknown | qp |
| `arxiv-nucl-th-0103005v2` | arXiv:nucl-th/0103005v2 6 Mar 2001 | Steven C. Pieper and R. B. Wiringa | 2001 | arXiv | qp |
| `cd2018-045` | On the Cottingham formula and the electromagnetic contribution to the proton-neutron mass  | On the Cottingham formula and the e |  | unknown | qp |
| `kwiat-2024-jhepgc-elementary-fermions` | Elementary Fermions: Strings, Planck Constant, Preons and Hypergluons | Elementary Fermions: Strings, Planc | 2024 | unknown | qp |
| `lattice2021-543` | The neutron-proton mass difference | Rome, Italy |  | unknown | qp |
| `np-b250-1985-465` | Chiral Perturbation Theory: Expansions in the Mass of the Strange Quark | North-Holland Publishing Company | 1985 | unknown | qp |
| `s10052-020-08615-2` | Sum rule for the Compton amplitude and implications for the proton–neutron mass difference | J. Gasser1, H. Leutwyler1, A. Ruset | 2020 | unknown | qp |
| `s10052-023-11923-y-a` | Three generations of colored fermions with S3 family symmetry from Cayley-Dickson sedenion | Niels Gresnigta |  | unknown | qp |

### Coulomb and bond length (geometry, lattice, DEC): 75 uncited

| doc id | title | authors | year/arXiv | access | where |
|---|---|---|---|---|---|
| `0306345v1` | Skein-theoretical derivation of some formulas of Habiro Introduction | Gregor Masbaum |  | unknown | qp |
| `18` | Combinatorial scalar curvature and rigidity of ball packings | COMBINATORIAL SCALAR CURVATURE | 1996 | unknown | qp |
| `5s032x` | The Standard Model Symmetry and Qubit Entanglement | Jochen Szangolies∗ |  | unknown | qp |
| `72-4-841` | Progress of Theoretical Physics, Vol. 72, No.4, October 1984 Euclidean Quantum Gravity on  | Kei-ichi KONDO |  | unknown | qp |
| `9-81` | Singular Euclidean Structures on a Simplicial Complex with Weighted Edges | KAMEI Satoshi |  | unknown | qp |
| `90-1-219` | Quaternions and non-commutative geometry | Quaternions and Non-Commutative Geo | 1993 | unknown | qp |
| `978-3-98547-562-9-volume-4-chapter-5483` | Floer cohomology, singularities, and birational geometry | Mark McLean | 2022 | unknown | qp |
| `arxiv-0705.1468v1` | Knots in the Skyrme-Faddeev model | Paul Sutcliffe | 2007 | unknown | qp |
| `arxiv-0706.3688v1` | WHY THE STANDARD MODEL | ALI H. CHAMSEDDINE AND ALAIN CONNES | 2008 | unknown | qp |
| `arxiv-0707.2340v2` | NEGATIVE DEPENDENCE AND THE GEOMETRY OF POLYNOMIALS | JULIUS BORCEA, PETTER BRÄNDÉN, AND  | {'id': '0707.2340', 'version': '2', 'primary_class': 'math.PR', 'stamp_date': '27 Jul 2008'} | arXiv | qp |
| `arxiv-0801.0129v3` | Quantum geometry of 3-dimensional lattices | Vladimir V. Bazhanov, Vladimir V. M | 2008 | arXiv | none |
| `arxiv-0805.1447v2` | Braid ordering and the geometry of closed braid | TETSUYA ITO | 2008 | arXiv | qp |
| `arxiv-0808.2716v4` | CUSP AREAS OF FAREY MANIFOLDS | AND APPLICATIONS TO KNOT THEORY | {'id': '0808.2716', 'version': '4', 'primary_class': 'math.GT', 'stamp_date': '11 Feb 2010'} | arXiv | qp |
| `arxiv-0901.1612v1` | Triple linking numbers, ambiguous Hopf invariants and integral formulas for three-componen | DENNIS DETURCK, HERMAN GLUCK, RAFAL | {'id': '0901.1612', 'version': '1', 'primary_class': 'math.GT', 'stamp_date': '12 Jan 2009'} | arXiv | qp |
| `arxiv-0904.1247v3` | THE CHARACTER THEORY OF A COMPLEX GROUP | DAVID BEN-ZVI AND DAVID NADLER | 2009 | arXiv | qp |
| `arxiv-0911.3693v1` | QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES | AND TETRAHEDRON EQUATION † | 2010 | arXiv | none |
| `arxiv-1002.0126v1` | AN INTRODUCTION TO THE VOLUME CONJECTURE | HITOSHI MURAKAMI | 2010 | arXiv | qp |
| `arxiv-1003.4485v2` | An Invitation to Higher Gauge Theory | John C. Baez and John Huerta | 2011 | arXiv | qp |
| `arxiv-1006.1099v3` | FLOER COHOMOLOGY AND PENCILS OF QUADRICS | IVAN SMITH | 2010 | arXiv | qp |
| `arxiv-1012.4090v1` | Generalized Skyrme Crystals | J. Silva Loboa,∗, R. S. Warda | 2011 | arXiv | qp |
| `arxiv-1012.4941v2` | ALGORITHMS FOR HIGHLY SYMMETRIC LINEAR AND INTEGER PROGRAMS | RICHARD BÖDI, KATRIN HERR, AND MICH | 2011 | arXiv | qp |
| `arxiv-1101.2451v2` | From Navier-Stokes To Einstein | Irene Bredberg, Cynthia Keeler, Vya | {'id': '1101.2451', 'version': '2', 'primary_class': 'hep-th', 'stamp_date': '14 Jan 2011'} | arXiv | qp |
| `arxiv-1108.2164v2` | Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices | Christoph Koutschan | 2013 | arXiv | none |
| `arxiv-1203.6041v2` | S and D-wave phase shifts in isospin-2 ππ scattering from lattice QCD | S and D-wave phase shifts in isospi | 2012 | unknown | qp |
| `arxiv-1206.6004v2` | Symmetry, Integrability and Geometry: Methods and Applications | SIGMA 8 (2012), 065, 20 pages | {'id': '1206.6004', 'version': '2', 'primary_class': 'math.AG', 'stamp_date': '2 Oct 2012'} | open | qp |
| `arxiv-1211.1812v5` | Presheaves of superselection structures in curved spacetimes | Ezio Vasselli | 2014 | arXiv | qp |
| `arxiv-1304.2934v4` | MOD-φ CONVERGENCE, I: NORMALITY ZONES AND PRECISE DEVIATIONS | VALENTIN FÉRAY, PIERRE-LOÏC MÉLIOT, | {'id': '1304.2934', 'version': '4', 'primary_class': 'math.PR', 'stamp_date': '23 Nov 2015'} | arXiv | qp |
| `arxiv-1305.7175v4` | NONLINEAR TRACES | DAVID BEN-ZVI AND DAVID NADLER | 2013 | arXiv | qp |
| `arxiv-1307.6697v2` | REPRESENTATIONS OF FUNDAMENTAL GROUPS OF 3-MANIFOLDS | INTO PGL(3, C): EXACT COMPUTATIONS  | 2013 | arXiv | qp |
| `arxiv-1504.00792v2` | TheZ-invariant massive Laplacian on isoradial graphs | Cédric Boutillier∗ Béatrice de Tili | {'id': '1504.00792', 'version': '2', 'primary_class': 'math.PR', 'stamp_date': '16 Jan 2017'} | unknown | none |
| `arxiv-1506.04490v3` | MULTISPECIES TASEP AND COMBINATORIAL R | ATSUO KUNIBA, SHOUYA MARUYAMA, AND  | {'id': '1506.04490', 'version': '3', 'primary_class': 'math-ph', 'stamp_date': '2 Aug 2015'} | arXiv | none |
| `arxiv-1508.01166v2` | Discrete exterior calculus discretization of incompressible Navier-Stokes equations over s | Mamdouh S. Mohameda,1,∗, Anil N. Hi | {'id': '1508.01166', 'version': '2', 'primary_class': 'physics.flu-dyn', 'stamp_date': '11 Feb 2016'} | arXiv | qp |
| `arxiv-1508.06401v2` | Isospin splittings of meson and baryon masses from three-flavor lattice QCD + QED | R. Horsleya, Y. Nakamurab, H. Perlt | 2016 | unknown | qp |
| `arxiv-1509.09018v1` | MULTISPECIES TASEP AND THE TETRAHEDRON EQUATION | ATSUO KUNIBA, SHOUYA MARUYAMA, AND  | {'id': '1509.09018', 'version': '1', 'primary_class': 'nlin.SI', 'stamp_date': '30 Sep 2015'} | arXiv | none |
| `arxiv-1511.09168v2` | MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS | I. MUL TILINE PROCESS AND COMBINATO | {'id': '1511.09168', 'version': '2', 'primary_class': 'math-ph', 'stamp_date': '11 Oct 2016'} | arXiv | none |
| `arxiv-1602.04574v2` | MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUA | ATSUO KUNIBA, SHOUYA MARUYAMA, AND  | {'id': '1602.04574', 'version': '2', 'primary_class': 'math-ph', 'stamp_date': '12 Oct 2016'} | arXiv | none |
| `arxiv-1608.07234v3` | DERIVED HECKE ALGEBRA AND COHOMOLOGY OF ARITHMETIC GROUPS AKSHAY VENKA TESH |  | 2019 | arXiv | qp |
| `arxiv-2008.05806v2` | Sum rule for the Compton amplitude and implications for the proton-neutron mass difference | J. Gasser1, H. Leutwyler1, A. Ruset | {'id': '2008.05806', 'version': '2', 'primary_class': 'hep-ph', 'stamp_date': '9 Dec 2020'} | unknown | qp |
| `arxiv-2008.09788v2` | NONSTANDARD ANALYSIS, DEFORMATION QUANTIZATION AND SOME LOGICAL ASPECTS OF (NON)COMMUTATIV | ALEXEI KANEL-BELOV, ALEXEI CHILIKOV | {'id': '2008.09788', 'version': '2', 'primary_class': 'math.RA', 'stamp_date': '23 Sep 2020'} | arXiv | qp |
| `arxiv-2010.12819v2` | The action of the Virasoro algebra in quantum spin chains. I. The non-rational case | Linnea Grans-Samuelsson 1, Jesper L | {'id': '2010.12819', 'version': '2', 'primary_class': 'hep-th', 'stamp_date': '22 Feb 2021'} | arXiv | qp |
| `arxiv-2012.12159v3` | A FUNK PERSPECTIVE ON BILLIARDS, PROJECTIVE GEOMETRY AND MAHLER VOLUME | DMITRY FAIFMAN | {'id': '2012.12159', 'version': '3', 'primary_class': 'math.DG', 'stamp_date': '22 Apr 2021'} | open | qp |
| `arxiv-2102.00255v1` | RIGIDITY, RESIDUES AND DUALITY: OVERVIEW AND RECENT PROGRESS | AMNON YEKUTIELI | 2021 | arXiv | qp |
| `arxiv-2109.00379v1` | TWISTED NEUMANN–ZAGIER MATRICES | STAVROS GAROUFALIDIS AND SEOKBEOM Y | {'id': '2109.00379', 'version': '1', 'primary_class': 'math.GT', 'stamp_date': '1 Sep 2021'} | arXiv | qp |
| `arxiv-2202.06733v1` | Received <day> <Month>, <year> | Revised <day> <Month>, <year>; | 2022 | arXiv | qp |
| `arxiv-2302.02540v3` | Linear programming bounds for hyperbolic surfaces | MAXIME FORTIER BOURQUE AND BRAM PET | {'id': '2302.02540', 'version': '3', 'primary_class': 'math.GT', 'stamp_date': '9 Feb 2026'} | open | qp |
| `arxiv-2404.03933v2` | TENSOR POWERS OF VECTOR REPRESENTATION OF Uq(sl2) | ANNA LACHOWSKA, OLGA POSTNOVA, NICO | {'id': '2404.03933', 'version': '2', 'primary_class': 'math.RT', 'stamp_date': '29 Jul 2024'} | arXiv | qp |
| `arxiv-2406.18369v2` | 112 years of listening to Riemannian manifolds | GUSTAV MÅRDBY AND JULIE ROWLETT | {'id': '2406.18369', 'version': '2', 'primary_class': 'math.SP', 'stamp_date': '19 Sep 2024'} | arXiv | qp |
| `arxiv-2501.08619v2` | Lattice QCD calculation of the Compton amplitude subtraction function | T. Schar,1 G. Schierholz,4 H. Stübe | {'id': '2501.08619', 'version': '2', 'primary_class': 'hep-lat', 'stamp_date': '21 May 2025'} | unknown | qp |
| `arxiv-2507.12454v1` | Cohomology rings of character varieties | ANTON MELLIT | {'id': '2507.12454', 'version': '1', 'primary_class': 'math.AG', 'stamp_date': '16 Jul 2025'} | open | qp |
| `arxiv-2601.15862v1` | Synthetic Differential Jet Bundles are Reduced | GRIGORIOS GIOTOPOULOS, IGOR KHAVKIN | {'id': '2601.15862', 'version': '1', 'primary_class': 'math.DG', 'stamp_date': '22 Jan 2026'} | arXiv | qp |
| `arxiv-2603.25236v1` | A Concentration of Measure Phenomenon in Lattice Yang-Mills | Lattice Yang-Mills | {'id': '2603.25236', 'version': '1', 'primary_class': 'math-ph', 'stamp_date': '26 Mar 2026'} | arXiv | qp |
| `arxiv-2605.15740v1` | Bailey pairs, Eichler integrals and unified Witten-Reshetikhin-Turaev invariants | WITTEN-RESHETIKHIN-TURAEV INVARIANT | {'id': '2605.15740', 'version': '1', 'primary_class': 'math.NT', 'stamp_date': '15 May 2026'} | arXiv | qp |
| `arxiv-hep-lat-9806003v2` | Statistical analysis and the equivalent of a Thouless energy in lattice QCD Dirac spectra | T. Guhr1, J.-Z. Ma1, S. Meyer2 and  | {'id': 'hep-lat/9806003', 'version': '2', 'primary_class': None, 'stamp_date': '2 Dec 1998'} | arXiv | qp |
| `arxiv-hep-ph-0601023v3` | Proton Stability in Grand Unified Theories, in Strings and in Branes | Grand Unified Theories | 2006 | unknown | qp |
| `arxiv-hep-th-0001202v2` | Towards cohomology of renormalization: bigrading the combinatorial Hopf algebra of rooted  | D. J. Broadhurst1) and D. Kreimer2) | {'id': 'hep-th/0001202', 'version': '2', 'primary_class': None, 'stamp_date': '29 Jan 2000'} | arXiv | qp |
| `arxiv-hep-th-0610241v1` | arXiv:hep-th/0610241v1 23 Oct 2006 | ALI H. CHAMSEDDINE, ALAIN CONNES, A | 2007 | unknown | qp |
| `arxiv-hep-th-0703041v2` | Faddeev-Volkov solution of the Yang-Baxter Equation and Discrete Conformal Symmetry | Vladimir V. Bazhanov 1, Vladimir V. | {'id': 'hep-th/0703041', 'version': '2', 'primary_class': None, 'stamp_date': '30 Mar 2007'} | arXiv | none |
| `arxiv-math-0005296v1` | An example concerning Ohtsuki’s invariant and the full SO(3) quautum invariant | Bang-He Li & Tian-Jun Li | {'id': 'math/0005296', 'version': '1', 'primary_class': None, 'stamp_date': '31 May 2000'} | arXiv | qp |
| `arxiv-math-0008027v1` | arXiv:math/0008027v1 [math.GT] 3 Aug 2000 | HYPERBOLIC KNOT AFTER Y. YOKOTA | 2001 | arXiv | qp |
| `arxiv-math-0110009v3` | arXiv:math/0110009v3 [math.MG] 3 Sep 2003 | By Henry Cohn and Noam Elkies* | {'id': 'math/0110009', 'version': '3', 'primary_class': None, 'stamp_date': '3 Sep 2003'} | arXiv | qp |
| `arxiv-math-0605242v1` | N-Fold Integer Programming |  | {'id': 'math/0605242', 'version': '1', 'primary_class': None, 'stamp_date': '9 May 2006'} | unknown | qp |
| `arxiv-math-0611504v1` | QUANTUM HYPERBOLIC GEOMETRY | STÉPHANE BASEILHAC1 AND RICCARDO BE | {'id': 'math/0611504', 'version': '1', 'primary_class': None, 'stamp_date': '16 Nov 2006'} | unknown | qp |
| `arxiv-math-9301212v1` | arXiv:math/9301212v1 [math.GT] 1 Jan 1993 | AMERICAN MATHEMATICAL SOCIETY | {'id': 'math/9301212', 'version': '1', 'primary_class': None, 'stamp_date': '1 Jan 1993'} | arXiv | qp |
| `arxiv-math-9808030v1` | Planscherel Measure on Eq(2) | H. Ahmedov1 and I. H. Duru2,1 | {'id': 'math/9808030', 'version': '1', 'primary_class': None, 'stamp_date': '6 Aug 1998'} | arXiv | qp |
| `arxiv-math-ph-0010012v1` | arXiv:math-ph/0010012v1 10 Oct 2000 | Steve Zelditch | {'id': 'math-ph/0010012', 'version': '1', 'primary_class': None, 'stamp_date': '10 Oct 2000'} | arXiv | qp |
| `arxiv-math-ph-0202018v1` | arXiv:math-ph/0202018v1 13 Feb 2002 |  | {'id': 'math-ph/0202018', 'version': '1', 'primary_class': None, 'stamp_date': '13 Feb 2002'} | arXiv | none |
| `arxiv-q-alg-9712055v2` | arXiv:q-alg/9712055v2 12 Jan 1998 | ITEP, 117259, Moscow | {'id': 'q-alg/9712055', 'version': '2', 'primary_class': None, 'stamp_date': '12 Jan 1998'} | arXiv | qp |
| `cor-ma1` | Overpartitions, lattice paths and Rogers-Ramanujan identities | The documents may come from teachin |  | unknown | qp |
| `gambaudo-ghys-braids-signatures-2005` | Braids and signatures | BRAIDS AND SIGNATURES | 2005 | unknown | qp |
| `lin-wang-1999-on-ohtsukis-invariants-of-integral-homology-3` | On Ohtsuki's invariants of integral homology 3-spheres | Acta Mathematica | 1999 | unknown | qp |
| `physrevd111094513` | Lattice QCD calculation of the Compton amplitude subtraction function | H. Stüben,5 R. D. Young ,1 and J. M | 2025 | unknown | qp |
| `poincare-proof-outline` | Formalization of the Poincare disc model of hyperbolic geometry | Danijela Simić | 2026 | unknown | qp |
| `s10052-020-08615-2` | Sum rule for the Compton amplitude and implications for the proton–neutron mass difference | J. Gasser1, H. Leutwyler1, A. Ruset | 2020 | unknown | qp |
| `s40687-023-00400-3` | Twisted Neumann–Zagier matrices | Mathematics, Bonn, Germany |  | unknown | qp |
| `symmetry-11-01298` | Braids, 3-Manifolds, Elementary Particles: Number Theory and Symmetry in Particle Physics | Torsten Asselmeyer-Maluga |  | unknown | qp |