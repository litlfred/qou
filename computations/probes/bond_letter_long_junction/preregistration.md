# Preregistration: junction bond words of 7 and 8 vertices

Date: 2026-12-03. Owner card: "Search 7-8 vertices first" (after the junction-only ruling).
Written before the run. Nothing adopted or wired.

Alphabet {V(1), V(2)} (positive vertices, as `bond_word_options/gg_enum.py`), words of 7 and 8
vertices (128 + 256), edge setting F = V(0)³V(3)³, reading 3 exact over ℚ(q) via `hecke_exact.py`.

Question: does any word that is non-trivial at q = 1 pass reading 3 at q₀ AND at q = 1 AND on a
grid of q in (1, q₀]? Such a word would beat B10 under "fewest vertices + non-trivial".

- P1. No non-trivial 7- or 8-vertex word passes at q = 1 (moderate confidence: at ≤ 6 vertices,
  words that pass marginally at q = 1 fail just above it).
- P2. Some non-trivial words pass at q₀ only (window type, like B10).
Grid check is numeric (mpmath, 50 dps, 40 points); a pass on the grid is evidence, not a proof.
