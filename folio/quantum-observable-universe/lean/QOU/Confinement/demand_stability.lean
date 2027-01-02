/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `QOU.Confinement.demand_stability` — Demand Profile and Nuclear/Atomic Stability (`qou-j540`)

**Canonical declaration** for content block
[`prop:demand-stability`](../../../quantum-observable-universe/nuclear-interactions/demand-stability.md):
*Demand profile determines nuclear and atomic stability*.

## Algebraic Upgrades (`qou-j540` + `§7c` + `§3b-cond`)

1. **Namespace Resolution Fix:** Placed in `namespace QOU.Confinement` matching
   `demand-stability.ts` (`lean.ref: "qou:QOU.Confinement.demand_stability"`), with backward-
   compatible aliases exported in `QOU.ParticleInteractions`.
2. **Concrete 6-Basis Demand Functional (`nfDemandMag`):** Over any ordered commutative ring
   `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `Real.*`), defines
   `nfDemandMag c = ∑ i : Fin 6, max (-c i) 0` and `IsShellClosedNF c := ∀ i, 0 ≤ c i`.
3. **Unconditional Discharge of Clause 2 (`shell_closed_iff_nfDemandMag_eq_zero`):**
   Proves unconditionally that `IsShellClosedNF c ↔ nfDemandMag c = 0` — removing the raw
   `dem_mag = 0` axiom previously packed into `PeriodicTableDemandConjecture` and deriving
   `ctx.dem_mag ctx.Z ctx.N = 0` from non-negativity of the normal-form coordinates.
4. **Unconditional Single-Channel Beta-Demand Monotonicity (`nfDemandMag_lt_of_more_neg_e_channel`):**
   Proves that when non-$e^-$ channels are shell-closed (`0 ≤ c i` for `i ≠ 5`) and
   `c_n 5 < c_p 5 ≤ 0`, total demand satisfies `nfDemandMag c_p < nfDemandMag c_n`.
5. **Non-Vacuous `§3b-cond` Hypothesis Class (`0` Global Instances + `trivialModel`):**
   Carries the open `(Z, N)` landscape optimality hypotheses in `PeriodicTableDemandConjecture`
   with zero global instances (`AGENTS.md` Rule 13a) and a constructive `trivialModel` witness.

-- Ref: [leitner2026] folio/quantum-observable-universe/nuclear-interactions/demand-stability.ts
-- Ref: [jones1987] Jones, Ann. Math. 126, 335 (1987)
-/

set_option autoImplicit false

namespace QOU.Confinement

open scoped BigOperators

section AlgebraicDemand

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Demand magnitude `|dem(c)| = ∑_{i=0}^5 max(-c_i, 0)` of a 6-basis normal-form vector `c`. -/
def nfDemandMag (c : Fin 6 → R) : R :=
  ∑ i : Fin 6, max (-c i) 0

/-- Shell-closure predicate: every normal-form coordinate `c_i` is non-negative (`dem(c) = ∅`). -/
def IsShellClosedNF (c : Fin 6 → R) : Prop :=
  ∀ i : Fin 6, 0 ≤ c i

/-- Every summand `max (-c_i) 0` is non-negative, so `0 ≤ nfDemandMag c`. -/
theorem nfDemandMag_nonneg (c : Fin 6 → R) : 0 ≤ nfDemandMag c := by
  unfold nfDemandMag
  exact Finset.sum_nonneg (fun i _ => le_max_right (-c i) 0)

/-- Each single-channel demand `-c_i` is bounded above by `nfDemandMag c`. -/
theorem neg_coord_le_nfDemandMag (c : Fin 6 → R) (i : Fin 6) :
    max (-c i) 0 ≤ nfDemandMag c := by
  unfold nfDemandMag
  exact Finset.single_le_sum (fun j _ => le_max_right (-c j) 0) (Finset.mem_univ i)

/-- **Unconditional Clause 2 of `prop:demand-stability` (`shell_closed_iff_nfDemandMag_eq_zero`):**
A 6-basis normal-form vector `c` is shell-closed (`∀ i, 0 ≤ c i`) if and only if its demand
magnitude vanishes (`nfDemandMag c = 0`). -/
theorem shell_closed_iff_nfDemandMag_eq_zero (c : Fin 6 → R) :
    IsShellClosedNF c ↔ nfDemandMag c = 0 := by
  constructor
  · intro hclosed
    unfold nfDemandMag
    apply Finset.sum_eq_zero
    intro i _
    have hle : -c i ≤ 0 := neg_nonpos.mpr (hclosed i)
    exact max_eq_right hle
  · intro hzero i
    have hnn : ∀ j ∈ (Finset.univ : Finset (Fin 6)), 0 ≤ max (-c j) 0 :=
      fun j _ => le_max_right (-c j) 0
    have hall := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp hzero
    have hi : max (-c i) 0 = 0 := hall i (Finset.mem_univ i)
    have hle : -c i ≤ 0 := by
      calc
        -c i ≤ max (-c i) 0 := le_max_left (-c i) 0
        _ = 0 := hi
    exact neg_nonpos.mp hle

/-- If only channel `5` (`e⁻ = σ₀σ₁σ₀`) can be negative while channels `0..4` are non-negative,
then `nfDemandMag c = max (-c 5) 0`. -/
theorem nfDemandMag_eq_channel5_of_nonneg_init (c : Fin 6 → R)
    (hinit : ∀ i : Fin 6, i ≠ 5 → 0 ≤ c i) :
    nfDemandMag c = max (-c 5) 0 := by
  unfold nfDemandMag
  rw [Fin.sum_univ_six]
  have h0 : max (-c 0) 0 = 0 := max_eq_right (neg_nonpos.mpr (hinit 0 (by decide)))
  have h1 : max (-c 1) 0 = 0 := max_eq_right (neg_nonpos.mpr (hinit 1 (by decide)))
  have h2 : max (-c 2) 0 = 0 := max_eq_right (neg_nonpos.mpr (hinit 2 (by decide)))
  have h3 : max (-c 3) 0 = 0 := max_eq_right (neg_nonpos.mpr (hinit 3 (by decide)))
  have h4 : max (-c 4) 0 = 0 := max_eq_right (neg_nonpos.mpr (hinit 4 (by decide)))
  rw [h0, h1, h2, h3, h4]
  ring

/-- **Single-Nucleon Beta-Demand Strict Inequality (`nfDemandMag_lt_of_more_neg_e_channel`):**
When channels `0..4` are non-negative on both `c_p` and `c_n` and `c_n 5 < c_p 5 ≤ 0`,
`nfDemandMag c_p < nfDemandMag c_n`. -/
theorem nfDemandMag_lt_of_more_neg_e_channel (c_p c_n : Fin 6 → R)
    (hp_init : ∀ i : Fin 6, i ≠ 5 → 0 ≤ c_p i)
    (hn_init : ∀ i : Fin 6, i ≠ 5 → 0 ≤ c_n i)
    (hp5 : c_p 5 ≤ 0) (hnp : c_n 5 < c_p 5) :
    nfDemandMag c_p < nfDemandMag c_n := by
  rw [nfDemandMag_eq_channel5_of_nonneg_init c_p hp_init,
      nfDemandMag_eq_channel5_of_nonneg_init c_n hn_init]
  have hp_max : max (-c_p 5) 0 = -c_p 5 := max_eq_left (neg_nonneg.mpr hp5)
  have hn5 : c_n 5 ≤ 0 := le_of_lt (lt_of_lt_of_le hnp hp5)
  have hn_max : max (-c_n 5) 0 = -c_n 5 := max_eq_left (neg_nonneg.mpr hn5)
  rw [hp_max, hn_max]
  linarith

/-- **Package for `prop:demand-stability` (unconditional).** Clauses 1 and 3 of the
proposition are definitions; its result, clause 2, is `shell_closed_iff_nfDemandMag_eq_zero`
(a normal form is shell-closed, every coefficient non-negative, iff its demand magnitude vanishes).
The beta-decay reading is `nfDemandMag_lt_of_more_neg_e_channel`: when channels `0..4` are
non-negative on both normal forms, the less negative `e⁻` coefficient has the smaller demand. -/
theorem demand_stability_package :
    (∀ c : Fin 6 → R, IsShellClosedNF c ↔ nfDemandMag c = 0) ∧
    (∀ c_p c_n : Fin 6 → R,
      (∀ i : Fin 6, i ≠ 5 → 0 ≤ c_p i) → (∀ i : Fin 6, i ≠ 5 → 0 ≤ c_n i) →
      c_p 5 ≤ 0 → c_n 5 < c_p 5 → nfDemandMag c_p < nfDemandMag c_n) :=
  ⟨shell_closed_iff_nfDemandMag_eq_zero,
    fun c_p c_n hp hn hp5 hnp => nfDemandMag_lt_of_more_neg_e_channel c_p c_n hp hn hp5 hnp⟩

/-! ## §1b. Any finite normal-form basis

The statement of `prop:demand-stability` is for any element written in normal form over a
finite basis `B` (the reduced words of a Hecke algebra), not only the six words of `H₃`.
The same proofs run over any finite index type. -/

/-- Demand magnitude `|dem(c)| = Σ_{w ∈ B} max(-c_w, 0)` of a normal form `c : B → R`
over a finite basis `B`. -/
def nfDemandMagOn {B : Type*} [Fintype B] (c : B → R) : R :=
  ∑ w, max (-c w) 0

/-- **Clause 2 of `prop:demand-stability`, any finite basis.** A normal form is shell-closed
(every coefficient non-negative) iff its demand magnitude vanishes. -/
theorem shell_closed_iff_nfDemandMagOn_eq_zero {B : Type*} [Fintype B] (c : B → R) :
    (∀ w, 0 ≤ c w) ↔ nfDemandMagOn c = 0 := by
  have hnn : ∀ w ∈ (Finset.univ : Finset B), 0 ≤ max (-c w) 0 :=
    fun w _ => le_max_right (-c w) 0
  unfold nfDemandMagOn
  rw [Finset.sum_eq_zero_iff_of_nonneg hnn]
  refine ⟨fun h w _ => max_eq_right (neg_nonpos.mpr (h w)), fun h w => ?_⟩
  have hw : max (-c w) 0 = 0 := h w (Finset.mem_univ w)
  have : -c w ≤ 0 := hw ▸ le_max_left (-c w) 0
  exact neg_nonpos.mp this

/-- If every channel except `e` is non-negative, the demand magnitude is carried by `e`. -/
theorem nfDemandMagOn_eq_of_nonneg_off {B : Type*} [Fintype B] [DecidableEq B]
    (c : B → R) (e : B) (hoff : ∀ w, w ≠ e → 0 ≤ c w) :
    nfDemandMagOn c = max (-c e) 0 := by
  unfold nfDemandMagOn
  rw [Finset.sum_eq_single e (fun w _ hw => max_eq_right (neg_nonpos.mpr (hoff w hw)))
    (fun h => absurd (Finset.mem_univ e) h)]

/-- **The comparison behind clause 1, any finite basis.** If two normal forms are
non-negative off the channel `e` and `c_n(e) < c_p(e) ≤ 0`, then `|dem(c_p)| < |dem(c_n)|`. -/
theorem nfDemandMagOn_lt_of_more_neg {B : Type*} [Fintype B] [DecidableEq B]
    (c_p c_n : B → R) (e : B)
    (hp : ∀ w, w ≠ e → 0 ≤ c_p w) (hn : ∀ w, w ≠ e → 0 ≤ c_n w)
    (hp5 : c_p e ≤ 0) (hnp : c_n e < c_p e) :
    nfDemandMagOn c_p < nfDemandMagOn c_n := by
  rw [nfDemandMagOn_eq_of_nonneg_off c_p e hp, nfDemandMagOn_eq_of_nonneg_off c_n e hn,
    max_eq_left (neg_nonneg.mpr hp5), max_eq_left (neg_nonneg.mpr (hnp.le.trans hp5))]
  linarith

/-- **Proposition `prop:demand-stability`** (resolving declaration). Over any finite
normal-form basis `B` and any linearly ordered commutative ring `R`: (clause 2) a normal
form is shell-closed iff its demand magnitude vanishes; (comparison) if two normal forms
are non-negative off a channel `e` and `c_n(e) < c_p(e) ≤ 0`, then `|dem(c_p)| < |dem(c_n)|`.
Clauses 1 and 3 are definitions. -/
theorem demand_stability_general (B : Type*) [Fintype B] [DecidableEq B] :
    (∀ c : B → R, (∀ w, 0 ≤ c w) ↔ nfDemandMagOn c = 0) ∧
    (∀ (c_p c_n : B → R) (e : B),
      (∀ w, w ≠ e → 0 ≤ c_p w) → (∀ w, w ≠ e → 0 ≤ c_n w) →
      c_p e ≤ 0 → c_n e < c_p e → nfDemandMagOn c_p < nfDemandMagOn c_n) :=
  ⟨shell_closed_iff_nfDemandMagOn_eq_zero,
    fun c_p c_n e hp hn hp5 hnp => nfDemandMagOn_lt_of_more_neg c_p c_n e hp hn hp5 hnp⟩

/-! ## §2. Structured Context and Conditional Periodic-Table Landscape (`§3b-cond`) -/

/-- Context for `prop:demand-stability` over an ordered commutative ring `R`, deriving
`dem_mag Z N` directly from the 6-component normal-form map `atomNF Z N : Fin 6 → R`. -/
class DemandStabilityContext (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Proton number `Z`. -/
  Z : ℕ
  /-- Neutron number `N`. -/
  N : ℕ
  /-- Substrate parameter `q`. -/
  q : R
  /-- The derived atom carrier `𝓐(Z, N) : Type`. -/
  Atom : Type
  /-- 6-basis normal-form coordinate vector `c(𝓐(Z, N)) : Fin 6 → R`. -/
  atomNF : ℕ → ℕ → Fin 6 → R
  /-- Markov trace `tr_M(𝓐(Z, N))`. -/
  trM : ℕ → ℕ → R

/-- Derived demand magnitude `|dem(𝓐(Z, N))|` computed via `nfDemandMag`. -/
def DemandStabilityContext.dem_mag
    (ctx : DemandStabilityContext R) (z n : ℕ) : R :=
  nfDemandMag (ctx.atomNF z n)

/-- Conditional landscape hypotheses of the Periodic Table Demand Conjecture at `(ctx.Z, ctx.N)`.
Zero global instances are registered (`AGENTS.md` Rule 13a). Notice that `dem_mag = 0` is **not**
assumed: only coordinatewise non-negativity `IsShellClosedNF (ctx.atomNF ctx.Z ctx.N)` is given,
and `dem_mag = 0` is proved via `shell_closed_iff_nfDemandMag_eq_zero`. -/
class PeriodicTableDemandConjecture (ctx : DemandStabilityContext R) : Prop where
  /-- Beta stability along fixed `A = Z + N` isobar exchanges `(Z ± 1, N ∓ 1)`. -/
  is_beta_stable :
    ctx.dem_mag ctx.Z ctx.N ≤ ctx.dem_mag (ctx.Z + 1) (ctx.N - 1) ∧
    ctx.dem_mag ctx.Z ctx.N ≤ ctx.dem_mag (ctx.Z - 1) (ctx.N + 1)
  /-- Coordinatewise non-negativity of the normal-form vector at `(ctx.Z, ctx.N)`. -/
  nf_shell_closed : IsShellClosedNF (ctx.atomNF ctx.Z ctx.N)
  /-- Local minimality of `tr_M` among nearest `(Z ± 1, N)` and `(Z, N ± 1)` neighbours. -/
  is_doubly_magic :
    ctx.trM ctx.Z ctx.N ≤ ctx.trM (ctx.Z + 1) ctx.N ∧
    ctx.trM ctx.Z ctx.N ≤ ctx.trM (ctx.Z - 1) ctx.N ∧
    ctx.trM ctx.Z ctx.N ≤ ctx.trM ctx.Z (ctx.N + 1) ∧
    ctx.trM ctx.Z ctx.N ≤ ctx.trM ctx.Z (ctx.N - 1)

/-- **Canonical Theorem (`QOU.Confinement.demand_stability`):**
Combines the conditional `(Z, N)` landscape hypotheses with the unconditional algebraic
equivalence `shell_closed_iff_nfDemandMag_eq_zero` to establish beta-stability, vanishing
demand magnitude `ctx.dem_mag ctx.Z ctx.N = 0`, and local Markov-trace minimality. -/
-- Ref: [leitner2026] folio/quantum-observable-universe/nuclear-interactions/demand-stability.ts
theorem demand_stability
    (ctx : DemandStabilityContext R) [hc : PeriodicTableDemandConjecture ctx] :
    (ctx.dem_mag ctx.Z ctx.N ≤ ctx.dem_mag (ctx.Z + 1) (ctx.N - 1) ∧
     ctx.dem_mag ctx.Z ctx.N ≤ ctx.dem_mag (ctx.Z - 1) (ctx.N + 1)) ∧
    ctx.dem_mag ctx.Z ctx.N = 0 ∧
    (ctx.trM ctx.Z ctx.N ≤ ctx.trM (ctx.Z + 1) ctx.N ∧
     ctx.trM ctx.Z ctx.N ≤ ctx.trM (ctx.Z - 1) ctx.N ∧
     ctx.trM ctx.Z ctx.N ≤ ctx.trM ctx.Z (ctx.N + 1) ∧
     ctx.trM ctx.Z ctx.N ≤ ctx.trM ctx.Z (ctx.N - 1)) := by
  refine ⟨hc.is_beta_stable, ?_, hc.is_doubly_magic⟩
  unfold DemandStabilityContext.dem_mag
  exact (shell_closed_iff_nfDemandMag_eq_zero (ctx.atomNF ctx.Z ctx.N)).mp hc.nf_shell_closed

end AlgebraicDemand

/-! ## §3. Constructive Consistency Witness (`trivialModel`, `lean-generation` §5) -/

/-- Explicit integer model at `(Z, N) = (2, 2)` witnessing simultaneous satisfiability of
`DemandStabilityContext ℤ` and `PeriodicTableDemandConjecture` without global instances. -/
def trivialContextInt : DemandStabilityContext ℤ where
  Z := 2
  N := 2
  q := 1
  Atom := Unit
  atomNF := fun z n i => if z = 2 ∧ n = 2 then 1 else if i = 5 then -1 else 1
  trM := fun z n => ((z : ℤ) - 2) ^ 2 + ((n : ℤ) - 2) ^ 2

theorem trivialModel_holds : PeriodicTableDemandConjecture trivialContextInt where
  is_beta_stable := by
    have h22 : trivialContextInt.dem_mag 2 2 = 0 := by
      unfold DemandStabilityContext.dem_mag trivialContextInt
      apply (shell_closed_iff_nfDemandMag_eq_zero _).mp
      intro i; simp
    refine ⟨?_, ?_⟩ <;>
    · change trivialContextInt.dem_mag 2 2 ≤ _
      rw [h22]
      exact nfDemandMag_nonneg _
  nf_shell_closed := by
    intro i
    show (0 : ℤ) ≤ (if (2 : ℕ) = 2 ∧ (2 : ℕ) = 2 then 1 else if i = 5 then -1 else 1)
    norm_num
  is_doubly_magic := by
    show (((2 : ℕ) : ℤ) - 2) ^ 2 + (((2 : ℕ) : ℤ) - 2) ^ 2 ≤
          (((2 + 1 : ℕ) : ℤ) - 2) ^ 2 + (((2 : ℕ) : ℤ) - 2) ^ 2 ∧
        (((2 : ℕ) : ℤ) - 2) ^ 2 + (((2 : ℕ) : ℤ) - 2) ^ 2 ≤
          (((2 - 1 : ℕ) : ℤ) - 2) ^ 2 + (((2 : ℕ) : ℤ) - 2) ^ 2 ∧
        (((2 : ℕ) : ℤ) - 2) ^ 2 + (((2 : ℕ) : ℤ) - 2) ^ 2 ≤
          (((2 : ℕ) : ℤ) - 2) ^ 2 + (((2 + 1 : ℕ) : ℤ) - 2) ^ 2 ∧
        (((2 : ℕ) : ℤ) - 2) ^ 2 + (((2 : ℕ) : ℤ) - 2) ^ 2 ≤
          (((2 : ℕ) : ℤ) - 2) ^ 2 + (((2 - 1 : ℕ) : ℤ) - 2) ^ 2
    norm_num

end QOU.Confinement

namespace QOU.ParticleInteractions

export QOU.Confinement
  (DemandStabilityContext PeriodicTableDemandConjecture demand_stability)

end QOU.ParticleInteractions
