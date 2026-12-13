# Can the chirality premise P-chiral be the choice of root q versus q⁻¹?

Owner card 2026-12-13 17:28:50Z, thread "Settle weak carrier and EM exponent", verbatim option: *"Try it, report either way"*. Epic `qou-4iop`.

## Question

The N table carries P-chiral (rows 5-10 of `2026-12-13-continuum-limits-and-scale-origins.md`): one premise that breaks a Nielsen-Ninomiya hypothesis, so that a single Weyl field can live on the lattice. `rem:q-chiral-root-of-vacuum-loop` says `q` is the loop value `d` together with a choice of chirality, the root of `t² + d t + 1`. Are these the same choice?

## Literature

- Nielsen and Ninomiya, Nucl. Phys. B 185 (1981) 20; B 193 (1981) 173. The theorem assumes locality, translation invariance, hermiticity and chiral symmetry. It does **not** assume parity invariance, so a parity-violating action is still covered.
- Bessho and Sato, *Nielsen-Ninomiya theorem with bulk topology: duality in Floquet and non-Hermitian systems*, Phys. Rev. Lett. 127 (2021) 196404, [arXiv:2006.04204](https://arxiv.org/abs/2006.04204). In non-Hermitian lattice systems unpaired chiral fermions can occur, and their net chirality equals a point-gap winding number of the bulk.
- Hatano and Nelson, Phys. Rev. Lett. 77 (1996) 570: asymmetric hopping `e^{g}`, `e^{-g}` gives a non-Hermitian chain with a point gap.

## Result (Lean: `QOU/Units/QHoppingPointGap.lean`, sorry-free)

1. **The root choice alone does not break any Nielsen-Ninomiya hypothesis.** The mirror `q ↔ q⁻¹` is a global parity-type choice. The theorem covers parity-violating actions, so choosing a root by itself does not lift the doublers. This is a scope-(a) negative: P-chiral is not the root choice.
2. **Weighting the hopping by the two roots does break one hypothesis, hermiticity.** The symbol `q z - q⁻¹ z⁻¹` reduces to the naive symbol at `q = 1` (`qSymbol_one`). Its zeros are `(q z)² = 1`, i.e. `z = ±q⁻¹` (`qSymbol_eq_zero_iff`). The mirror root moves them to `z = ±q` (`qSymbol_mirror_eq_zero_iff`). For real `q > 1` there is no zero on the Brillouin circle (`qSymbol_ne_zero_on_circle`): the symbol has a point gap there.
3. **The sign comes from the root.** By the argument principle (not formalised) the winding of the symbol on `‖z‖ = 1` is `+1` for `q > 1` (two zeros inside, one pole at `0`) and `-1` for the mirror root. By Bessho-Sato, this winding is the net chirality of the unpaired modes.

## What this changes

P-chiral splits into two pieces:
- **which hypothesis is broken.** This stays a named premise. A candidate is "the lattice hopping is weighted by the two roots", which breaks hermiticity.
- **the sign of the net chirality.** If that candidate is adopted, this is no longer free: the root choice fixes it.

So under that candidate, the handedness of the surviving species and the root choice become one choice. Without the candidate, nothing merges.

## Not shown

- The winding number is not in Lean. Only the location of the zeros and the point gap are.
- This is one dimension. Bessho-Sato's statement for higher odd dimensions, and whether the product symbol in `d = 4` gives one Weyl field, are not checked.
- Non-Hermitian hopping has a skin effect and complex spectrum. Whether this is physically admissible for the SM is not addressed.
- Nothing is wired; no N-table row changes without the owner.
