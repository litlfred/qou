# Why the bond network lacks half the asymmetry and all of the pairing (2026-12-23)

Beans `qou-o16c`, `qou-r6r0`, `qou-nvoq`. No number in the model changes, nothing is wired, and no measured
value enters a proof. No numerical probe was run.

## Result

The bond network puts one nucleon on every site. With that premise:

1. **The kinetic half of the symmetry energy is zero, exactly.** Any hop between two different sites changes how many
   nucleons a site holds, so it has no component between states with fixed occupation. The size of the hop does not matter.
2. **The pairing strength G is zero, exactly,** for the same reason: scattering a pair from one site to another changes the
   occupation by two.
3. **What survives is exchange.** Going out and back between two sites gives `N_x − K_xy`, where `K_xy` swaps the
   spin-isospin labels. This is what the hop leaves behind at second order; higher orders give longer exchanges.
4. **Exchange gives asymmetry and pairing together, at a fixed ratio.** If it is averaged over the network with
   strength κ per pair, the energy for `N ≥ Z` is `κ/8 · (D² + 8D + 6(ε + η))` plus a function of `A`, with
   `D = N − Z` and `ε, η` the parities of `N` and `Z`. So the odd-nucleon step is 6 times the coefficient of `D²`, and the
   term linear in `D` is 8 times it. With a bounded number of contacts per site, κ falls as `1/A`. For `N = Z` odd
   the last bracket is 20, not 12.
5. **Filled levels give the other piece with the right sign, for any levels.** Moving nucleons from one species to the other
   never lowers the energy when the levels do not decrease, and the odd-even difference is one level step at even
   centres and 0 at odd centres. No density or equal spacing is needed for the sign. They are needed for the size.
6. **The sign of `Δ_λ` is not a pairing term** (`qou-nvoq`). For `N > Z`, `(−1)^{n(λ)}` of the spin-isospin diagram does not
   depend on the parities of `N` and `Z`; for the conjugate diagram it flips between `N = 2a + 1` and `N = 2a + 3`.

So a kinetic term and a pairing strength cannot be derived from the present premises. This does not exclude a different
weight for like and unlike bonds, or a staggering that comes from one fixed placement of the protons; those belong to the
bond-weight work. The premise that has to be added is that
nucleons spread over several sites. It has two parts: the size of the hop, which carries the length `d` of the network, and
the cost `U` of two nucleons on one site. With `U` infinite the network is packed and even the exchange vanishes.

## Lean (new, 0 sorry, standard axioms, any commutative ring)

| File in `QOU/Nuclear/` | Statements |
|---|---|
| `PackedNetworkNoTransfer.lean` | `compression_eq_zero`, `CAR.hop_compression` (1), `CAR.pairTransfer_compression` (2, up to a factor 2), `CAR.hop_mul_hop` and `CAR.exch_apply` (3), `packedPair_spec` (the hypotheses are met by a non-zero projection) |
| `../../MathlibExt/CanonicalAnticommutation.lean` | `CAR.bilinear`, `ExteriorAlgebra.fockCAR`: the anticommutation relations and their exterior-algebra model |
| `ExchangeAsymmetryPairingRatio.lean` | `content_eight`, `pairing_step`, `odd_odd_symmetric` (4), `contacts_average` (the `1/A`), `sign_ignores_parity`, `conjugate_sign_alternates` (6) |
| `LevelFillingAnySpectrum.lean` | `sym_eq_sum`, `sym_nonneg` (needs an ordered ring), `filter_even`, `filter_odd` (5), `no_parity_of_poly` (a polynomial in `Z` has no odd-even term) |

Not in Lean: that the pair exchange acts as the content sum (Frobenius; Jucys and Murphy), that the lowest state lies in
the diagram used in (4), and that averaging over the network describes the ground state. The average is exact when every
pair of sites is in contact; on the real contact graph it only bounds the lowest energy of each symmetry type from above.

## What this says about the scorecard rows

The rows that carry a kinetic term `ε_F/3` and a pairing gap take both from outside the network: they are added
premises, not consequences of it. The production rows already add them, which is why their β⁻ error is lower than
that of the bare network. Closing the gap now means deriving the hop and `U`, and through them `d`.

Comparison only, not used in any proof: the odd-even gap was measured to fall as about `A^(−0.22)`
(`2026-12-04-ladder-spacing-and-pairing-shape.md`), and exchange gives `A^(−1)`. So exchange cannot be the
whole pairing term in heavy nuclei.

## Literature

- Satuła, Dean, Gary, Mizutori, Nazarewicz, *On the origin of the Wigner energy* (nucl-th/9702054): the SU(4) term
  `T(T + 4)`, which is `D² + 8D` above; they report that SU(4) is badly broken in the data, which follow `T(T + 1)`.
- arXiv 1606.08838 (review of the nuclear symmetry energy): the free Fermi gas gives a third of the Fermi energy,
  about 12 MeV, and the interacting value is more than twice that. This is the same split as here: the network has the
  interaction part, and the kinetic part is missing.
- Exchange from second-order hopping at one particle per site is the standard SU(4) Hubbard argument
  (cond-mat/9807291; found by search, not re-read). Wigner 1937 is cited from memory.

Corpus: `PauliLadderSymmetry` and `PauliKineticSymmetryShape` treat equal spacing; `QuasiSpinSeniorityStaggering`
proves the gap `GΩ/2` for a given `G`; `IsospinExchangePairCount` counts isospin exchange. The fixed ratio in (4), the
vanishing in (1) and (2), and (3) were not found in the corpus.
