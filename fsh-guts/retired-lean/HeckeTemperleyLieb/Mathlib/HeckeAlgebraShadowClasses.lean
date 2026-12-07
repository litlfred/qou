import HeckeTemperleyLieb.Mathlib.HeckeAlgebra

/-!
# Retired: the abstract `MarkovTrace` / `WedderburnDecomposition` / `WenzlBridge` trio

Moved out of `HeckeTemperleyLieb/Mathlib/HeckeAlgebra.lean` on 2026-12-07 and retired to
fsh-guts (bean `qou-ar7f`; owner card "Apply all three", 2026-12-07 17:10Z). The three classes
shadow the concrete development (`QOU.SchurWeyl.Hecke`, `SeminormalRep.wtrace`,
`QOU.Hecke.WedderburnDecomp`), had no consumers, and their only model was the one-element
algebra (`triv_wedderburn`). The text below is unchanged.
-/

namespace QOU.Mathlib.HeckeAlgebra

universe u

/-- Abstract Markov trace on `H_n(q)`.  The class wraps the
    Jones–Wenzl uniqueness theorem: at generic `q`, the unique
    trace `tr_M : H_n(q) → R` satisfying
      (i) `tr_M(1) = 1`, and
      (ii) `tr_M(x · σ_n) = z · tr_M(x)` (Markov axiom)
    is the Jones–Markov trace.  The class field
    `markov_axiom_holds` packages both. -/
class MarkovTrace (R : Type u) [CommRing R] (n : ℕ) (q z : R)
    [H : IwahoriHeckeAlgebra R n q] where
  /-- The trace map. -/
  trace : H.carrier → R
  /-- Normalisation: `tr_M(1) = 1`. -/
  trace_one : trace H.one = 1
  /-- **The Markov axiom**: `tr_M(x · σ_{n-1}) = z · tr_M(x)`, for the LAST
      generator.

      "Last" is a hypothesis on the underlying naturals (`i + 2 = n`) rather
      than `Fin` arithmetic, for the reason recorded at `IwahoriHeckeAlgebra.braid`:
      `n - 1` is truncated subtraction and an on-the-nose top index wraps.  At
      `n ≤ 1` there is no generator and `Fin (n - 1)` is empty, so the field is
      vacuously true there — correctly, since `H_0` and `H_1` have no Markov
      peel to perform.

      Was `markov_axiom : Prop` with a sibling `markov_axiom_holds`, i.e. a
      proposition the instance CHOSE.  Its own docstring called itself a
      "placeholder shape". -/
  markov_axiom : ∀ (x : H.carrier) (i : Fin (n - 1)), (i : ℕ) + 2 = n →
    trace (H.mul x (H.sigma i)) = z * trace x


/-- **Wedderburn decomposition** at generic `q`: `H_n(q) ≅
    ⊕_{λ ⊢ n} M_{d_λ}(R)`.  Encoded as a class hypothesis
    asserting the existence of block-projection idempotents
    `p_λ` summing to `1` and pairwise orthogonal. -/
class WedderburnDecomposition (R : Type u) [CommRing R] (n : ℕ) (q : R)
    [H : IwahoriHeckeAlgebra R n q] where
  /-- The block-projection idempotents `p_λ ∈ H_n(q)`.

      Indexed by `Nat.Partition n`, not `ℕ`.  The change is forced by writing
      the real `blocks_sum` below — a sum over blocks needs a finite index, and
      `ℕ → H.carrier` cannot express one.  This is the same move the
      `StandardYoungCount` docstring above records for its own repair; the
      index is the partition set in both cases because that is what indexes the
      Wedderburn blocks of `H_n(q)`. -/
  block_proj : Nat.Partition n → H.carrier
  /-- **Completeness**: `Σ_λ p_λ = 1`. -/
  blocks_sum : ∑ lam : Nat.Partition n, block_proj lam = H.one
  /-- **Pairwise orthogonality**: `p_λ · p_μ = 0` for `λ ≠ μ`. -/
  blocks_orthogonal : ∀ lam mu : Nat.Partition n, lam ≠ mu →
    H.mul (block_proj lam) (block_proj mu) = 0
  /-- **Idempotence**: `p_λ² = p_λ`.  The class docstring called these
      "idempotents" and nothing said so; now something does. -/
  blocks_idem : ∀ lam : Nat.Partition n,
    H.mul (block_proj lam) (block_proj lam) = block_proj lam

/-- The **Wenzl-bridge formula**: `tr_M(T_w) = Σ_λ y_λ ·
    χ_λ(T_w)` with closed-form `y_λ = dim_q(λ) · d_λ / [n]_q!`.

    This class supplies the concrete `y_λ`-coefficient function
    plus the bridge identity (as a Prop placeholder; concrete
    instances at generic `q` discharge it from
    `WedderburnDecomposition` + `MarkovTrace` uniqueness). -/
class WenzlBridge (R : Type u) [CommRing R] (n : ℕ) (q z : R)
    [H : IwahoriHeckeAlgebra R n q]
    [_M : MarkovTrace R n q z]
    [W : WedderburnDecomposition R n q] where
  /-- The Jones-Markov central coefficient `y_λ : R`, indexed by partitions to
      match `WedderburnDecomposition.block_proj`. -/
  y_coeff : Nat.Partition n → R
  /-- The irreducible characters `χ_λ : H_n(q) → R`.

      A new field, and it is what writing the real identity costs: the bridge
      is a statement ABOUT the characters, and the class named them in its
      docstring while carrying no way to refer to them. -/
  chi : Nat.Partition n → H.carrier → R
  /-- **The Wenzl bridge**: `tr_M(x) = Σ_λ y_λ · χ_λ(x)`.

      Was `bridge_identity : Prop` with a sibling witness — the instance chose
      the identity.  `_M` is now used rather than merely bound. -/
  bridge : ∀ x : H.carrier,
    _M.trace x = ∑ lam : Nat.Partition n, y_coeff lam * chi lam x


