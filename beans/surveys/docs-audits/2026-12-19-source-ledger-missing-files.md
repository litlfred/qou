# Source-ledger rows whose local file is not in the checkout (bean qou-nuw5)

Measured 2026-12-19 on main, over `test/attestations/bib-verification/**` (550 verification rows).

## Result
- 58 rows have status `verified-clean` and source kind `upload` and cite a file that is absent here. The bean said 43 of 45; the population has grown.
- 18 of the 58 exist in qou-private (5 already cite it with a `litlfred/qou-private@sha:` path; 13 more sit under `library/` there).
- 40 cite `uploads/<name>.pdf` and the file is in neither checkout. These are the real gap.
- Of 329 `unreviewed` upload rows, most also cite absent files, but that status claims no verification, so it is not a mismatch.

## Options (owner decision; nothing changed here)
1. Re-point the 13 qou-private `library/` rows to the `litlfred/qou-private@sha:` form already used for 5. Mechanical, no status change.
2. For the 40 uploads rows, re-fetch the PDFs. arXiv is blocked in this container, and some are books or journal scans, so this needs the owner or an unblocked host.
3. Downgrade the 40 from `verified-clean` to a status that says the file is unavailable. A verification whose file cannot be re-opened cannot be re-checked.
Default if nobody decides: nothing changes and the 40 rows keep claiming a check no one can repeat.

## Rows (file, found in qou-private)
- `library/arxiv-0911.4494v2/0911.4494v2.pdf` -> `library/arxiv-0911.4494v2/0911.4494v2.pdf`
- `library/arxiv-1203.4538v1/1203.4538v1.pdf` -> `library/arxiv-1203.4538v1/1203.4538v1.pdf`
- `library/arxiv-1210.6243v1/1210.6243v1.pdf` -> `library/arxiv-1210.6243v1/1210.6243v1.pdf`
- `library/arxiv-2104.06067v1/2104.06067v1.pdf` -> `library/arxiv-2104.06067v1/2104.06067v1.pdf`
- `library/arxiv-hep-th-9310070v1/9310070v1.pdf` -> `library/arxiv-hep-th-9310070v1/9310070v1.pdf`
- `library/arxiv-math-0008040v1/0008040v1.pdf` -> `library/arxiv-math-0008040v1/0008040v1.pdf`
- `library/arxiv-math-0405508v1/0405508v1.pdf` -> `library/arxiv-math-0405508v1/0405508v1.pdf`
- `library/arxiv-math-0409565v2/0409565v2.pdf` -> `library/arxiv-math-0409565v2/0409565v2.pdf`
- `library/arxiv-math-9806163v1/9806163v1.pdf` -> `library/arxiv-math-9806163v1/9806163v1.pdf`
- `library/bujack-et-al-2022-the-non-riemannian-nature-of-perceptual-co/bujack-et-al-2022-the-non-riemannian-nature-of-perceptual-color-space.pdf` -> `library/bujack-et-al-2022-the-non-riemannian-nature-of-perceptual-co/bujack-et-al-2022-the-non-riemannian-nature-of-perceptual-color-space.pdf`
- `library/hdr/HDR.pdf` -> `library/hdr/HDR.pdf`
- `library/moffatt1969-jfm-knottedness/moffatt1969-jfm-knottedness.pdf` -> `library/moffatt1969-jfm-knottedness/moffatt1969-jfm-knottedness.pdf`
- `library/revmodphys97025002pdf/RevModPhys.97.025002.pdf.pdf` -> `library/revmodphys97025002pdf/RevModPhys.97.025002.pdf.pdf`
- `litlfred/qou-private@dc17d28b05a1:library/arxiv-math-0001057v1/0001057v1.pdf` -> `library/arxiv-math-0001057v1/0001057v1.pdf`
- `litlfred/qou-private@dc17d28b05a1:library/arxiv-math-0007160v1/0007160v1.pdf` -> `library/arxiv-math-0007160v1/0007160v1.pdf`
- `litlfred/qou-private@dc17d28b05a1:library/arxiv-math-0608422v4/0608422v4.pdf` -> `library/arxiv-math-0608422v4/0608422v4.pdf`
- `litlfred/qou-private@dc17d28b05a1:library/bovier-eckhoff-gayrard-klein2004/bovier-eckhoff-gayrard-klein2004-jems-6-399.pdf` -> `library/bovier-eckhoff-gayrard-klein2004/bovier-eckhoff-gayrard-klein2004-jems-6-399.pdf`
- `litlfred/qou-private@dc17d28b05a1:library/foster1924/bstj3-2-259.pdf` -> `library/foster1924/bstj3-2-259.pdf`
- `uploads/aganagic2018.pdf` (nowhere)
- `uploads/aubert2001.pdf` (nowhere)
- `uploads/baez2004.pdf` (nowhere)
- `uploads/berarducci-mantova-2018-surreal-derivations.pdf` (nowhere)
- `uploads/bilson-thompson2005.pdf` (nowhere)
- `uploads/blitvic2012.pdf` (nowhere)
- `uploads/bufetov2020.pdf` (nowhere)
- `uploads/dappiaggi2024.pdf` (nowhere)
- `uploads/diaconis-ram2000.pdf` (nowhere)
- `uploads/faddeev1994.pdf` (nowhere)
- `uploads/fetter2009.pdf` (nowhere)
- `uploads/finster2021.pdf` (nowhere)
- `uploads/finster2022.pdf` (nowhere)
- `uploads/finster2024.pdf` (nowhere)
- `uploads/freed2010.pdf` (nowhere)
- `uploads/freedman2003.pdf` (nowhere)
- `uploads/frenkel2004.pdf` (nowhere)
- `uploads/frenkel2007.pdf` (nowhere)
- `uploads/gauthier2019.pdf` (nowhere)
- `uploads/gromov1982.pdf` (nowhere)
- `uploads/habiro2002.pdf` (nowhere)
- `uploads/habiro2004.pdf` (nowhere)
- `uploads/hu-mathas2012graded.pdf` (nowhere)
- `uploads/jacobson1995.pdf` (nowhere)
- `uploads/kitaev2006.pdf` (nowhere)
- `uploads/klein1888.pdf` (nowhere)
- `uploads/kronheimer2004.pdf` (nowhere)
- `uploads/lloyd2000.pdf` (nowhere)
- `uploads/lurie2009.pdf` (nowhere)
- `uploads/madison2000.pdf` (nowhere)
- `uploads/mostow1968.pdf` (nowhere)
- `uploads/nayak2008.pdf` (nowhere)
- `uploads/pham1965.pdf` (nowhere)
- `uploads/scheeler2014.pdf` (nowhere)
- `uploads/shishikura1998.pdf` (nowhere)
- `uploads/witten2011.pdf` (nowhere)
- `uploads/yekutieli2008.pdf` (nowhere)
- `uploads/yekutieli2009.pdf` (nowhere)
- `uploads/yekutieli2010.pdf` (nowhere)
- `uploads/yekutieli2015.pdf` (nowhere)

