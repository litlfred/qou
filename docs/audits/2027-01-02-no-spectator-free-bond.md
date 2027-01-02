# Is there a bond rule that ignores the nucleons in between? (2027-01-02)

Bean qou-6ldx. Continues [five nucleons and the allowed swaps](2027-01-02-five-nucleons-and-allowed-swaps.md). The result is on the page `prop:no-spectator-free-bond`; the rest of this note is research. No measured value is used.

Status words: **Lean** = proved in `QOU/Nuclear/SpectatorFreeBond.lean`; **numeric** = floating point at the values named; **by hand** = a short argument here.

## Answer

1. **No, not for real `q > 0` other than 1,** if the energy is a real one (a symmetric, or Hermitian, operator) and the spin symmetry at `q` is kept. Four neutrons are enough to see it. (Lean, from the conditions on the values of one and of two bonds on the plane of spin zero. That the bonds act on this plane, with these conditions: by hand.) The page is `prop:no-spectator-free-bond`.
2. **At `q = 1` there is such a rule:** the plain exchange of two nucleons.
3. **So one of four things must give way** for real `q > 0` other than 1, if neighbours keep their usual bond: bonds only between neighbours, or real energies, or independence of the nucleons in between, or the symmetry at the same `q`.
4. **The reason is geometric.** In a plane, three lines can meet at equal angles only if the angle is at most 60 degrees. Two bonds that share a nucleon meet at 60 degrees at `q = 1`, and at a wider angle for every other real `q > 0`.

## 1. What is asked of a rule

Take four neutrons in a row. Their isospin is fixed, so a bond acts on the spins only, and the bond of two neighbours is a positive number times the projection on spin zero of the pair. A rule gives a bond `B_ij` for every pair. Ask:

- **(a) Symmetry.** Each `B_ij` commutes with `U_q(sl₂)` of the spins.
- **(b) Real energy.** Each `B_ij` is Hermitian, in one positive inner product that is the same for all bonds.
- **(c) Neighbours.** `B₁₂`, `B₂₃`, `B₃₄` are the usual bonds.
- **(d) No influence from others.** In states of total spin zero, a single bond has the same values for every pair. And for each of the three choices of two bonds, `ij` and `jk`, `ij` and `ik`, `ik` and `jk`, the largest value of their sum is the same for all four triples `i < j < k`.

## 2. Why it fails

**The plane.** Four spins have total spin zero in two ways. By (a) each bond acts on this plane. By (b), (c) and (d) it is a fixed positive number times the projection on a line `ℓ_ij`.

**Two bonds.** The largest value of the sum of two such bonds is that number times `1 + √C`, where `C` is the overlap of the two lines, the square of the cosine of their angle. So (d) says: the overlaps do not depend on the fourth nucleon.

**Neighbours.** `ℓ₁₂` and `ℓ₃₄` are the same line: if the total spin is zero and one pair has spin zero, so has the other. And `ℓ₁₂`, `ℓ₂₃` have the overlap `C = 1/[2]²` with `[2] = q + q⁻¹` (from `U₁U₂U₁ = U₁`, Lean `cup_cup`).

**The third line.** Use (d) three times.

| Three nucleons | Compared with | Gives |
|---|---|---|
| 1, 3, 4: bonds 13 and 34 | 1, 2, 3: bonds 12 and 23 | `ℓ₁₃` and `ℓ₃₄ = ℓ₁₂` have overlap `C` |
| 1, 2, 4: bonds 12 and 24 | 1, 2, 3: bonds 12 and 23 | `ℓ₂₄` and `ℓ₁₂ = ℓ₃₄` have overlap `C` |
| 1, 2, 3: bonds 13 and 23 | 2, 3, 4: bonds 24 and 34 | `ℓ₁₃` and `ℓ₂₃` have overlap `C`, because `ℓ₂₄` and `ℓ₃₄` do by the row above |

So `ℓ₁₂`, `ℓ₂₃`, `ℓ₁₃` are three lines in a plane with the same overlap `C` in pairs.

