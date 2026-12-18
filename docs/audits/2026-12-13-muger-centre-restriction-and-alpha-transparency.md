# Restriction on the Müger centre (E1) and α transparency (F2)

**Date:** 2026-12-13. **Attacks:** E1 and F2 of the structural-gaps synthesis (PR #14200, §6,
§7, §8b), stated in a general braided monoidal category as the owner asked (21:27Z: *"try to
work on braided monoidal for many... it is clearer/cleaner"*). **Preregistration:**
`computations/probes/muger_alpha_transparency/PREREGISTRATION.md`, committed before the probe ran
or the Lean compiled (one amendment to E1-a before anything ran, recorded there).
**Beans:** `qou-h1e0`, `qou-brng`. **Related:** PR #14117 (aether presheaf), #14137 and #14195
(strong deficit), #14125 (accuracy-gap audit).

## Summary

1. **E1 fails as targeted.** In a general braided monoidal category, transparency does not
   give restriction. Lean proves that a multiplicative retraction `End(X ⊗ X) → End X` of the
   whiskering forces `End X` to be commutative, with no transparency hypothesis (scope (b); the
   invariant is that the braiding conjugates `f ▷ X` into `X ◁ f`, which commutes with every
   `g ▷ X`). A symmetric category makes every object transparent, so the target statement is
   false as worded (for example `Vect`, `X = k²`).
2. **What does hold (Lean, sorry-free).** With a split vacuum `η ≫ ε = 𝟙` on the complement,
   the vacuum expectation retracts whiskering, is an `End X`-bimodule map, and is multiplicative
   when the first factor stabilises the vacuum. The double braiding always stabilises the vacuum
   and restricts to `𝟙`. Transparency is exactly the coincidence of the over and under
   isomorphisms `X ⊗ Y ≅ Y ⊗ X`; transporting an operator across a crossing is the same along
   both paths for every pair of objects. So transparency governs states, not operators.
3. **F2: split verdict.** The bonded closed α word is nearly transparent to itself
   (`δ(α,α) = 0.0014 … 0.0094`) and to a nucleon (`|δ(α,N)| = 0.022 … 0.056`). The
   preregistered pass condition (`|δ| < 0.05` in every arm) fails in the negative-lift arm only
   (`δ(α,p) = 0.052`, `δ(α,n) = 0.056`). The preregistered mechanism (spin-0 support,
   `p₀ > 0.95`) fails in the no-lift arm (`p₀ = 0.816`): the smallness comes from low spin,
   `q₀` near 1 and cancellation between signed sector weights, not from a pure singlet. Without
   bonds the α word is far from transparent (`δ(α,α) ≈ 1.1 × 10⁴`).

## Literature

- Müger, *Modular categories* (arXiv 1201.6593, held as `mueger2012-modular-categories`),
  Def. 4.3: `X, Y` commute iff `c_{X,Y} = c̃_{X,Y}`, equivalently `c_{Y,X} ∘ c_{X,Y} = id`;
  centralizer `C_C(D)`; symmetric centre `Z₂(C)`; transparent objects (Rem. 4.4.4: "no difference
  between over- and under-crossings"). Rem. 4.4.3: the centralizer contains `1` and is closed
  under `⊗`. Our `transparent_iff_over_eq_under` and `transparent_unit_left` are the first
  sentence and the unit clause of that remark; closure under `⊗` was not formalised.
- Müger, *Galois theory for braided tensor categories and the modular closure* (arXiv
  math/9812040): the crossed product `C ⋊ S` by a symmetric subcategory of degenerate objects.
  This is the standard way transparent objects are "restricted away" (modularization), and it
  needs duals, linearity and a Tannakian `S`; it is not a restriction of operator algebras.
- Cartier–Foata 1969, Diekert 1990 (not held): erasing letters is a homomorphism of free
  partially commutative monoids. Its proof uses unique factorization of traces, which has no
  analogue in `End(X ⊗ Y)` of a linear braided category.
- Haag duality, Doplicher–Roberts (fallback E2, not attacked).

## E1 in Lean

File: `folio/quantum-observable-universe/lean/MathlibExt/MugerCentre.lean`, namespace
`MathlibExt.MugerCentre`, over an arbitrary `[BraidedCategory C]` (no linear structure, no
ring, no ribbon). Checked with `lean -DautoImplicit=false -s 65536` against the restored cache,
exit 0; `#print axioms` gives only `propext`, `Quot.sound`, `Classical.choice`; no `sorry`.

| Declaration | Statement |
|---|---|
| `doubleBraiding`, `Transparent`, `InCentralizer`, `InMugerCentre` | Müger Def. 4.3 |
| `transparent_iff_over_eq_under` | `Transparent X Y ↔ β_{X,Y} = β_{Y,X}⁻¹` |
| `transparent_symm`, `transparent_unit_left` | symmetry; `𝟙` is transparent to everything |
| `conj_over_eq_conj_under` | conjugating `g : End Y` over or under gives `X ◁ g` (all `X, Y`) |
| `comm_of_restriction` | a multiplicative retraction `End(X⊗X) → End X` of `f ↦ f ▷ X` forces `End X` commutative |
| `vacuumRestrict_whiskerRight` | `r (f ▷ Y) = f` |
| `vacuumRestrict_bimodule` | `r ((f ▷ Y) ≫ F ≫ (g ▷ Y)) = f ≫ r F ≫ g` |
| `vacuumRestrict_comp` | `r (F ≫ G) = r F ≫ r G` when `F` stabilises the vacuum |
| `doubleBraiding_stabilisesVacuum`, `vacuumRestrict_doubleBraiding` | the monodromy fixes the vacuum and restricts to `𝟙`, for all `X, Y` |

**What this means for the causal presheaf (PR #14117).** The QU presheaf is on `End(1_a)`,
which is commutative (Eckmann–Hilton), so `comm_of_restriction` does not exclude it. What it
excludes is extending restriction to the operator algebras of composite regions on the strength
of transparency. The positive route is the vacuum one: restriction exists and is multiplicative
on the vacuum stabiliser, with no transparency hypothesis. That is the Haag-type statement (E2),
now with a proof in the general setting; it is not the trace-monoid freeness. Trace-monoid
freeness comes from unique factorization of words, not from the braiding.

Added after the owner's "go" (both sorry-free, axioms `propext`, `Quot.sound`, and
`Classical.choice` for the first only):

- `transparent_tensor_right`: if `X` is transparent to `Y` and to `Z`, it is transparent to
  `Y ⊗ Z` (from the hexagons). So the centralizer of `X` is closed under `⊗`.
- `TraceMonoid.erase` (E1-d): erasing the letters outside a subset is a monoid homomorphism
  of the trace monoid (`TraceMonoid.lift` from `Con.conGen_le`, with `erase_of_mem` and
  `erase_of_not_mem`). This is the trace-monoid restriction, and it comes from the
  presentation, not from a braiding.

- `MugerCentreExample.lean`: in any symmetric category every pair of objects is transparent
  (`transparent_of_symmetric`); in `ModuleCat ℚ`, `V = ℚ²` is transparent to itself yet has
  non-commuting endomorphisms, so `V ⊗ V` admits no multiplicative restriction to `V`
  (`no_restriction_V`, sorry-free). The no-go has a concrete instance.

## F2: double braiding of the α word

Probe: `computations/probes/muger_alpha_transparency/alpha_double_braiding.py` (mpmath, 60
digits; outputs `.out.txt`, `.out.json`). The two-row Convention-D trace is the quantum trace on
`V^{⊗n}`; inserting a fugacity `t^{2S_z}` and solving a linear system gives the sector
characters `χ_j(w)`. The sector check reproduces the corpus trace to about `10⁻⁶¹` (F2-P0 pass).
Ribbon braiding `R = q^{-1/2} σ`, `θ_j = q^{2j(j+1)}`, `q₀ = 1.10997858275…`.

Sector distributions `p_j` (signed; uniform labelling average over ppnn on K₄, P1, over route):

| Word | p₀ | p₁ | p₂ | p₃ |
|---|---|---|---|---|
| α bonded, no lift | 0.816 | 0.224 | −0.040 | 0.0001 |
| α bonded, positive lift | 1.161 | −0.110 | −0.076 | 0.025 |
| α bonded, negative lift | 0.989 | −0.018 | 0.0005 | 0.028 |
| α free (all lifts) | 0.016 | 0.076 | 0.160 | 0.274 (and 0.205, 0.161, 0.107 for j = 4, 5, 6) |

Nucleon cells: p has `p_{1/2} = −0.110`, `p_{3/2} = 1.110`; n has `−0.194`, `1.194` (lift
independent, as conjugation invariance requires).

Transparency defects `δ = Σ p p M − 1` (`M(0, j) = 1`; e.g. `M(1,1) = 1.119`, `M(2,2) = 2.370`):

| α word | δ(α,α) | δ(α,p) | δ(α,n) | P1 (|δ| < 0.05) |
|---|---|---|---|---|
| bonded, no lift | 0.0014 | 0.0225 | 0.0238 | pass |
| bonded, positive lift | 0.0053 | −0.0414 | −0.0439 | pass |
| bonded, negative lift | 0.0094 | 0.0522 | 0.0556 | **fail** |
| free | 10933 | 4.56 | 4.87 | fail |

**Verdict (preregistered rule).** F2-P1 fails (one arm out of three, by 0.002 and 0.006). F2-P2
(`p₀ > 0.95`) fails in the no-lift arm. So the prediction *"the α word is transparent, hence the
inter-alpha term vanishes at leading order"* is **not** established by this mechanism (scope
(a)). What is established: the bonds move the α word from high spin (free) into spin ≤ 1, and
at `q₀` near 1 the double braiding is then within a few per cent of the identity.

**Framing.** With the corpus Hecke letter `σ = q^{1/2} R`, the α–α double braiding carries an
extra uniform scalar `q₀^{144} ≈ 3.35 × 10⁶` (α–N: `q₀^{36}`). This is the monodromy of the
strand-number grading (an invertible-object effect, relevant to E3), cancels in any bonded/free
ratio, and is not scored.

## Comparison (after the verdict, not scored)

PR #14195's layout average gave the ⁸Be inter-alpha term +4.61 MeV against −0.092 MeV
observed. As a Reading only (not preregistered): `−ln(1 + δ(α,α))/ln[2]_q` is 0.002 to 0.013
bond units, a few hundredths of an MeV at the ~3 MeV per bond unit of #14137. That is the right
size for a small inter-alpha term, but the corpus inter-alpha term comes from bonds placed
between the alphas, not from braiding them, so this does not explain #14195's +4.61 MeV.

## F1

Preregistered before running (`PREREGISTRATION.md`, Follow-ups). Script
`f1_conflict_ursell.py`, exact rational arithmetic. The connected 3-bond term is
`b₃ = −φᵀ₃`, where `φᵀ₃` is the coefficient of `z₁z₂z₃` in `log Z` for the hard-core gas on
the bonds' conflict graph:

| conflict graph | `φᵀ₃` | `b₃` |
|---|---|---|
| none (P1: the α strands are disjoint) | 0 | 0 |
| path (bonds sharing a nucleon in a chain) | 1 | −1 |
| triangle | 2 | −2 |

Verdict, as forecast: under P1 the correction is exactly zero, and the nucleon-sharing
variants give a negative three-bond term. Nothing here gives the positive term the deficit
needs, and choosing an attractive bond to flip the sign would be selection against the target
(the wall of `UrsellPartitionFunctionB3` and `b3corpus_chain_pos_iff` stands).

## F2b and F2c (sharper F2)

Preregistered before running; script `alpha_followups.py`.

**F2b, per labelling** (pass needed `|δ| < 0.05` in all 18 labellings; forecast fail).
Fails: max `|δ| = 0.129` (`negative_ppnn`, `δ(α,n)`). `δ(α,α)` stays at or below 0.032 in
every labelling, while `δ(α,N)` reaches −0.123 (`positive_nnpp`) and +0.129. So the
uniform-average result above was partly an average over signs: the α is nearly transparent to
itself, not to a nucleon.

**F2c, q scan** (bonded α, no lift, uniform average; forecast `δ ∝ ln²q`).

| q | ln q | `δ(α,α)` | `δ/ln²q` |
|---|---|---|---|
| q₀^½ | 0.0522 | 0.00028 | 0.10 |
| q₀ | 0.1043 | 0.00141 | 0.13 |
| q₀² | 0.2087 | 0.990 | 22.7 |

Quadratic in `ln q` up to q₀, then it breaks. Near-transparency of α to α is a small-`ln q`
effect, not a structural property of the α word.

## Follow-ups

- E2 wording: state the causal presheaf as the vacuum-stabiliser restriction (owner decision;
  any paper wording goes to the owner on a card).
