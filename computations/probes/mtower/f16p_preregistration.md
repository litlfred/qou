# F16p pre-registration — pure-word split of the nucleon coloured Jones

2026-12-01. Lead assignment (owner-chosen method "Pure-word recursion split"; owner: probing,
keep low cost). Standing rule: *"formalize first.... only reduce fittings from here on out.. do
not add"*.

**Order of work, stated honestly.** The adequacy probe, the word-a diagram search and the sign
check were run before this file was written (the lead's method fixed what to compute). Nothing
was selected from data: each word's state-sum bound is computed from its diagram alone, and the
exact degrees (F10, k ≤ 20; F16n, k ≤ 7) are only compared with them.

Fixed rules:
- (1) Expansion. Each nucleon = Σ_w c_w β_w over its pure B₃ words. Corpus letter check:
  `mass_at_3A_proper.py:489`, mixed ud letter σ − (h/2)·1 = (σ + σ⁻¹)/2.
- (2–3) Per-word recursions. Use the existing guesser ranges (F12f K = 100; F10 K = 247). If no
  word has a recursion there, record lclm as not reachable at this cost. Do not extend colours.
- (4) Degrees. Use the state-sum bound of the extreme states S₂ (max) and S₁ (min). If the state
  is adequate the bound is attained (Lickorish Lemma 5.4; Kalfagianni–Lee Lemma degLe).
  - Rule: a nucleon's extreme degree is PROVEN for all k if one word attains it exactly and every
    other word's bound is strictly beyond it, for all k ≥ 1.
  - If several words attain it, their extreme coefficients must have equal sign.
  - Otherwise it stays OPEN.
- Slopes then follow from Garoufalidis Thm 1.2/1.4 (library `arxiv-1005.4580v4`).
