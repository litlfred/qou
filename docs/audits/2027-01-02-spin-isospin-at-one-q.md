# The spin and isospin bond: inside the q-ILP, and at one and the same q? (2027-01-02)

Bean qou-6ldx. Continues [spin with isospin](2027-01-02-spin-isospin-bond.md). Research only: no page changes. No measured value is used.

Status words: **Lean** = proved in `QOU/Nuclear/OppositeCrossings.lean` or the file named; **exact** = symbolic or rational computation; **numeric** = evaluated at
`q = 1.02, 1.05, 1.11, 1.2, 1.3, 1.5, 1.7, 2, 2.5` only; **by hand** = a short argument here; **choice** = a premise, not derived.

## Answer

1. **The two-swap exchanges of the q-ILP do not give this bond** (exact, at `q = 1`). On two nucleons they have the same value for the deuteron kind and for two neutrons, so the ratio is
   `s = 1`. For the nucleon that is symmetric in spin and isospin, no combination of "no exchange" and "two swaps" is
   zero on both remaining kinds of pairs. For a nucleon made of a pair and one more strand, four of the 18 two-swap exchanges do give the form of the bond, with `s = 1`. In neither case is `s < 1`. So the bond
   that separates the deuteron from two neutrons is not inside the q-ILP at `q = 1`.
2. **At `q = 1` no exchange can separate the two kinds.** There the sign of a crossing is not seen, and spin and isospin are treated alike. The difference is an effect of `q ≠ 1`.
3. **The opposite signs have a possible reason** (the algebra is Lean; its use is a choice). With spins and isospins crossing in opposite ways, there is a nucleon that its own strand crossings leave unchanged. With equal
   signs there is none, unless `q² = 1`. This is for spin one half and isospin one half.
4. **At one and the same `q`, up to four nucleons, the picture holds,** with a range of costs, for the values of `q > 1` that were tried. Two neutrons gain nothing, tritium gains more than the deuteron, and helium-4 more than two deuterons. Helium-4 in spin 0 gains
   exactly twice as much as tritium in spin one half when all pairs are bonded. The range for tritium exists for every `q > 1` with two bonds between neighbours only (by hand from an exact computation).
5. **The earlier upper limit `q² < 3` was an effect of mixing.** It came from putting `s = q⁻²` into values at `q = 1`. It is withdrawn.
6. **At `q = 1` itself the range is empty.** So the statements of the earlier note at `q = 1` need `s < 1` put in by hand.
7. **Saturation is not shown at `q ≠ 1`.**

## 1. Two swaps

Take the nucleon that is symmetric in the spin and isospin of its three strands, as its colour is antisymmetric. Let two nucleons exchange strands with all their labels. The table gives
the mean value of the exchange in spin and isospin. Colour multiplies one and two swaps by `1/3` and three swaps by `1` (exact).

| Exchange | spin 1, isospin 0 | spin 0, isospin 1 | spin 1, isospin 1 | spin 0, isospin 0 |
|---|---|---|---|---|
| two swaps, each of the 18 | `1/27` | `1/27` | `31/81` | `7/9` |
| three swaps (whole nucleons) | `−1` | `−1` | `1` | `1` |

- **The first two columns agree for every exchange** at `q = 1`: the nucleon is unchanged when spin and isospin are interchanged, and so is the exchange.
- **The last two columns differ for two swaps.** The bond must be zero on both, so it is not `a + b·(two swaps)`. By continuity this stays so for `q` near 1.
- These are mean values in the state of two nucleons. Two swaps also lead out of that state, into nucleons that are excited. That part is not counted.
- **Another nucleon.** If each nucleon is a pair of spin 0 and isospin 0 with one more strand, then of the 18 two-swap exchanges four give `−1/4, −1/4, 1/4, 1/4`, twelve give
  `1/16` on all four kinds, and two give `1` on all four. So the form depends on the nucleon. But `s = 1` in every case.

The q-ILP leaves spin out. To contain this bond it would need spin, and a crossing that acts on spins and isospins in opposite ways. It would also have to allow the exchange of whole nucleons, which fails
positivity at `q = 1`. This note does not propose that change.

## 2. Why opposite signs

Three strands with two states each have total spin one half in two ways, and the same for isospin. Together there are four ways. Ask for a state that each crossing of
neighbouring strands leaves unchanged.

| Spins and isospins cross | State unchanged by both crossings | |
|---|---|---|
| in opposite ways | exactly one, up to a factor | exists: Lean, `nucleon_fixed`; only one: exact |
| in the same way | none, unless `q² = 1` | Lean, `same_not_fixed` |
| in the same way | one that changes sign at each crossing | Lean, `same_minus` |

At `q = 1` the first is the nucleon that is symmetric in spin and isospin. The last is the antisymmetric one. A nucleon with antisymmetric colour needs the first. So if the crossings inside a nucleon are to do nothing to its
spin and isospin at `q ≠ 1`, the two must cross in opposite ways. That they are to do nothing is a **choice**. That
whole nucleons then cross with the same opposite signs as their strands is a further step, which is assumed here, and colour was not computed at `q ≠ 1`. Which of the two takes the positive sign is also a choice. It decides whether the deuteron or two neutrons
are the stronger pair.

