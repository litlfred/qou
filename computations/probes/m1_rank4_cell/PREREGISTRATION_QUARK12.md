# M1: the quark-level (12-strand) colour-singlet closure of four nucleons as a rank-4 cell (preregistration)

Committed **before any number is computed**. Date 2026-12-11. Scope (a). Nothing is wired. The energy reading E₀·ln τ is
unchanged: it is a core definition and is not touched here. AME2020 is a comparison only.

## Object
Four nucleons on 3 quark strands each, 12 spin-½ strands in the braided TL / SU(2)_q category. Each nucleon is the
central idempotent P_(2,1) = 1 − p₃ of H₃ (PR 13472). For a set X of nucleons the closure is
τ(⊗_{i∈X} P_(2,1) · z_min(3|X|)). Here τ is the normalised Markov trace with loop [2], and z_min is the central idempotent
of the lowest total spin reachable (0 for |X| even, ½ for |X| odd). In this category "colour singlet" means the SU(2)_q
singlet, so z_min at |X| = 4 is the singlet. O(X) = ln of that closure, and the four-nucleon cell is the Möbius term
O₄ − 4O₃ + 6O₂ − 4O₁ + O₀ (`cellTerm`, PR 13520).

## Prediction (exact, stated before running)
P_(2,1) is the spin-½ block with multiplicity 2, so ⊗P_(2,1) on 3n strands is (spin ½)^{⊗n} ⊗ C^{2ⁿ}. The closure is then
2ⁿ · [2]ⁿ/[2]^{3n} · (the T5 weight of n spin-½ lines). Its log differs from T5's O(n) by n(ln 2 − 2 ln[2]), which is
linear in n, and a linear function has zero Möbius term at rank 4. **So the 12-strand cell equals T5 exactly:
−3 ln 2 − 8 ln[2], about −32.4 MeV.** The probe checks this by counting SU(2) multiplicities directly on 3n strands,
n ≤ 4, and evaluating the trace.

## Bar
As before. If the prediction holds, the quark-level closure without bonds adds nothing beyond T5. With cup–cap bonds it
is the K4 web of PR 13472/13520 (C3).
