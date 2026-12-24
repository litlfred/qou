---
name: alpha-multiple-site-placement
description: 2026-12-06 FCC placement for n disjoint tetrahedra: no canonical rule; PR 12390 merged
---
- Issue 12363, PR 12390 (merged 03:19Z). Probe computations/probes/alpha_placement_disjoint_tets/, audit docs/audits/2026-12-06-alpha-multiple-site-placement.md.
- Max-contact site greedy (G1) keeps 1,1,2,2 disjoint tets at 8Be..20Ne; alpha-unit greedy (G2) reaches 2,3,4,5 but assumes alpha unit (no corpus rule), 1-3 fewer edges, 16O/20Ne excess stays 17-24 MeV, table mean error +5 pp (746-nucleus sample, A<=60 plus every 5th to 120).
- 4He identical under all rules; with disjoint quartets the 4He quartet repair is additive, so excess = inter-alpha contact weight (21/30 inter-quartet edges vs 6/8 AME contacts). Next lever: derived inter-alpha contact weight, untested.
- Env: pip install mpmath==1.3.0 numpy scipy python-flint, pip install -e tools/qou-substrate. origin/main history was rewritten once (unrelated histories): rebase onto fresh main.
