# 28 qou-private uploads (three commits): identification, light ingest, routing (2026-12-06)

Issue #12557. Scope: identification and bibliography only. No math claim is edited, nothing is wired, no number moves. Light ingest per the owner rule of 2026-12-04 (bibliography entry with an ACCESS line; no full text in public qou). Files were fetched from litlfred/qou-private (`a18ef76`, `7861144`, `2ab5639`, all "Add files via upload") and identified from their own first pages, not their filenames. Depth: first pages and abstracts only; no file was read through, so the "bears on" column names where a source is likely to be relevant and does not claim that it settles anything. Fields I could not verify (arxiv.org and Crossref are blocked here) are marked UNVERIFIED in each entry. 15 new entries in `folio/references/`, registered in `folio/schema/references.ts` (registry loads, 1985 entries).

Threads: rank `cmsg_011bkBLBMGfXd4kzKFRJBWKuNQgtAECE1ZjK3W4MsY4P5B` (derive the doublet rank); Gibbs `cmsg_011bkBLBMGfXd4kzKFRJBWKuHdUtFt29PUmCB49RB6vtx7` (apply the Gibbs-state result to open gaps).

## Table

| File | What it is | New / held | Routed to | Bears on (not settled) |
|---|---|---|---|---|
| 1406.4088v2 (1) | Borsanyi et al., Ab initio calculation of the neutron-proton mass difference (57 pp) | held `borsanyi-et-al-2015` | neutron threads | lattice n-p splitting |
| ASENS_1973_4_6_2_133_0 | Connes, Une classification des facteurs de type III, 1973 (121 pp, NUMDAM) | new `connes1973-type-iii` | Gibbs | modular / KMS structure |
| Download (4) | Connes–Takesaki, The flow of weights on factors of type III, Tohoku 29 (1977) | new `connes-takesaki1977` | Gibbs | modular automorphism group, weights |
| Unconfirmed 966672.crdownload | FLAG Review 2021 excerpt, section 11 scale setting (30 pp; a PDF despite the extension) | new `flag2021` (flag2024 held) | neutron / Q threads | which lattice scale is quoted |
| 9803122v1 | Maes–Van Daele, Notes on compact quantum groups | new `maes-vandaele1998` | Gibbs | Haar state, modular properties |
| AIF_1987__37_4_139_0 | Kohno, Monodromy representations of braid groups and Yang–Baxter equations | held `kohno1987` (library copy) | rank | KZ monodromy to Hecke algebra |
| CQGRC | Neshveyev–Tuset, Compact quantum groups and their representation categories (preliminary 2014, 134 pp) | new `neshveyev-tuset2014-cqg` | Gibbs, rank | Haar state, Tannaka–Krein |
| Download (1), Download (3) | Reshetikhin–Turaev, Ribbon graphs and their invariants derived from quantum groups, CMP 127 (1990); byte-identical copies | held `reshetikhin-turaev1990` | rank | ribbon functor |
| Download | Roche, Ocneanu cell calculus and integrable lattice models, CMP 127 (1990) | new `roche1990` | rank | Ocneanu cells, Hecke Markov trace |
| S0002-9939-1995-1277138-0 | Van Daele, The Haar measure on a compact quantum group, PAMS 123 (1995), 4 pp | new `vandaele1995-haar` | Gibbs | Haar state existence |
| aa53 | Drinfeld, Quasi-Hopf algebras, Russian original (Algebra i Analiz 1(6), 1989) | held as `drinfeld1990` (English translation entry) | rank | associators |
| qbarsurq (1) | Drinfeld, quasitriangular quasi-Hopf algebras and Gal(Q-bar/Q), Leningrad Math. J. 2 (1991) no. 4, pp. 829 on (scan) | held `drinfeld1991` | rank | associator, GT |
| 0604620v2 | Soltan, Quantum Bohr compactification | new `soltan2007-bohr` | Gibbs | compact quantum group of a quantum group |
| 0802.0317v1 | Carey–Rennie–Tong, Spectral flow invariants and twisted cyclic theory from the Haar state on SU_q(2) | new `carey-rennie-tong2008` | Gibbs | Haar state is a KMS state, twisted cyclic cocycle |
| 1109.2326v1 | Kaad–Senior, A twisted spectral triple for quantum SU(2) | new `kaad-senior2011` | Gibbs | twisted commutators and the modular twist |
| 60_categoriestanna | Deligne, Catégories tannakiennes (Grothendieck Festschrift, 85 pp, image-only scan) | held `deligne1990` | rank | Tannakian reconstruction |
| 9806163v1 (1) | Orellana, Weights of Markov traces on Hecke algebras | held `orellana1998` | rank | Markov trace weights, types B and D |
| Deligne-CategoriesTensorielles-English | Deligne, Catégories tensorielles, English translation with errata | new `deligne2002-categories-tensorielles` | rank | super-Tannakian criterion |
| Tensorielles | same, French original | same entry | rank | same |
| S0273-0979-1985-15361-3 | Freyd–Yetter–Hoste–Lickorish–Millett–Ocneanu, A new polynomial invariant of knots and links, Bull. AMS 12 (1985) | new `freyd-etal1985` | rank | Ocneanu trace to HOMFLY |
| S0894-0347-1993-1186962-0 | Kazhdan–Lusztig, Tensor structures arising from affine Lie algebras. II, JAMS 6(4) 1993 | new `kazhdan-lusztig1993-tensor-ii` | rank | affine to quantum group, braiding |
| S0894-0347-1993-99999-X | same series, Part I | held `kazhdan-lusztig1993-tensor-i` | rank | same |
| S0894-0347-1994-1239507-1 | same series, Part IV, JAMS 7(2) 1994 | new `kazhdan-lusztig1994-tensor-iv` | rank | root-of-unity quantum group |
| Unconfirmed 881094.crdownload | Third page set from the 2111.09849 FLAG excerpt family (3 pp, starts "2111.09849 / Sec. 11.5"): a further FLAG scale-setting excerpt | covered by `flag2021` | neutron / Q threads | same |
| associators | Brochier, Introduction to Drinfeld's associator theory | held `brochier2009-intro-drinfeld-associator` | rank | associators |
| egnobookfinal | Etingof–Gelaki–Nikshych–Ostrik, Tensor categories (362 pp) | held `etingof-gelaki-nikshych-ostrik2015-tensor-categories` | rank | reference text |
| markov | de Boer–Goeree, Markov traces and II_1 factors in conformal field theory, THU-90/13 (1990) | new `deboer-goeree1990` | rank | Markov trace weights per irrep |

## Notes and corrections to the relay

- `0802.0317v1` is Carey–Rennie–Tong, as guessed. `markov.pdf` is de Boer–Goeree, not Jones. The `S0894-0347` files are Kazhdan–Lusztig I, II, IV (Part III was not uploaded). `S0273-0979-1985-15361-3` is the HOMFLY announcement (six authors, including Ocneanu), not Jones's 1985 Bulletin paper (held as `jones1985`).
- The two Inventiones project files `PPN356556735_0072.pdf` and `PPN356556735_0072 2.pdf` are byte-identical (514 pp, image-only). Not touched here.
- The two `.crdownload` files are unfinished downloads that nonetheless contain readable PDF pages; the first is the FLAG excerpt above. The second (3 pp) is the same FLAG scale-setting excerpt family; I did not verify it adds anything.
- Duplicates within the batch: `Download (1)` equals `Download (3)`; the Kohno file appears in both the 7861144 commit and the attachment.

## Not done

No snapshot of a specific result was made (no derivation here relies on a single theorem). No full-text read: relevance column is from first pages and abstracts. `references.bib` not regenerated.
