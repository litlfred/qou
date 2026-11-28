---
# qou-oaex
$schema: bean/1.0.0
title: 'Agy: fetch and ingest six-pillar exp / tangent / Magnus / KZ / q-exponential / Hasse-Schmidt / Malcev / Jucys-Murphy open-access sources'
status: completed
type: task
priority: high
owner: Antigravity
tags:
    - for-agy
    - for-antigravity
    - library-ingest
    - open-access
    - stability
created_at: 2026-11-28T22:02:00Z
updated_at: 2026-11-28T23:31:27Z
parent: qou-s028
---

**For agy.** Owner 6-pillar literature intake request (`2026-11-28 16:59 EST`).

## Active Lease (`qou-s028` Write-Ahead)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws17-oa-exp-tangent`
- **Branch:** `claude/library-ingest-oaex-exp-tangent-six-pillars-20261128`

## Six Pillars
1. **Magnus expansion & Chen iterated integrals ("transfer matrix = exp(Ω)"):**
   - [ ] Magnus (1954, CPAM 7:649)
   - [ ] Blanes–Casas–Oteo–Ros (2009, `arXiv:0810.5488`)
   - [ ] Chen (1977, BAMS 83:831; 1957, Ann. Math. 65:163)
2. **Drinfeld–Kohno & Kontsevich integral (`s·exp(ħ t_12 / 2)` conjugated by associators — KZ route):**
   - [ ] Drinfeld (1990, 1991)
   - [ ] Kohno (1987 — coordinated with `ws6-exposition-pdf` `qou-denm`)
   - [ ] Bar-Natan (1995 Topology 34:423; 1996/1997 *Non-associative tangles* / `q-alg/9606021`)
   - [ ] Le–Murakami (1996, Compositio Math. 102:41 NUMDAM OA)
3. **Universal R-matrix as q-exponential `R = q^{H⊗H/2} exp_q((q - q⁻¹) E⊗F)` (`q`-divided powers + `CyclicDilogPentagon.lean`):**
   - [ ] Kirillov–Reshetikhin (1990, CMP 134:421)
   - [ ] Levendorskii–Soibelman (1990 JGP 7:241; 1991 CMP 139:141)
   - [ ] Faddeev–Kashaev (1994, `hep-th/9306075`)
4. **Hasse–Schmidt derivations (`D^{(n)}` divided-powers replacement for `exp(tD)` over general `[CommRing R]` / char `p`):**
   - [ ] Hasse–Schmidt (1937, Crelle 177:215)
   - [ ] Vojta (2007, `arXiv:0707.1346`)
   - [ ] Narváez Macarro (2009, `arXiv:0909.2470`)
5. **Mal'cev completion & Quillen (1968) (`log` of group-likes in completed group ring -> Lie algebra; R2 `B_3` writhe instance):**
   - [ ] Quillen (1968, J. Algebra 10:411; 1969 Ann. Math. 90:205 App. A)
   - [ ] Mal'cev (1949)
   - [ ] Hain (`alg-geom/9607019` / Mal'cev completion)
6. **Jucys–Murphy elements (`L_k = ∑ s_{ik}` additive KZ residues <-> `J_k = T_{k-1}⋯T_1^2⋯T_{k-1}` multiplicative Hecke commuting tangent operators):**
   - [ ] Okounkov–Vershik (1996 Selecta Math. 2:581; `math/0503040`)
   - [ ] Isaev–Ogievetsky (`math-ph/0010019`, 2001/2005)
   - [ ] Ram (`q-alg/9511023`)
   - [ ] Murphy (1992, 1995)

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PRs #10199 (`034ed61a753c`), #10211 (`e59ec7846865`), #10215 (`7389a436b1a`), #10220 (`6e0070874031`), #10227 (`e5479cc614cc`), and #10230 (`658fed9440b4`) — all 6 pillars ingested, proved over `[CommRing R]`/`[Ring A]`, and synthesized in Ch 5 (`658fed9440b4107daac4a2758f3f2f4562b552bf`).
