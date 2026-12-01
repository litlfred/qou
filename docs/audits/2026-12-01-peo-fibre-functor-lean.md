# P-EO: fibre functors on Rep U_q(sl₂) — the finite core is Lean-proved; the residual is Turaev's universal property

2026-12-01. Owner, verbatim (relayed by the lead): *"Three premises remain cited --> start lean proof"*.
Pre-registered in `computations/probes/mtower/peo_preregistration.md`.
- Lean: `computations/probes/mtower/peo_fibre_functor_core.lean`. lean-direct exit 0, no sorry,
  standard axioms only.
- Sources, ingested from export.arxiv.org:
  - `library/math0302130/` (Etingof–Ostrik, ref `etingof-ostrik2004`);
  - `library/math0111114/` (Bichon, ref `bichon2003`).

## The statement and its split

**P-EO.** Every fibre functor on Rep U_q(sl₂) (q not a root of unity) comes from an invertible E with
tr(E⁻¹Eᵗ) = −[2], unique up to E ↦ MᵗEM.

The sources:
- EO's Thm "main": module categories are classified by forms E_ij with Σ_j Tr(E_ij (E_jiᵗ)⁻¹) = −q − q⁻¹.
  A fibre functor is the case |I| = 1.
- Bichon Thm 1.1 (q² + tr(EᵗE⁻¹)q + 1 = 0) and Thm 1.2 (B(E) ≅ B(F) iff F = MᵗEM).

| Piece | Status | Lean / source |
|---|---|---|
| The zigzag composites in coordinates are v ↦ (AE)v and v ↦ v(EA) | **proved** | `zig1_eq`, `zig2_eq` |
| Both zigzags = id ⇔ AE = 1 ∧ EA = 1 | **proved** | `zigzag_iff` |
| Hence E is invertible and the cup is A = E⁻¹ (the cup is fixed by the cap) | **proved** | `zigzag_inv` |
| Loop β∘α = Σ A_ij E_ij = tr(AEᵗ) = tr(E⁻¹Eᵗ) | **proved** | `loop_eq`, `loop_of_zigzag` |
| tr = −(q + q⁻¹) ⇔ q² + tr·q + 1 = 0 (q ≠ 0): EO's form ⇔ Bichon's form | **proved** | `main_eq_iff` |
| tr(E⁻¹Eᵗ) is invariant under E ↦ MᵗEM | **proved** | `gauge_invariant` |
| EO's standard E = [[0,1],[−q,0]] gives −(q + q⁻¹) | **proved** | `standard_solution` |
| **P-EO-T (Turaev's universal property).** For q not a root of unity, tensor functors Rep → D ↔ (W, Φ: W → W*) with loop −(q + q⁻¹); a fibre functor is fixed by its value on V and the cup/cap | **cited** (EO Thm "turaev1", Turaev Ch. XII) | named premise |
| The fibre functor ↔ EO's |I| = 1 module category | **cited** (EO's proof of Thm "main") | — |

## What is now true

- P-EO reduces to one sharply named, category-level premise, P-EO-T: Turaev's universal property, or
  equivalently the presentation of the Temperley–Lieb / Rep U_q(sl₂) category by V, the cup, the cap,
  the zigzags and the loop value.
- Everything downstream of P-EO-T is proved:
  - the cup is determined by the cap;
  - the loop condition is exactly tr(E⁻¹Eᵗ) = −[2], in both the EO and the Bichon forms;
  - the condition is gauge-invariant;
  - it has the standard solution.

## Not done

- A Lean proof of P-EO-T needs the free pivotal (Temperley–Lieb) category and its universal property.
  Mathlib has neither, so this is the genuine gap.
- F20 is to supply the exact statement and Lean API used downstream. This file's names are standalone and
  can be aligned to that API.
