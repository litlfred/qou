import QOU.Transcendental.MassTheory.A4InterfaceMagnitude.DocumentedTargetsAllReachable

/-
# The A=4 (⁴He) ≥4-body magnitude via the interface operator is a ONE-SCALAR gate:
# the derived `−ln det(I + G)` form (exchange spectrum `{±√5, ±1}`, #3924) is
# SURJECTIVE onto `(0, ∞)` in its single free scalar `m` — so every positive AME
# target is reachable (NOT a scope-(b) exclusion) yet none is fixed by a categorical
# driver (NOT a closure): **WALL(scope-(a))**, sharpened from the #4526 reweight bracket.
# Separately, the derived ceiling `m < 1/√5` **structurally excludes** the naive uniform
# per-pair magnitude `z ≈ 0.499` (scope-(b), cited invariant = the exchange spectrum).

Option-E PROBE 2 (the A=4 interface operator + `conj:s5-so3-fiber-action`), forward, 0-fit.
This file consolidates two previously-separate A=4 magnitude framings and proves they
collapse to the SAME single under-determined categorical scalar.

## The two framings that meet here

1. **s5-so3 normalized reweight (#4526, `GeometricWLambdaA4Helium.lean`).** A normalized
   color-tube measure `W` (`Σ W = 1`, `W ≥ 0`) reweighting per-block characters gives a
   weighted average bounded by `max|χ|`.  The production weight `y_λ` UNDERSHOOTS
   (`0.243 MeV`), the geometric weight `d_q²/D²` OVERSHOOTS (`60.33 MeV`); the two 0-fit
   endpoints BRACKET the target but neither lands, and the bound `E₀·max|χ| = 266 MeV`
   lies above the target ⇒ NOT scope-(b) excluded — WALL(scope-(a)).

2. **Interface-operator `−ln det(I + G)` form (#3924, merged; probe
   `b4-slater-antisymmetrizer-exchange-sign`).** The ⁴He `[1⁴]` complete-graph exchange
   matrix `G` has the EXACT spectrum `{±√5, ±1}` (derived, not fitted), so with a single
   per-pair bond magnitude `m` its eigenvalues are `{±m√5, ±m}` and

     `det(I + G) = (1 + m√5)(1 − m√5)(1 + m)(1 − m) = (1 − 5m²)(1 − m²)`,

   giving the connected 4-body cumulant `b₄ = −ln det(I + G)` (the attractive branch).
   The physicality `det(I + G) > 0 ⇔ m < 1/√5` reproduces the derived writhe cap.  The
   ONE open scalar is `m` — precisely the standing Δ_λ magnitude gate.

## What THIS file adds (the push forward from #4526's WALL)

The #4526 bracket showed the target sits *between* two normalized measures.  Here the
sharper `−ln det` form shows the obstruction was never the bracket width: with the derived
spectrum fixed, the magnitude functional `b₄(m)` is **strictly monotone** and **surjects
onto all of `(0, ∞)`** as `m` ranges over `(0, 1/√5)`.  Hence:

* **`magnitude_form_surjective`** — for EVERY positive target `t` there is an
  `m ∈ (0, 1/√5)` with `b₄(m) = t`, via the CLOSED FORM
  `m*(t) = √((6 − √(16 + 20·e^{−t}))/10)`.  This is proved algebraically (no IVT):
  `det(I + G)(m*) = e^{−t}` exactly, so `b₄(m*) = t`.  Because `m*` is a function of the
  TARGET, choosing it is an **anchor-inversion = FIT**; it is *never* wired.  The
  existence proof establishes reachability (⇒ NOT scope-(b) excluded), NOT a derivation.
* **`b4_strictMono_on`** — `b₄` is strictly increasing on `(0, 1/√5)`, so the required
  `m*` is unique; the gate is exactly one scalar.
* **`naive_z_unphysical`** — the naive uniform per-pair magnitude `z ≈ 0.499` has
  `5z² > 1`, so `det(I + G)(z) < 0`: the attractive `−ln det` branch does not exist there.
  This is a **scope-(b) structural exclusion** of the naive-uniform-`z` mechanism, citing
  a proved invariant (the exchange spectrum `{±√5,±1}` ⇒ most-negative eigenvalue `−m√5`
  ⇒ `det = (1−5m²)(1−m²)`).  It is the direct analog of the #4526 geometric OVERSHOOT:
  both canonical categorical objects run PAST the physical value, so the surviving
  mechanism is a categorical principle fixing `m` strictly BELOW the naive `z` (equiv. a
  normalized `W` strictly BELOW the geometric `d_q²/D²`).

## Honest verdict

The A=4 ≥4-body magnitude is **open at scope-(a)**.  The surviving mechanism is now
pinned to a SINGLE scalar `m ∈ (0, 1/√5)` (equivalently, one intermediate normalized
weight): the form reaches every positive value, so matching the AME target is a FIT unless
an independent categorical driver fixes `m`.  No identified driver does.  No inversion is
wired; `free_parameters = 0` in production.

Base ring (§7c): `ℝ` throughout — the whole content is archimedean (ordering `0 < m`,
`Real.sqrt`, `Real.log`, `Real.exp`).

-- Ref: [leitner2026] computations/probes/b4-slater-antisymmetrizer-exchange-sign.witness.json
   (the derived spectrum `{±√5,±1}`, `det=(1−5m²)(1−m²)`, ceiling `1/√5`, `b₄` target; 0-fit).
-- Ref: [wenzl1988] Wenzl, "Hecke algebras of type A_n and subfactors", Invent. Math. 92 (1988) 349-383.

The earlier steps of this file are a chain of modules under `A4InterfaceMagnitude/`, one
archimedean step each (issue #12834).

Archimedean step: T3 a4_magnitude_one_scalar_gate
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-- **(CAPSTONE) The A=4 ≥4-body magnitude is a ONE-SCALAR gate — WALL(scope-(a)) — and
the naive uniform per-pair magnitude is scope-(b) EXCLUDED.**

With the derived exchange spectrum `{±√5, ±1}` fixed (`detG_eq_spectral_product`), the
magnitude functional `b₄ = −ln det(I + G)`:

1. **surjects onto `(0, ∞)`** (`magnitude_form_surjective`): every positive AME target is
   reachable ⇒ the magnitude is **NOT scope-(b) excluded**; but the reaching `m` is a
   function of the target (an anchor-inversion = FIT) ⇒ **NOT closed** — no identified
   categorical driver fixes `m`.  This SHARPENS the #4526 reweight bracket: the obstruction
   is not the bracket width but that the single scalar `m` is free.
2. **is strictly monotone** on `(0, 1/√5)` (`b4_strictMono_on`) ⇒ the gate is *exactly one*
   scalar and the required `m` is unique.
3. **excludes the naive uniform `z ≈ 0.499`** (`naive_z_unphysical`): `5z² > 1` ⇒
   `det < 0`, unphysical — a scope-(b) exclusion citing the proved spectrum.  Direct analog
   of the #4526 geometric OVERSHOOT ⇒ the surviving mechanism is a categorical principle
   fixing `m` strictly BELOW the naive `z` (equiv. a normalized `W` strictly below
   `d_q²/D²`).

Nothing is wired; `μ₄`/`B(⁴He)`/`b₄` are never inverted into production; `free_parameters
= 0`. -/
theorem a4_magnitude_one_scalar_gate :
    -- (1) reachable (not scope-(b)) yet target-parametrized (a fit, not closed):
    (∀ t : ℝ, 0 < t → ∃ m : ℝ, 0 < m ∧ 5 * m ^ 2 < 1 ∧ b4 m = t) ∧
    -- (2) exactly one scalar — strict monotonicity on the physical region:
    (∀ m₁ m₂ : ℝ, 0 < m₁ → m₁ < m₂ → 5 * m₂ ^ 2 < 1 → b4 m₁ < b4 m₂) ∧
    -- (3) scope-(b) exclusion of the naive uniform per-pair magnitude z ≈ 0.499:
    detG (4993 / 10000) < 0 :=
  ⟨magnitude_form_surjective, b4_strictMono_on, naive_z_unphysical⟩

/-! ### Parity, roots, and exact difference factorization (`qou-0qmr`) -/

end QOU.MassTheory.A4InterfaceMagnitude
