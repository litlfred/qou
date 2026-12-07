# P-EO pre-registration: fibre functors on Rep U_q(sl₂) ↔ invertible E with tr(E⁻¹Eᵗ) = −[2]

Lead task, from the owner: *"Three premises remain cited --> start lean proof"*. Formalise first.
Sources ingested (export.arxiv.org): uploads/arxiv-source/math0302130 (Etingof–Ostrik, ref etingof-ostrik2004:
Thm "main", eqs (1)–(3), Remark "four" (iv), Turaev's universal property Thm "turaev1"), and
uploads/arxiv-source/math0111114 (Bichon, ref bichon2003: Thm 1.1, q² + tr(EᵗE⁻¹)q + 1 = 0; Thm 1.2 / §5,
B(E) ≅ B(F) iff F = MᵗEM).

## Split (fixed here)

The statement factors into
1. **Turaev's universal property** (EO Thm "turaev1", q not a root of unity or q = ±1): tensor
   functors F: C_q → D correspond to (W, Φ: W → W*) with loop (2) equal to −(q + q⁻¹). Category-level;
   kept as the named premise **P-EO-T**, cited.
2. **The finite core (Lean):** for D = Vec (a fibre functor; I a singleton in EO's Thm "main"),
   W = Kⁿ, with cup α ∈ W⊗W (matrix A) and cap β: W⊗W → K (matrix E):
   - C1 zigzags: (id⊗β)(α⊗id) = id ⇔ A E = 1, and (β⊗id)(id⊗α) = id ⇔ E A = 1; so E is invertible and
     A = E⁻¹ (the "a fibre functor is determined by V and the cup/cap" half, at the level of data);
   - C2 loop: β∘α = Σ A_ij E_ij = tr(A Eᵗ) = tr(E⁻¹Eᵗ);
   - C3 the main equation: loop = −(q + q⁻¹) ⇔ q² + tr(E⁻¹Eᵗ) q + 1 = 0 (q ≠ 0), Bichon's form;
   - C4 gauge: tr((MᵗEM)⁻¹(MᵗEM)ᵗ) = tr(E⁻¹Eᵗ) for invertible M (Bichon's isomorphism class);
   - C5 the standard solution: E = [[0,1],[−q,0]] (EO's φ: x ↦ δ_y, y ↦ −qδ_x) gives −(q + q⁻¹).
3. Residual after Lean: only P-EO-T (Turaev universality), plus the identification of a fibre functor
   with EO's |I| = 1 module category (EO's proof, cited).

## Decision rule

C1–C5 proved ⇒ P-EO is reduced to P-EO-T (sharply named). Any failure is reported as is.
