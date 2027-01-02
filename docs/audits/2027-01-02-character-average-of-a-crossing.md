# The crossing of two strands, averaged according to characters

Bean `qou-flv1`. A research note. No page of the book and no number changes.

**Asked by** the owner, 2027-01-02 10:01Z, on how an up and a down quark cross, verbatim: *"prbably first, keep open. may be average according to characters (which may be trivial in this case but not general QOU models... investigate)"*. "First" is the option that they cross by `σ`, like two equal quarks. The question stays open.

Notation: `h = q − q⁻¹`, `[2] = q + q⁻¹`, `[3] = q² + 1 + q⁻²`, `σ² = hσ + 1`. The **mixed letter** is `m = ½(σ + σ⁻¹) = σ − h/2`.

## Answer

1. **Two strands: trivial, so it does not decide.** On two strands the average according to characters changes nothing: it returns whatever is put in, `σ`, `σ⁻¹` or the mixed letter. An average over an `R`-linear symmetry that acts on both strands together gives `σ` back. This holds for every quantum observable universe. The first option rests on N71 and on the two quarks being like strands, not on this average.
2. **Three or more like strands: not trivial.** On an irreducible piece of shape `λ` the crossing becomes the number `h/2 + r_λ [2]/2`, where `r_λ` is the normalised character of a transposition on `λ`.
3. **In the nucleon this number is `h/2`,** because the flavour of three quarks with isospin ½ sits on the shape (2,1). It is the same for every pair: up-up, up-down and down-down. So proton and neutron get the same value, and the order in which the quarks are listed does not matter.
4. **The mixed letter `m` is an average of one kind only: over the mirror symmetry `q ↦ q⁻¹`, `σ ↦ σ⁻¹`** (reading (v)). The other four readings do not give it, unless `h = 0`. Nothing in the axioms says that an unequal pair is averaged over its mirror image and an equal pair is not. So `m` is not derived for an up-down pair, and **for a proton-neutron pair it stays a named choice.** [The next note](2027-01-02-one-crossing-rule.md) starts from the general rule for all bodies and finds `σ` there too.

## Five readings

Let `U = W ⊠ F` be a strand with a fibre `W` and a label `F`, crossing by `σ_W ⊗ σ_F`.

| | Formula | Defined for | Result |
|---|---|---|---|
| (i) weights | `Σ w_ab tr(E_ab σ_F E_ab) · σ_W`, `E_ab` the projector on labels `a, b` | a label with a torus and weights `w` | a number times `σ_W`: `q` for equal labels; `0` and `h` for the two orders of unequal labels, mean `h/2` |
| (ii) symmetry | `∫ (g ⊗ g) σ (g ⊗ g)⁻¹ dg`, or `Σ x₁ σ S(x₂)` with an integral `x` | a group or Hopf algebra with a normalised integral | `σ` |
| (iii) partial trace | `(id ⊗ φ)(σ_W ⊗ σ_F) = φ(σ_F) σ_W` | any linear functional `φ` on the label part | a multiple of `σ_W` |
| (iv) characters of the crossing algebra | `E(X) = Σ xᵢ X yᵢ` with `Σ xᵢ yᵢ = 1`, values in the centre, and `χ(E(X)) = χ(X)` for every character `χ` | `n` like strands; for `n = 3`, `2` and `[2][3]` units | `σ` for `n = 2`; for `n ≥ 3` the number in point 2 on each shape |
| (v) mirror symmetry | the group of two elements, `1` and the bar map `q ↦ q⁻¹`, `σ ↦ σ⁻¹`; the part of `σ` on its trivial character is `½(σ + bar σ)` | `2` a unit, and a bar map on `R` | `m`; the part on the sign character is `h/2` |

Reading (v) is different from the others: the bar map is not `R`-linear and does not act strand by strand. It was found by the independent check of this note.

Reading (iv) is the one that fits the owner's words. It is not new: it is [the average over the strands](../../folio/meqou-foundations/dynamics-of-the-vacuum/average-over-strands.md) of Volume I with the condition that it keeps traces. Lean already has that it is unique on three strands, and that on two strands the only average is the identity, for every element (`n69_tracial_average_iff_unit_two_and_unique_EZ`, `h2_separability_average_exists_iff_and_unique`).

Without the trace condition the average on three strands is not unique. The averages form a three-parameter family and agree only on the shapes (3) and (1,1,1). So on the shape (2,1), where the nucleon's flavour sits, "according to characters" is a needed part of the definition.

## When is it trivial?

| Case | Two strands | Why |
|---|---|---|
| labels of one group or Hopf algebra | trivial | `σ` commutes with the action on both strands |
| broken symmetry, only the torus acts | trivial | `σ` keeps the total weight |
| several sets of characters | trivial | each set acts on both strands, so each average fixes `σ` |
| distinct strands `V, W, L` | trivial | `σ : A ⊗ B → B ⊗ A` is natural; the braids on `A ⊗ B` come from one full turn, so they commute |
| `q` at a root of unity | trivial when an average exists | semisimplicity is not used. Here an average is an element `Σ xᵢ ⊗ yᵢ` that commutes with the algebra, with `Σ xᵢ yᵢ = 1`; on two Hecke strands it exists only if `[2]` is a unit |
| the two strands are acted on independently | not trivial | this is reading (i): only the blocks `q, 0, h, q` survive |
| three or more like strands | not trivial | the algebra of braids is no longer commutative |

So a general QOU differs from the quark pair in two ways: a symmetry that acts on the two strands separately, or at least three like strands.

## Where the mixed letter appears, and where not

