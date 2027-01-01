---
# qou-aufc
$schema: bean/1.0.0
title: "Citation-support audit Sample 15 ([1620:1740]) findings: stale drinfeld1985 sibling key in hecke-monodromy-step-two.md and referenced-only library path cleanup"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T13:11:00Z
updated_at: 2026-12-30T13:11:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 15 (`[1620:1740]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total; `[1620] = 584a0b7ba6a0ec38` .. `[1739] = 5ea35968cce35dbf`, `QOU = 113`, `Spec = 7`, `unique_keys = 104`).

**Verdict:** **`120 / 120` sampled occurrences (`100.0%`) substantively supported** against held `library/` primary sources and publisher records (including direct verification of `kirillov1995` `library/arxiv-hep-th-9408113v2/` §2.5 Lemma 9 eqs. (2.57)–(2.58) & Thm. I; `bilsonthompson2007` `library/0603022v2/` §§I, V; `finkelstein2008` `library/arxiv-0806.3105v3/` §2 eqs. (2.7)–(2.10) & Table 1 writhe $w$ and rotation $r$; `mathas1999` `library/hecke-alg/` Ch. 3 §3 diagonal JM action; `neumann2004` `library/0307092v2/` §§1, 14; `hadfield-krahmer-2005` `library/arxiv-math-0405249v5/`; `besser-dejeu2008` `library/s0025-5718-07-02027-3/` §2 Thm. 2.7(3); `crew2023` `library/arxiv-2304.07001v3/` Thm. 1.2 median resummation; `ohtsuki2016` `library/104171-qt-83/`; `shoji2019` `library/arxiv-1909.06744v1/` §2 Thm. 2.1, eq. (2.1), & §6 eq. (6.3)).

Disjoint CSL-JSON metadata defects discovered across Samples 14 & 15 (`23` files, including `hosotani-yamatsu2015.json`, `ardizzoni-et-al2025.json`, `chen-fallbacher-mahanthappa-ratz-trautner2014.json`, `chae-wolf2016dss.json`, `gurevich-saponov2012-braided-algebras.json`, `besser-dejeu2008.json`, `ginzburg-kumar1993.json`, `kawarabayashi-suzuki1966.json`, `lohitsiri-tong2020-hypercharge-flt.json`, `dimofte-garoufalidis-2013.json`, `ohtsuki2016.json`, `hadfield-krahmer-2005.json`, `osterwalder1975.json`, `satula1997.json`, `milnor1954.json`, and `ismail-masson1994.json`) were fixed immediately in Ready Non-Math PR **`#21763`** (`Closes #21762`).

## Adjacent Multi-Cite & Library-Pointer Findings

1. **Stale `drinfeld1985` Sibling Key in Multi-Cite at `[1671]` (`folio/meqou-standard-model/mass-archimedean-realisation/hecke-monodromy-step-two.md:12`, `\cite{kohno1987,drinfeld1985,drinfeld1990}`):**
   - While `[1671]` itself samples `kohno1987` (supported), the enclosing multi-cite `\cite{kohno1987,drinfeld1985,drinfeld1990}` cites `drinfeld1985` for: *"The literature model is Kohno--Drinfeld: the monodromy of a Knizhnik--Zamolodchikov connection factors through the Hecke algebra $H_n(q)$."*
   - Per `folio/references/drinfeld1990.json`'s own verified `note` (*"Added 2026-10-10 to replace drinfeld1985 at the Drinfeld–Kohno cite (the 1985 Doklady note does not contain the theorem)"*), `drinfeld1985` does not state the Drinfeld–Kohno KZ monodromy theorem and should be dropped from `hecke-monodromy-step-two.md:12`, leaving `\cite{kohno1987,drinfeld1990}`.

2. **Unpopulated Public `library/` Pointers on Two Referenced-Only Entries (`[1679]` `woronowicz1987-twisted-su2.json` and `[1721]` `gangl2016-weight4.json`):**
   - `folio/references/woronowicz1987-twisted-su2.json` (`"dir": "library/woronowicz1987-twisted-su2"`) and `folio/references/gangl2016-weight4.json` (`"dir": "library/arxiv-1609.05557v1"`, PDF held in `litlfred/qou-private` per `qou-ou7a`) carry `"library"` blocks pointing to directories absent from the public `library/` tree. Preserved untouched in CSL-only PR `#21763`; reconcile with the `library/` referenced-source manifest sweep.

## Done when

- [ ] `folio/meqou-standard-model/mass-archimedean-realisation/hecke-monodromy-step-two.md:12` drops `drinfeld1985` from `\cite{kohno1987,drinfeld1985,drinfeld1990}` -> `\cite{kohno1987,drinfeld1990}`.
- [ ] Public `library/` directory pointers on `woronowicz1987-twisted-su2.json` and `gangl2016-weight4.json` are reconciled with the referenced-source manifest.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
