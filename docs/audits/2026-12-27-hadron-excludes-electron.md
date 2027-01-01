# `def:hadron` and the electron: the quark-type route is blocked on `def:quark`

Date: 2026-12-27. Owner ruling 12:34Z (recorded in
[`owner-rulings.md`](../coordination/owner-rulings.md)): *Chose "Constituents are
quark types"*. Backups to try afterwards: (b) distinguish by braid word, (c) exclude
lepton words explicitly.

## The problem

[`def:hadron`](../../folio/quantum-observable-universe/particles-defined/hadron.md)
says a hadron is a non-split link with `n ≥ 2` components of knot types `K_i`.
The electron `σ₀σ₁σ₀ ∈ B₃` closes to the positive Hopf link, and `μ⁻ = σ₀⁴σ₁⁻¹`,
`τ⁻ = σ₀⁶σ₁⁻¹` close to two-component non-split links
([`lepton.md`](../../folio/quantum-observable-universe/particles-defined/lepton.md)).
So all three charged leptons meet the definition. The meson `σ₀^{±2}` also closes to
the Hopf link, so the closed link alone cannot separate the electron from a meson.

## Why the chosen route did not go in (no definition was changed)

1. **`def:quark` does not cover the meson's strands.**
   [`quark.md`](../../folio/quantum-observable-universe/particles-defined/quark.md)
   reads: *"A quark is a strand of the Borromean braid `𝓑₃ = (σ₀σ₁⁻¹)³` carrying three
   data"*. The up and down quarks are likewise *"an unknot localized in a color tube …
   within the Borromean link `𝓑₃`"*. The meson
   ([`categorical-meson.md`](../../folio/quantum-observable-universe/particles-defined/categorical-meson.md))
   is `σ₀^{±2} ∈ B₂` with *"a quark and an antiquark"* on its two strands; those are
   strands of `σ₀^{±2}`, not of `𝓑₃`. Restating `def:hadron` as "constituents are
   quarks per `def:quark`" would therefore make the meson not a hadron, while
   `def:categorical-meson` says it is one ("a valence-2 hadron").
2. **Knot type cannot do the work.** Each quark strand closes to an unknot, and both
   components of the electron's Hopf link are unknots too (likewise for `μ⁻`, `τ⁻`).
   "Quark knot type" read literally is "unknot", which the electron satisfies. The
   separating datum has to be strand data, not knot type.
3. **Strand weight alone does not separate either.** `up-quark.md` puts the down
   quark and the electron on the same pivotal line `K = q`, so a weight `2T₃ = −1`
   is carried by electron strands as well as down-quark strands.

The Lean is ahead of the narrative here: `QOU.StandardModel.Particles.Quark`
(`lean/QOU/StandardModel/Particles/Composites.lean`) is pure strand data (weight
`±1`, generation, matter flag) with no reference to `𝓑₃`, and `Meson` already
places a `Quark` and an antiquark on the Hopf strands. What is missing is a
narrative `def:quark` that says the same thing, plus a datum that an electron
strand lacks (colour / baryon number, or a "quark" marker), so that the typing
actually excludes leptons.

**What the owner would need to decide** to enact the chosen route: restate
`def:quark` as a strand carrying the quark data on any braid word (Borromean or
Hopf), and say which datum a lepton strand does not carry. Then `def:hadron` and
`QOU.Hadron` can be restated with `constituents : List Quark` plus a non-splitness
field.

Blast radius when it is enacted: `QOU.Hadron` is consumed by
`knots-particles-confinement/hadron-exists.lean` (its witness is two trefoils,
which are not quarks and must be replaced, e.g. by `π⁺`), `hadron-unique.lean`,
`localized-hadron.lean` and `lean/QOU/Confinement/HadronDisplay.lean`;
116 `.ts`/`.md` blocks mention `def:hadron` / `#hadron`.

## Backups (assessed, not implemented)

**(b) Distinguish by braid word, not closure.** Define a hadron by its word: a
product of constituent sub-words on disjoint strand sets, each a quark strand,
joined by linking letters, with non-split closure. The electron `σ₀σ₁σ₀` permutes
strands by a transposition, so one of its closure components uses two strands;
the meson `σ₀^{±2}` and `𝓑₃` are pure braids, one strand per component. A
"pure braid, one strand per constituent" rule (the N26 pure-braid constituent rule
the meson block already cites) excludes `e⁻` cheaply. Cost: small, one sentence and
a Lean `closurePerm w = 1` field (`components_borromean` already proves it for
`𝓑₃`). It excludes all three charged leptons: `σ₀⁴σ₁⁻¹` and `σ₀⁶σ₁⁻¹` also
end in a transposition letter, so none of the lepton words is pure. Limits: it
excludes them because their words are not pure, not because they are leptons, so a
pure lepton-like word would pass; and it excludes any future hadron whose word is
not pure.

**(c) Exclude lepton words explicitly.** Add "and the word is not a charged-lepton
word `σ₀σ₁σ₀`, `σ₀⁴σ₁⁻¹`, `σ₀⁶σ₁⁻¹` or the antiparticle of one". Works at once and
is checkable in Lean by `decide` on the three words. Cost: trivial to write, but it
is a patch list rather than a reason: it excludes the words up to equality, not up
to conjugacy or Markov moves, so a conjugate of the electron word still passes
unless the clause is stated on conjugacy classes, and each new lepton word must be
added by hand.

**Judgement (mine, not a finding):** (a) remains the right fix once `def:quark` is
made braid-independent; (b) is the best interim, since it is structural and
already proved for `𝓑₃`; (c) only as a stopgap.

## Literature

The split/non-split notion is standard (Rolfsen, *Knots and Links*, §5); nothing in
the library defines "hadron" for closed braids, so the fix is a choice of this
paper, not a citation.
