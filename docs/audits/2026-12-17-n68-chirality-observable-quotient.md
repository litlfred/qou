# N68 across q = ±1: chirality excludes the symmetric points; the residual is faithfulness

Date 2026-12-17. Brief 4 of the N-table wave (root N68, "pre-transcription simplicity across q = ±1").
Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/N68ChiralityTranscribedSimplicity.lean`
(0 sorry, axioms `propext`, `Quot.sound` only; the categorical lemma uses none).

## Result

N68 says End_C(V₀) = R·id. The merged theorem `thm:braiding-naturality-simplicity-and-euler-divided-powers`
left two gaps: the symmetric points q = ±1, and the lift from the transcribed doublet back to C.

1. **q = ±1 is not a model.** Axiom 5 of `def:quantum-observable-universe` demands two-strand chirality,
   τ(β) ≠ τ(β⁻¹). On the rank-two Drinfeld–Jimbo braiding this is exactly q − q⁻¹ ≠ 0
   (`dj_chirality_iff`, `dj_symmetric_point_not_chiral`). The q = 1 independence witness of the merged
   theorem drops axiom 5b, so it is a witness about the other axioms, not about models.
2. **Over a domain, chirality gives simplicity of the transcribed doublet**
   (`n68_transcribed_simplicity_of_chirality`): c_q-natural ⇔ scalar. No hypothesis on q beyond axiom 5.
   Over a ring with zero divisors this fails (the merged product-ring witness at q′ = (q, 1)).
3. **Naturality is free.** Every endomorphism in a braided category commutes with the self-braiding, and
   a monoidal functor transports this (`transcribed_endo_braiding_natural`). So τ(End_C(V₀)) ⊆ R·id.
4. **The observable quotient of End_C(V₀) is R** (`transcriptionCharacter`,
   `observational_quotient_is_scalar`): τ(x) = χ(x)·id for a surjective ring homomorphism χ, and
   x ∼ y in the sense of `prop:ontological-transcription-counting-ring` iff χ(x) = χ(y), for any readout
   with regular loop value. Hence **N68 holds in the observable quotient C_τ** that
   `def:quantum-universe` already introduces ("modulo ker τ").
5. **N68 in raw C is exactly faithfulness of τ on End_C(V₀)** (`n68_iff_transcription_faithful`).
6. **Honest negative: it is not forced** (`n68_jet_counterexample`). With End = R[ε], τ(ε) = 0, all
   conditions on the transcribed model hold for every q and N68 fails. No pre-transcription condition
   weaker than faithfulness on End(V₀) can work, since it is equivalent.

## What this does to the table

Owner ruling 2026-12-17 (relayed): narrow the row to the residual and keep it counted. Applied. The
paragraph below is the original proposal; the open follow-up is the card to merge N68 into the fusion
rule's hypothesis, now that the snake step is proved.

N68 stops being a root: it is derived on C_τ from axiom 5, rank two (N46) and R a domain; in raw C it is
the statement "τ is faithful on End(V₀)", which `prop:fusion-rule-semisimple` already assumes in the
stronger form "faithful on End(V₀ ⊗ V₀)" (faithfulness on End(V₀ ⊗ V₀) implies it on End(V₀) by the snake
identity; now in Lean as `faithful_on_end_of_faithful_on_end_tensor`, using only the monoidal structure of C, a monoidal τ and one zig-zag identity of the self-pairing (ε, η) that `def:fundamental-object` supplies: no braiding, no Λ² condition, no rigidity of other objects). Counted choices 16 → 15,
roots 7 → 6, if the owner accepts "holds on the observable quotient" as the paper's meaning of N68.
The fusion conjecture is untouched: it concerns End(V₀ ⊗ V₀), where naturality alone gives the Hecke
centraliser, not R × R.

Dependencies that remain: rank two (N46); the Drinfeld–Jimbo normal form of τ(β) (`thm:su2-emergence`);
R a domain (the linearly ordered patches are).

## Literature

- Tensor ideal ker τ and the quotient C/ker τ: standard (Etingof–Gelaki–Nikshych–Ostrik, *Tensor
  Categories*, §8; Deligne 1990 for fibre functors). The paper's `def:quantum-universe` already cites the
  construction with Cooper–Long 1997 and Bigelow 1999.
- Schur simplicity of the standard U_q(sl₂) doublet for q not a root of unity: Reshetikhin–Turaev 1990;
  Jimbo 1986. The ring-level statement with the exact three entry equations is the merged theorem.
- Not searched beyond the corpus: a published statement of item 5 in this exact form.