**The paper already uses this nucleon.** `weak-axial-cabibbo-cayley` takes spin and isospin with opposite crossings, and its Lean file `QOU/StandardModel/NucleonCovariantAxial` proves that the nucleon is fixed and is the only such state (`mirror_fixed_one`, `mirror_fixed_two`, `mirror_fixed_unique`). So `nucleon_fixed` is not new. What this note adds is
`same_not_fixed`, and the use for a bond between nucleons.

## 3. Three and four nucleons at the same q

Let `T = σ τ⁻¹` be the crossing of two neighbouring nucleons and `b = 1 − T`. Write `w = q² + q⁻²`. A bond between nucleons that are not neighbours has to pass the ones between, for example
`b₁₃ = T₂ b₁₂ T₂⁻¹`. One can pass in front or behind. Only neighbour bonds are free of this choice. 

The table is for three nucleons of spin one half and isospin one half, and four of spin 0 and isospin 0. Other spins can be stronger at larger `q`: with two bonds, three nucleons of spin 3/2 reach `1 + q + q²`, which is more than the
value in the table when `q > (1 + √5)/2`. *Symmetric* means real symmetric in an orthonormal basis in which `σ` and `τ` are symmetric, for real `q > 0`.

| State | Bonds | Largest value | How known |
|---|---|---|---|
| Deuteron | 1 | `1 + q²` | Lean, `SpinIsospinBond` |
| Two neutrons | 1 | `1 + q⁻²` | Lean, `SpinIsospinBond` |
| Tritium, neighbours only | 2 | the larger root of `x² − (w + 3)x + 4 = 0` | exact |
| Tritium, one way of passing | 3 | `2(1 + q² + q⁻²)` | exact; the operator is not symmetric, and two of its values are not real |
| Tritium, mean of the two ways | 3 | the larger root of `2x² − (w² + 3w + 8)x + 6w² + 12 = 0` | exact; symmetric |
| Helium-4, all six bonds | 6 | exactly twice the line above | passing one way: by hand, below; mean of the two ways: numeric |

**Helium-4.** On four nucleons with spin 0 and isospin 0 the crossings `T₁` and `T₃` act alike. Then `b₁₂ = b₃₄`, and `b₁₄ = b₂₃` by the braid relation. The bonds `b₁₃` and `b₂₄` become the two ways of passing for
three nucleons. So the sum of the six is twice the symmetric sum for three.

**Range of costs at one `q`.** Two neutrons gain nothing when `k ≥ 1 + q⁻²`. Three neutrons then gain nothing with neighbour bonds or with all three bonds (numeric). With the
mean of the two ways, a single bond between the outer two is slightly stronger than one between neighbours, for neutrons and for the deuteron kind alike, and needs a slightly larger `k`: `1.826` against `1.812` at `q = 1.11`. That a
bond should depend on a nucleon that only stands between is a defect of this rule. A range survives at the values tried.

| `q` | lowest `k`, two neutrons | highest `k`, two neighbour bonds | highest `k`, all three bonds | `s` |
|---|---|---|---|---|
| 1.02 | 1.961 | 1.962 | 1.982 | 0.961 |
| 1.11 | 1.812 | 1.826 | 1.950 | 0.812 |
| 1.3 | 1.592 | 1.675 | 2.098 | 0.592 |
| 2 | 1.250 | 1.648 | 5 | 0.250 |

Below the highest `k`, tritium gains more than the deuteron. At `q = 2` the last limit is `1 + q²`, above which the deuteron is not bound. With three bonds and the same `k`, helium-4 gains more than two deuterons, as both sides double.

**For every `q > 1`, with two bonds** (by hand). The range is not empty when the larger root is above `(1 + q²) + (1 + q⁻²) = w + 2`. At `x = w + 2` the quadratic is `2 − w`, which is negative for `w > 2` (Lean, `middle`), so
the root is above.

**With neighbour bonds only, helium-4 fails in spin 0 and isospin 0.** Three bonds in a row gain more than two deuterons only for `k` below `1 + q⁻²` at the four values tried (`q = 1.02, 1.11, 1.3, 1.7`). So helium-4 needs the bonds that are not between neighbours, and with them the rule for passing.

## 4. Which statements hold together

| Statement | at `q = 1` | at one `q > 1` |
|---|---|---|
| Two neutrons weaker than the deuteron | no: equal, unless `s` is put in by hand | **yes**, for every `q > 1`, given the choice of sign |
| A nucleon unchanged by its own crossings | yes | **yes**, with opposite signs |
| Tritium above the deuteron, two neutrons at zero | only with `s < 1` by hand | **yes**, for every `q > 1`, with two neighbour bonds and spin one half, for `k` in a range |
| Helium-4 above two deuterons | only with `s < 1` by hand | **yes** at the values tried, given the rule for passing |
| Five and six nucleons gain no more than separate groups | with `s < 1` by hand, numeric | not computed |
| Growth at most in proportion to the number of nucleons | yes, for `k ≥ g` | not shown |
| Exchange allowed by the q-ILP | no: it fails positivity | not checked |

**Still choices:** the cost `k`, that the bond lowers the energy, which of the two signs, and the rule for passing.

**Next:** five nucleons at `q ≠ 1`, to see whether the gain still stops at helium-4.
