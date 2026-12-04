# Gap: flavour p vs n and conjecture C1 (bean `qou-1j51`; `qou-99qc` stays open)

Red-team item D-9 (`docs/audits/2026-12-04-gg-derivation-chain-red-team.md`, report D).
Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/FlavourDecayIsospinCommutator.lean`.
No scored number, witness, dashboard or content block was changed.

## Result in four lines

1. **C1 is not derived.** It is now pinned to one named identification, proved equivalent to it:
   `DecayFunctionalIsWeightTrace q ε ↔ ε = epsIso q`, where `epsIso` is the convention-D
   (pivotal, `K^{⊗3}`) trace over the nucleon charge sector `W_p ⊕ W_n` with the isospin
   commutator `[E,F] = (K − K⁻¹)/(q − q⁻¹)` inserted. **Label: Reading made exact (an iff);
   the identification itself stays Conditional on C1.**
2. **Derived:** on every γγ element the elements carry no flavour. Any functional linear in
   the two weight-space traces equals `(a − b)·tr Γ_p`. The C1 value is `−h·tr Γ_p/[2]³`, and
   on `V³` it is `ε_flavour(V³) = −h·tr V³/[2]³`. All flavour content of the scored ε is the
   single factor `−h/[2]³`.
3. **Negative, scope (b)** (invariant: `photonPair_trace_n_eq_p`, the H₃-isomorphism
   `W_p ≅ W_n`). Each ingredient alone gives zero on every photon pair: the `[E,F]` insertion
   without the `K`-twist, and any `p ↔ n`-symmetric coefficients with or without `K`. A
   separating functional needs both together.
4. **Orientation is not an input:** swapping `u ↔ d` (`K ↔ K⁻¹`) negates ε on every photon
   pair, so `|ε|` is unchanged and so is `Q_β`.

Minimal extra input, isolated: **one sentence.** "The weak vertex enters the nucleon-sector
pivotal trace as the commutator `[E,F]` of the isospin raising and lowering currents."
The u/d doublet itself is arguably not extra input. Convention D's Markov trace is the
`U_q(sl₂)` quantum trace on `(C²)^{⊗n}`, which is already used for the `[2]³` normalisation,
and the TL quotient is the commutant of `U_q(sl₂)` there (Jimbo). This is a Reading, not
formalised here.

A caveat on "minimal". Beyond Cartan-only insertions, the natural `U_q(gl₂)`-equivariant
family on the nucleon sector has one coefficient per isotypic block (`χ_(3)`, `χ_(2,1)`). For
example, `FE` alone acts by `[3]` on the isospin-3/2 block and by `0` on the 1/2 block
(`NucleonWeightSpaceSecondOrder.FEp_sector`). C1 sets both block coefficients equal. That
equality is part of the input. It is stated here and not formalised.

## Literature (library first)

* `library/arxiv-hep-ph-9612303v1`, Klein-Kreisler & Ruiz-Altaba, *The q-deformed quark
  model: quantum isospin and q-hadrons*. Its charge and mass operators are **postulated**
  ("postulated to have trivial coproducts", §4), and flavour splittings come from explicit
  `m_u ≠ m_d` coefficients. This is consistent with item 2: the separation lives in
  coefficients, never in the element.
* `library/reshetikhin-turaev` (pivotal quantum trace); Jimbo 1986 (`U_q(gl_N)`–Hecke
  duality); `arxiv-1607.01632v2` (Gresnigt, SU_q(3) flavour; mass relations, no weak vertex).
* Web search ("q-deformed isospin quark model beta decay weak current"): it found only the
  same model papers and nothing that derives a weak vertex as a weight-space trace.
  Absence-of-evidence, measured on that one query.
* 2026-11-15 audit `one-sided-weak-vertex.md`: there, a one-sided flip is the grading `J` up
  to `q^{∓1}`, and the placement is open. This result is complementary: on the nucleon sector
  the vertex needed for C1 is `[E,F]`, which acts as `±1` (`2T₃`). It is not a braid-side
  element.

## What was tried

* Using the K-twist alone (the Markov trace) as the decay functional. It is a sum, symmetric in
  `p ↔ n`, and it is the mass channel. It does not give the difference.
* Using `[E,F]` without K. It gives zero on every γγ element (proved).
* Using the corpus `EF`/`FE` matrices (`NucleonWeightSpaceSecondOrder`) in the bases of
  `NucleonWeightSpaceTraces`. This gives the concrete `epsIso`, and C1 follows by
  `EFp − FEp = 1`, `EFn − FEn = −1`.

## Verification

`lean -DautoImplicit=false -s 65536 QOU/Nuclear/FlavourDecayIsospinCommutator.lean` exits 0
on the restored cache. `#print axioms` on all 9 new declarations gives
`[propext, Classical.choice, Quot.sound]`. There is no `sorry`, no axiom, no `instance`
(`epsIso_isWeightTrace` is a theorem on purpose) and no `ℝ`.

## What remains open

* **Why the weak vertex is `[E,F]`** inserted in the pivotal trace, rather than another
  `U_q(gl₂)`-equivariant insertion, e.g. unequal isotypic coefficients. This is the C1 content,
  restated. Bean `qou-1j51` stays `todo`.
* The doublet-from-convention-D reading (Jimbo/TL commutant) is not formalised.
* C2, C3 are untouched.

Proposed content change (not made): the `def:`/remark that states the Q_β functional should
say "C1 ⟺ decay vertex = `[E,F]` in the pivotal nucleon-sector trace" and "`ε_flavour =
−h·χ(V³)/[2]³`".
