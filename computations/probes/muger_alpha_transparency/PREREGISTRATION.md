# Preregistration: restriction on the Müger centre (E1) and α transparency (F2)

**Date:** 2026-12-13 (written before any probe in this directory ran, and before the Lean file
was compiled). **Source:** synthesis audit PR #14200 §6 (gap E), §7 (gap F), §8b, attacks E1
and F2, owner 21:27Z: *"try to work on braided monoidal for many... it is clearer/cleaner"*.
**Beans:** `qou-h1e0` (strong deficit), `qou-brng` (many-body term).
**Scope:** Lean statements in a general braided monoidal category; one probe. Nothing is wired.
AME values are comparison only and enter no statement or coefficient.

## Literature (read first)

- Müger, *Modular categories*, arXiv 1201.6593 (held: `library/mueger2012-modular-categories`),
  Def. 4.3 and Rem. 4.4: X and Y **commute** iff `c_{Y,X} ∘ c_{X,Y} = id`; the centralizer
  `C_C(D)` and the symmetric (Müger) centre `Z₂(C) = C_C(C)`; objects of `Z₂` are **transparent**
  (no difference between over- and under-crossings). The centralizer contains `1`, is closed
  under `⊗`, and is replete. Rem. 4.3.3: the naive `c_{X,Y} = id` "is hardly ever satisfied".
- Müger, *Galois theory for braided tensor categories and the modular closure*, arXiv
  math/9812040: degenerate (transparent) objects, the crossed product `C ⋊ S` (modularization).
- Cartier–Foata 1969 and Diekert 1990 (trace monoids): not held; used only for the statement
  that erasing letters is a homomorphism of free partially commutative monoids.
- Doplicher–Roberts, Haag duality: the fallback wording (E2), not attacked here.

## E1. Restriction in a general braided monoidal category (Lean)

Let `C` be braided monoidal, `X, Y` objects, `D_{X,Y} = β_{X,Y} ≫ β_{Y,X}` the double braiding.
A *restriction* is a monoid hom `r : End(X ⊗ Y) → End X` with `r (f ▷ Y) = f` (it retracts the
copresheaf map, which is free).

- **E1-a (what transparency controls).** The over and under isomorphisms `X ⊗ Y ≅ Y ⊗ X`
  (`β_{X,Y}` and `β_{Y,X}⁻¹`) coincide iff `D_{X,Y} = 𝟙` (Müger Def. 4.3(a)). By contrast,
  conjugating an operator `g : End Y` across the crossing gives `X ◁ g` along **both** paths, for
  every `X, Y` (naturality). So transparency governs the transport of states (morphisms between
  different objects), never of operators. *Forecast:* holds.
  *(Amended before anything ran: the first draft said operator transport is path dependent
  unless `D = 𝟙`; that is false by naturality, caught while writing the proof sketch.)*
- **E1-b (no-go).** If a restriction `End(X ⊗ X) → End X` exists, then `End X` is commutative,
  for every object `X` of every braided monoidal category, with no transparency hypothesis.
  Consequence: the target *"restriction exists and is multiplicative on mutually transparent
  objects"* is **false as worded**: in a symmetric category every object is transparent, and
  `X = k²` in `Vect` has non-commutative `End X`. *Forecast:* holds; the invariant is that the
  braiding conjugates `f ▷ X` to `X ◁ f`, which commutes with all `g ▷ X`. Scope (b).
- **E1-c (vacuum restriction).** Given a split vacuum on `Y` (`η : 𝟙 ⟶ Y`, `ε : Y ⟶ 𝟙`,
  `η ≫ ε = 𝟙`), the conditional expectation `r F = (ρ_X)⁻¹ ≫ (X ◁ η) ≫ F ≫ (X ◁ ε) ≫ ρ_X`
  retracts whiskering, is an `End X`-bimodule map, and is multiplicative on the vacuum
  stabiliser `{F | (X ◁ η) ≫ F = r F ▷ … }` (stated precisely in Lean). The double braiding lies
  in the stabiliser and restricts to `𝟙` for **every** `X, Y` (no transparency needed).
  *Forecast:* holds.
- **E1-d (trace-monoid case).** Erasing letters outside a sub-alphabet is a monoid hom on the
  free partially commutative monoid. Stated only if time allows; it is standard.

**Verdict rule.** E1 *passes as targeted* only if E1-b fails (a restriction on transparent
objects exists in general). *Forecast:* E1 fails as targeted; the honest replacement is E1-c
(restriction on the vacuum stabiliser, the Haag-type statement) plus E1-a (transparency is
what makes transport path independent, which is the braided analogue of the trace-monoid
independence relation). The trace-monoid freeness comes from unique factorization of words,
not from transparency.

