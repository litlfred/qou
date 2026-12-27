# Does "one strand per cycle" of Bring's surface give 9 and 10? (2026-12-27)

**No.** Issue #18833. Lean: `QOU/BringsSurface/OneStrandPerCycle.lean`, no `sorry`, only Lean's three standard axioms.

The Haar form of the coupling needs coefficients of degrees 8 and 9 ([note of 2026-12-26](2026-12-26-haar-form-of-alpha.md)). H₁ of Bring's surface has rank 8, so "one strand for each cycle" was a candidate reason. The owner asked for this test on 2026-12-27 ("Test one strand per cycle").

## Results

1. **It gives the same number for both knots.** T(2,9) and T(3,5) both have genus 4, so each gets 8 strands. The two Haar weights then multiply to 1/[9]², not to q⁻¹/([9][10]) (`eight_strands_each`, over a commutative ring where the q-integers involved are units). Both the 10 and the factor q⁻¹ are lost.
2. **It breaks the symmetry of the surface.** The order-5 automorphism has trace −2 on H₁. An automorphism of odd order that permutes a basis up to sign has trace equal to the number of basis elements it fixes, which is not negative. So no choice of eight basis cycles is carried to itself, even up to orientation (`no_symmetric_cycle_basis`, over any commutative ring of characteristic zero).
3. **Nothing in the paper asks for it.** A search of the blocks found no statement that ties one strand to one cycle. `bring-equivariant-braid-labellings` (a) conjectures that every A₅-equivariant map from the fundamental group to the braid group on at most 9 strands is trivial, which points the same way.

## What this leaves

- The rule could be saved only by adding a ninth strand for T(3,5) and by choosing cycles that break the symmetry. Both would be new assumptions made to match.
- Using only the number 8, without cycles, is a count and not a reason.
- The size of the Coulomb coefficient stays given by the ruling of 2026-11-22 and the genus hypothesis. It is not derived.

## Literature

Riera and Rodríguez (Pacific J. Math. 154, 1992) give the integral action of S₅ on H₁, which is in `RieraRodriguezHomologyAction`. That H₁ is twice a four-dimensional irreducible representation is checked there on generators and proved by characters in `HurwitzDartWalkAndChevalleyWeilA5`.
