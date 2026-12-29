# Does "one strand per cycle" of Bring's surface give 9 and 10? (2026-12-27)

**No.** Issue #18833. Lean: `QOU/BringsSurface/OneStrandPerCycle.lean` and `MathlibExt/BringCycleBasis.lean`, no `sorry`, only Lean's three standard axioms.

The Haar form of the coupling needs coefficients of degrees 8 and 9 ([note of 2026-12-26](2026-12-26-haar-form-of-alpha.md)). H₁ of Bring's surface has rank 8, so "one strand for each cycle" was a candidate reason. The owner asked for this test on 2026-12-27 ("Test one strand per cycle").

## Results

1. **It gives the same number for both knots.** T(2,9) and T(3,5) both have genus 4, so each gets 8 strands. The two Haar weights then multiply to 1/[9]², not to q⁻¹/([9][10]) (`eight_strands_each`, over a commutative ring where the q-integers involved are units). Both the 10 and the factor q⁻¹ are lost.
2. **It breaks the symmetry of the surface.** The order-5 symmetry F satisfies 1 + F + F² + F³ + F⁴ = 0 on H¹, so it fixes no class except zero (`sum_h1Rep_F`). Suppose F carried eight basis classes to themselves up to sign. It would move them in groups of five, so it would fix at least three of them up to sign, and exactly, because its order is odd. A fixed class is killed by 5, which is a contradiction. So no such basis exists (`no_signed_basis_h1`, over any nonzero commutative ring in which 30 is a unit; the general statement is `prime_eq_zero_of_signed_basis`). The same holds for H₁: the dual of a basis permuted up to sign is permuted up to sign, and an integral basis stays a basis after 30 is inverted.
3. **Nothing in the paper asks for it.** A search of the blocks found no statement that ties one strand to one cycle. `bring-equivariant-braid-labellings` (a) conjectures that every A₅-equivariant map from the fundamental group to the braid group on at most 9 strands is trivial, which points the same way.

## What this leaves

- The rule could be saved only by adding a ninth strand for T(3,5) and by choosing cycles that break the symmetry. Both would be new assumptions made to match.
- Using only the number 8, without cycles, is a count and not a reason.
- The size of the Coulomb coefficient stays given by the ruling of 2026-11-22 and the genus hypothesis. It is not derived.

## Literature

Riera and Rodríguez (Pacific J. Math. 154, 1992) give the integral action of S₅ on H₁, which is in `RieraRodriguezHomologyAction`. That H₁ is twice a four-dimensional irreducible representation is checked there on generators and proved by characters in `HurwitzDartWalkAndChevalleyWeilA5`.
