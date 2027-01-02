# Is the permutation factor of F_Bor forced? (2026-12-26)

Beans `qou-ku91`, `qou-w9n2`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Follows [the Khovanov count](2026-12-26-proton-khovanov-count.md).
[Preregistration](../../computations/probes/proton_permutation_factor/PREREGISTRATION.md), [probe](../../computations/probes/proton_permutation_factor/probe.py), [output](../../computations/probes/proton_permutation_factor/probe.out.txt).
Nothing is wired and no pin moves.

The factor is `L_c = [c]!/q^{c(c−1)/2} = Σ_{w∈S_c} p^{2ℓ(w)}`, with `p = q⁻¹` and c the number of components of the closure. The proton has c = 3 and the muon connector c = 1.

## Result

**No-go: nothing on main forces it.** Two of the seven candidates give `L_3`. One depends on the scale of the symmetriser, which is already a named choice. The other needs a new assumption about the coefficient ring.

By the preregistered rule the exact identity of the Khovanov count is therefore not taken to Lean, and the search for the factor 2 stops as well.

## The candidates

All of them give 1 for c = 1, so the muon does not decide between them.

| | candidate | gives for c = 3 | verdict |
|---|---|---|---|
| P1 | norm of the symmetriser: `x² = L x` | `L_3` if x is monic, 1 if x is a projector, `[3]!` if x is bar-invariant | depends on the scale of x |
| P2 | sum over orderings with the canonical trace | 6 | no q |
| P3 | sum over orderings of the closed strands, by conjugation | 6 | no q |
| | the same with `T_{w⁻¹}` in place of the inverse | another function, 6 at q = 1 | fails |
| P4 | the singlet inserted in the closure | 0 | fails |
| P5 | identical components: only symmetric functions of the c variables | `1/L_3` | the inverse |
| P6 | labelled components: all functions, counted over the symmetric ones | **`L_3`** | needs a new assumption |
| P7 | put the flag variety into the Khovanov tensor product itself | not defined: `x₁² ≠ 0` in `H*(Fl_3)` | fails |

**P1 is the known route.** If `x² = Lx`, then `(cx)² = cL·(cx)`. So a rule that sees only the line spanned by x cannot single out L. Main already has all three scales, and the owner's card of 2026-12-15 records the monic one as a named choice
(`rem:proton-normaliser-colour-closure`, `ProtonNormaliserBarSchur.lean`).

**Summing over orderings gives 6 and not its q-count.** The trace does not see conjugation, so each of the six orderings of the closed strands counts the same.

**Identical components go the wrong way.** If the three components are indistinguishable, only symmetric functions of `x₁, x₂, x₃` survive. That divides by `L_3`.

## The one lead

P6 has no free scale and works for every c. The ring `ℤ[x₁,…,x_c]` is free over its symmetric functions, and the graded rank is exactly `L_c`. The degree of `x_i` is the one it has in the Khovanov complex, so the power of p is not chosen separately.

The assumption would read: *the components of the proton are labelled, and the coefficients are the symmetric functions of the labels.* In physics terms, states are counted for the group U(3), and the three components sit in its torus. For the muon there is one label and nothing to count.
Main has no such rule. I had seen that P6 would give `L_3` before running the probe. Adopting it would replace the named choice of the monic singlet by another choice, so it is recorded and not proposed.

## Status

- `F_Bor` stays as it is: an exact Euler characteristic times a factor that is a named choice.
- Not derived in the proton slope: this factor, the number 2, and the use of the connector for the muon but the word itself for the proton.
- `qou-ku91` stays open. No further search is planned without a new principle.

## Literature

- Corpus: `2026-11-21-proton-q3-kl-coordinate`, `2026-12-15-proton-normaliser-colour-singlet`, Lean `ProtonQ3SchurElement`, `ProtonNormaliserBarSchur`, `SkewHoweProtonSchurNorm`, `PoincareCenteringOfQ3`. These already show that the power `q⁻³` is identified and not justified.
- Freeness of polynomials over symmetric functions, with graded rank the Poincaré polynomial (Chevalley 1955), and the cohomology of the flag variety as the quotient (Borel 1953): standard, cited from memory.
