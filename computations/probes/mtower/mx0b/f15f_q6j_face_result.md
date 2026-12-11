# F15f result: the face weight from the q-6j / tetrahedral data

Owner, via the M_tower lead: *"q-6j tetrahedral (Rec.)"*.
- Pre-registration: `f15f_q6j_face_preregistration.md` (b9ee3387d, before any computation).
- Lean (committed before the probe ran): `QOU/MassTheory/MTower/FaceWeightQ6j.lean`. No `sorry`;
  standard axioms only.
- Probe: `f15f_q6j_face_probe.py`, output `f15f_q6j_face_probe.out.txt` (mpmath, 50 digits).
- No fitting and no tolerance band. AME values are for comparison only.

## Lean (H1): the weighted spectrum is pinned

For the complete 2-skeleton on 3 and 4 nucleons:
- `B₁B₂ = 0` (`bd_bd_K3`, `bd_bd_K4`);
- `(B₁ᵀB₁)² = A·B₁ᵀB₁` and `(B₂B₂ᵀ)² = A·B₂B₂ᵀ` (`down_sq_*`, `up_sq_*`);
- `B₁ᵀB₁ + B₂B₂ᵀ = A·I` (`hodge_K3`, `hodge_K4`);
- the traces fix the ranks at `A − 1` and `C(A−1, 2)` (`trace_K3`, `trace_K4`).

So `w_e B₁ᵀB₁ + w_f B₂B₂ᵀ` has spectrum `A w_e` with multiplicity `A − 1` and `A w_f` with
multiplicity `C(A−1, 2)`. That gives `B(3) = 2g(3c) + g(3cρ)` and `B(4) = 3g(4c) + 3g(4cρ)`,
where `ρ = w_f/w_e`.

## The three pre-registered q-6j weights, ratios exactly as they come out (q₀)

| ρ (derivation; the map from q-6j data to a Laplacian weight is a CHOICE) | scale | ³H/²H | ⁴He/²H | face-mode gain / pair gain |
|---|---|---|---|---|
| **Q1** `√([2][3]/[4]) = 1.2204`: Kenyon conductances `cot α₂ / cot α₁` of the JW q-tetrahedron (`tan_sq_eq_pivot_product`) | `(m², 1)` | 4.2549 | 10.6108 | 1.554 |
| | `(2t, 1/t)` | 3.7281 | 8.5528 | 1.316 |
| | `(0, 1)` | 4.2529 | 10.6027 | 1.553 |
| **Q2** `[2]²/([3]²[4]) = 0.1062`: Turaev–Viro weights `(1/θ)/Δ₁` with pair channel `j = 1` | `(m², 1)` | 2.9069 | 5.7588 | 0.206 |
| | `(2t, 1/t)` | 2.7599 | 5.3621 | 0.348 |
| | `(0, 1)` | 2.9062 | 5.7565 | 0.206 |
| **Q3** `0`: a triangle of half-integer nucleon spins is inadmissible | all three | edges only: 2.70 / 2.41 / 2.70 | 4.95 / 4.10 / 4.95 | 0 |
| AME | | 3.8128 | 12.7196 | |

## Verdict

**No q-6j face weight reaches ⁴He: the best is 10.61, against 12.72.**
- Q1, the only candidate of order one, gets closest. Its ³H/²H runs from 3.73 to 4.25 across the
  scales and brackets 3.813, but no scale hits it, and none was tuned.
- Q2 and Q3 stay below the pairwise values.

On the F3 necessary condition: Q1's face-mode gain is 1.55× the pair gain, which passes ³H's 0.81
and fails ⁴He's 1.68. That gain is a different quantity from F3's "face alone" gain, so the
comparison is indicative only.

**⁴He binding remains OPEN.** The one derived candidate that comes close (Q1) depends on a choice:
reading the q-tetrahedral angle as a Kenyon conductance. The corpus already flagged that choice as
"consistent but not forced" (F3c closure). Nothing is adopted.
