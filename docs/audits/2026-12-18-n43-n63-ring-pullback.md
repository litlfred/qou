

## Follow-on: N63 as "no invertible mass scale"; N43 literature pass

**N63, `QOU/StandardModel/N63NegativeCouplingUnit.lean`** (added on the owner's card tap 2026-12-19 01:26Z, verbatim "Add to PR 15666"; no register change) (sorry-free, axioms propext / Classical.choice / Quot.sound). Take a commutative graded
coupling ring with no zero divisors, in which every nonzero degree-0 coupling is a unit (dimensionless couplings are numbers).
* `units_of_opposite_degrees`: nonzero couplings a of degree d > 0 and b of degree −e < 0 are both units, because a^e b^d is a
  nonzero dimensionless coupling.
* `no_negative_of_nonunit`: if one nonzero positive-degree coupling (a mass) is not invertible, every negative-degree coupling is 0.
  With `cut_tfae_ring`, this means the cut holds.

So N63's finiteness premise is the same as **"no mass scale among the couplings is invertible"**. An inverse scale 1/M is exactly what
the cut forbids. This rephrases the premise. It is not a derivation.

**N43, literature pass on a q-deformed vector (ω-type) field.** Standard searches found no q-deformed σ–ω or Walecka model. Two related papers:
* Lisboa, Malheiro, de Castro, Alberto, Fiolhais, "Pseudospin symmetry and the relativistic harmonic oscillator", arXiv nucl-th/0310071
  (2003). This is the setting S, V and tensor U of PR 14181 P4, and it is already cited in docs/audits/2026-12-05-forward-only-spin-orbit-literature.md.
* Micu, M. and Stancu, Fl., "On a q-analogue of the spin-orbit coupling", arXiv nucl-th/0006081 (2000). It is not cited in qou.
  * It builds a q-scalar l·s in a q-deformed Schrödinger equation. Its operators R⁺R have the expectations q^{2l} and q^{−2l−2}, which are the same as the corpus monodromy eigenvalues.
  * Its l·s values are E_{l+1/2} = [2l]/[2]² · (q^{l+5/2}+q^{−l−5/2})/(q^{l+1/2}+q^{−l−1/2}) and E_{l−1/2} = −[2l+2]/[2]² · (q^{l−3/2}+q^{−l+3/2})/(q^{l+1/2}+q^{−l−1/2}).
  * Exact sympy check (l = 1..4; script kept in the project files, not in the repo): the splitting E₊ − E₋ divided by the monodromy splitting q^{2l} − q^{−2l−2} depends on l.
    So the Micu–Stancu operator is not the corpus monodromy rescaled by an l-independent weight, and it gives no route to the 1/2.
  * It is a candidate for ingest as prior art for the q-analogue of l·s.
