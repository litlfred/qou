---
# qou-aunc
$schema: bean/1.0.0
title: "Citation-support audit Sample 23 ([2580:2700]) findings: 120/120 sampled occurrences supported; adjacent un-keyed Haxel-Jensen-Suess (1949) prose citation"
status: todo
type: bug
priority: low
created_at: 2026-12-30T17:49:00Z
updated_at: 2026-12-30T17:49:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 23 (`[2580:2700]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total on `origin/main @ 690f6fe66fe1`; `[2580] = 8ba6d3014ca156f8` .. `[2699] = 92b88b80af2235d3`, `QOU = 105`, `Spec = 15`, `unique_keys = 102`; Sample 24 continues at `[2700:2820]`).

**Verdict:** **`120 / 120` sampled `\cite` occurrences (`100.0%`) clean / supported** against held `library/` primary sources (`bujack2022` `library/bujack-et-al-2022-the-non-riemannian-nature-of-perceptual-co/` Results Table 1 [$\beta_{\Delta d=5}=0.048$, $t(60)=2.815$, $p=0.010$; $\beta_{\Delta d=10}=0.119$, $t(60)=6.632$, $p<0.001$; $\beta_{\bar d}=-0.005$] & Fig. 7 crispening at $L^*=20$; `habiro2008` `library/arxiv-math-0605314v1/`; `ramis-sauloy-zhang2013` `library/arxiv-0903.0853v3/`; `kauffman1987` `library/1-s20-0040938387900097-main/` Lemma 2.3 p. 398; `drinfeld1991` `library/drinfeld1991-quasitriangular/`; `mohamed-hirani-samtaney2016` `library/arxiv-1508.01166v2/`; `murakami-murakami2001` `library/arxiv-math-9905075v2/` Thm. 4.9 & Conj. 5.1; `ohtsuki2016` `library/104171-qt-83/`; `bilson-thompson-hackett-kauffman2009` `library/arxiv-0903.1376v1/`; `habiro2004cyclotomic` `library/arxiv-math-0209324v1/`; `codata2022` `library/revmodphys97025002pdf/`; `nath2006` `library/arxiv-hep-ph-0601023v3/`; `dgkmsv2009` `library/deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin/`; `banicavergnioux2009` `library/arxiv-math-0611232v3/`; `nubase2020` `library/kondev-2021-chinese-phys-c-45-030001/`; `kirillov1995` `library/arxiv-hep-th-9408113v2/` §2.5 Thm. I eq. (2.60); `berarducci-mantova2018` `library/arxiv-1503.00315v3/`; `kauffman-lomonaco-2016` `library/arxiv-1603.07827v1/`; `dimofte-garoufalidis-2013` `library/arxiv-1202.6268v2/` §1.4 Conj. 1.8, §1.5 Rem. 1.10 [`rem.tau3n`], & §5.4; `gellmannoakesrenner1968` `library/behavior-of-current-divergences-undersu3su3/`; `moffatt1969` `library/moffatt1969-jfm-knottedness/`) and publisher records (`baranovsky-ginzburg1996` Prop. 1.3; `macdonald1995` Ch. I eq. (5.12); `kangleeleeoh2002` Prop. 4.3).

## Adjacent-Context Prose Hygiene Finding (Requires Content Card Before Editing `folio/**/*.md`)

1. **Adjacent Un-Keyed Prose Citation (`[2660]`, `folio/meqou-empirics/observations/alpha-decay-gamow-tunneling.md:44`):**
   - Line 44 writes: *"Two parameter-free mechanisms govern the observed preformation drop $S_\alpha^{\mathrm{emp}}({}^{210}\mathrm{Po}) \approx 0.0553$ across the $N = 126$ closure of Maria Goeppert Mayer (1949) `\cite{mayer1949}` and Otto Haxel, J. Hans D. Jensen, and Hans E. Suess (1949):"*
   - While `\cite{mayer1949}` is supported, *"Otto Haxel, J. Hans D. Jensen, and Hans E. Suess (1949)"* is left as an un-keyed parenthetical year even though `folio/references/haxel-jensen-suess1949.json` is already registered in `folio/references/`.
   - **Fix:** Append `\cite{haxel-jensen-suess1949}` after `Otto Haxel, J. Hans D. Jensen, and Hans E. Suess (1949)` (or `Otto Haxel, J. Hans D. Jensen, and Hans E. Suess \cite{haxel-jensen-suess1949}`).

## Disjoint CSL-JSON Cleanups Drained in Ready PR `#21854`

- Enriched strictly disjoint Sample-23 `folio/references/*.json` records in Ready PR `#21854` (`Closes #21853`, `9/9 PASS` on `merge-guard.ts`), including `banicavergnioux2009.json` (*IDAQP* **12**(2), 321–340, DOI `10.1142/S0219025709003677`), `cap-gover2006.json` (*Ann. Global Anal. Geom.* **38**(4) (2010), 399–412, DOI `10.1007/s10455-010-9220-6`), `mohamed-hirani-samtaney2016.json` (`type: "article-journal"`), `beenakker1997.json` (iss. 3, pp. 731–808), `bozejko-speicher1991.json` (iss. 3), `dubois-kashaev2007.json` (iss. 4), `gysbers-etal2019.json` (iss. 5), `kangleeleeoh2002.json` (iss. 2), `majid1998-bicovariant.json` (iss. 1–2), `pascalutsa2004.json` (iss. 3–4), `terwilliger2001.json` (iss. 1–3), `zagier1991-periods.json` (iss. 1), and `zagier2010.json` (ISBN `978-0-8218-5203-3`).

## Done when

- [ ] `folio/meqou-empirics/observations/alpha-decay-gamow-tunneling.md:44` cites `\cite{haxel-jensen-suess1949}` alongside `\cite{mayer1949}` under an owner-approved content card.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
