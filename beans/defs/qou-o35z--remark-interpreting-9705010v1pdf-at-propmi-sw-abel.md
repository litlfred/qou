---
# qou-o35z
$schema: bean/1.0.0
title: 'Remark interpreting 9705010v1.pdf at prop:mi-sw-abelianisation'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:17Z
updated_at: 2026-11-21T13:10:00Z
parent: qou-aqfj
---

State what classical SW abelianisation actually is (spectral curve + Jacobian fibration) next to prop:mi-sw-abelianisation's open class, and list what would have to be checked to transport it: whether the exceptional-divisor restriction produces a spectral cover, and whether a surface-ordered MI reduces to a path-ordered one there. This is the honest alternative to claiming the gap is closed.

**From the source**
- Sect. 2 (Seiberg-Witten Differentials) — A Seiberg-Witten differential is a meromorphic 1-form lambda on the family, characterised by the property that its periods furnish the special local coordinates on the base.
  Use here: Gives lambda_SW a mathematical definition, which prop:sw-period-residue-sum and prop:mi-sw-abelianisation use as a primitive with only seiberg1994 behind it.
- Sect. 3 (Meromorphic Higgs bundles / The spectral curves) — The integrable system is the Jacobian fibration of a family of spectral curves of meromorphic Higgs bundles, with the SW differential induced from the tautological action 1-form.
  Use here: This is the classical abelianisation mechanism -- nonabelian Higgs field to a line bundle on the spectral cover -- i.e. the content an instance of the corpus's MISWAbelianisation class would have to exhibit. Explicitly NOT proposed as aid-proof: the corpus's object is a Yekutieli SURFACE-ordered multiplicative integral over an exceptional divisor with a jet filtration, and none of the spectral-curve hypotheses (a curve, a meromorphic Higgs bundle on it, a spectral cover) has been established there.

Source: `library/arxiv-alg-geom-9705010v1/9705010v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-alg-geom-9705010v1/  ->  [donagi1997]
  Seiberg-Witten Integrable Systems

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [donagi1997] as the citation key when you do it.

## 2026-11-21T13:00:00Z expo-remarks drain (session_01Qmmkt7Gng13BtVDyQLMYQT)

Remark written: commit 61007fbba on branch claude/expo-remarks-2026-11-21, draft PR #8832 (issue #8803). Exposition only: no new claim, no new number. Superseded-premise check (owner 2026-11-21 list: L-plus/minus in the photon, virtual photons, pre-Nov-15 gamma-gamma interface letters, T(2,n_s), convention C, single-term trace, trefoil as primary electron, 'c_2=-1 PROVED', chi_(2,1)=2-h^4, fitted alpha/CODATA in proofs, project memory): none found in the edited text. Status kept in-progress until #8832 merges; close as completed then.

## 2026-11-21T13:10:00Z closed

PR #8832 merged 2026-11-21T13:07Z; remark is on main.
