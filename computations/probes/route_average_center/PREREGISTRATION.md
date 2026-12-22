# Preregistration: derive the route average and its lift (bean qou-h1e0, cell route)

Written 2026-12-19 before any code in this directory ran. Owner 15:20Z: "close all derivation gaps";
coordinator assigned the qou-h1e0 cell route. Prior: `docs/audits/2026-12-13-strong-deficit-cluster-term-and-first-cycles.md`
§route average: c̄ = (1/6)Σ_{w∈S₃} β_w c β_w⁻¹ with a positive (T_w) or negative (T_w⁻¹) lift, "a Reading,
not derived, not preregistered"; ⁴He 25.37 / 24.73 MeV, ⁶Li 30.11 / 30.04 MeV; the lift moves ⁴He by 2 %.

## Literature (first)
* At q = 1 the average over conjugation by a finite group G of an element of C[G] is the conditional
  expectation onto the centre Z(C[G]): c ↦ Σ_λ (χ_λ(c)/d_λ) p_λ (Serre, *Linear representations*, §2.6;
  any text on class functions).
* For a finite-dimensional semisimple algebra the conditional expectation onto the centre that preserves
  every irreducible character is unique: E_Z(c) = Σ_λ (χ_λ(c)/d_λ) p_λ (Goodman–de la Harpe–Jones,
  *Coxeter graphs and towers of algebras*, ch. 2; Jones–Sunder, *Introduction to subfactors*, ch. 1).
* The cells are words in TL₃(δ = [2]) on V^{⊗3} = V_{3/2} ⊕ 2·V_{1/2}; the cell algebra's image is
  ℂ ⊕ M₂(ℂ), centre spanned by the Jones–Wenzl p₃ and 1 − p₃ (Wenzl 1987).
* Not held in the library under this name: a q-deformed group average over permutation braids; the two
  lifts T_w, T_w⁻¹ are the corpus's own.

## Claim to test
The route average is the q = 1 shadow of E_Z, the unique character-preserving conditional expectation onto
the centre of the cell algebra. E_Z needs no lift and no choice at any q:
E_Z(c) = (Tr(c p₃)/4)·p₃ + (Tr(c(1 − p₃))/4)·(1 − p₃) on V^{⊗3} (multiplicities: dim V_{3/2} = 4,
dim V_{1/2} ⊗ ℂ² = 4).

## Tests
* C1 (q = 1): the flat average of either lift equals E_Z(c) for the p and n cells, entrywise to the
  working precision (60 digits).
* C2 (q₀): E_Z cells in the same ⁴He K₄ ppnn and ⁶Li prism pppnnn traces as `route_average.py`, uniform and
  primary labelling; L (bonds) and B = L·E₀ ln[2]_q.
* C3 (q₀): whether E_Z equals either lift's flat average (expected: no, the lifts are not centre-valued).

## Predictions fixed now
* P1: C1 holds (the identification at q = 1 is exact).
* P2: the E_Z values of L lie between the negative-lift and positive-lift values for both nuclei.
* P3: both nuclei stay below AME (no closure); E_Z is reported whatever it gives.
* Not allowed afterwards: a third lift, a weight on the centre blocks, or picking among arms by closeness
  to AME. If P1 fails, the identification is dropped and E_Z is reported only as a further Reading.

## Verdict
P1 holding makes the lift-free average a derived object (the centre expectation) rather than a Reading,
with a Lean statement of the TL₃ centre projection. The binding reading B = L·E₀ ln[2]_q stays as before.
Nothing wired.
