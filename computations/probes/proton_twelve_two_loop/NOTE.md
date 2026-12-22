# The two-loop order cannot carry an integer per tetrahedron (literature result)

Thread: "Derive the 12 in the proton mass formula". Owner tap 16:22:17Z, "Both, closed form first". Bean qou-694w.

## What the literature fixes

Dimofte–Garoufalidis, *The quantum content of the gluing equations*, Geom. Topol. 17 (2013) 1253–1315, arXiv:1202.6268, §1.7 and §4:

- The state integral is defined only up to factors exp(π²a/(6ħ) + iπb/4 + ħc/24), with a, b, c ∈ ℤ.
- So S_2, the two-loop (order ħ¹) invariant, is defined only modulo (1/24)ℤ. The authors observe exactly that ambiguity "in hundreds of examples".
- S_{n≥3} is unambiguous.

Garoufalidis–Yoon, *Asymptotically multiplicative quantum invariants*, arXiv:2211.00270, Thm 1.1: for ℓ ≥ 2, the connected ℓ-loop invariant of the n-fold cyclic cover is n·Ψ_ℓ plus an error that is exponentially small in n. M_{Vⁿ} is the n-fold cyclic cover of M_V, so S_2 on this family is extensive per V-letter, which is 4 tetrahedra.

## Consequence for reading R2

A shape-free constant of −1 per tetrahedron, which is −12 on M_{V³}, is an integer, and 12 ∈ (1/24)ℤ. At order ħ¹ such a constant sits **inside the ambiguity** of S_2: no triangulation-independent statement can assign it. The well-defined part of S_2 on these manifolds lies in the trace-field direction (the √−3 part), not in ℚ. Order ħ⁰ was ruled out separately: the 1-loop is a global determinant (`proton_twelve_one_loop_closed_form`). R2 therefore has no home at orders ħ⁰ or ħ¹ of the perturbative series. It stays a named hypothesis with no instance.

## Check of our implementation (not a probe of the 12)

`dg_two_loop_check.py` implements DG's formula (2loopexplicit) from the paper's source. On m004 it gives Im S_2 = 11/(72√3) for every regular triangulation and flattening it tries, which is DG's figure-eight value. Re S_2 moves in steps of 1/24 (−1/8, −1/24, 3/8, …), which is the ambiguity above, seen directly.

Side remark, no claim: the vacuum term Γ⁽⁰⁾ = fᵀB⁻¹Af/8 − (1/12)Σᵢ zᵢ′ has a −1/12 for each tetrahedron, which echoes the withdrawn 2026-05 "Ocneanu −1/12" justification. On a regular tetrahedron it is multiplied by z′ = e^{iπ/3}, which is not rational.
