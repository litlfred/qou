# M1: exhaustive range of the four-nucleon cell over every central cell word (preregistration)

Committed **before any number is computed**. Date 2026-12-11. Prompted by Carl's question (17:18Z): why search one object
at a time, and can it be enumerated? Scope (a). Nothing is wired, and the energy reading B = −E₀ ln(τ(bonded)/τ(free)) of
PR 13472 is unchanged. AME2020 is a comparison only.

## Statement
Take the ⁴He P1 route of PR 13472 (`spin_half_cells.py`): 12 strands, nucleon cells P_(2,1), and the six cup–cap bonds.
Put an extra cell word w on the whole four-nucleon set. Only the top Möbius term contains w, so it shifts the
four-nucleon cell by −E₀ ln(⟨w⟩_π / ⟨w⟩_ν). Here π_J and ν_J are the channel distributions of the bonded and the free
(cells only) words over the Wedderburn blocks J of H₁₂ (two-row shapes, total spin J), each weighted by its Markov block
weight. For w running over **all** central elements with positive block values (the whole centre's positive cone),
the reachable shifts are exactly the interval

  [ −E₀ ln max_J (π_J/ν_J),  −E₀ ln min_J (π_J/ν_J) ]   (over J with ν_J ≠ 0, when every π_J/ν_J > 0),

and the extremes are attained by the block idempotents. This is elementary: a ratio of two positive linear forms on
the cone is maximised at an extreme ray. So one block computation gives every achievable central four-nucleon cell.

## Reported (none adopted)
- π_J, ν_J and π_J/ν_J for every block J, over and under.
- The interval above in MeV, and the value at the singlet block J = 0 (the ⁴He spin channel), reported as a labelled
  reading.
- If some π_J ≤ 0, the cone reading is not a log, and that is stated.

## Bar
If the upper end is below the comparison value (about 9.7 MeV beyond the network), no central cell word works under
this reading: a no-go for the whole centre. If it is above, the probe names the block(s) that reach it. Nothing is
chosen.
