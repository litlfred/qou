---
# qou-olwz
$schema: bean/1.0.0
title: Add reference for centsim.pdf at computations/hh1_h5_cocenter_action.py
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:37:34Z
updated_at: 2026-08-21T17:03:49Z
---

A same-day probe and audit cite the 'Geck-Rouquier centre basis' by name; there is no Geck-Rouquier entry, and the probe script carries no -- Ref: at all.

**From the source**
- Sec. 5.1 (the class-polynomial centre basis) — For the generic Iwahori-Hecke algebra H of a finite Weyl group W, the elements z_C = sum_w ind(T_w)^{-1} f_C(T_w) T_{w^{-1}}, one per conjugacy class C of W, form an A-basis of the centre of H.
  Use here: The source of the 'Geck-Rouquier centre basis' the H_5(zeta_5) cocenter probe uses as its dim Z = 7 consistency check, currently asserted by name with no citation.
- Thm. 5.2 — For Iwahori-Hecke algebras the reduction map Z(H) -> Z(kH) on centres is surjective (the centre is stable under specialization).
  Use here: The statement that licenses computing the centre of H_5 after specializing to the Bring root of unity, which is the setting of the HH^0 / HH^1 computation; it is currently taken for granted.
- Thm. 3.3 / Thm. 5.4 — Under stated height-1 / height-2 prime conditions the number of simple modules of the specialized algebra equals that of a cyclotomic specialization -- the 'genericity' of the number of simple modules for Iwahori-Hecke algebras.
  Use here: The general control on how the Wedderburn block count behaves at a root of unity, which the corpus's root-of-unity Hecke work (H_5 at zeta_5) needs and currently reasons about case by case.

Source: `library/centsim/centsim.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/centsim/  ->  [geck-rouquier-centsim]
  Centers and Simple Modules for Iwahori-Hecke Algebras

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
