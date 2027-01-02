# Does an exchange of strands give the gyrator that separates a deuteron from two neutrons? (2027-01-02)

Bean qou-6ldx. Continues [strands as conductors](2027-01-02-strands-as-conductors.md). Research only: no page changes, no
measured value is used.

Status words: **Lean** = proved in `QOU/Nuclear/ExchangeGyrator.lean`; **exact** = symbolic computation in `q`; **by hand** = a short
argument here. `QOU/Nuclear/BondsCountPairs.lean` holds the counting of section 5.

## Answer

1. **Yes, a crossing gives the gyrator, and only between a proton and a neutron** (Lean). Let `σ` be the crossing of two strands
   with two isospin states, and `R` the crossing followed by the exchange of the two places. Then `R` minus the same operator
   seen from the other side is the gyrator of strength exactly `q − q⁻¹` on the two unlike states, and zero on two
   neutrons and on two protons. This is the strength that the port matrices of the paper assume.
2. **It survives the step from quarks to nucleons** (Lean). Take each nucleon as a pair of isospin zero and one more strand. The
   nine crossings of one nucleon with another are then `q⁴` times one crossing of the two single strands.
3. **But it is weak evidence for binding.** The gyrator has the value zero in every real state (Lean). It has no real energy; it shows in
   the determinant, `1 + (q − q⁻¹)²` against `1`. It vanishes at `q = 1`. And it does not keep the isospin (Lean), so its gain belongs
   to proton and neutron together, not to the deuteron.
4. **The bond `q − σ` between whole nucleons does the job better** (values: Lean; symmetry and isospin: by hand). It is `q + q⁻¹` on the pair of nucleons of isospin
   zero and zero on all three states of isospin one. If this bond lowers the energy, it can bind the deuteron, and it gives two neutrons nothing. It is
   symmetric and keeps the isospin. No gyrator is needed.
5. **On quarks, one rule for all bonds gives two neutrons no gain and binds the deuteron** (upper bound: Lean, given a published
   theorem; reached: by hand). Take `q = 1`. Let every
   pair of strands, inside a nucleon or between two, have at most one bond, with one cost `k` and one strength `g`, and let `g < k < 2g`. Then `Z` protons and `N` neutrons
   are bound by exactly `min(Z, N)·(2g − k)`.
6. **The same rule fails from tritium on.** Tritium is then bound as the deuteron, and helium-4 as two deuterons. For `k < g` the bonds do not
   saturate. So this one rule, with isospin alone, cannot be all that holds a nucleus together.

## 1. What the paper has

| Where | What |
|---|---|
| `prop:kirchhoff-tellegen-ckm-light-binding` (volume of open problems) | determinants of port matrices `1 + L + G` with one port for each nucleon; the gyrator is put in by hand |
| `rem:kirchhoff-tellegen-port-reduction-reading` | the operator on the `3A` strands is not defined; it cannot be symmetric |
| `prop:suq2-kirchhoff-gyrator-right-hand-rule`, item 3 | a gyrator of strength `(1 + q⁻¹)/2` as the skew part of the cap. It acts on the two ends of one cap, not on two nucleons |
| `prop:rank-two-fibre-jimbo-braiding` | the crossing used here |

Literature: that `R₁₂ − R₂₁` starts with the skew part of the classical r-matrix is standard for quantum groups. One short search found
no use of it as a gyrator between nucleons; that is not a claim of novelty.

## 2. The gyrator

With labels `0, 1` and `h = q − q⁻¹`, the crossing is `q` on like labels, and sends `(x₀₁, x₁₀)` to `(h x₀₁ + x₁₀, x₀₁)`. So `R` sends it to
`(x₀₁, h x₀₁ + x₁₀)`, and seen from the other side it gives `(x₀₁ + h x₁₀, x₁₀)`. The difference is `(−h x₁₀, h x₀₁)`. On like labels
both give `q`, and the difference is zero. The reason is that the part of the crossing that is not reciprocal moves one unit of isospin from one strand to the
other, and two neutrons have none to move.

One plus the difference has determinant `1 + h²` on the unlike states (Lean) and `1` on like states.

## 3. What would make the port-reduction reading provable

The reading lacks an operator on the `3A` strands. Here is one for the gyrator part:

> Order the nucleons. For `x < y` let `R_xy` be `q⁻⁴` times the nine crossings of nucleon `x` with nucleon `y`, followed by the exchange of the
> two places, and `R_yx` the same seen from the other side. Put `T = 1 + Σ_{x<y} (R_xy − R_yx)`.

On nucleons that are each a pair of isospin zero with one more strand, `T` acts on the single strands only. With one proton
among `A` nucleons the states are labelled by the nucleon that is the proton. So there is one port for each nucleon, and `T` is `1 + G` with
`±h` between every two ports. This is a statement with a proof: Lean for two nucleons, by hand for more, since each term acts on
two nucleons.

| Nucleons, protons | States | Determinant of `T` (exact) | Port matrix of the paper, gyrator part |
|---|---|---|---|
| 2, 0 or 2 | 1 | `1` | two ports; the paper's determinant comes from `L` alone and is less than `1` |
| 2, 1 | 2 | `1 + h²` | the same |
| 3, 1 or 2 | 3 | `1 + 3h²` | same determinant, different signs: the paper's triangle is cyclic, `T` is not, so the two differ once `L` is added |
| 4, 1 | 4 | `1 + 6h² + h⁴` | the same with strengths `±h` and the signs of `T`; other signs can give `9h⁴` |
| 4, 2 (helium-4) | 6 | `1 + 12h² + 16h⁴` | **different:** the paper uses four ports |

