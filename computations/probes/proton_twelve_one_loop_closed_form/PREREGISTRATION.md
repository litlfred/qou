# Pre-registration: a closed form for the 1-loop invariant of M_{Vⁿ}

**Date:** 2026-12-18. Written and committed before the n = 8 run. Thread: "Derive the 12 in the proton mass formula"; follow-up to `proton_twelve_stokes_corner`. Beans qou-694w.

## Exploratory fit (already seen, n = 1..7)

`one_loop_torsion.one_loop` on the regular triangulations of M_{Vⁿ} gives |τ|² = 3, 588, 34992, 1470000, 53046075, 1755758592, 54875253027. These fit, exactly, the guess

    |τ_DG(M_{Vⁿ})|² = n² (T_n − 2)² / 3,   T_n = tr(Bⁿ),   tr B = 5   (T_0 = 2, T_1 = 5, T_{n+1} = 5T_n − T_{n−1}).

Since T_n − 2 = −det(Bⁿ − 1), this is the usual shape of the torsion of a mapping torus: det(φⁿ − 1) on a twisted fibre homology, times n. This fit is exploratory. Seven points were used to guess it.

## Prediction (fixed now)

For n = 8, with T_8 = 277727, the prediction is |τ|² = 64·277725²/3 = **1645465080000** exactly. The same method as `proton_twelve_stokes_corner/probe.py` is used: a regular triangulation with 32 tetrahedra, the default meridians, and 60 digits.

**Pass:** the value is recognised as that integer to 35 digits. **Fail:** any other value, or no regular triangulation found; either is reported as it comes out.

A pass makes the formula a conjecture with a held-out check. It is not a proof: the proof would identify B, which is presumably the monodromy acting on the twisted homology of the fibre, with trace 5. Nothing here reads the 12.
