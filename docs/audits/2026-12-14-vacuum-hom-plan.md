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
| H2 | Spanning: Hom(𝟙, X) is spanned by admissible matchings followed by p₁⊗p₃⊗p₅⊗p₇ (planar-matching basis of `TLRect` + cap-killing p_n e_i = 0) | open |
| H3 | Independence at generic q: the 2×2 Gram matrix of the two morphisms (theta-net evaluations) has unit determinant | open |
| H4 | Assemble `finrank K (𝟙 ⟶ X) = 2` in `Karoubi (TLCat K δ)` | open |

No measured value enters.
