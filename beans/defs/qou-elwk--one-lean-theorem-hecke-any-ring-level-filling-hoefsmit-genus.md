---
# qou-elwk
$schema: bean/1.0.0
title: "One Lean theorem for every item: Hecke identities, level filling, polar cap, Hoefsmit, degree-one braids, genus filtration"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T14:45:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21301

Pages: q-zero-complex-extension; level-filling-symmetry-energy; polar-cap-hexadecapole-sign; knot-indexed-convolution-grid-hoefsmit; degree-one-braid-trivial-volume; genus-filtration-ideal.

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 5b4a7b9390, on 3 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 5b4a7b9390: the six page texts with their proofs, the six theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

Signed as they stand, with the two changed statements: level filling (item (c) for `Z = 0, …, m`), polar cap (commutative ring with 2 invertible), the Hoefsmit grid, and the genus filtration.

Signed on three clauses, all on sentences outside the numbered items:

1. **Degree-one braids, the paragraph "Exclusion".** It says that a hyperbolic closure needs at least four crossings, "since every link with crossing number at most 3 is non-hyperbolic". The page has no proof and no citation for this, and the theorem does not have it. The theorem gives "at least two crossings". Remove the parenthesis, cite the fact, or prove it. A proof needs that the closures of `σ₁^{±2}` and `σ₁^{±3}` are the torus links of `torus_links_not_hyperbolic`; I did not find that identification for the polygonal closures.
2. **Degree-one braids, the paragraph on the photon.** "On one strand pair with all ε_i = +1 and c_0 = 1 it is the photon's specialisation φ₀₁ = 0" does not fit: the photon lies in `H_3(q)`, so this is the case `n = 3`, with two pairs of neighbouring strands. Write "For n = 3".
3. **Complex q, the last paragraph.** On the unit circle the bar involution coincides with complex conjugation. This is true, but it is not in the theorem. `unit-circle-bar.lean` proves it from `hecke_any_ring`: `conj q = q⁻¹` exactly if `|q| = 1`, and then a conjugate linear ring endomorphism sends every `σ_i` to its inverse. Add it. The other half of the sentence, that `(Φ_q, Li₂^q)` becomes a Hermitian-conjugate pair, has no definition of `Φ_q` on the page, no proof and no citation. Remove it, or define and prove it.

The file is in the project folder `second-readings/`, with the same three axioms.

**Three clauses settled, read at c5b2991188.** (1) The paragraph "Exclusion" now says that a hyperbolic closure needs a word that uses every generator, and at least one of them twice. This follows from the theorem. (2) The statement says "For n = 3". (3) `conj_eq_inv_iff` and `unit_circle_bar` are items of `q_zero_complex_extension_every_item`, with a written proof, and the sentence on the Hermitian-conjugate pair is removed. All six pages are signed, with no open clause. Compiled here; axioms propext, Classical.choice, Quot.sound.
