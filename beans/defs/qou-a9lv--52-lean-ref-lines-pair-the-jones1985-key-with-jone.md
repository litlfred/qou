---
# qou-a9lv
$schema: bean/1.0.0
title: '52 Lean -- Ref: lines across 39 files pair the jones1985 KEY with jones1987''s DOI — per-site adjudication, a blanket key-swap is wrong'
status: completed
type: task
parent: qou-lpep
priority: normal
created_at: 2026-12-04T16:01:54Z
updated_at: 2026-12-15T16:00:00Z
---

Measured on `main` `36dceb9d9b7`, 2026-12-04T16:01:54Z.

## The claim

    grep -rn "jones1985" --include=*.lean . | grep "1971403"   ->  52 lines, 39 files

Every one reads `-- Ref: [jones1985] doi:10.2307/1971403`. The key and the DOI name
**different papers**:

* `jones1985` — *A polynomial invariant for knots via von Neumann algebras*,
  Bull. AMS **12**(1) 103-111, DOI `10.1090/S0273-0979-1985-15304-2`.
  Ingested: `library/s0273-0979-1985-15304-2/`.
* `jones1987` — *Hecke algebra representations of braid groups and link polynomials*,
  Annals **126**(2) 335-388, DOI `10.2307/1971403`. **Not** in `library/` or `uploads/`.

Both keys exist in `folio/schema/references.ts` (:754 and :564), so either half is a
legal spelling and nothing in the schema decides which is intended.

**7 further lines pair `jones1985` with its OWN DOI** (`15304-2`) and are correct — so this
is not a uniform mis-template.

## Distribution of the 52

    28  content-block siblings (chapter dirs: braids-and-knots, stochastic-mechanics,
        appendix-formalisation-notes, ...)
    10  HeckeTemperleyLieb/
     8  BraidKnotOctonion/
     6  QOU/

## 🛑 Why a blanket fix is wrong, and this is the load-bearing part

A sibling measurement (2026-09-27) split the then-55-site population into **19 key-wrong,
10 DOI-wrong, 2 both, 24 ambiguous**. So at least ~10 sites have the **key** right and the
**DOI** wrong, and a global `jones1985` → `jones1987` substitution corrupts those. Which half
is the typo depends on **what the citing statement is about**:

* a Hecke-algebra / braid-group / link-polynomial claim  -> the Annals paper -> fix the KEY
* a von Neumann index / subfactor claim                   -> the Bull. AMS paper -> fix the DOI

That determination is per-site and cannot be read off the line.

One site was already fixed on this basis and is the worked precedent:
`HeckeTemperleyLieb/TemperleyLiebWedderburn.lean:69` now reads `[jones1987]`, with the
reasoning preserved in-place at :72-75.

## Why NOT swept in this pass

Under the 2026-09-07 ask-first rule neither exemption applies: it moves no number (not
precision) and the corpus does not fix which half is wrong at any given site (not
corpus-derived). **Owner scoping needed.** Options:

1. **Adjudicate all 52 by subject** — read each citing statement, fix the wrong half.
   Honest, ~39 files, no shortcut. Recommended.
2. **Fix only the clear Hecke/TL/link-polynomial sites** — the subset where the subject is
   unambiguous from the surrounding declaration; leave the rest flagged.
3. **Do nothing** — the citations stay wrong but harmlessly so for Lean (a `-- Ref:` comment
   is not checked), and a reader following the DOI lands on a real Jones paper either way.

Separately: **ingesting `jones1987` needs the PDF supplied** — it is in neither `library/`
nor `uploads/`, so corpus-grep path 5 cannot reach the Annals paper at all.

## Recommendation (agent judgement, not a finding)

(2) now, (1) when someone is already in those files. Do not attempt (1) as an idle sweep —
24 of the original 55 were ambiguous, and an agent guessing at those is how a wrong DOI
becomes a wrong citation with a confident commit message behind it.

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): Option 2 done on PR branch claude/repo-hygiene-batch1: key -> jones1987 at 23 sites whose subject is Hecke / TL / Markov trace on H_n (all 10 HeckeTemperleyLieb/, markov-trace-inductive-limit, two-row-projection, mass-coefficient-shadow-price, wedderburn-weight-canonical, TwoRowStratum, BraidGroupNStrand:270, categorical-chain-convergence x2, q-beta-spectral-bridge, q-beta-cos-resummation x2, chi-v3, chi-v21). 29 left: Jones-polynomial value sites (Hopf/trefoil/Borromean at q=1, T(2,n)) and untagged ladder refs, where either paper fits. Bean stays open for those.

2026-12-04: PR #11422 (the 23-site key fix) merged into main e47663fe1. The bean stays open for the 29 ambiguous sites and for ingesting jones1987, which needs the PDF.

2026-12-13: owner chose "Agent proposes, you review". Proposal PR 14035 (docs/audits/2026-12-13-jones-key-proposals-qou-a9lv.md): 30 sites, 22 proposed jones1987, 8 UNDECIDED. Bean stays open until the owner approves and an edit PR lands.

## Filed 2026-12-15

Filed under milestone qou-lpep (Exposition & paper) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-15 — PR #14854 (round 3 slice 01)
Re-measured: 30 sites left (from 52). Per-site: 26 cite Jones-polynomial values (Bull AMS 1985), so the key stays and the DOI becomes 10.1090/S0273-0979-1985-15304-2; 4 cite the Hecke-algebra Markov trace or seminormal forms (per-braid-mass-tower, archimedean-remainder, color-spacetime tr_M, HoefsmitBBarInvariant), so the key becomes jones1987. Issue #14853. Complete when the PR merges.

## 2026-12-15 — completed
PR #14854 merged: no jones1985 + 10.2307/1971403 Ref line remains in any .lean file.
