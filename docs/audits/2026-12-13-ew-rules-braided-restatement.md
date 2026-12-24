# Electroweak rules restated in braided monoidal terms (2026-12-13)

Thread "Settle weak carrier and EM exponent", bean qou-odi6. The owner asked: "can we start this principle in braided monoidal? in terms of strands and q-cabling?", then "do all."

## Literature

- Joyal–Street, *Braided tensor categories* (1993): the full twist and the reversed braiding.
- Reshetikhin–Turaev / Turaev, *Quantum invariants* (1994): ribbon twist, cabling, twist eigenvalues on channels.
- Jimbo (1986): the Cartan factor of the gl(n) R-matrix.
- Seifert's algorithm: for a positive braid closure, `2g = c - n - μ + 2`.
- Corpus: `HeckeTemperleyLieb/BraidedStrandAction.lean` (strand permutation in any braided category, PR #11237).

## Results

All Lean is sorry-free and was checked with lean-direct, `-DautoImplicit=false`.

| Rule | Braided form | Lean | Status |
|---|---|---|---|
| Carrier selection | A carrier is `(β≫β)^f`, the (2,2f) q-cable of the unknot. Its cost is `f - 1`, the full twists past the Hopf link. Distinct carriers means distinct twist eigenvalues `q^{2f}`, which needs `q` to have infinite order. The ILP optimum under the capacity 6 is `f ∈ {2,3,4}`. | `BraidedCarrierSelection.lean` | same premise as the genus ILP |
| Two-component rule (N12) | The full twist is a pure braid, so every carrier closes to two components, and odd powers of `σ` close to knots. | `BraidedRestatements.fullTwist_perm_pure`, `carrier_two_components`, `odd_power_connected` | **automatic** for full-twist powers |
| EM exponent | The Cartan exponent `2(x,y)` of the double braiding splits along the charge line. The charge-line piece is `q^{2aQ₁Q₂}` with `a = 1/(Q,Q)`. | `monodromy_split` | restates the ruled trace form; it gives no new constraint |
| W/Z mass ordering | For `1 < q`, `q^{2f}` increases strictly with framing. If the mass increases with the twist eigenvalue and the charged boson is the lighter one, the charged slot has framing 2. | `twist_eigenvalue_strictMono`, `charged_framing_forced` | premise: mass increases with twist eigenvalue |
| Sector / spin involution | Mirroring the braiding inverts the full twist (`f ↦ -f`). No carrier with `f ≠ 0` is mirror-fixed when `q` has infinite order. So a bar-even (`A₊`) carrier must be a symmetrised pair `t^f + t^{-f}`, and which framing is symmetrised is not fixed by the braiding. | `fullTwist_mirror_inv`, `mirror_fixes_no_carrier` | **negative, scope (b)**: the braided structure alone cannot select the singlet, by the invariant `q^{4f} ≠ 1` |

## What changed in the open list

- **N12's two-component rule** is now a consequence of the carriers being full-twist powers. It is no longer a separate condition.
- **The sector assignment** stays a named choice. The braided restatement shows why: chirality, i.e. mirror-oddness, holds for every carrier. The singlet `H` has to come from symmetrising one carrier, and nothing in the braiding says which one.

## Addendum: the W/Z mass map read through the vacuum loop

`QOU/StandardModel/WZMassFromLoop.lean` (sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound`) uses the chiral-root picture of `q` (`rem:q-chiral-root-of-vacuum-loop`, `T2ChiralLoopRoot`).

- `twoP_neg`, `twoP_mirror`: the mass polynomial `2P_m(h)` is even in `h = q - q⁻¹`, so both roots of `t² + d t + 1` give the same masses.
- `h_sq_of_loop`, `twoP_of_loop`: `h² = d² - 4`, so `2P_m = Σ C(m+j, 2j)(d² - 4)^j` is a polynomial in the loop value `d` alone.
- `charged_slot_forced_either_root`: the step `2P_m < 2P_{m+1}` holds at both roots whenever `d² ≠ 4`.

What this changes. The W/Z premise in the table above reads "mass increases with the twist eigenvalue". That reading depends on the chirality: for the mirror root `q^{2f}` decreases in `f`. The mass map itself does not depend on it. So the premise is restated as "the physical mass is the block's map `2P_m`, a polynomial in the loop value `d`". It needs no choice of root and no `1 < q`, only `d² ≠ 4`. At the branch points `d = ±2` (`q = ±1`), `h = 0` and the two vector masses coincide, so the slot is not decided there. This is the same branch point as `prop:loop-parameter-lift`.

What it does not change. The sector assignment stays a named choice. The mirror-even part of a carrier's twist, `q^{2f} + q^{-2f}`, is also a polynomial in `d`, for every `f`, so the loop value alone does not single out the singlet.
