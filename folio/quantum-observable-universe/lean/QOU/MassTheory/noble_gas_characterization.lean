import Mathlib.Data.Nat.Notation

/-!
# QOU.Archimedean.noble_gas_characterization — noble gas iff full-of-curls

**Remark** ([`rem:noble-gas-characterization`](../../../quantum-observable-universe/archimedean-universe/noble-gas-characterization.md)).

*An atom `𝓐(p, n)` is a **noble gas** if and only if its electron
cloud `p · T_{2,3}` decomposes as a disjoint union of closed sub-Hopf
links — i.e. every shell is topologically full of curls.*

The Lean encoding uses an abstract `AtomLike` structure with two
predicates:

  * `IsNobleGas a` — physical noble-gas predicate (chemically inert).
  * `IsFullOfCurls a` — topological predicate ("`p · T_{2,3}` admits
    a closed-sub-Hopf-link decomposition with monotone nesting").

**Not proved.** The iff is *assumed*: it is the class field
`claim_noble_iff_curls`, and `noble_gas_characterization` projects it. Both
sides are abstract `Prop`s chosen by the instance, so the declaration records
the remark's reading and establishes nothing; the block is a remark, not a
proposition.  Concretising `IsFullOfCurls` to the
explicit `S₁ ⊔ … ⊔ S_k` decomposition with `S_i = 2·n_i² · T_{2,3}`
plus monotone nesting `n_1 < … < n_k` is downstream work once the
underlying knot-theoretic structures (`HopfLink`, `T_{2,3}`,
`SubLink`) have been Lean-translated.

-- Ref: [leitner2026] quantum-observable-universe/archimedean-universe/noble-gas-characterization.md
-/

namespace QOU.Archimedean

/-- Abstract atom record: a stable nucleus (`def:stable-nucleus`) with
    proton/neutron counts and the topological data of its electron
    cloud `p · T_{2,3}`. -/
class AtomLike where
  /-- Proton number. -/
  Z : ℕ
  /-- Neutron number. -/
  N : ℕ
  /-- Stability witness: only stable nuclei are admitted. -/
  stable : Prop
  /-- Topological noble-gas predicate: the electron cloud decomposes
      as a disjoint union of closed sub-Hopf links with monotone
      nesting (`p · T_{2,3} = S_1 ⊔ … ⊔ S_k`, each
      `S_i = 2 n_i² · T_{2,3}`, with `n_1 < … < n_k`). -/
  IsFullOfCurls : Prop
  /-- Physical noble-gas predicate: chemically inert. -/
  IsNobleGas : Prop
  /-- Manuscript characterisation: for stable atoms, noble-gas status
      coincides with the full-of-curls topological decomposition. -/
  claim_noble_iff_curls : stable → (IsNobleGas ↔ IsFullOfCurls)

/-- **Noble gas ⟺ full-of-curls — assumed, not proved**
    ([`rem:noble-gas-characterization`]). Projects the class field
    `claim_noble_iff_curls`: the iff is a hypothesis carried by the
    `AtomLike` instance, not a result established here. Concretising either
    side to explicit Hopf-link enumeration is downstream work. -/
-- Ref: [leitner2026] quantum-observable-universe/archimedean-universe/noble-gas-characterization.md
theorem noble_gas_characterization [a : AtomLike] (h_stable : a.stable) :
    a.IsNobleGas ↔ a.IsFullOfCurls :=
  a.claim_noble_iff_curls h_stable

end QOU.Archimedean
