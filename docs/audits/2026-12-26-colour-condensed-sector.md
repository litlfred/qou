# Why colour is the condensed sector: what forces `Λ³W ≅ 𝟙`

Beans `qou-omyv`, `qou-ni4b`. Follows §3b of
[`2026-12-04-colour-qcd-strong-cp-gap-map.md`](2026-12-04-colour-qcd-strong-cp-gap-map.md), which left
"the physical colour sector is the condensed one" as a named hypothesis. No measured value is used.

## Question

Condensing the determinant `Λ³W` to the unit object (de-equivariantisation) needs `Λ³W` to lie in the
Müger centre, the objects that braid trivially with everything. Is that forced by the rest of the
colour structure, or chosen?

## Answer

1. **With clause 2 of `def:flavoured-quantum-observable-universe` nothing is left to assume.** The
   clause gives an isomorphism `Λ³W ≅ 𝟙`, and any object isomorphic to `𝟙` is in the Müger centre.
   Lean: `inMugerCentre_of_iso_unit`, `exteriorCube_inMugerCentre`.
2. **Clause 2 is not forced by the other colour data.** In the ribbon category that carries the model
   of the flavoured universe, add a null vector `(n, n)` of the plane of `V` to the three colour
   weights. Everything internal to `W` is unchanged: the twist `q²`, the crossing scalar `-q⁻¹`, the
   volume tensor, `Hom(𝟙, W ⊗ W) = 0`, and the determinant still braids trivially with `W`. For
   `n ≠ 0` the determinant is not `𝟙`. Lean: `not_forced`.
3. **Clause 2 is equivalent to a statement about crossings.** For every shift `(a, b)` and every `q`
   with no power equal to `1`, these agree: the determinant is `𝟙`; it is in the Müger centre; it
   braids trivially with `V` and with `W`. Lean: `condensed_iff`.
4. **The scale of the colour braiding is fixed by the volume form.** On the Jimbo braiding `κŘ` a `W`
   strand crosses the determinant with the scalar `κ³q`, and the volume form is natural exactly when
   `κ³q = 1`. Such a `κ` exists exactly when `q` is the cube of a unit. The Hecke relation (after
   normalisation), the braid relation and the chirality do not see `κ`.
   Lean: `scaled_strand_past_vol`, `natural_iff`, `scale_exists_iff`.

So the hypothesis can be restated without the word "condensed": *the determinant of three colour
strands passes through a `V` strand and a `W` strand without a trace.* The `V` half says that three
quarks carry no charge that the weak doublet can detect by braiding, and the `W` half says the same
for colour. The two halves are independent, since item 2 satisfies the `W` half and fails the `V` half.

## Scope

- Items 2 and 3 are theorems about the weight-graded category `CartanCat`, whose crossings are diagonal.
  There `W ⊗ W` splits into weight lines, so that model does not satisfy the two-simple-objects clause of
  N34. Item 4 is the Hecke-type counterpart. Tensoring any Hecke-type `W` with an invertible object of
  trivial self-braiding gives the same conclusion as item 2 in general (standard, not formalised).
- Item 3 does not say that transparency implies `𝟙` in every braided category. It fails where a
  non-unit object is transparent to everything, for example in any symmetric category.
- Item 1 holds in every flavoured quantum observable universe.

## The December 18 branch

`claude/colour-w-level3-condensation-2026-12-18` (9890d5b), checked against main at `5390ce19fb`:

| Part | Verdict |
|---|---|
| `level_three_unique`: `Λ³ ≠ 0` and `Λ⁴ = 0` only at level 3 | superseded by clause 4 of the flavoured universe and `ColourRankThreeHecke` |
| `fullTwist_211`, `transparent_boson_pins`: `κ⁶q² = 1`, `κ⁹q³ = 1` give `κ³q = 1` | correct; replaced here by the direct crossing `κ³q`, without `Matrix` |
| `QuarkMassWeightFactorisation` | not carried over: it needs `T₃` to be a tensor-factor line, which the current definitions do not make it |

## Triality

`triality : Wt →+ ZMod 3` is additive on weights, `1` on each colour weight, `0` on `V`, and `0` on the
determinant. It is the grading that `ColourScreeningTriality` uses on highest weights.

## Literature

- M. Müger, *Galois theory for braided tensor categories and the modular closure*, Adv. Math. 150
  (2000), 151–201 (`muger2000-galois`): the symmetric centre and the quotient by it.
- A. Bruguières, *Catégories prémodulaires, modularisations et invariants des variétés de dimension 3*,
  Math. Ann. 316 (2000), 215–236 (`bruguieres2000`): when transparent objects can be made trivial.
- V. Drinfeld, S. Gelaki, D. Nikshych, V. Ostrik, *On braided fusion categories I*, Selecta Math. 16
  (2010), 1–119 (`dgno2010`), §4: de-equivariantisation.
- D. Kazhdan, H. Wenzl, *Reconstructing monoidal categories* (1993) (`kazhdanwenzl1993`): the cube root
  of unity left after `κ³q = 1`.

These results say when condensation is possible. None of them says that it must happen, which is
consistent with item 2.
