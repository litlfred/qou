# Does exclusion give an odd–odd effect? (2026-12-26)

Issue #18350, beans `qou-o16c`, `qou-r6r0`, `qou-8d6i`. No measured value is used or compared. Continues `2026-12-26-unpaired-pair-from-main-term.md`.
Write `p = q⁻¹`, `d = q + p`.

**Verdict.** No odd–odd term is derived. The paper states exclusion for strands, not for nucleons, and the step to nucleons needs an action of ordinary
spin that is independent of isospin, which is missing. If exclusion for nucleons is granted, with levels of two states per kind, it leaves a choice of isospin only
in odd–odd nuclei with `N = Z`.

## Literature
Composite exclusion from constituents is standard (three odd generators make an odd element). The isospins in one level are the weight multiplicities of
`GL₂` in `Λⁿ(Kᴹ ⊗ K²)`, by skew Cauchy decomposition (Fulton and Harris 1991, cited in the paper at `eightfold-way/cauchy-decomposition`). I did not search
for more. In the corpus, `wigner-spin-isospin-singlet` has the case `M = 2`, `n = 4`.

## 1. What the paper supplies
* **Exclusion principle** (cited premise in `intro-named-choices`, former N36): a matter *strand* pair lies in the `−q⁻¹` channel. `fermi-pair-wedge` says that
  Fermi exchange on strand pairs is assumed.
* **Nucleons:** I found no statement that two nucleons exclude each other. The retired row N48 uses it all the same: it derives the cubic lattice from two
  nucleons "forced into the same fourth spin–isospin Pauli state". So that derivation rests on the step below.
* The search covered the paper, its Lean files, the audits and the rulings, by keyword. It was not a full reading.

## 2. From strands to nucleons
Lean: `QOU/Nuclear/NucleonExclusionIsospin.lean`, any algebra over a commutative ring.
* Two triples of strands, the first wholly before the second, exchange with the factor `−p⁹` (`triple_swap`). A state that is a sum of two such triples
  `x + y` has the square `(1 − p⁹) y x` (`sq_add_triples`).
* At `p = 1` it is zero (`sq_add_triples_one`): **exclusion passes from strands to such a composite at `q = 1`.** For `p⁹ ≠ 1` the square is a non-zero
  multiple of `y x`. So with this plain product, exclusion for nucleons does not follow at `q ≠ 1`. A braided form of the statement may repair that; I have not shown one.
* **Spin is needed first.** With strands in `W ⊗ V` alone, colour in the singlet is alternating, so isospin is symmetric and equal to 3/2, by the classical
  Cauchy decomposition. That is not a nucleon. An isospin 1/2 triple that obeys strand exclusion needs one more factor, such as ordinary spin. The paper says on the same page that antisymmetry of the three
  quarks and the colour singlet are inputs. No independent spin action follows from the operator (`2026-12-26-two-nucleon-hamiltonian-levels`, project note, section 4).

* **It has to be one factor per strand.** A factor carried by the whole particle, such as the second action found on the aether factor, is not touched when two strands are
  exchanged, so isospin stays symmetric and equal to 3/2. By argument, not Lean. The paper does use quark spin, as Dirac quark fields and as `V_spin`; it does not derive it. The weak-coupling thread needs
  the same statement for its `g_A`.

## 3. What exclusion would then leave
Assume exclusion for nucleons, levels with `M` states for each kind, spin independent of isospin, and the lowest levels filled.

| Statement | Theorem |
|---|---|
| With `a ≥ b` nucleons of the two kinds in one level, isospin `(a − b)/2` occurs exactly when `a ≤ M` | `mult_pos`, `mult_eq_zero` |
| So with `n` nucleons in the level, `2T` runs up to `min(n, 2M − n)`. It depends on `n`, not on `N` and `Z` apart | `range_iff` |
| If the last proton and the last neutron are in different levels, `T = \|N − Z\|/2` | `forced` |
| For `M = 2`, only `n = 2` has two isospins, 0 and 1 | `mult_two` |

`mult` is a difference of placement numbers. That it is the multiplicity of an isospin is the standard weight count and is not proved in the file.
The filling cost is a function of `N` plus a function of `Z`, so it gives the last proton and the last neutron nothing jointly.

**With the main term of the action,** for `M = 2`: isospin 1 minus isospin 0 is `c d (q − p)²` at every `A` (`inter_one_sub_zero`, in `MainTermUnpairedPair.lean`). If the lower
isospin is favoured, exclusion adds no odd–odd effect. If the higher is favoured, there is one at odd–odd `N = Z`, of size `|c| d (q − p)²`, and none for `N ≠ Z`.

**Which is favoured** depends on the clock momentum and on the level of the spinor strand. By the lowest orders in the two-nucleon levels note, for `q` near 1 and
without the matter term: with `L₂ − L₀`, isospin 1 lies lower on both levels. At unit momentum, on either side of `q = 1`, it lies lower on `ν₊` and higher on `ν₋`, so if the
lowest level is taken, isospin 1 is favoured there too. This is by reading those expansions, not by a Lean proof. The matter term can change it.

## 4. Missing statements
1. An action of ordinary spin independent of isospin. It is the source of `M = 2`, and without it a strand triple is not a nucleon.
2. A form of exclusion for composites at `q ≠ 1`.
3. The clock momentum, the level and the state norm of a nucleus (already on the list of the first-principles thread).
4. A lowest level to fill from.
