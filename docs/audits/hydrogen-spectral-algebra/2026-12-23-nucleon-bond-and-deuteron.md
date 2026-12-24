# The V³ bond between the actual nucleons, and what the deuteron row assumes (2026-12-23)

Second note of the thread "Close mass, binding and spectra gaps". Beans `qou-rf43`, `qou-9i35`,
`qou-w7yt`. Lean only; no paper text, number or status changes. No measured value enters a proof.

## Literature and corpus

Ocneanu trace: Jones, Ann. Math. 126 (1987). Conway skein: Conway 1970; Kauffman 1983. These are cited
from memory and were not re-read. Corpus: `VertexPowerChainSign.lean`, `DressedVertexSign.lean`,
`LightNucleiGGChainSign.lean`, `DeuteronConwaySkeinJet.lean`,
`computations/probes/gg_deuteron_bond/results.md`, `2026-12-07-deuteron-skein-vs-producers.md`.

## 1. The bond between two nucleon words (`QOU/MassTheory/NucleonVertexBond.lean`)

Let `V = g_n g_{n+1}⁻¹`, `h = q − q⁻¹`, `D = 1 + hz − z²`, and let the right block reduce to
`b₀ + b₁ g_{n+1}`. For any Markov trace on a tower with the quadratic and braid relations, over a
commutative ring:

* `tr(aVB) − tr(aB) = −D tr(a) b₀`
* `tr(aV²B) − tr(aB) = −D tr(a) (b₀(1 − h²) + b₁h)`
* `tr(aV³B) − tr(aB) = +D h³ tr(a) (b₁ − b₀h)`

In convention D and for every `h > 0`, the three brackets are positive for the production proton word and
for the production neutron word.

| Consequence | Lean |
|---|---|
| Chain three-body term negative for powers 1, 2 on both bonds, and for 3 on both | `chain_one_two_neg`, `chain_three_three_neg` |
| Positive when one bond has power 3 and the other 1 or 2 | `chain_mixed_three_pos` |
| A proton and a neutron joined by `V³` have a larger trace than the free pair, in both orders | `deuteron_three_gt_free` |

The last line proves in Lean, from the trace axioms, the step that `LightNucleiGGChainSign.lean` took from
an exact computer algebra run. By the ruled law `B = U log(tr free / tr bound)`, `U > 0`, the
production proton and neutron joined by `V³` do not bind. The small positive value recorded for
`conj:ruled-trace-deuteron-bond` belongs to a cell where both nucleons are the same bare word. The conjecture
is not changed here; narrowing or retiring it is the owner's decision.

Correction to round 1: `DressedVertexSign.lean` covers `h² ≥ 1`. At the paper's parameter `h² < 1`, so
the file above is the one that applies.

## 2. The counit-skein row (`QOU/MassTheory/DeuteronConnectedChannel.lean`)

For a functional `f` linear in the channel word, `f(σ³) = h f(1) + (1 + h²) f(σ)`. With `f(σ) = 1` and `h` not a zero
divisor, the row's factor `1 + h²` holds if and only if `f(1) = 0` (`free_iff`). So, once the energy scale and
the word `σ³` are given, the row assumes exactly one thing: the binding is read linearly and the unbound
pair reads zero. This is not derived. The ruled logarithmic law is not linear, so it does not supply it.
The same reading fails at A = 5 and 6 (`2026-12-05-a3-connected-channel.md`).

## 3. Mass, second look

No further provable step was found among the beans read (`qou-w9n2`, `qou-zau7`, `qou-mlun`). In the proton identity
the constant 12 is Selected and the normaliser `q⁻³` is asserted. "Mass is the modulus of the
trace" is already a theorem under five named hypotheses. What is left there is a choice of premise, not
a missing proof.

## 4. Update to the open-input table of the first note

Reported by the thread "Derive the beta decay inputs" (its Lean files were not re-checked here):

* `qou-78fk`: the equal split over the electron word's three crossings is derived; `ħ_q` and the unit `m_e` stay choices.
* `qou-tr27`: the generator-volume ratio is refuted as the ³H → ³He matrix element for every `q > 1`; its cancellation part stands.
* `qou-nkm8`: the lattice step follows from the named choice N47, and the step now in use contradicts it.

Reported by the thread "Derive the Coulomb potential and α" (its Lean files were not re-checked here):

* The potential of a unit charge at rest on the star lattice is `1/(4πr) + O(r⁻³)`. Assumed: a massless field with
  nearest-neighbour quadratic energy, a linearly coupled charge, and a rest direction along the lattice.
* `qou-okca`: the size `κ = αħc` is still not derived.
* `qou-rgiz`: the per-loop measure `1/(8π)` needs a source of `π` outside `ℚ(δ)`.

Reported by the thread "Derive the remaining Lamb shift inputs" (its Lean files were not re-checked here):

* Proved: two polarisations from a massless gauge field; the 1s Bethe logarithm as an exact series, without completeness;
  the integrals behind 5/6 and −1/5 (the dispersion relation behind −1/5 is cited); the cancellation of the cutoff and the photon mass.
* The slope constant −3/8 is now derived from the 1949 second-order sum (PR 18349). Not formalised: joining the low- and
  high-energy sums. Excited states are not covered.

Reported by the thread on the neutron–proton mass difference (its Lean file was not re-checked here): the difference is not
derived. Any functional cyclic on the algebra of `σ₀, σ₁` changes on `V³` only at order `h⁴`, so the trace cannot supply
the missing second-order term.

Reported by the thread "Derive the alpha decay barrier radius" (its Lean files were not re-checked here): the barrier radius does
not follow from charge, mass and decay energy; one calibrated length is needed. Correction to the first note: with electron
binding restored, ²²²Rn and ²²⁶Ra no longer miss (−0.03 dex); only ²³⁸U does (+0.10 dex).
That miss is explained there under stated model assumptions; the preformation factor is not derived (`qou-o6v0`).

Reported by the weak couplings thread (not re-checked here): the scorecard table compares `g_A` with the photon-free lattice value
(−0.67 %), while the −1.64 % in ACCURACY.md §5.1 is the physical comparison. PR 18368 makes the table state the
photon-free comparison for `g_A` and `V_ud`. Why quark mixing is a Cayley rotation stays assumed.

Reported by the asymmetry and pairing thread (not re-checked here): with one nucleon on every site, hopping and pair scattering
between sites vanish on the allowed states, so the kinetic symmetry energy and the pairing strength are zero in the bond network as it stands.

Reported by the thread "Prove volume additivity over blocks" (its Lean files were not re-checked here): additivity across one
connecting crossing is proved for the simplicial volume of closed braids, which is all the branch-mean law needs. Still cited:
that this volume of a hyperbolic block is `Vol/v₃`, and Artin's description of the link group.