- **`m² = ([2]/2)²`.** Checked as asked. So `m` is `[2]/2` times `P_s − P_a`, which is `+1` on the symmetric and `−1` on the antisymmetric states. At `q = 1` it is the flip of the two strands.
- **(ii) and (iv) keep traces** (or keep `σ`). If `E(σ) = m`, then `h τ(1) = 0` for every trace `τ`.
- **(i) and (iii) give multiples of `σ_W`.** If `1` and `σ_W` are independent, `kσ_W = σ_W − h/2` forces `h = 0`.
- **In (iv) the average of `m` itself** is `0` on the shape (2,1). There `m` is exactly the crossing minus its average.

**In (v) it does appear, and this is not a derivation.** The same average can be taken for every pair. Taken at two equal quarks or two protons it would give `m` there too, against the ruling that they cross by `σ`. That it is taken at unequal pairs only is the choice. [The page on the average](../../folio/meqou-standard-model/mass-habiro-plancherel/pn-averaging-uniqueness.md) (`prop:pn-averaging-uniqueness`) already says that `m` is the only constant average unchanged under `q ↦ q⁻¹`, and that asking for this invariance is an assumption, not a theorem.

The number `h/2` appears in (i) and in (iv), and it is the number subtracted in `m`. That is a relation, not a derivation: it says that `m` is what the average removes from `σ`, and not what it returns.

## What would give the mixed letter

Put the labels in an order. Let two strands cross by `σ` if the left label is not larger than the right one, and by `σ⁻¹` otherwise. This satisfies the braid relation for every total order. Equal labels always cross by `σ`, and the mean over the two orders of an unequal pair is `m`. That is the letter table of the atom word, exactly.

Its price:

- It is again a choice: which label comes first, and that both orders count equally.
- Two unequal strands then turn around each other without effect, since `σ⁻¹σ = 1`.
- It does not commute with the operators that change a label, so it breaks isospin to its weights.
- For quarks it contradicts N71, which gives `F` one crossing direction.
- In a word with several unequal pairs the signs depend on one another: `+ − +` and `− + −` do not occur. The rule of 2026-12-07 averages each pair separately, so the two agree for one pair and not for a whole atom.

It is named here only to show what is missing. It is not proposed.

## The two pairs in the Standard Model instance

| | Up and down quark | Proton and neutron |
|---|---|---|
| Label | `F`, doublet, weights ±½ | nucleon doublet of isospin, weights ±½ |
| (i), (iii): equal labels, unequal labels | `q`; mean `h/2` | the same, when the nucleon doublet is given the scale `q`, `−q⁻¹` |
| (ii), and (iv) on the pair | `σ` | `σ` |
| (iv) on all strands | three quarks: `h/2`, for every pair | six quarks of two nucleons: `h/2 + [2]/10` for isospin 0, `h/2 + [2]/6` for isospin 1 |
| (v) | `m`, if the mirror average is asked for | the same |
| Mixed letter `m` | not derived | not derived; named choice of 2026-12-07 |
| What this means | does not decide between the options | the named choice needs its own reason, or stays bare |

The colour part of a nucleon is the shape (1,1,1), where a crossing is the number `−q⁻¹` and averaging changes nothing.

Two cautions on (iv) for a whole word. It replaces crossings by numbers, so it is not a rule for letters: the average of a product is not the product of the averages. And it is not used on any page for the nucleon; using it there would be a new choice.

## Lean and checks

[`QOU/StandardModel/CharacterAverageOfCrossing.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CharacterAverageOfCrossing.lean), over a commutative ring, without dividing by 2:

| Statement | Lean |
|---|---|
| an average by elements that commute with `σ` fixes `σ` | `average_eq_self` |
| if also `Σ yᵢ xᵢ = 1`, the average keeps every trace | `trace_average` |
| a map that keeps a trace gives `m` only if `h τ(1) = 0` | `mixed_not_trace_preserving` |
| a multiple of `σ` is `m` only if `h = 0` | `mixed_not_multiple` |
| `(2m)² = h² + 4` | `mixed_sq` |
| on three strands `2[3] E(σ)` is `h[3]` plus a part on (3) and (1,1,1) only; the same for both crossings. That these two parts vanish on (2,1) is said in words, not in this file | `crossing_average` |
| the average of `m` has no part on (2,1) | `mixed_average` |
| the braid relation with signs read from an order of the labels | `signed_braid`, `ordered_braid` |

`python3 computations/audits/character_average_of_crossing.py` checks the blocks, the values on all shapes for three strands, the formula of point 2 for the two-row shapes of four strands at `q = 3/2`, and the sign patterns. All exact.

**Not in Lean:** the formula with `r_λ` for general `n`. The reason is short: `σ` has the eigenvalues `q` and `−q⁻¹` with whole-number multiplicities, which do not change with generic `q`, and at `q = 1` their difference is the character of a transposition. The values for six quarks rest on this formula and were not computed separately. Also not in Lean: readings (ii) for a Hopf integral and the table "When is it trivial?", which are one-line arguments from naturality.

## Literature

Central elements and characters of Hecke algebras are standard: the sum `Σ T_w X T_{w⁻¹}` and the Schur elements in Geck and Pfeiffer, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras* (2000), chapters 7 and 8, quoted in [arXiv:2104.12966](https://arxiv.org/abs/2104.12966). That sums of contents of a diagram give the eigenvalues of central elements: Katriel, Abdesselam, Chakrabarti, [q-alg/9501021](https://arxiv.org/abs/q-alg/9501021). I read search summaries of these, not the texts. I found no source for the crossing with signs read from an order of labels; one search is not a proof that there is none.

Corpus: `def:average-over-strands`, named choice N69, `prop:averaged-crossing-is-not-a-braid`, `prop:pn-averaging-uniqueness`, `lem:pn-crossing-trace-average`. The note [A nucleon's colour Hamiltonian is central](2027-01-02-nucleon-colour-central.md) uses the same centre of `H₃`.
