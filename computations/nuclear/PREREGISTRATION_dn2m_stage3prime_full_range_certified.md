# Preregistration: dn2m stage 3′, the full-range arm at a certified N_max (`qou-dn2m`)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/dn2m-deformed-oscillator-2026-12-11` (draft PR #13543). Requested under the owner's standing rule "derive what you can". Nothing is adopted.
- **Why.** Stage 3 fired refutation (iii): its shell correction was not certified for every particle number in `S_full`. The certification now covers every `M` in `S_full`:
  - stage 1″: `M = 49..69` converge at `N* = 21`;
  - stage 1′: `M = 70..127` converge at `N* = 23`;
  - stage 1‴: `M = 128..160` converge at `N* = 25`.

  So `N_max = 26` is the first value at which every `M` in `S_full` is below 1 keV for two consecutive steps. This value follows from the convergence rule alone and was fixed before any rescoring.
- **Unchanged from stage 3** (`PREREGISTRATION_dn2m_stage3_full_range_qalpha.md`): the scope, `E_def`, grid, arms c1a (primary) and c1b (diagnostic), refutations (i)–(iv), and every reported quantity. **The only change is `N_max = 24 → 26`.**
- **Expected:** the numbers move by at most a few keV per nuclide. Stage 3's refutations (i) and (iv) are expected to stand, and (iii) to clear. Estimate only.
