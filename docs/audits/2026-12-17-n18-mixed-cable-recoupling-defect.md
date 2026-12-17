# N18 and the spin-½ 6j associator: weights forced, extensivity not

Date 2026-12-17. Owner lead (relayed by the coordinator): does N18's residual, extensivity through a
mixed-shape `(2,1)` cable "without imposed channel conditioning", reduce to the U_q(sl₂) 6j identity?
Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/N18MixedCableRecouplingDefect.lean`.

## Answer

Half. Scope (a) statements only.

1. **The weights are forced.** The squared 6j entries 1/[2]² and [3]/[2]² are the Temperley–Lieb
   relations: with e₁² = δe₁ and e₁e₂e₁ = e₁, e₁(δ − e₂)e₁ = (δ² − 1)e₁ (`tl_recoupling_weights`).
   The channel weight τ(e) = [3]/[2]² that Wave-4A (`BornGnsTotalityChannelFusionAndGaloisCptN20N18N32`)
   takes as the trace of an imposed central idempotent is therefore derived, not imposed. This is a
   derivation of the number from relations the corpus already has, not a new identification.
2. **Extensivity is not forced; the defect is exact.** On the rank-two multiplicity space of the hook,
   a piece on strands (12) is diagonal in one path basis and a piece on (23) in the other, related by
   the cleared matrix F = [[−1, [3]], [1, 1]], F² = [2]². Then (`mixed_cable_defect`)

       2·Tr(A F B F) − [2]²·Tr A·Tr B = −([2]² − 2)(a₀ − a₁)(b₀ − b₁).

   Over a domain with [2]² ≠ 2 the trace factorises across the cable iff one piece is scalar on the
   hook (`mixed_cable_multiplicative_iff`). [2]² − 2 = q² + q⁻², which is positive for real q.
3. **Consequence for N18.** The mixed-cable clause cannot be proved as an identity of the unconditioned
   Markov trace: it fails for every pair of pieces that both resolve the hook. What N18 chooses is thus
   precisely the conditioning (or equivalently, defining the cost as additive there). The recoupling
   lead reproduces and explains the Wave-4A defect τ(e)(1 − τ(e)); it does not remove the choice.
   N18 stays active. The table row could be sharpened with the exact obstruction (owner's call).

## Past the obstruction: which pieces are scalar on the hook (owner: "try")

- **Central pieces pass, structurally** (`central_piece_balanced`): if z commutes with the block's
  matrix units and τ is a trace, the two diagonal weights of z agree. Full twists and symmetric
  functions of the Jucys–Murphy elements are of this kind, so extensivity through the cable is
  derived for them. Only traciality and centrality are used.
- **Generators fail** (`generator_site_trace`, `generator_site_defect`): σ₁ is diag(−q⁻¹, q) in the
  (12) basis, σ₂ likewise in the (23) basis; the glued trace is the Coxeter character −1 and the
  defect is −([2]² − 2)[2]², nonzero for real q. Scope (a).
- **Use-site census (read-only grep census, 2026-12-17): no load-bearing use site found.** No
  accuracy row, mass formula or nuclear/baryon/octet value was found to depend on additivity or
  multiplicativity across a (2,1) or other mixed cable. Production gluings are through one strand
  (`atom_braid_word_3A`, the colour-fidelity tower's `#` clause) or a projector-carrying one-row
  cable; the octet cut is "not wired into production compute"
  (`docs/audits/2026-12-11-colour-octet-cable-cut.md`). The nearest thing is the sequential-capture
  TL sweep (`computations/probes/cable_cut_rank/RESULTS.md`), where wide cuts exist but the word is
  evaluated whole and the factorisation hypothesis was already refuted. This is "not found with
  these searches", not a proof of absence. Not traced: the eightfold octet baryon masses, the lepton
  generation rows, the T1/T2 full-twist coupler brief. The pieces on hand (nucleon words, V³ bonds,
  the half twist σ₀σ₁σ₀) are non-central by form; their hook matrices were not computed.
- **Reading.** The mixed-cable clause of N18 currently has no consumer: where extensivity is used
  the cable is one strand. The statements "sl₂ cables carry only one-row pieces" concern
  projector-carrying colour cables; an uncoloured three-strand window still has the hook block, and
  no block reconciles the two readings.

## Quantum pressure, backscatter and jets (owner lead, relayed)

- **Pressure does not switch the defect off** (`defect_coefficient_forms`). With Q = [2] − 2 the bulk
  pressure and h = q − q⁻¹ the backscatter scalar, [2]² − 2 = Q(Q + 4) + 2 = h² + 2. At q = 1 the
  coefficient is 2: non-extensivity across the hook is the classical S₃ recoupling; the deformation
  adds h².
- **The defect is a product of reaction coefficients** (`reaction_defect`). Writing two-strand pieces
  as A = α + βσ₁, B = α′ + β′σ₂, the defect is −([2]² − 2)[2]²·ββ′. The scalar parts never enter.
  The backscatter combination σ − σ⁻¹ = h·1 has β = 0, so a functional built only from backscatter
  scalars is extensive across the hook. Whether β is the frame coaction δ_X / act_X of the corpus was
  not checked against those definitions.
- **Jets.** In η = ln q: [2]² − 2 = 2cosh 2η, splitting of a crossing [2] = 2cosh η, both nonzero at
  order η⁰. For the generator site extensivity fails at jet order zero; no order of the (q − 1)-adic
  filtration restores it. Not computed: the jet order for other use sites (census pending), and the
  dispersion function of the vertex operators.

## Frame coaction and the row (2026-12-17, later)

- **β is not the frame coaction.** δ_X : X → A ⊗ X of `def:quantum-universe` is a morphism, natural
  for every morphism of C, so it commutes with every α + βσ whatever β is. β is the non-central
  component of a piece in the two-strand Hecke algebra.
- **Row.** Owner, verbatim, "do so": the mixed-cable clause is dropped from what N18 chooses (no
  consumer found); the row keeps the exact failure statement. N18 stays counted for slot levels.

Not covered: slot levels (the second clause of N18); cables of other mixed shapes (the same argument
gives Tr(A₀B₀) for the traceless parts on any multiplicity space, not formalised); the Graham–Lehrer
bridge filtration (filtration worker's F-C).

## Literature and corpus

- Kirillov–Reshetikhin 1989 (q-6j as q-Racah); Kauffman–Lins 1994 ch. 7 (recoupling in TL); the
  2 × 2 spin-½ matrix is the standard example in both.
- Corpus already has 6j content: `QOU/MassTheory/MTower/FaceWeightQ6j.lean`,
  `QOU/MassTheory/RacahSchultenGordon*.lean`, `mass-endomorphism/q-tetrahedron-algebra-leonard-hinge-bridge.md`,
  `mass-endomorphism/channel-rotation-askey-lit.md` (not audited here for overlap with AW(3)).
- The generic 6j infrastructure is being added by a sibling under `MathlibExt/QuantumSixJ/`; this
  module is self-contained and should get a bridge lemma to it.
