# N26 as non-split conjugacy classes, shortest word by convention (2026-12-13)

Owner, 2026-12-13: *"N26,... can we fix by saying non-split conjugacy classes, and we write
shortest braid by convention? are needed invariants compatible?"* Milestone `qou-nt00`.
Lean: [`QOU/StandardModel/PureBraidConjugacyClass.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PureBraidConjugacyClass.lean)
(lean-direct exit 0, sorry-free; `#print axioms`: the Part B theorems use no axioms, Part A uses
`propext`, `Classical.choice`, `Quot.sound`). No measured value enters.

## Literature first

- Conjugation is the first Markov move, so conjugate braids have isotopic closures; Markov's
  theorem: closures are isotopic iff the braids are related by conjugation and stabilisation
  (Birman 1974, §2.2, `birman1974`).
- The conjugacy problem in `B_n` is solved (Garside 1969, `garside1969`); the super summit set gives a finite,
  computable invariant of a class (Elrifai–Morton 1994, `elrifai-morton1994`), and Birman–Ko–Lee 1998
  (`birman-ko-lee1998`) give a faster normal form. So "the shortest words of a class" is a finite,
  computable set, and `ℓ_min(C) = min{|w| : w ∈ C}` is a computable class invariant.
- Milnor's `μ̄(123)` of a pure braid with zero pairwise linking is an invariant of the *ordered*
  link; reordering components by an odd permutation negates it (Milnor 1954, `milnor1954`).
- Traces of the Hecke algebra (Ocneanu's Markov trace, the characters `χ_λ`) are class functions
  (Jones 1987, `jones1987`).

## What is proved (Lean)

**Part A, one strand per constituent from independent labels.** At `q = 1` a braid acts on strand
labellings `s : Fin n → L` through its permutation `π`, with diagonal entry 1 exactly when
`s ∘ π = s`. With at least two labels, every labelling survives iff `π = 1`
(`forall_fixed_iff`), equivalently the trace of the label action is `|L|^n` iff `π = 1`
(`trace_eq_card_pow_iff`). With rank two (N46) "the `n` constituents carry independent labels" is
the same statement as "the word on `n` strands is pure". Example: the electron word `σ₀σ₁σ₀`
keeps 4 of its 8 labellings (`electron_word_fixed_labellings`).

**Part B, the shortest class is one class.** The four length-six pure, pairwise `lk = 0`,
non-identity words (the vertex cubes) are conjugate in `B₃`: `Δ V³ Δ⁻¹ = (σ₁σ₀⁻¹)³`, and cyclic
rotations give the other two (`conj_delta_v1_v3`, `conj_v3_v2`, `conj_v1_v4`; equality checked on
the faithful Artin action). Their `μ̄(123)` values `1, 1, −1, −1` are the sign change from the
strand reordering by `Δ`, not different links. The length selection is not empty: `V⁶` is pure,
pairwise `lk = 0` and non-split (`μ̄(123) = 2`), another class, excluded only by length
(`v1_sixth_pure_nonsplit`).

## Are the invariants compatible?

| Quantity used on particle words | Conjugation in `B_n` (fixed `n`) | Markov stabilisation (`n → n+1`) |
|---|---|---|
| Closure link type, components, pairwise linking | invariant | invariant |
| Purity | invariant (`P_n` is normal) | not preserved (stabilised word is not pure) |
| Milnor `μ̄(123)` | invariant up to sign when strands are reordered; `|μ̄|` invariant | invariant as a link invariant |
| Exponent sum (writhe), so `p − m` and the writhe-balanced colour weight of `F_colour` | invariant | changes by ±1 |
| Per-component framing (blackboard self-writhe) | invariant (closure changes by Reidemeister II) | changes on the stabilised component |
| Markov trace, Hecke characters `χ_λ`, labelled RT mass | invariant (class functions) | RT and normalised Markov trace invariant; `χ_λ` of `H_n` is not defined across `n` |
| Mass tower `𝓜(W)` (traces `t_J` on multiplicity spaces, `ω̂_k = J_k/[k+1]^n`) | invariant | depends on `n` |
| Per-strand weight states of the sector mass | invariant if labels move with the strands (conjugate labelled braids) | not defined |
| Crossing energy `p q − m q⁻¹`, i.e. `p + m` = word length | **not** invariant; well defined once the word is a shortest representative, where `p + m = ℓ_min(C)` | not invariant |
| Letter-level data: binding interface letters, γγ construction of a word | **not** invariant; depend on the written word | not invariant |

So the restatement is compatible with everything that is a trace or a link invariant, provided
(i) classes are taken in `B_n` with `n` fixed to the number of constituents, (ii) labels are
transported with the strands (conjugacy of labelled braids), and (iii) the crossing energy is read
on a shortest representative, which is exactly the proposed convention.

## Where it does not fit

1. **The electron word.** `σ₀σ₁σ₀ ∈ B₃` is not pure; it is a Markov stabilisation of `σ₀² ∈ B₂`,
   not a conjugate. Under the restatement the electron is the class of `σ₀²` in `B₂` with lepton
   labels, the same word as the meson, separated by labels (already in the register). Every
   electron number that depends on `n` or on letters (crossing energy `3q` against `2q`, the mass
   tower at `n = 3` against `n = 2`, `H₃` characters) changes. The electron mass itself is CAL-1.
2. **Shortest is not only a convention.** Writing a shortest representative is a convention, but
   choosing the class of least `ℓ_min` among non-split classes with the given linking is a
   selection: `V⁶` passes every other condition. That selection stays a choice.
3. **Strand count.** Part A derives purity from independent labels, but not that a particle link
   has a pure representative at all: a link with braid index above its number of components (the
   Whitehead link) has none. What stays chosen: the particle link has braid index equal to its
   number of components.

## Proposed register wording (for the register thread to adopt or not)

> N26. A bound state of `n` independently labelled constituents is a non-split conjugacy class of
> labelled pure braids in `B_n` with the prescribed pairwise linking; among those it is the class of
> least minimal word length, and its word is written as a shortest representative (convention).
> Derived: purity from independent labels of a rank-two fibre (Part A); on three strands with zero
> linking the least class is unique, the vertex cube (Part B). Chosen: that the particle link has
> braid index equal to its number of components, the least-length selection, and the linking data.

N26 is therefore narrowed, not retired. The electron row (N5) needs a decision before this wording
is adopted.
