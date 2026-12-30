---
# qou-aucc
$schema: bean/1.0.0
title: 'Citation round-trip Sample 12 ([1260:1380]): duplicate bjorner-brenti2005 vs bjornerbrenti2005 key [1310], Roberts variational TF context [1327], and 9 CSL-JSON cleanups (#21736)'
status: in-progress
type: bug
priority: normal
tags:
    - citations
    - stabilization
created_at: 2026-12-30T12:13:00Z
updated_at: 2026-12-30T12:13:00Z
parent: qou-tcvs
blocking:
    - qou-au9r
---

## Summary (`qou-au9r` Cold Round-Trip Sample 12 `[1260:1380]` on `origin/main @ 1416b836a58`)

- **Slice:** Occurrences `[1260:1380]` (`120` occurrences: `QOU = 115`, `Speculations = 5`, `101` distinct keys; deterministic SHA-256 continuity `[1259] = 4477248b41f0e17f`, `[1260] = 4478defa9f74428d` .. `[1379] = 4b2035ab15f1d15b`; cumulative `1,380 / 4,706` = `29.3%`).
- **Verdict:** **`119 / 120` (`99.2%`) supported** (including direct primary-source verification in `/Users/litlfred/space_cats/qou/library/` on `belaey2025` `\S 2.1, pp. 7--8` & `eq. (2.19)` `[1263]`, `zhao2008-mpl-roots-of-unity` Prop. 1 & `§1` `d(3,4) <= 9` vs `2^3 = 8` `[1270]`, `alvarez-gaume-moore-vafa1986` `§2, §4, §5` `[1297]`, `dubois-yamaguchi2012` `\S 1, p. 2` derivative formula & signed link-exterior duality `[1318]`, `bokutchenli2011` Thm. 4.4 Composition–Diamond Lemma `[1328]`, `reshetikhin-turaev1990` `[1342]`, `mathas1999` `Ch.~2` cell-ideal filtrations `[1357]`, and `walker-loud-carlson-miller-2012` `1.30(03)(47) MeV` `[1378]`) and **`1 / 120` (`0.8%`) duplicate-bibliography-key defect + `1` context-window companion hit + `9` disjoint `folio/references/*.json` cleanups (`#21736`)**.

## 1. `[1310]` `bjorner-brenti2005` (`folio/meqou-standard-model/eightfold-way/baryon-braid-spectrum.md:38`) vs `bjornerbrenti2005` (`[1162]`) — Duplicate Bibliography Key Pair

- **Text (`baryon-braid-spectrum.md:38`, occ `#2`):** Cites `\cite{bjorner-brenti2005}` for Bruhat interval / Kazhdan–Lusztig structure of Coxeter groups, while Sample 11 `[1162]` cites `\cite{bjornerbrenti2005}`.
- **Defect:** Both `folio/references/bjorner-brenti2005.json` and `folio/references/bjornerbrenti2005.json` register the exact same monograph (Anders Björner and Francesco Brenti, *Combinatorics of Coxeter Groups*, Graduate Texts in Mathematics **231**, Springer, 2005, DOI `10.1007/3-540-27596-7`), causing duplicate bibliography entries whenever both keys are cited in the same volume. Consolidate onto one canonical key and retire the duplicate JSON file via `scripts/retire-to-fsh-guts.sh` once `folio/schema/references.ts` is unlocked.

## 2. Context-Window Companion Catch at `[1327]` (`folio/meqou-empirics/observations/isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md:3`, Companion to `qou-au2c` Item 2 & `qou-auac` Item 2)

- **Context (`line 3`, alongside sampled `\cite{scott1952,schwinger1980}`):** Writes *"$c_{\mathrm{TF}}^{\mathrm{var}} = \frac{1225}{144(12\pi)^{2/3}} = 0.756635$ (a variational Thomas--Fermi constant \cite{thomas1927-tf})"*.
- **Note:** Thomas (1927) solved the exact Thomas–Fermi differential equation numerically ($c_{\mathrm{TF}} \approx 0.768745$); the closed rational variational constant $\frac{1225}{144(12\pi)^{2/3}}$ is due to R. E. Roberts (*Phys. Rev.* **170**, 8–11, 1968, DOI `10.1103/PhysRev.170.8`).

## 3. `folio/references/*.json` Metadata Cleanups Surfaced in `[1260:1380]` (Packaged in Ready PR `#21736`)

All 9 disjoint CSL-JSON metadata defects surfaced in Sample 12 are fixed and verified (`9/9 PASS` on `merge-guard.ts`) in Ready PR **[`#21736`](https://github.com/litlfred/qou/pull/21736)** (`Closes #21735`, `claude/bibliography-csl-hygiene-batch3-2026-12-30` @ `f379be603f6b8ebdea75f65edb7e3249d03c6b11`):
1. `zhao2008-mpl-roots-of-unity.json` (`[1270]`): supplied missing `issued: 2008` and published venue (*Comptes Rendus Mathématique* **346**(19–20), 1029–1032, DOI `10.1016/j.crma.2008.09.011`).
2. `ludl-grimus2015-quark-texture-zeros.json` (`[1260]`): supplied `volume: "744"`, `page: "38-42"`, `DOI: "10.1016/j.physletb.2015.03.033"`.
3. `flag2024.json` (`[1265]`): supplied APS publication metadata (*Physical Review D* **113**(1), `014508`, 2026, matching DOI `10.1103/nfzp-p5dn`).
4. `alvarez-gaume-moore-vafa1986.json` (`[1297]`): supplied `issue: "1"` and `DOI: "10.1007/BF01210925"`.
5. `reshetikhin-turaev1990.json` (`[1342]`): supplied `issue: "1"` and `DOI: "10.1007/BF02096491"`.
6. `cabibbo1963.json` (`[1365]`): verified against APS record (`given: "Nicola"`, `issue: "12"`, `page: "531-533"`, `DOI: "10.1103/PhysRevLett.10.531"`).
7. `difrancesco-golinelli-guitter1997.json` (`[1373]`): supplied `issue: "1"` and `DOI: "10.1007/BF02885671"` (*Commun. Math. Phys.* **186**(1), 1–59).
8. `yekutieli-zhang1999-auslander-dualizing.json` (`[1376]`): supplied `volume: "213"`, `issue: "1"`, `page: "1-51"`, `DOI: "10.1006/jabr.1998.7657"`.
9. `walker-loud-carlson-miller-2012.json` (`[1378]`): supplied *Proceedings of Science* venue (`volume: "LATTICE2012"`, `page: "136"`, `DOI: "10.22323/1.164.0136"`).

## Done when
- Ready PR `#21736` merges (closing the 9 CSL-JSON metadata items);
- Duplicate keys `bjorner-brenti2005` and `bjornerbrenti2005` are consolidated onto a single canonical key and `isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md:3` cites Roberts (1968) alongside `thomas1927-tf` (with `qou-au2c` Item 2).

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
