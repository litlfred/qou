# Preregistration: fundamental named choices N1, N46, N26, N5, N32 (2026-12-13)

Thread "Close fundamental named choices", epic `qou-4iop`, beans `qou-pe7z` (N1), `qou-916b` (N46), `qou-p9vd` (N26), `qou-mqag` (N5), `qou-051k` (N32). Written before any new computation or Lean in this thread.

## What was already on record (read first)

- N1: `PhotonSupportAndMinimalNeutral.lean` (no single crossing is neutral; the neutral two-letter words are the four `σ_i^ε σ_j^{-ε}`), `PhotonVertexConjugacyGauge.lean` (the four are conjugate in `B₃`), the 2026-12-05 attack-vectors audit (photon span = `H_{σ₀}·H_{σ₁}`, the Bruhat interval below `σ₀σ₁`).
- N46: `FibreRankGrowth.lean` (`polyBounded_iff_eq_two`, `two_le_of_nonneg`, `rank_three_not_polyBounded`); Bichon 2003 (fibre functors in every rank `n ≥ 2`).
- N32: `docs/audits/2026-12-07-antiparticle-cp-image.md` (CP image mass is the bar image; dual weights inert), `2026-12-12-z-n-twist-over-dimension-and-n32.md` (antiparticle = mirror, not dual).
- N26, N5: 2026-12-05 attack-vectors audit (N5 recurrence never truncates; N26 as first worded fails on its own table), census 2026-12-12 (genus shift `m = g + 1` is a new pairing premise).

## Claims to test, with what counts as success or failure

1. **N46 as a minimality principle (Lean).** Among Clebsch–Gordan rank data with non-negative ranks, polynomial growth holds exactly when the fibre rank is the least rank that occurs. Success: a sorry-free Lean equivalence over `ℤ`, no `q`, no measured value. Failure: the equivalence needs a further hypothesis; then I report which one. Either way N46 stays a choice (Bichon: every rank `n ≥ 2` satisfies the axioms); the result can only restate it.
2. **N46 as published mathematics.** Look for a published notion that N46 is. Candidate: polynomial growth of the discrete dual in the sense of Banica–Vergnioux (growth estimates for discrete quantum groups), with free orthogonal quantum groups `A_o(n)`, `n ≥ 3`, of exponential growth. Success: a precise citation and a stated gap (their setting is a compact quantum group with a `*`-structure; ours is algebraic). Failure: no exact match.
3. **N1 up to the conjugacy gauge.** Combine the two existing Lean files into one statement: every shortest non-trivial neutral word of `B₃` is conjugate to `V`. Success: sorry-free corollary. This does not retire N1: what stays chosen is that a photon is `1` plus the Bruhat interval below the vertex.
4. **N32 and CPT.** Check whether time reversal (word reversal) together with the dual weights can compensate the mirror at fixed `q`. Prediction: no; word reversal preserves the trace (`markov_reverse`), so the CPT image has the bar mass, and N32 stays a premise. Record only.
5. **N5 pairing `m = g + 1`.** Test whether a rule from the corpus picks this pairing: lepton word times the meson `σ₀²`, and exponent conservation in the decays `W → ℓ ν̄`. Prediction: exponent counting does not match (`2g + 2 ≠ 2g − 1`), so a scope (a) negative. Record only.
6. **N26.** No new attack planned beyond a status line; the pure-braid rule has no outside source (2026-12-05 dependency audit).

No register row is edited in this thread; wording changes go to the thread "Close the N-table choices" through the coordinator, and any change to a row is put to the owner on a card.

## Addendum 12:55Z, before any work on it: G9 `charge_Q` (identification versus choice)

Assigned from the Derived-versus-Conditional audit (PR #14074 §6, group G9). The scorecard row claims `Q(p), Q(n) = +1, 0` from "`Q = writhe/2` with `c = 1/2`", labelled Derived; the basis witness `u1-hypercharge-assignment` itself records `match_Q: false`, `match_I3: true` (nucleon writhes `+1, −1`).

Claims to test:

7. **"`Q = writhe/2`" is not the electric charge.** With the witness's nucleon writhes it gives `±½`, which is `T₃`, not `(1, 0)`. Expected: confirmed by arithmetic; the row's text is wrong, not just its label.
8. **What `(1, 0)` actually rests on.** Prediction: `2Q = w + Y` (Gell-Mann–Nishijima with `2T₃ := w`), with the baryon hypercharge `Y = 1` coming from the photon-stabiliser condition on a doublet vacuum (`Y_V = 1`) and the determinant condition `2Y_V + 3Y_W = 0`, i.e. from N12 (vacuum in `V`), N46 (rank two), N34 (rank three, volume form), with N37 fixing the sign. Success: a sorry-free Lean theorem over a commutative ring, no field, no measured value. Then the row is Conditional on N12, N34, N46, not Derived.
9. **Identification versus choice (owner note 12:48Z).** Sort each input into (i) term definitions / identifications (not Lean-provable, not conditions), (ii) named choices, (iii) proved steps. Expected identifications: `2T₃ := w`, and "electric charge := the generator `T₃ + Y/2` of the photon stabiliser". Expected choices: N12, N34, N46. If any identification is in fact carrying content that could be false within the model, call it a choice instead.

## Addendum 13:30Z: N1 support from the vertex (owner "work all tractable", coordinator note 12:55Z)

Literature: for a parabolic subgroup product `W_I W_J` with lengths adding,
`T_x T_y = T_{xy}`, so `H_I H_J` is spanned by `T_w`, `w ∈ W_I W_J`
(Geck–Pfeiffer 2000, §4.4 and §2.1; Humphreys 1990 §7.4). For `I = {s₀}`,
`J = {s₁}` this set is `{e, s₀, s₁, s₀s₁}`.

10. **Claim.** The photon support `span{1, σ₀, σ₁, V}` is the
    `(R[σ₀], R[σ₁])`-sub-bimodule of `H₃(q)` generated by `V = σ₀σ₁⁻¹`: the
    vertex's first letter acting on the left and its second letter acting on the
    right. Prediction: `σ₀V = hV + σ₁⁻¹`, `Vσ₁ = σ₀`, `σ₀Vσ₁ = hσ₀ + 1`, and
    these with `V` span the same module; letters on the wrong side (`σ₁V`,
    `Vσ₀`) leave it. Pass: exact identities, sorry-free Lean over any
    commutative ring. Fail: the generated bimodule differs from `F₁`.
    Even on a pass, N1 becomes the reading "support = bimodule generated by the
    vertex under its own letters", not a theorem from nothing.

## Addendum 13:05Z: N46 by coamenability (owner "do so on coamenable", "we just have the ∫_A")

Written after the first Lean compile of `FibreCoamenability.lean`, so this addendum is a
record, not a preregistration. Claim 11: with only the integral `∫_A`, define coamenability
by the algebraic Kesten form `n^{2k} ≤ C(k+1)^m ∫_A χ^{2k}` with `∫_A χ^{2k} = Cat_k`
(Temperley–Lieb invariants). Then coamenable ⇔ `n ≤ 2`, so with admissibility `n = 2`.
Literature: Banica 1996 (fusion rules of `A_o(n)` are `SU(2)`'s), Kesten–Skandalis criterion
proved by Banica 1999 and stated in Kyed 2008 Thm 4.3–4.4 (`n ∈ σ(Re χ)`; uses the C*-norm),
Banica–Vergnioux 2009 Prop 2.1. Flag: the step "moment rate = coamenability" needs norms;
here the moment form is the definition, so nothing analytic is used.
