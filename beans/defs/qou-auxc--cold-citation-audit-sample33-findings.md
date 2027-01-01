---
# qou-auxc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 33 ([3783:3903]) findings: 120/120 sampled occurrences supported; chari1994guide wrong-book DOI URL repaired in PR #21948"
status: todo
type: bug
priority: low
created_at: 2026-12-30T19:19:00Z
updated_at: 2026-12-30T19:19:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 33 (`[3783:3903]` of `4,709` live external `\cite` occurrences on `origin/main @ 82a059491c57`, SHA-256 slice `cc5b34bf2a309e02 .. d214d098de8c3f2d`, continuing seamlessly from `[3782] = cc52f79e4d69bcd2`; Sample 34 continues after `[3902] = d214d098de8c3f2d`)**:

- **Slice composition:** `120` occurrences (`109` QOU across `folio/meqou-*/`, `11` Speculations across `folio/speculative-open-problems/`, `104` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) sampled occurrences clean / supported** against held `library/` primary sources (`yekutieli2010` `library/arxiv-0801.0083v4/` Thm. 4.17 & Lemma 4.12; `khesin2003` `library/helicity03mmj/` Thms. 2.2 & 2.5; `schlesinger2001` `library/arxiv-math-0111022v1/` §2 Lemma 2 & Cor. 3; `vanderput-reversat2007` `library/afst-2007-6-16-3-665-0/` Prop. 1.3(2),(3); `masbaum2003` `library/agt-v3-n1-p17-p/` Thm. 5.1; `barrett1993` `library/arxiv-hep-th-9310164v2/`; `boyer-galicki1999` `library/arxiv-hep-th-9810250v1/`; `biane2000` `library/arxiv-math-0006111v2/` Def. 1.3 & Thms. 1–2; `garoufalidis-gu-marino2023peacock` `library/arxiv-2012.00062v3/` Conj. 3(d) & §1.4; `birkhoff1913` `library/birkhoff-generalizedriemannproblem-1913/` §18 p. 561) and publisher/arXiv records (`mueger2003` Lemma 3.4; `kock2004` §2.3; `radhakrishnan2024` App. C on $A_4$; `madison2000` p. 1 Fig. 1; `titchmarsh1986` §§14.25–14.28; `walton-wang2016` Thm. 0.3 & `chirvasitu-walton-wang2019` Ex. 3.10).
- **Wrong-book DOI URL repaired + disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **[`#21948`](https://github.com/litlfred/qou/pull/21948)** (`Closes #21947`, `abb455438c713935cbdb0d98046b2ff4e16467a1`, 32 disjoint `folio/references/*.json` records), including removing the wrong-book DOI URL `https://doi.org/10.1017/CBO9780511622670` (which resolves in Crossref to B. Roy Frieden 1998, *Physics from Fisher Information: A Unification*) from `[3900]` `folio/references/chari1994guide.json` (Vyjayanthi Chari & Andrew Pressley 1994, *A Guide to Quantum Groups*, ISBN `978-0-521-55884-6`).

## Done When
- [x] `chari1994guide.json` wrong-book DOI URL repaired in Ready PR `#21948`.
- [ ] Reviewed during final `qou-au9r` close-out once Ready PR `#21948` lands on `main`.
