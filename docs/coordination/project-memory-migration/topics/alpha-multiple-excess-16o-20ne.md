---
name: alpha-multiple-excess-16o-20ne
description: 2026-12-06 why D(n alpha) is +25 MeV too big at 16O/20Ne; PR 12347, issue 12344
---
- D excess = err(n alpha) - n err(4He) (exact). At LE baseline 80-106% of the 16O/20Ne excess is the 4He deficit via subtraction; nuclei themselves +4.3% / -1.0%.
- Shell term is zero below A=16, so 16O alone carries +11 to +12.5 MeV; lifting A_MIN gives +38.6 at 4He (meaningless).
- Preregistered P2 (cells > edges) failed: edges dominate. Coulomb would need x2.1-4.1. Model nuclei not alpha packings (max disjoint tets 1,1,2,3).
- AME D per contact 2.42 / 2.41 (12C, 16O; 20Ne count unsettled). Probe alpha_multiple_excess/, audit 2026-12-06-alpha-multiple-excess-16o-20ne.md. Scope a, nothing wired. Needs python-flint, mpmath 1.3 to run probes.
