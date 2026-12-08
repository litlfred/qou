---
# qou-d4hq
$schema: bean/1.0.0
title: 'Eponym fixes: full names for truncated theorem/structure names (verified sites)'
status: completed
type: task
priority: normal
tags:
    - needs-owner-ok
created_at: 2026-11-23T16:24:48Z
updated_at: 2026-11-24T13:03:42Z
parent: qou-tt2u
---

Measured 2026-11-23 by grep over folio/quantum-observable-universe (md + ts). Each row is a real site; prose edits wait for owner go.
- 'Gröbner NF' in section title predicted-spectra.ts:253 ('Hadron half-life and Gröbner NF') and md prose -> Gröbner-Shirshov normal form. Noncommutative 'Gröbner basis' wording elsewhere -> Gröbner-Shirshov basis. shirshov1962, bergman1978, bokut* already in references.
- 'Faddeev pentagon': section title predicted-spectra.ts:183 and predicted-spectra/fundamental-particles-intro.md:7 -> Faddeev-Kashaev pentagon (faddeev_kashaev1994, MPLA 9 427-434, held). 29 other files already say Faddeev-Kashaev.
- 'Kashaev volume conjecture': block title mass-theory/kashaev-volume-conjecture.ts, section title mass-theory.ts:530 ('Kashaev Hyperbolic Volume'), and 28 md lines with no Murakami on the line -> Kashaev / Murakami-Murakami volume conjecture. kashaev1997 (LMP 39 269-275) and murakami-murakami2001 (Acta Math 186 85-104) both held.
- 'Webster metric/Ricci/Hodge': 14 lines say Webster without Tanaka -> Tanaka-Webster. Tanaka 1975 and Webster 1978 NOT in references. Overlaps qou-iryu (no CR/contact source held); do together.
- 'BPST': quantum-observable-universes/categorical-instanton-exists-proof.md:5 and 1 other; spell out Belavin-Polyakov-Schwartz-Tyupkin on first use. No reference held.
- 'HOMFLY' bare: 6 occurrences without -PT (44 files mention HOMFLY, 7 have HOMFLY-PT) -> HOMFLY-PT. przytycki2007knothistory held; Przytycki-Traczyk 1987 itself not held.
- bare 'Murphy element': 10 occurrences not preceded by Jucys- -> Jucys-Murphy. jucys1974 held.
- Eightfold Way: Ne'eman appears 0 times, Gell-Mann 30 lines -> credit Gell-Mann and Ne'eman. Okubo already cited (okubo1962).
- Colour: Greenberg 1964 and Han-Nambu 1965 not cited where 3-colour SU(3)_c is introduced.
- Tannaka-Krein: 152 files, Saavedra Rivano (LNM 265, 1972) 0. Add citation where the algebraic Tannakian formalism is used.
NOT changed: Möbius energy titles already sit on blocks citing ohara1991 and freedman1994 (Freedman-He-Wang, Ann Math 139 1-50); check only that the section title credits them. Lawrence-Krammer already credits Lawrence (appendix-standard-model/gauge-hecke-realization.md:13). Birman-Murakami-Wenzl: the book never uses BMW, so the 'Birman-Wenzl' fix is not applicable.

2026-11-23: PR #9196 does the name fixes. Not done yet: new references for Saavedra Rivano, Greenberg, Han-Nambu, Tanaka, Webster and Belavin. DOI hosts are blocked in this session.

2026-11-23: #9196 merged 460f4a8. Next: new references (Saavedra Rivano, Greenberg, Han-Nambu, Tanaka, Webster, Belavin), each checked against its DOI.

2026-11-23 (Worker 24): DOI-verified bibliography entries and scholarly positioning wired on branch `claude/prior-art-doi-verified-pkg-20261123` (commit `63446514c77`), gated on owner OK before opening PR (`qou-cvu9`).



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): Ch. 8/11 Ocneanu, Haagerup, Popa & subfactor/braided-fusion prior-art citations landed by owner in PR #9243 (a27d2544abd, 72434abd670).