## F2. Is the closed α word transparent? (probe `alpha_double_braiding.py`)

The two-row Convention-D trace is the quantum trace on `V^{⊗n}` (spin ½, U_q(sl2)), so every
corpus word `w` (a TL element) has sector characters `χ_j(w)` and a signed sector distribution
`p_j = [2j+1]_q χ_j(w) / Σ_k [2k+1]_q χ_k(w)`. They are read off by inserting a fugacity
`t^{2S_z}` into the trace at several `t` and solving the linear system (exact up to 60 digits).

With the ribbon (TL) braiding `R = q^{-1/2} σ`, `θ_j = q^{2j(j+1)}`, the double braiding acts on
the `J` component of `j₁ ⊗ j₂` by `θ_J/(θ_{j₁}θ_{j₂})`. The **transparency defect** of words
`a` (n₁ strands) and `b` (n₂ strands) is

    δ(a, b) = Σ_{j₁,j₂} p^a_{j₁} p^b_{j₂} M(j₁, j₂) − 1,
    M(j₁, j₂) = Σ_J [2J+1] θ_J / ([2j₁+1][2j₂+1] θ_{j₁} θ_{j₂}).

`δ = 0` exactly when the words are transparent to each other in the trace; `M(0, j) = 1`, so a
word supported on spin 0 is transparent to everything. With the corpus Hecke letter
`σ = q^{1/2} R` the double braiding carries an extra uniform framing scalar `q^{n₁ n₂}`
(reported, not scored: it is the monodromy of the strand-number grading).

Words: the ⁴He word on K₄ (ppnn), port rule P1, over transport, both lift arms and no lift,
bonded and free, uniform labelling average (`route_average.py`); the nucleon cells p and n.

- **F2-P0 (check).** `Σ_j χ_j(w) [2j+1]_q` reproduces the corpus trace to 50 digits.
- **F2-P1 (transparency).** `|δ(α, α)| < 0.05` and `|δ(α, N)| < 0.05` for the bonded α word in
  every arm. This is the attack's pass condition.
- **F2-P2 (mechanism).** If P1 holds, `p₀(α) > 0.95`.

**Forecast (recorded now):** P1 fails. The cells act between the bond layers, so I do not expect
the bonded α word to sit in spin 0; `p₀` below 0.95. If P1 fails, the prediction "the inter-alpha
bond term vanishes at leading order" is not supported by this mechanism (scope (a)).

**Comparison (only after the verdict, not scored):** PR #14195 layout average gave the ⁸Be
inter-alpha term +4.61 MeV against −0.092 MeV observed.

## F1 (not run here; sign wall preregistered as asked)

Bonds sharing a strand do not commute, so the Möbius function of the bond trace monoid is the
independence polynomial of the bond-conflict graph. The corpus already proves
`b₃ = −φᵀ₃ < 0` for every bond triple inside `(0,1)` (`UrsellPartitionFunctionB3`) and that a
two-bond chain needs exactly one bond above 1 (`b3corpus_chain_pos_iff`). **Forecast:** F1 meets
the same sign wall; picking an attractive bond to get the sign would be selection against the
target. F1 is not run in this PR.

## Follow-ups (owner "go", 2026-12-13 22:07Z; written before any of them ran)

- **F2b (per labelling).** Compute `δ(α,α)` and `δ(α,N)` for each of the six ppnn labellings
  separately (three lift arms). *Pass (structural transparency):* `|δ| < 0.05` in every
  labelling and arm. *Forecast:* fails; the uniform average hides cancellation.
- **F2c (q dependence, a mathematical scan, not physics).** Recompute `δ(α,α)` for the bonded
  no-lift α word at `q = q₀^{1/2}, q₀, q₀^{2}`. *Forecast:* `|δ|` grows with `ln q` (roughly
  quadratically), i.e. the near-transparency at `q₀` is a small-`ln q` effect, not an identity.
- **F1.** Under port rule P1 every strand carries at most one bond, so the strand-conflict graph
  of the bonds has **no edges**: the trace-monoid Möbius correction is identically zero. The only
  non-trivial variant is nucleon sharing (bonds conflict when they share a nucleon), whose
  conflict graph is the line graph of the bond graph and whose independence polynomial is the
  matching polynomial. *Forecast:* its connected three-bond cluster coefficient is negative for
  every positive activity (the hard-core sign wall), so F1 cannot give a positive many-body term.
- **Lean.** (i) The centralizer is closed under `⊗`: `Transparent X Y → Transparent X Z →
  Transparent X (Y ⊗ Z)` (hexagons). (ii) Erasing the letters outside a set `Γ` descends to a
  monoid endomorphism of the trace monoid `FreeMonoid α / ⟨ab = ba, (a,b) ∈ I⟩`. *Forecast:*
  both hold.
