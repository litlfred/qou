# Plan: dim Hom(𝟙, V₁⊗V₃⊗V₅⊗V₇) = 2 in Karoubi(TL) (2026-12-14)

Owner card 2026-12-14 19:43Z, "Yes, as a separate PR". Issue #14270; companion PR #14271
(where the electroweak tree is written q·qdim X / dim Hom(𝟙, X), with the 2 so far read off the
vacuum coefficient of the proved q-integer identity `ew_carrier_product_clebsch_gordan`).

## Literature

The dimension of Hom(𝟙, V_{a₁}⊗⋯⊗V_{a_k}) at generic q is the number of planar matchings of
a₁+⋯+a_k points with no arc inside a block (Kauffman–Lins, *Temperley–Lieb Recoupling Theory*,
1994, ch. 3–4; the Jones–Wenzl projector kills a cap inside its block). Equivalently the
Clebsch–Gordan multiplicity of V₀.

## Milestones

| | Statement | Status |
|---|---|---|
| H1 | Admissible matchings for blocks (1,3,5,7) number 2; for (3,5,7) none | proved, `ElectroweakVacuumCount.lean` (`decide`) |
| H2 | Spanning: Hom(𝟙, X) is spanned by admissible matchings followed by p₁⊗p₃⊗p₅⊗p₇ (planar-matching basis of `TLRect` + cap-killing p_n e_i = 0) | proved, `carrier_hom_span` (`ElectroweakVacuumHom.lean`) |
| H3 | Independence at generic q | proved, `carrierVac_coeff`: no Gram matrix needed. The projector is the identity plus terms ending in a generator inside a block (`aug_expand`, `carrier_p_expand`), and those terms never reach an admissible diagram (`carrier_p_coeff`), so the coefficients of `(c₁d₁ + c₂d₂) ≫ P` on `d₁, d₂` are `c₁, c₂` over any commutative ring |
| H4 | `Hom(𝟙, X) ≅ K²` in `Karoubi (TLCat K δ)` | proved, `carrier_vacuum_bijective`: `f ↦ (f(d₁), f(d₂))` is a bijection, inverse `carrierVac` (stated without `Module.finrank`, which would cross the pre-transcription ratchet) |

No measured value enters.

## H2 in detail (surveyed 2026-12-14 against main)

Available on main: `TLRect.TLDiagram n m` (balanced words; a diagram is determined by its
boundary matching, `ext_partner`); `Cup N`, `Cap N`, `Cap_comp_Cup = Uₙ`, `Cup_comp_Cap` (one loop);
the Karoubi monoidal structure (`KaroubiTLBraided`); `jw_mul_mul_jw` (`p_n x p_n = ε(x) p_n`, so
`p_n Uᵢ = 0`); `TLRectBridge.finrank_eq_catalan`.

Steps:
- H2a (combinatorial, general) **done**: the general lemma "an innermost arc is adjacent" was
  already on main (`TLRect.exists_adj`, `TLRectGenerators.lean`); `block_adj_of_arc` and
  `diagram_block_adj_of_arc` (`ElectroweakVacuumCount.lean`) restrict it to a block.
- H2b **not needed**: main's `comp_U_right_loop` already gives `d ≫ Uᵢ = δ · d` when the top
  points `i, i+1` of `d` are joined, so no factorisation through a cup is required.
- H2c **done** (`ElectroweakVacuumHom.lean`): the generator on two points of a block is the block
  generator with identity strands beside it (`tensD_id_U`, `tensD_U_id`); `U_jw_zero`,
  `U_tensL_left_zero`, `U_tensL_right_zero` give `Uᵢ ≫ (p_a ⊗ …) = 0`; `cup_comp_zero` gives
  `d ≫ P = 0` for a diagram with that cup (`δ (d ≫ P) = d ≫ Uᵢ ≫ P`, `δ` a unit).
- H2d **done**: `carrier_matching` (`ElectroweakVacuumCount.lean`). In boundary positions the blocks are `[0,7)`, `[7,12)`, `[12,15)`, `[15,16)`): every
  point of the 7-block goes right, with decreasing partners; so exactly 7 points of `[7,16)` go
  left (a bijection, counted with `Finset.card`) and 2 are matched to each other; by `inside_iff`
  every point between them is too, so they are adjacent, and in different blocks: `(11,12)` or
  `(14,15)`. The decreasing partners are then forced, which gives the two diagrams.
- H2d: the two admissible diagrams (from H1) written as `TLDiagram 0 16`; the matchings with no
  intra-block adjacent arc are exactly these two (H1's count connected to `partner`).
- H2e **done**: `carrier_hom_span`: for every `f : 𝟙 ⟶ V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇` in
  `Karoubi (TLCat K δ)`, `f = c₁ (d₁ ≫ P) + c₂ (d₂ ≫ P)` (`carrierD1`, `carrierD2`; every other
  diagram is killed, `carrier_dg_zero`). So the Hom space has at most two generators.