/-- Trivial Wedderburn decomposition over the trivial Hecke carrier.

    Demoted from `instance` to `def` alongside `triv_hecke`, for the same
    reason and with the same evidence — before the change,
    `#synth WedderburnDecomposition ℤ 3 1` answered `triv_wedderburn ℤ 3 1`,
    so this step of the canonical derivation chain also had an inert Lean
    hypothesis.

    The instance binder is what the demotion cost: `WedderburnDecomposition
    R n q` takes an `[IwahoriHeckeAlgebra R n q]`, which resolution used to
    supply from the global `triv_hecke`. It is now a hypothesis, so a caller
    wanting the fully-trivial pair writes `triv_wedderburn R n q
    (self := triv_hecke R n q)` and the dependence is visible at the use site
    rather than inferred behind it.

    (A `letI := triv_hecke R n q` in the *type* does not work: it binds for the
    ascription but not for the `where` fields, which elaborate against the
    class and need the instance again.)

    ## 2026-09-07: it is no longer generic in the Hecke model, and that is a
    ## finding, not an inconvenience

    This used to take an arbitrary `[self : IwahoriHeckeAlgebra R n q]` and set
    `block_proj _ := self.one`.  It could, because `blocks_sum_to_one` and
    `blocks_orthogonal` were `Prop` fields it answered with `True`.

    With the real statements it cannot, and the reason is mathematics rather
    than plumbing: over an arbitrary carrier, `∑_{λ ⊢ n} 1 = 1` says `p(n) · 1
    = 1`, and `1 · 1 = 0` says `1 = 0`.  Both are false in any Hecke model with
    more than one element.  **There is no trivial Wedderburn decomposition of a
    nontrivial algebra** — which is exactly right, and was invisible while the
    fields were variables.

    So it now carries `[Subsingleton self.carrier]`, which is the precise
    hypothesis under which a trivial decomposition exists.  The generic form is
    kept — this is not pinned to `triv_hecke` — but a caller who wants it must
    now say that their algebra has one element, rather than asserting something
    false about it without being told.  `triv_hecke` satisfies it; nothing else
    in the corpus does. -/
def triv_wedderburn (R : Type u) [CommRing R] (n : ℕ) (q : R)
    [self : IwahoriHeckeAlgebra R n q] [Subsingleton self.carrier] :
    WedderburnDecomposition R n q where
  -- The projector still lands in `self.carrier`, and its unit is the only
  -- element the class provides — the honest reading of "trivial projector".
  block_proj _ := self.one
  blocks_sum := Subsingleton.elim _ _
  blocks_orthogonal _ _ _ := Subsingleton.elim _ _
  blocks_idem _ := Subsingleton.elim _ _


/-! ### What encoding these three does NOT establish

`IwahoriHeckeAlgebra` got both halves on 2026-09-07: real relations AND
`H3.heckeAlgebra`, a model on a carrier where `σ₁ ≠ 1`.  **`MarkovTrace`,
`WedderburnDecomposition` and `WenzlBridge` have only the first half.**

Their only model is the trivial one, and `triv_wedderburn` now says so in its
type (`[Subsingleton self.carrier]`).  By the `qou-z9ws` inhabitation
discriminator that means the same thing it meant before: satisfying these
constraints over a one-element carrier is evidence the axioms are consistent
and no evidence that they constrain anything, so a `[WedderburnDecomposition
…]`-conditional theorem is still dischargeable by an algebra with one element.

The encoding is still strictly better than what it replaced — the class now
*says* which proposition it means, so the statement can be read, cited and
contradicted, none of which was possible while an instance chose it.  But it is
half the repair, and calling it done would be the exact over-claim this file's
own docstrings kept making.

What the missing half needs, concretely:

* **Wedderburn** — the three `H_3` block projectors (`e_[3]`, `e_[2,1]`,
  `e_[1,1,1]`, the q-symmetrizer family whose formulas are written out below)
  as elements of `H3Carrier R`, plus `blocks_sum`, `blocks_orthogonal` and
  `blocks_idem` proved of them in `H3.mul`.  Real work: the projectors carry
  the Poincaré-polynomial denominators, so it needs `P(q)` invertible.
* **MarkovTrace** — `H3.markovTrace` already exists in this file with
  `trace_one` proved; what is missing is the peel identity `tr_M(x · σ₂) = z ·
  tr_M(x)` for every `x`, which is six coefficient equations.
* **WenzlBridge** — needs the characters `χ_λ`, so it is downstream of the
  Wedderburn blocks.

Tracked as bean `qou-9yt9`.  Do not read the tightened fields as a claim that
these three are now non-vacuous; they are not, and the one carrier that is says
so by exhibiting a witness rather than by asserting it. -/

/-! **No trivial `MarkovTrace` instance is provided** because over
    a generic `CommRing R`, the normalisation `tr_M(1) = 1`
    forbids the constant-zero map (`0 ≠ 1`).  Genuine Markov-trace
    instances arrive over `ℚ(q)` once Mathlib's Iwahori–Hecke
    representation theory lands.  Downstream `WenzlBridge` requires
    a `MarkovTrace` instance, so its trivial form likewise waits.

    Callers that need `[MarkovTrace R n q z]` for a placeholder R
    can supply a one-off instance over a trivial `Subsingleton`
    ring; this is the §3b-cond escape hatch documented in
    AGENTS.md §3b. -/


end QOU.Mathlib.HeckeAlgebra
