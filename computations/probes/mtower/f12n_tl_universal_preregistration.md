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

## Extension (2026-12-01, owner: "Three premises remain cited, --> start lean proof"; "need lit?")

The finite core of P-TL at small n is now proved in Lean (§2 of the file; standard axioms, no
sorry).

- `cap_invariant`, `cup_invariant`, `U_std_commutes`, `rank_one_commutes`: the standard cap and
  cup are U_q(sl₂)-invariant, using Δ(E) = E⊗K + 1⊗E and Δ(F) = F⊗1 + K⁻¹⊗F. So TL maps into
  End_{U_q}(V^{⊗n}).
- `TL3_faithful`: 1, U₁, U₂, U₁U₂ and U₂U₁ are linearly independent on V^{⊗3}. The 5×5 minor has
  determinant q⁴.
- Together with dim End_{U_q}(V^{⊗3}) = 1² + 2² = 5 (Clebsch–Gordan, cited), this gives
  TL₃ ≅ End_{U_q}(V^{⊗3}).

Residual premise **R-TL (general n)**, split into two cited parts:

- **(i) faithfulness.** The kernel of TL(δ) → Rep U_q(sl₂) is a tensor ideal, and TL(δ) has no
  proper tensor ideal at generic δ (Goodman–Wenzl, Thm 1).
- **(ii) fullness and the universal property.** Quantum Schur–Weyl duality makes TL_n →
  End_{U_q}(V^{⊗n}) surjective (Catalan dimension count). The Karoubi-envelope universal property
  then follows: Etingof–Ostrik Thm "turaev1" (Turaev Ch. XII.8).

## Literature (each checked against export.arxiv.org metadata, source read where noted)

| source | arXiv | verified | role |
|---|---|---|---|
| Etingof–Ostrik, "Module categories over representations of SL_q(2) and graphs" | math/0302130 | metadata + tree2.tex read; Thm "turaev1" (l. 336) and Remark "four" (l. 372) | the exact universal-property statement of P-TL |
| Goodman–Wenzl, "Ideals in the Temperley Lieb Category" | math/0206301 | metadata + TLcat-note.tex read; Thm (l. 237) | faithfulness (residual i) |
| Elias, "Light ladders and clasp conjectures" | 1510.06840 | metadata + Introduction.tex read (l. 144: the Karoubi envelope of Fund is the tilting modules) | general-type context |
| Kuperberg, "Spiders for rank 2 Lie algebras" | q-alg/9712003 | metadata only | context (sl₂ = TL) |
| Turaev, *Quantum invariants of knots and 3-manifolds*, Ch. XII | — (book) | **not on arXiv** | the proof EO cite (XII.8) |
| Jimbo 1986, q-analogue of Schur–Weyl duality (Lett. Math. Phys.) | — | **not on arXiv** | residual (ii) |
| Du, "A note on quantized Weyl reciprocity at roots of unity" | — | **not on arXiv** | EO's [D] |

**Owner PDF uploads needed:** Turaev Ch. XII (essential); Jimbo 1986 and Du (optional, for
residual ii).

## Bounded Mathlib attempt at the universal form (lead, 2026-12-01)

Lean: `f12n_tl_category.lean` (namespace `F12nTLCat`). lean-direct exit 0, standard axioms only,
no sorry. It uses Mathlib's `ExactPairing` / `tensorLeftHomEquiv`.

- `evaluation_unique` and `coevaluation_unique`: in **any** monoidal category, the cap of a
  duality is determined by its cup, and the cup by its cap.
- Consequence: for a monoidal functor F, the pair (F V₁, F cup) already fixes F cap.
- This is the uniqueness half of EO Thm "turaev1" on the generating morphisms. It is the
  categorical form of `F12nTL.cup_forced`.

**Stalled, so it stays the residual. R-TL (scoped):**

- **Statement:** Rep U_q(sl₂) ≃ Karoubi(TL(−[2])) at generic q, where TL(δ) is the free rigid
  monoidal category on one self-dual object with loop value δ.
- **Its existence half** says every pair (W, Φ) with loop −[2] extends to a tensor functor.
- **Why it stalled:** Mathlib has `Idempotents.Karoubi` and `FreeMonoidalCategory`, but no free
  rigid or pivotal category and no Temperley–Lieb / Kauffman-skein category. Building TL with
  planar-matching hom-spaces, its composition and the loop quotient is a library-scale
  formalisation, not a probe.
