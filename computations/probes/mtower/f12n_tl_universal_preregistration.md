# F12n-TL pre-registration: how much of P-TL / P-EO is cleanly formalisable

2026-12-01. Lead: *"P-TL ... via the universal property of TL, at least the part P-EO needs: a
rank-n fibre functor is determined by its value on the cup/cap."* This continues the BDV work
(#10681).

## Claims to prove (sorry-free, standard axioms, lean-direct)

Here E ∈ GL_n(ℂ) is the cap, and X is any cup.

- **T1 (the cap determines the cup).** If the zigzags E·X = 1 and X·E = 1 hold, then X = E⁻¹ is
  unique. So the duality data on V₁ are determined by the cap alone.
- **T2 (gauge covariance).** For P ∈ GL_n, set E' = PᵗEP and X' = P⁻¹XP⁻ᵗ.
  - The zigzags still hold.
  - The loop value is unchanged.
  - The TL generator is conjugated: U_{E',X'} = (P⊗P)⁻¹ ∘ U_{E,X} ∘ (P⊗P).
  So congruent forms give isomorphic TL representations, and isomorphic functors give congruent
  forms.
- **T3 (scaling).** Under E ↦ tE and X ↦ t⁻¹X, U and the loop are unchanged.
- **T4 (generation).** On V^{⊗3}, U₁ and U₂ are each determined by (E, X), and so is every word
  in them. They satisfy the TL relations (from #10681). So the whole TL₃ image is a function of
  the congruence class of E.

## Stays cited

- **P-TL** in its universal form: TL(δ) is the free pivotal (rigid) monoidal category on one
  self-dual object of dimension δ. Rep U_q(sl₂) is its idempotent completion, so a monoidal
  functor is determined up to isomorphism by the images of V₁, the cup and the cap.
- The Lean above proves the finite-dimensional content of "determined by the cup/cap": the cup
  is forced by the cap (T1), and the gauge freedom is exactly congruence and scaling (T2, T3).
  It does not construct the free monoidal category.

## Results (2026-12-01)

Lean: `f12n_tl_universal.lean` (namespace `F12nTL`). lean-direct exit 0, standard axioms only, no
sorry.

| claim | status | Lean |
|---|---|---|
| T1 | proved | `cup_forced` |
| T2 | proved | `zigzag_gauge`, `loop_gauge`, `U_gauge` (via `kron_col`, `kron_row`: U is a cup column times a cap row, and P ⊗ P acts on each) |
| T3 | proved | `U_scale`, `loop_scale` |
| T4 | proved | `F12nBDV.TL_relation` (#10681) with `U_gauge` |

What the proved parts give:

- The cap E fixes the cup.
- A change of basis acts on E by congruence, which conjugates every TL operator by P ⊗ P.
- So the TL representation, and with it the rank, the loop value and every trace on its image, is
  a function of the congruence-and-scaling class of E.

P-TL in its universal-property form stays cited. That form says TL(δ) is the free rigid monoidal
category on a self-dual object of dimension δ, and Rep U_q(sl₂) is its idempotent completion.