**Three lines in a plane.** A line in a plane with complex coordinates is a unit vector in space (its Pauli vector), and two lines with overlap `C` have unit vectors with the product `2C − 1`. The sum of the three vectors has the square `3 + 6(2C − 1)`, which is not negative. So `C ≥ 1/4`. But `C = 1/[2]²`, and `[2] > 2` for real `q > 0` other than 1. So `q = 1`
(Lean, `no_rule`. It assumes the values of one and of two bonds, `B₁₂ = B₃₄`, and the value for neighbours, and covers this section from "The third line" on. The value for neighbours comes from `cup_sum`; `B₁₂ = B₃₄` is by hand). ∎

The plane may be complex, so a phase in the rule does not help.

**For the whole bond.** A rule for protons and neutrons together that conserves the number of protons, and for which (d) is asked for four neutrons by themselves, would also be a rule for four neutrons. So it does not exist either.

**If (d) is made stricter,** and `B₁₃` must leave the spin of nucleon 2 untouched, three nucleons are enough, and even (b) is not needed: for `q² ≠ 1` such an operator is a number (by hand). The raising operator acts on nucleon 3, and on nucleon 1 with a factor `q` or `q⁻¹` from the spin of nucleon 2. The term that raises nucleon 2 shows that the operator commutes with the weight factor of
nucleon 3. The two values of the factor from nucleon 2 then separate the other two terms, so the operator commutes with the raising operator of each nucleon alone. The same holds for lowering. So it is a number.

## 3. How the rules tried so far fail

Overlaps and values in the plane, in units of the neighbour bond (numeric).

| Rule for `B₁₃` | `q` | Value of the bond (should be 1 and 0) | Overlap of its top line with 12 and with 23 (should be equal to `C`) | `C` |
|---|---|---|---|---|
| Mean of passing in front and behind | 1.11 | 1.0082 and −0.0082 | 0.2514, 0.2514 | 0.2473 |
| | 1.3 | 1.0513 and −0.0513 | 0.2584, 0.2584 | 0.2336 |
| Passing by a unitary exchange | 1.11 | 1 and 0 | **0.2554**, 0.2473 | 0.2473 |
| | 1.3 | 1 and 0 | **0.2840**, 0.2336 | 0.2336 |
| Passing on one side | any | 1 and 0 | not Hermitian | |

The first rule fails already on the values of a single bond. In the second rule, `B₁₃ = s B₁₂ s` with `s` equal to 1 on spin one and −1 on spin zero of the pair 23. For a rule that is not Hermitian the overlap is not an angle, and the argument does not apply.

## 4. Ways out

| Give up | What it means | What is known |
|---|---|---|
| Bonds between nucleons that are not neighbours | each nucleon has at most two bonds, and the nucleons have an order | helium-4 in spin 0 and isospin 0 then gains no more than two deuterons, at the values tried and for costs at which two neutrons gain nothing |
| Real energies | the gain is read from eigenvalues of an operator that is not symmetric | five nucleons with two protons stop at helium-4, numeric, at the three values of `q` and three costs tried |
| No influence from others | a nucleon in between changes the bond: a three-nucleon force | its size is fixed by the rule. With the mean rule five nucleons gain more than helium-4 at the values tried |
| The symmetry at the same `q` | nucleons exchange as at `q = 1`, and `q` enters only through the ratio `s` of the two strengths | saturates for `1/3 < s < 1` in a range of costs, but `s` is then put in by hand |
| Real `q` | for `q` on the unit circle `C` is above `1/4` except at `q = ±1`, and the argument does not exclude a rule | not followed up; the paper's `q` is real |

**What this says about the bond.** `q = 1`, with the plain exchange of nucleons, is not one choice among many. It is the only value among real `q > 0` where a bond of this kind can connect any two nucleons, have a real energy and ignore the rest. Three-nucleon forces are known in nuclear physics (a known fact, not used here), so the third way is not
excluded. But then the rule for them has to be derived.

**Literature.** Spin chains with `U_q(sl₂)` symmetry and interactions beyond neighbours are known, and there the interaction of two sites is built by moving one past those between, so it acts on them as well (for example arXiv:1801.05728; found by one search and not read in detail). I did not search for the statement of section 2, so no claim of novelty.

**Followed up** in [whole nucleons that exchange as at q = 1](2027-01-02-whole-nucleon-exchange-at-one.md): for bonds made by moving strands the answer is no.
