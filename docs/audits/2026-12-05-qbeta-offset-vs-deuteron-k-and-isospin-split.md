# Do the deuteron offset K or the isospin split weights bear on the Q_β offset? (2026-12-05)

Beans `qou-pdix`, `qou-cds1`, epic `qou-2tzh`. Diagnostic, scope (a), nothing wired. Preregistered here before the ratios were formed.

**Offsets to explain** (proton q₀, from the scored function and PR 12068): per-state base, tower E₀: ΔQ = +0.1660 MeV (+21.2 %);
per-state base, order-zero E₀: ΔQ = +0.0910 MeV (+11.6 %).
**Candidates:** K ≈ 1.7 MeV (PR 12097, closed, one shared offset in the deuteron backward solve, "no corpus object");
isospin split 0.018985 MeV at g = E₀ (PR 12085, closed, N-14 audit gap).
**Preregistered test:** a candidate "bears" on the offset iff its ratio to ΔQ lies in [0.5, 2] **and** it is a quantity of the single-nucleon V³ trace.
**Trial count:** 4 ratios (2 candidates × 2 offsets); chance of a ratio inside a factor-4 window on a log scale spanning 3 decades ≈ 0.2 per trial.

| candidate / offset | ΔQ = 0.1660 | ΔQ = 0.0910 |
|---|---|---|
| K = 1.7 MeV | 10.2 | 18.7 |
| split 0.018985 MeV | 0.114 | 0.209 |

**Result: none of the four lies in [0.5, 2]; all fail (scope a).** Structurally also no: K and the split are two-nucleon (pair-channel)
quantities; the Q_β base is the one-nucleon V³ functional (ε = (x−1)P/(3q⁷), x = q²), which contains no pair-channel weight.
The deuteron backward solve's conclusion that K has no corpus object stands, so K cannot be a normalisation of the V³ trace.
Together with the √5 flag and the flavour-polynomial split (`2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md`) this removes two
more candidate locations; the excess remains in the main cubic part, `dim W`, or the assembly.