## Update 2026-12-22: 36 of the 40 `uploads/` rows re-pointed to arXiv
arXiv is reachable from the container now. For 36 of the 40 rows, the title and first author in the bibliography match the arXiv API record, so their source is now `https://arxiv.org/abs/<id>` instead of the missing file. Status is unchanged; the note on each row says that the contents were not re-read.

Still open: `gromov1982`, `klein1888`, `mostow1968` and `pham1965` have no arXiv record (Numdam and archive.org are not reachable from the container), and the 13 `library/` rows that exist only in qou-private are not re-pointed.

## Update 2026-12-24: the last 17 rows re-pointed
- `gromov1982`, `klein1888`, `mostow1968` and `pham1965`: the PDFs are in this repository after all, on the intake branch `claude/upload-bib-papers-2026-05-19` (commit `bec33d90e2d2`), which was never merged. The rows now cite `litlfred/qou@bec33d90e2d2:uploads/<name>.pdf`. The "nowhere" entries above looked only at main and at qou-private.
- The 13 `library/` rows cite `litlfred/qou-private@2ee7131ba6d0:<path>`, the form already used for 5 rows.

Each of the 17 files was opened. The title page matches the reference, and the SHA-256 prefix is in the row's note. For 12 of them it equals the hash recorded when the paper was assessed. The same was done for two more rows that claim a check: `boyd-vandenberghe-2004` (`fixed`, intake branch) and `thurston1978` (`partial`, qou-private). No status changed and the contents were not re-read. No `verified-clean`, `fixed` or `partial` row cites a file that cannot be found any more. Rows marked `unreviewed`, `uncited` or `pending-placement` claim no check and are unchanged.