What this does not give:

- **The symmetric part `L`.** Two neutrons have one state here and two ports in the paper. So the loss for two neutrons does not come out.
  They gain nothing, and any cost of crossings leaves them unbound.
- **The cyclic signs on the triangle.** The paper's determinant with `L` uses them.
- **The factors `√2` and `√3`** on the triangle and the tetrahedron.
- **Helium-4 with four ports.** The states with two protons are six.
- **A reason to use this difference and its determinant.** It compares two orders of the nucleons. No page says that nature does.

So the reading splits into a part that is now a statement, for one proton or one neutron (for three nucleons, its determinant only), and a
part that this operator does not give. Another operator could still give the rest.

## 4. Why the isospin decides against it

An operator on the two single strands that commutes with `U_q(sl₂)` is `a + bσ` when `q + q⁻¹` is not a zero divisor
(`prop:rank-two-fibre-jimbo-braiding`, item 2). It is symmetric in this basis, so it has no gyrator
part. It has one value on all three states of isospin one, so it treats two neutrons like a proton and a neutron of isospin one. It can still
separate the deuteron, which has isospin zero: `q − σ` is `q + q⁻¹` there and zero on the other three.

The gyrator breaks this symmetry. It sends the pair of isospin zero out of itself whenever `(q − q⁻¹)(q² + 1) ≠ 0`. So it cannot say that the
deuteron is bound and the proton–neutron state of isospin one is not.

## 5. One rule for all bonds

In [what pays for a nuclear bond](2027-01-02-what-pays-for-a-bond.md) two neutrons bind because the strands inside a nucleon have no bond. That
treats the inside and the outside of a nucleon differently, without a reason. Drop the difference: at `q = 1`, every pair of strands may have one
bond, which costs `k` and gains `g` times the value of `e = 1 − P`.

**Bound.** Let `m` pairs have a bond, and let `p` strands have the rarer isospin state. The sum of the `e` is at most `2m`, and at most `m + p`. The second
bound was conjectured by Apte, Parekh and Sud (arXiv:2506.03441) and is Theorem 1.2 of Bakshi, Basu, Kothari and Li, *Sharp bounds on the
eigenvalues of Kikuchi graphs and applications to Quantum Max Cut* (arXiv:2605.14994; introduction read, proof not checked here). It was also tested here on
all graphs with up to five vertices and a sample with six and seven (numeric).

If `g ≤ k ≤ 2g`, the energy is at least `−p(2g − k)` (Lean, `energy_ge`), and `p` separate pairs of isospin zero reach it.

**Count.** A proton has two strands of one state and one of the other, a neutron the reverse. So `Z` protons and `N` neutrons have
`p = Z + N + min(Z, N)` (Lean, `rare_strands`). One nucleon alone has `p = 1`: one pair inside. The gain of the nucleus against
separate nucleons is `min(Z, N)·(2g − k)`.

| Nucleus | Gain, in units of `2g − k` | |
|---|---|---|
| Two neutrons, two protons | 0 | unbound once anything else costs |
| Deuteron | 1 | bound |
| Tritium, helium-3 | 1 | no more than the deuteron: the third nucleon is not held |
| Helium-4 | 2 | no more than two deuterons |

So for `g < k < 2g` the rule does separate the deuteron from two neutrons, and it does so by counting pairs of a proton and a neutron. It gives nothing for
bringing such pairs together.

**Below that window, `k < g`,** a strand gains from several bonds at once. For equal numbers of the two states, a bond between every strand of one
half and every strand of the other has value `m + p` with `m = p²` (by hand). The energy is then `−(g − k)p² − gp`, which grows with the square of the number of nucleons
(Lean, `no_saturation`: more bonds lower the energy when the value is `m + p`). Real nuclei are not of that kind, which is a known fact and not derived
here, and [the limit of three bonds for each nucleon](2027-01-02-neutral-bonds-from-least-action.md) is lost.

**If the bonds inside a nucleon cost nothing** and only bonds between nucleons cost `k`, with the same `g`, two neutrons are unbound for `k` above about `1.1215 g`, and
the deuteron is bound for `k < 2g` (numeric, all sets of bonds). The deuteron is by hand:
one bond between the single strands has the value 2 and breaks no inner pair, and no bond is worth more than 2. A local search for tritium at five values of `k` found
nothing below the deuteron; it is not a proof.

**What is not in this.** Space, spin and colour. The rule uses isospin alone, so no exclusion principle acts on the strands.

## 6. What is next

| Question | Status |
|---|---|
| Why are two neutrons unbound and the deuteron bound? | one bond rule for all strands gives it, with `g < k < 2g` as premise |
| Is a gyrator needed for that? | no |
| Why does helium-4 gain more than two deuterons? | open: not under this rule with `g < k < 2g`. That it does gain more is a known fact, not derived here |

**A candidate for the missing premise:** a gain that does not use up strands when nucleons already paired come together. Spin is the first place to look: with
spin and isospin together a strand has four states, and an invariant of the full SU(4) needs four strands, not two.
