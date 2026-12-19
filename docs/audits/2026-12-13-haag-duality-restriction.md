# Presheaf restriction from Haag duality (attack E2, gap E)

Issue #14213. Synthesis: PR #14200 §6 (E2), §11. Preregistration:
`computations/probes/haag_duality_restriction/PREREGISTRATION.md` (commit 1e13c2a36,
written before compiling). Lean: `MathlibExt/HaagDualityRestriction.lean`, sorry-free,
`lean -DautoImplicit=false` exit 0; `#print axioms` shows only propext, Classical.choice,
Quot.sound.

## Literature

- Haag, *Local Quantum Physics* (1996), III.4: Haag duality, A(O′) = A(O)′.
- Vasselli, arXiv:1211.1812 §3 (held, `library/arxiv-1211.1812v5`): punctured Haag duality
  for nets on curved spacetimes, R_a = ∩{R_o′ : o ⊥ a, …}; restricted nets may fail it.
- Doplicher–Haag–Roberts 1971 (bib `doplicher-haag-roberts1971`).
- PR #14208 (Müger centre): `comm_of_restriction` no-go; vacuum expectation multiplicative on
  the vacuum stabiliser.
- PR #14117 (aether thread, `T0TraceGluing.lean`, audit §8f): histories form a presheaf but
  not a sheaf for non-commuting events; End(𝟙) is commutative, so the vacuum presheaf is the
  commuting case. This note concerns open objects End(X ⊗ Y), where that commutativity fails.

## Statement

In a monoidal category, with region X and causal complement Y:
`HaagDual X Y` := every F ∈ End(X ⊗ Y) commuting with all X ◁ g equals f ▷ Y for some f.

## Results against the predictions

| Prediction | Result | Lean |
|---|---|---|
| P1 locality is free | held | `whiskerRight_commutesWithComplement` |
| P2 restriction on A(Y)′: exists, unique, unital, multiplicative, retracts whiskering | held (needs faithfulness) | `restrict_*`, `restrict_unique` |
| P3 equals the vacuum expectation; HD ⇔ expectation reconstructs A(Y)′ | held (split vacuum) | `restrict_eq_vacuumRestrict`, `haagDual_iff_vacuumRestrict` |
| P4 the #14208 no-go does not apply | held: restriction lives on A(Y)′ only | prose |
| P5 presheaf law (X ⊂ X⊗Y ⊂ (X⊗Y)⊗Z) | held, up to the associator | `restrict_trans`, `restrict_trans_eq` |
| P6 braided invariance (over and under crossing) | held, no symmetry assumed | `haagDual_iff_left_over`, `haagDual_iff_left_under` |
| P7 empty complement | held | `haagDual_unit` |

## What this changes, and what it does not

- The presheaf axiom on open objects can be replaced by the standard named axiom "Haag
  duality" plus a split vacuum. Restriction is then derived, unique, and is the vacuum
  conditional expectation of #14208. This **restates** the axiom in standard form; it does
  not derive Haag duality itself, which stays an assumption.
- Only P6 uses the braiding. P1–P5 hold in any monoidal category. So the braided-versus-
  symmetric gap of Earnshaw–Sobociński does not sit in restriction; it sits in gluing (aether
  thread, Diekert–Métivier Projection Lemma).
- The axiom is satisfiable and not degenerate (follow-up, `MathlibExt/HaagDualityModels.lean`,
  sorry-free): it holds for every pair of objects in sets (`haagDual_types`, using only constant
  maps) and in vector spaces over a field with no finiteness (`haagDual_moduleCat`, via
  `commutant_lTensor_eq_rTensor`: a map commuting with every `1 ⊗ g` is `f ⊗ 1`, using only
  rank-one `g`; the tensor-factor case of the double commutant theorem). Both models are
  symmetric. Not shown: Haag duality in a non-symmetric braided model, or in the QU models.
- No content block, number or witness changes. No measured value enters.

## Braided-model test: the factor condition (negative for graded spaces)

