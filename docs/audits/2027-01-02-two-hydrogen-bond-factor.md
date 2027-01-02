# The two-hydrogen-bond factor in the latent heat of water (2027-01-02)

Lean: [`QOU/Molecular/HydrogenBondFactorFree.lean`](../../folio/quantum-observable-universe/lean/QOU/Molecular/HydrogenBondFactorFree.lean)
(no `sorry`). Page: `prop:two-hydrogen-bond-factor`. No measured value enters a proof, and no alternative is chosen by its miss.

The model sets L = 2 (q − 1/q)² E_OH (`waterLatentHeat`), and two of the four rows multiply this by a cooperativity factor q + 1/q − 1.
The bond energy E_OH is a separate choice, free by `LateChoicesFree.oh_scale_rescales` (`QOU.Nuclear`, PR 22768).

## Literature

- Four-coordinated ice with two donor and two acceptor bonds per molecule, hence two bonds per molecule: the ice rules of J. D. Bernal
  and R. H. Fowler, *J. Chem. Phys.* 1, 515 (1933), and L. Pauling, *J. Am. Chem. Soc.* 57, 2680 (1935). The count in (a) is the
  standard one.
- Symmetric Laurent polynomials are polynomials in q + 1/q: standard; in this repository
  `exists_aeval_of_invert` (`CompactQuantumMetrics/OqSLVacuumForm.lean`). The double zero at q = 1: `sq_dvd_of_invert`
  (`QOU/MassTheory/TailDoubleRoot.lean`). The zero at q = −1 and the symmetry of the quotient follow quickly from these; they are
  stated here for the first time in this repository.
- No source was found that derives the ratio of hydrogen bond to covalent bond from a crossing relation. This was a short search.

## Verdict by part

| Part | Verdict | Premises used |
|---|---|---|
| the count 2 | follows | every hydrogen atom donates one bond; the liquid is fully bonded; evaporation breaks every bond |
| no first-order factor | follows | a crossing and its mirror image give the same energy; no hydrogen-bond energy at q = 1 |
| divisible by (q − 1/q)² | follows | the same, and no hydrogen-bond energy at q = −1 |
| exactly (q − 1/q)², up to a whole multiple | follows | the same, and no power beyond q^{±2} |
| the multiple 1 | free | every c (q − 1/q)² meets the conditions |
| the power 2 | free without the bound on the powers | every c (q − 1/q)^{2m} is symmetric and vanishes at q = ±1 |
| the cooperativity factor q + 1/q − 1 | free | the factor 1 meets the same conditions |

The premises on q = −1 and on the highest power are not derived from the axioms. They are smaller choices than the whole factor.

The alternative reading through the step 1 − 1/q fails the mirror condition when it is squared. The step times its mirror image is, up to
sign, q + 1/q − 2; near q = 1 this is a quarter of (q − 1/q)².

## Rows

No number changes. Table 3.3b of `ACCURACY.md` has four water rows, and the headline table repeats the first. Two of the four (both 40.48)
use the cooperativity factor and two (39.99 and 40.10) do not. The comparison page
`rem:core-valence-koszul-hybridization-and-bond-angles-comparison` lists both versions for every bond energy.

- The 39.99 row was Conditional and the second 40.48 row was External formula. Both use the chosen factor, so both are Selected now, like
  the other two (rule of January 1: a row that rests on a choice is Selected).
- The cooperativity factor was not on the list of choices. It is now, on the two 40.48 rows and the headline row, so the count goes from
  49 to 50.
- Three places printed the cooperativity factor as q₀² − 1. The value used is q₀ + 1/q₀ − 1, and they now say [2] − 1.

`computations/hbond_categorical_action.py` still says in its docstring that the suppression is derived. Its text is left as it is, because
an edit would make its witness out of date; the page that uses it now says that the suppression is a choice.
