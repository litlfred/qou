# Results: Bring's length spectrum from the quaternion order

Run 2026-12-07 after `PREREG.md` (same directory). Scripts: `q5.py` (exact ℚ(√5) and
quaternion arithmetic), `order.py` (maximal order), `enum_gamma.py` (elements of
Γ = O¹(√5) by displacement, exact), `tset.py` (the predicted trace set).
`classes_exact.py` counts closed geodesics exactly: Γ-conjugacy classes decided by exact
equality g x g⁻¹ = y in the order (no floating point; the displacement box only selects
candidates). Output: `classes_exact_15000.txt`, `classes_exact_40000.txt`. The counts are the
components of the conjugation graph on a finite window; for the first five traces they are the same at C = 15 000 and 40 000
(t = 17 + 25φ reads 56 at 15 000 and 60 at 40 000, so the small window misses classes), and at
40 000 all six agree with an earlier floating-point area count (kept outside the repository at
`/mnt/project-files/bring-length-spectrum-2026-12-07/`). Completeness of the window is not
proved, so a count is exact arithmetic but not a theorem. Lean: `QOU.BringsSurface.BringLengthSpectrum`.

## The order

`order.py` finds e = (1 + i + φj + φk)/2 and O = ℤ[φ]⟨e, i, j, k⟩, closed under
multiplication; the reduced discriminant drops from (4) for ℤ[φ]⟨1, i, j, k⟩ to (2), the
discriminant of A (ramified at the prime 2 and at one real place), so O is maximal.

Correction to the preregistration's reading paragraph: the parenthesis "(an element of reduced
norm 2 − φ... up to scalars)" is garbled. What was meant: the order-4 rotation of Δ(2,4,5) is
not in O¹; it is represented by an element of O of reduced norm a non-square unit times 2
(e.g. 1 + i, reduced norm 2), normalising O. Nothing below depends on it.

## Predictions against the run

| | Prediction | Result |
|---|---|---|
| P1 | Takeuchi's λ = (√5 − 1)/8 > 0, conjugate < 0 | Proved in Lean over any field (`takeuchi_lambda_eq`, `takeuchi_signs`); the cosine identification is the bridge `QOU.Transcendental.BringsSurface.BringTakeuchiCos` |
| P2(a–c) | every trace t of Γ: t ∈ ℤ[φ], \|t′\| < 2, t ≡ ±2 mod 5 | Holds for every element found (C ≤ 500 000); the mod-5 part proved in Lean for all of Γ (`trace_congr_five`) |
| P3 | systole trace 2 + 5φ, length 2 arccosh((9 + 5√5)/4) = 4.6031833…, 20 geodesics | **Confirmed**: trace realised (explicit element, Lean `systole_witness_*`), minimal among admissible traces (Lean `systole_trace_min`, over an ordered field), count 20 (exact conjugacy count) |
| P4 | which admissible traces occur | Not predicted. Found: the traces 7 + 10φ, 13 + 20φ, 17 + 30φ, 23 + 40φ never occur. All four are ≡ 1 mod 2. |

P4 explained after the run (so it is a post-hoc finding, not a confirmed prediction): A
ramifies at 2, the reduction O/𝔓 is 𝔽₁₆, norm-one elements reduce to the fifth roots of unity
in 𝔽₁₆, and their traces x + x⁻¹ lie in {0, ω, ω²} ⊂ 𝔽₄, never 1. Proved in Lean in
coordinates (`trace_ne_one_mod_two`, a 256-case check over `ZMod 2` lifted from ℤ). With this
condition added, the predicted set matches the observed trace set exactly for every t ≤ 100.

## Length spectrum (exact traces, counted geodesics)

Unoriented closed geodesics on Bring's surface; t = m + nφ, ℓ = 2 arccosh(t/2). Traces are
exact. Counts for t ≤ 57.5 are exact conjugacy counts (above); the rows from t = 66 on are
from the floating-point area count only.

| t | t (as a + b√5) | ℓ | geodesics |
|---|---|---|---|
| 2 + 5φ | (9 + 5√5)/2 | 4.60318330951 | 20 |
| 3 + 5φ | (11 + 5√5)/2 | 4.79565503062 | 30 |
| 8 + 10φ | 13 + 5√5 | 6.36765037143 | 10 |
| 8 + 15φ | (31 + 15√5)/2 | 6.94638431969 | 60 |
| 12 + 20φ | 22 + 10√5 | 7.58368986992 | 60 |
| 17 + 25φ | (59 + 25√5)/2 | 8.10125336355 | 60 |
| 18 + 30φ | 33 + 15√5 | 8.39518533491 | 60 |
| 22 + 35φ | (79 + 35√5)/2 | 8.72921331691 | 120 |
| 23 + 35φ | (81 + 35√5)/2 | 8.75449621464 | 120 |
| 27 + 45φ | (99 + 45√5)/2 | 9.20636661902 | 120 primitive + the 20 squares of the systoles |

Rows from t = 66 on are from the C = 500 000 run (`classes_t100.txt`, project files). At t = 27 + 45φ = (2 + 5φ)² − 2
the squares of the 20 systoles appear: their axis lifts contribute ℓ₀/ℓ = 1/2 each to the
"if primitive" sum, which reads 130 = 120 + 20/2.

The systole count 20 agrees with the literature (Wikipedia "Bring's curve", citing Weber 2005:
multiplicity 20, a loop of twelve altitudes of the (2,4,5) triangles). The value
4.6031833… was not found stated in the sources read here.

## What this gives for the Laplace spectrum, exactly

1. **Spectral duality (Huber; Selberg trace formula).** The Laplace spectrum of Bring is
   determined by the length spectrum with multiplicities and conversely. The length spectrum
   is now explicit: lengths 2 arccosh(t/2) with t running over
   T = {t ∈ ℤ[φ] : t ≡ ±2 mod 5, t ≢ 1 mod 2, |t′| < 2, t > 2} (each one checked up to 100
   to occur), with multiplicities computable exactly (as above; in principle by Eichler's
   optimal-embedding counts). So the eigenvalues are the zeros of an explicit Selberg zeta
   function Z(s) = ∏_γ ∏_k (1 − N(γ)^{−s−k}) with N(γ) = ((t + √(t² − 4))/2)². That is a
   closed-form *description*, not closed-form *values*: no eigenvalue of any compact
   hyperbolic surface is known in closed form, and none is claimed.
2. **Lower bound from arithmeticity (cited).** Γ is a congruence subgroup of an arithmetic
   group, so by Jacquet–Langlands each nonconstant Laplace eigenfunction corresponds to a
   cuspidal automorphic representation of GL₂ over ℚ(√5), and the Blomer–Brumley bound
   (Ann. Math. 174, 2011) gives λ₁ ≥ 1/4 − (7/64)² = 975/4096. True, exact and weak: Cook's
   numerical λ₁ (guide only) is about 2.
3. **Hecke operators (cited).** For primes 𝔮 ∤ 10 of ℚ(√5) the Hecke operators T_𝔮
   commute with the Laplacian on Bring, so eigenspaces split into Hecke eigenforms, and the
   Maass eigenvalues match those of Hilbert modular forms over ℚ(√5) that are Maass at one
   real place and weight 2 at the other. The holomorphic counterpart (weight 2 at both
   places) is the Jacobian, which the repository already has as isogenous to E⁴ with E of
   conductor 50 (`BringNewtonIdealAndConductor50Arithmetic.lean`).

## Not done

Multiplicities by Eichler's formula (exact, no geometry); the per-irrep (C₂ × S₅) twisted
trace formula; any comparison with Cook's numbers beyond the sanity remark in item 2.