Lean (`HaagDualityRestriction.lean`, section Factor, sorry-free): under Haag duality every
central `z ∈ End Y` gives `X ◁ z = f ▷ Y` (`haagDual_central`); with a split vacuum,
`X ◁ z = (X ◁ c) ▷ Y` up to unitors, where `c = η ≫ z ≫ ε ∈ End 𝟙` is the vacuum scalar of `z`
(`haagDual_factor`). So the complement must act like a factor: a central element that is not a
vacuum scalar on `X ⊗ Y` breaks Haag duality.

Instance (hand argument, NOT Lean-checked; the general theorem above is): graded vector spaces
(`Z/n`-graded, any braiding, including the anyonic non-symmetric ones; Haag duality does not use
the braiding). Take `X = W = k₀ ⊕ k₁`. Degree-preserving endomorphisms of `W` are diagonal, so the
degree projection `p₁` is central. With `η : k₀ → W`, `ε : W → k₀` the split vacuum,
`c = η ≫ p₁ ≫ ε = 0`, so Haag duality would force `X ◁ p₁ = 0`, but `X ⊗ k₁ ≠ 0`. Haag duality
fails. Scope (a): this excludes complements with several inequivalent simple summands, not
braided models as such; Haag duality can still hold for a simple (or isotypic) complement.

Consequence for the QU presheaf: on open objects, the axiom to adopt is "Haag duality for
complements whose endomorphism algebra is a factor", matching algebraic QFT, where local algebras
are factors. Whether the QU complements are factors is not checked.

## Do the QU models satisfy Haag duality? (negative on open objects, scope (a))

The QU structure (`quantum-universes/quantum-universe.lean`) is a balanced braided category with a
Hopf–Haar aether object `A`; the standard models are Hecke / Temperley–Lieb categories
(Rep U_q(sl₂) at generic q, Peter–Weyl truncations `A_{≤J}`).

Lean (sorry-free, general braided monoidal category):

- `haagDual_unit_left_iff_factor`: Haag duality for the empty region `𝟙` with complement `Y` is
  exactly the factor condition, "every central `z ∈ End Y` is a scalar from `End 𝟙`".
- `braiding_commutesWithComplement`, `haagDual_self_braiding_local`: if `End X` whiskers the same
  on both sides (e.g. `End X` = scalars, `X` simple), the braiding `β_{X,X}` lies in the
  commutant of the complement, so Haag duality on `X ⊗ X` forces `β_{X,X} = f ▷ X`.

Model instances (hand arguments from standard representation theory, NOT Lean-checked):

1. **Complement = aether `A_{≤J}`, J ≥ 1/2.** `A_{≤J} = ⊕_{j≤J} V_j ⊗ V_j*` has one isotypic
   projection per `j`; each is central in `End A` and none but 0, 1 is a scalar. By
   `haagDual_unit_left_iff_factor`, Haag duality fails already for the vacuum region.
2. **Region = complement = fundamental `V = V_{1/2}`.** `End V = k` (Schur), so
   `haagDual_self_braiding_local` applies: Haag duality would make `β_{V,V}` a scalar. But on
   `V ⊗ V = V_0 ⊕ V_1` the braiding has the two Hecke eigenvalues `q` and `−q⁻¹` (Kassel,
   *Quantum Groups*, VIII; the corpus Hecke relation `(σ − q)(σ + q⁻¹) = 0`), distinct for
   `q² ≠ −1`. So Haag duality fails. The cause is fusion: `End(X ⊗ Y)` is larger than
   `End X ⊗ End Y`, and the braiding is the extra element.

Reading: in a non-trivially braided QU model, a region and its complement do not factorise, so
Haag duality on open objects fails for the aether complement and for simple complements alike.
This matches the gauge-theory literature, where the algebra of a region has a centre and Haag
duality fails (Casini–Huerta–Rosabal, arXiv:1312.1183, *Remarks on entanglement entropy for gauge
fields*, not held in the library). So E2 restates the presheaf axiom correctly in standard form,
but the QU models do not satisfy that form on open objects. Restriction on the closed sector
End(𝟙_a) stays free (commutative, aether thread #14117); on open objects it needs a choice of
centre (an "electric/magnetic centre" choice in the gauge-theory language), which is a new named
choice, not a derivation.
