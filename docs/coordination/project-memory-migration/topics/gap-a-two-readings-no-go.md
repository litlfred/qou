---
name: gap-a-two-readings-no-go
description: 2026-12-04 no word can be right under both spin and flavour readings (Lean); junction search to 16 vertices; PR 11230, issue 11198
metadata:
  type: project
  modified: 2026-12-04T07:40:24.102Z
---
- Flavour reading: physical sign iff w1 < w0. Spin reading (w(S)=w_flav(T=S)): iff w0 < w1. Opposite strict inequalities, so no word of any length/alphabet is right under both; equal weights neither; else exactly one. Lean QOU/Nuclear/ReadingsExchangeSignNoGo.lean, sorry-free. Do not search for "both readings" again.
- Search: 10,976 identity words L<=16 (probe computations/probes/junction_word_long_search). All lead at k>=2 (9640 k=2, 1276 k=3, 60 k=4). Best binding gap at q0: 4.9x V(2)^3 (flavour, V(2)^2V(1)V(2)^9V(1)^2V(2)), 8.2x (spin); none reaches 122x. Size grows ~1.7x per 3 extra V(2), so not a size no-go; picking length would be fitting.
- Reverse-swap is NOT a symmetry at q0 (only leading order k, and coefficients at even k).
- Gap A now needs a reading ruling or a different word-to-pair coupling. Follows [[gap-a-identity-word-exchange]].
