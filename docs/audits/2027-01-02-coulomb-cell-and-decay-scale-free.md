# Rows 15 and 34: the Coulomb cell and the decay scale are free (2027-01-02)

Thread "Narrow the mass tower's unknowns". Lean only, no page text (owner card 2027-01-02 09:30Z, "Yes, Lean and notes, no page text"). Lean: `QOU/Nuclear/CoulombCellLengthOrCharacter.lean`, `QOU/Nuclear/DecayScaleOrderMatching.lean`.

## Literature

- Every homomorphism from the braid group B_n (n ≥ 2) to an abelian group factors through the abelianisation B_n → ℤ (the exponent sum), because the braid relation makes all generators conjugate: Kassel & Turaev, *Braid Groups*, GTM 247 (2008), §1.1. This is the fact behind `char_eq_of_braid`.
- Word length and minimal crossing number of braids as non-multiplicative invariants: Kassel & Turaev, §6 (the Garside normal form).

### What decides between the two rules

- **The cancel rule is exactly "the size is a function of the braid".** In the braid group (crossings as
  morphisms of a braided category, as in S0) a crossing followed by its inverse is the identity. A size that is
  multiplicative and a function of the braid is a homomorphism to units, so it sends σ τ^-1 to 1 whenever σ and
  τ have the same size (Lean `vertex_size_one`; with value q^2 it forces q^2 = 1, `sq_eq_one_of_vertex_sq`).
  Every homomorphism from B_n (n >= 2) to an abelian group factors through the writhe, so such a size is q^writhe.
- **The mirror rule counts the crossings of the diagram**, not of the braid: q^(number of crossings). That is
  multiplicative on words but not on braids (σ σ^-1 would get q^2, not 1). The mirror-blind size that IS a
  function of the braid, q^(minimal word length), gives the vertex q^2 too, but it is not multiplicative.
- **W0 and the pivotal/ribbon structure do not decide.** Duality (W0: the antiparticle is the dual strand) sends
  a crossing to a crossing of the same sign, (c_{V,W})* = c_{W*,V*}, so it never relates σ to σ^-1. The pivotal
  structure fixes dimensions of objects, not scalar sizes of crossings. Bar (q -> 1/q, with N32: antiparticles
  read at 1/q) is satisfied by both rules.

### Verdict

Not derived, and not free in the old sense: it cuts to a sharper choice.
- If the Coulomb cell is a multiplicative size of the vertex as a braid (a morphism), it is 1, not q0^2.
- The value q0^2 needs the cell to count crossings of the diagram (each pair-production vertex drawn with two
  crossings, each of size q), which is a reading of the diagram, not a property of the morphism.
So the one choice left in row 15 is "the Coulomb cell counts diagram crossings". The value is Carl's constant;
nothing changes without his tap.

### Follow-up (2027-01-02): does anything make the cell count crossings?

Lean `CoulombCellLengthOrCharacter.lean` (compiles, no sorry):
- `char_eq_of_braid`: the braid relation σ₀σ₁σ₀ = σ₁σ₀σ₁ makes every character (a size that multiplies
  along composition, valued in a commutative group) agree on σ₀ and σ₁. So `vertex_char_one`: every
  character gives σ₀σ₁⁻¹ the size 1, with no assumption on the generators' sizes.
- `mirror_char_sq_one`: a character that gives a crossing and its inverse the same size has size² = 1.
- `crossing_count_not_braid`: σσ⁻¹ and the empty word are the same braid with counts 2 and 0.

So c = q² holds only for a size that is not multiplicative: the crossing count of the written word
(a function of the word, `both_weights_exist` on main), or the minimal word length q^ℓ(β) (a function of
the braid; σ₀σ₁⁻¹ is reduced, so ℓ = 2). Nothing in the model says whether the Coulomb cell is
multiplicative or a length: the axioms are statements about morphisms, the vertex is written as the
word σ₀σ₁⁻¹, and both kinds of size exist. Verdict: **free**; the one choice is "the Coulomb cell is a
length (crossing count), not a character". Carl's constant; no page change proposed.

## Row 34
### New: the defined scale contradicts premise H as worded

Premise H (owner, 2026-12-07 20:15Z): a ratio of two physical masses is the ratio of their class masses.
Taken literally, the electron enters with its whole class mass [4]/q³.

**Theorem (`c3_contradicts_literal_H`).** Literal H, premise N, the electron class mass [4]/q³, and C3
with the rewrite-channel unit and count [2]² cannot all hold at any q > 0 (with m_e, T, ε, κ ≠ 0).
Proof: C3, N and H force E, which here reads (q + q⁻¹)²(q² + q⁻²) = q² − 1; the left side minus the right
is q⁴ + q² + 3 + 2q⁻² + q⁻⁴ > 0.

So the number is **not free** under the rules as worded: literal H and N fix it, at
Λ_H = m_e·T·q³/[4], that is m_n − m_p = 0.0358 MeV at q₀. This is below m_e, so under literal H the free
neutron could not β-decay. (Stated as a consequence only; nothing here is chosen by it.)

The defined Λ departs from H in one place: it compares the split, which is first order in q − q⁻¹, with
the electron's first-order channel m_rw instead of its whole mass ("channel-wise H"). The [2]² count is the
other channel of the same skein split [4]/q³ = m_rw + q⁻⁴[2]², so it comes with that reading.

### Verdict

Cut to one choice: **channel-wise H** (compare a mass difference that is first order in q − q⁻¹ with the
electron's rewrite channel). Given that one reading and N, the count and the tower are fixed by rules
already adopted, and the number follows. N stays a definition (the production mass cannot see isospin).

The owner's 2026-12-07 ruling adopted H together with the rewrite-channel unit, so the paper already
uses channel-wise H without naming it. Carl's card: name it (no number moves), or follow literal H
(the split becomes 0.0358 MeV).

### Follow-up (2027-01-02): is channel-wise H forced?

Lean `DecayScaleOrderMatching.lean` (commutative ring, domain of characteristic 0 for the last three,
no fractions, compiles, no sorry):
- `electron_class_split`: [4]/q³ = m_rw + q⁻⁴[2]², the rewrite channel m_rw = [2](q − q⁻¹)q⁻² being the
  only part of first order in h = q − q⁻¹.
- `channels_at_one`: at q = 1 the whole class and the other channel are 4, the rewrite channel is 0.
- `literal_ratio_zero_at_one`, `other_channel_ratio_zero_at_one`: a split that is h times something has
  ratio 0 at q = 1 against either channel that does not vanish.
- `channel_ratio_at_one`: against the rewrite channel, with h cancelled, the ratio at q = 1 is 2Te.

So channel-wise H is exactly **order matching**: compare the split with the one channel of the electron
that is of the same order in h, so that the ratio stays finite and nonzero as q → 1. Nothing already in
the model states order matching (H as worded compares whole class masses, and N and the count do not
touch the denominator). Both readings have models: literal H with N fixes the split at Λ_H; channel-wise H
gives Λ. Verdict: **free**, restated as "a mass difference of first order in h is compared with the
electron's first-order channel". The choice between them was never made by their numbers.
