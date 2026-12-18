# Can the chirality premise P-chiral (N66) be the choice of root q versus q⁻¹?

Owner card 2026-12-13 17:28:50Z, thread "Settle weak carrier and EM exponent", verbatim option: *"Try it, report either way"*. Epic `qou-4iop`.

## Question

The N table carries P-chiral (rows 5-10 of `2026-12-13-continuum-limits-and-scale-origins.md`): one premise that breaks a Nielsen-Ninomiya hypothesis, so that a single Weyl field can live on the lattice. `rem:q-chiral-root-of-vacuum-loop` says `q` is the loop value `d` together with a choice of chirality, the root of `t² + d t + 1`. Are these the same choice?

## Literature

- Nielsen and Ninomiya, Nucl. Phys. B 185 (1981) 20; B 193 (1981) 173. The theorem assumes locality, translation invariance, hermiticity and chiral symmetry. It does **not** assume parity invariance, so a parity-violating action is still covered.
- Bessho and Sato (`besshosato2021`), *Nielsen-Ninomiya theorem with bulk topology: duality in Floquet and non-Hermitian systems*, Phys. Rev. Lett. 127 (2021) 196404, [arXiv:2006.04204](https://arxiv.org/abs/2006.04204). In non-Hermitian lattice systems unpaired chiral fermions can occur, and their net chirality equals a point-gap winding number of the bulk.
- Hatano and Nelson, Phys. Rev. Lett. 77 (1996) 570: asymmetric hopping `e^{g}`, `e^{-g}` gives a non-Hermitian chain with a point gap.

## Result (Lean: `QOU/Units/QHoppingPointGap.lean`, sorry-free)

1. **The root choice alone does not break any Nielsen-Ninomiya hypothesis.** The mirror `q ↔ q⁻¹` is a global parity-type choice. The theorem covers parity-violating actions, so choosing a root by itself does not lift the doublers. This is a scope-(a) negative: P-chiral is not the root choice.
2. **Weighting the hopping by the two roots does break one hypothesis, hermiticity.** The symbol `q z - q⁻¹ z⁻¹` reduces to the naive symbol at `q = 1` (`qSymbol_one`). Its zeros are `(q z)² = 1`, i.e. `z = ±q⁻¹` (`qSymbol_eq_zero_iff`). The mirror root moves them to `z = ±q` (`qSymbol_mirror_eq_zero_iff`). For real `q > 1` there is no zero on the Brillouin circle (`qSymbol_ne_zero_on_circle`): the symbol has a point gap there.
3. **The sign comes from the root, checked against the paper.** The owner supplied the PDF (arXiv 2006.04204v3), light-ingested as `besshosato2021`. On the circle `z = e^{ik}`, `-i (q z - q⁻¹ z⁻¹) = (q + q⁻¹) sin k - i (q - q⁻¹) cos k` (`qSymbol_trig`). Up to scale this is their Eq. (1), `H(k) = sin k + i γ cos k`, with `γ = -(q - q⁻¹)/(q + q⁻¹)`; at `q = 1` it is the Hermitian naive `sin k`. The Fermi points (`Re E = 0`) are `k = 0` and `k = π`. Group velocities are `v(0) > 0` and `v(π) < 0`. For `q > 1`, `Im E(0) < 0` and `Im E(π) > 0`, so their Theorem 1 (Eq. 6, `w₁ = Σ_{Im E > 0} sgn v`) gives `w₁ = -1`. The mode that survives long-time evolution is the left mover at `k = π`. For the mirror root the signs swap: `w₁ = +1` and the right mover at `k = 0` survives. Their sign convention is `w₁ = -∮ dk/(2πi) ∂_k ln H`, the opposite of the plain winding of the symbol in `z`. The winding integral is not in Lean; the Fermi-point signs above follow from `qSymbol_trig` by inspection.


## Link to N32 (antiparticles read at q⁻¹)

`qSymbol_mirror_eq_neg_swap` (ring identity): `qSymbol q⁻¹ q z z⁻¹ = -qSymbol q q⁻¹ z⁻¹ z`. On the circle (`qSymbol_trig_mirror`): `E_{q⁻¹}(k) = -E_q(-k)`. The map `H(k) ↦ -H(-k)` is the particle-hole symmetry of the AZ† classes in Bessho-Sato (their text after Eq. 13). So for the root-weighted hopping, reading at `q⁻¹` is the same as taking the particle-hole partner, and the surviving chirality flips (`w₁ = -1 ↦ +1`).

What this narrows. N32 reads the antiparticle at `q⁻¹`. For masses that is a choice, because the CP image's mass at `q` differs from the particle's by `q⁶` for the electron. For the fermion kinetic term, if N66 is instantiated by root-weighted hopping, the `q⁻¹` reading is not an extra choice: it is the particle-hole partner, with the opposite surviving chirality, as an antiparticle of a chiral fermion should have. N32 is not retired; its mass clause is untouched. The two rows are consistent, and under that candidate they share the root choice.

## What this changes

P-chiral splits into two pieces:
- **which hypothesis is broken.** This stays a named premise. A candidate is "the lattice hopping is weighted by the two roots", which breaks hermiticity.
- **the sign of the net chirality.** If that candidate is adopted, this is no longer free: the root choice fixes it.

So under that candidate, the handedness of the surviving species and the root choice become one choice. Without the candidate, nothing merges.

## Not shown

- The winding integral is not in Lean. The zero locations, the point gap and the trigonometric form are.
- This is one dimension. Bessho-Sato's statement for higher odd dimensions, and whether the product symbol in `d = 4` gives one Weyl field, are not checked.
- Non-Hermitian hopping has a skin effect and complex spectrum. Whether this is physically admissible for the SM is not addressed.
- Nothing is wired; no N-table row changes without the owner.
