/-
  Confinement level as a structural input.

  `ConfinementLevel K` records the confinement level `ℓ(K, q_0) ∈ ℕ` of a
  knot or braid `K` (`def:confinement-level`, which names this declaration
  as its Lean reference).

  The truncation bound of `conj:graded-hecke-energy-truncation-bound`
  (the mass-spectrum generating function `P_K(q)` has at most
  `ℓ(K, q_0) + 1` nonzero grades) is open and is not encoded here: the
  GS-filtration descent of the Markov trace it rests on
  (`conj:gs-graded-markov-trace-existence`) is not yet formalised.

  Refs:
    [khovanovlauda2009] Khovanov–Lauda 2009 — KLR algebras
    `def:confinement-level` — homological boundedness
-/

import Mathlib.Data.Nat.Basic

namespace QOU.BraidsAndKnots

/-- The confinement level `ℓ(K, q_0) ∈ ℕ` of a knot/braid `K` at
    the aether value `q_0`.  Defined here as a structural input
    via class hypothesis; the genuine definition lives in
    `def:confinement-level` (homological boundedness of `𝔐_K`
    under the jet/filtration order). -/
class ConfinementLevel (K : Type*) where
  /-- The confinement level — a natural number. -/
  level : ℕ

end QOU.BraidsAndKnots
