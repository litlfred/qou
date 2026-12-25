import Mathlib.Tactic
import Mathlib.Order.Basic
import Mathlib.Tactic.Linarith

/-!
# QOU.Torsion.weak_equiv_invariance

**Canonical declaration** for content block referenced by
`qou:QOU.Torsion.weak_equiv_invariance`.

This module states the manuscript claim over a context class so the `lean.ref` URI resolves to a real, compiling declaration in the `qou` Lake package (§3b-conditional). See the declaration docstring below for what the term discharges versus what is carried as a context-class axiom.
-/

namespace QOU.Torsion


/-- Abstract context for the `weak_equiv_invariance` claim — manuscript-named
    typed fields below; the `holds` field carries the `Prop`-valued
    claim of the lemma. -/
class WeakEquivInvarianceContext where
  /-- The substrate parameter `q : ℝ`. -/
  q : ℝ
  /-- Vacuum-state evaluation `τ : 𝒜_∞ → ℝ`. -/
  τ_value : ℕ → ℝ
  /-- Predicate: levels `n` and `m` are connected by a weak
      equivalence (zigzag of prolongation and descent maps). -/
  weak_equiv : ℕ → ℕ → Prop
  /-- Proposition: the weak equivalence invariance holds. -/
  weak_equiv_invariant : Prop
  /-- Hypothesis that weak equivalence invariance is active. -/
  invariance_active : weak_equiv_invariant
  /-- Manuscript identity: vacuum state is invariant under weak
      equivalence between brane levels. -/
  impl_weak_equiv_invariance :
    weak_equiv_invariant →
    ∀ n m : ℕ, weak_equiv n m → τ_value n = τ_value m

/-- **Content statement** (from manuscript):

Let $(\mathbf{C}, A, \tau)$ be a quantum observable universe and let
$\{A_n\}_{n \geq 0}$ be its recursive brane tower with cosimplicial
crossed groupoid structure
([cosimplicial crossed groupoid](#conj:cosimplicial-crossed-groupoid)); let $q$ denote the substrate parameter.  Let
$\tau \colon \mathcal{A}_\infty \to \mathbb{C}$ be the
([vacuum state](#prop:vacuum-state)).  A *weak equivalence* between
brane levels $n$ and $m$ is a zigzag of prolongation and descent maps

    The Lean encoding below states the manuscript claim over a context class and discharges it from the class's fields (§3b-conditional). The declaration type-checks as a complete term; the substantive mathematical content is carried by the context-class axioms, and a full derivation from substrate primitives remains pending. -/
-- Ref: [leitner2026] quantum-observable-universe/lifting-and-descent/weak-equiv-invariance.ts
theorem weak_equiv_invariance [ctx : WeakEquivInvarianceContext] :
    ∀ n m : ℕ, ctx.weak_equiv n m → ctx.τ_value n = ctx.τ_value m :=
  ctx.impl_weak_equiv_invariance ctx.invariance_active


namespace WeakEquiv

variable {K : Type*} {X : ℕ → Type*}

/-- One step: if the level functionals are descent-compatible
    (`τ⁽ⁿ⁾ ∘ 𝔡ₙ₊₁ = τ⁽ⁿ⁺¹⁾`) and the restrictions of an observable are related by
    descent (`a|ₙ = 𝔡ₙ₊₁(a|ₙ₊₁)`), the expectation value is the same at `n` and `n + 1`. -/
-- Ref: [leitner2026] lifting-and-descent/weak-equiv-invariance-proof.md
theorem vacuum_step (τ : ∀ n, X n → K) (d : ∀ n, X (n + 1) → X n)
    (hτ : ∀ n x, τ n (d n x) = τ (n + 1) x) (a : ∀ n, X n) (ha : ∀ n, a n = d n (a (n + 1)))
    (n : ℕ) : τ n (a n) = τ (n + 1) (a (n + 1)) := by
  rw [ha n, hτ]

/-- Hence the expectation value is the same at every level. -/
-- Ref: [leitner2026] lifting-and-descent/weak-equiv-invariance-proof.md
theorem vacuum_level_const (τ : ∀ n, X n → K) (d : ∀ n, X (n + 1) → X n)
    (hτ : ∀ n x, τ n (d n x) = τ (n + 1) x) (a : ∀ n, X n) (ha : ∀ n, a n = d n (a (n + 1)))
    (n : ℕ) : τ n (a n) = τ 0 (a 0) := by
  induction n with
  | zero => rfl
  | succ k ih => rw [← vacuum_step τ d hτ a ha k, ih]

/-- The end level of a zigzag of unit steps (`true` = prolongation up, `false` = descent down). -/
-- Ref: [leitner2026] lifting-and-descent/weak-equiv-invariance-proof.md
def zigzagEnd : ℕ → List Bool → ℕ
  | n, [] => n
  | n, true :: s => zigzagEnd (n + 1) s
  | n, false :: s => zigzagEnd (n - 1) s

/-- **Weak-equivalence invariance** ([`prop:weak-equiv-invariance`]): along
    any zigzag of prolongations and descents, `τ(ιₙ(a|ₙ)) = τ(ιₘ(a|ₘ))`, derived
    from descent compatibility of the vacuum. Replaces `weak_equiv_invariance`,
    whose conclusion was a context-class field. -/
-- Ref: [leitner2026] lifting-and-descent/weak-equiv-invariance-proof.md
theorem weak_equiv_invariance_of_descent (τ : ∀ n, X n → K) (d : ∀ n, X (n + 1) → X n)
    (hτ : ∀ n x, τ n (d n x) = τ (n + 1) x) (a : ∀ n, X n) (ha : ∀ n, a n = d n (a (n + 1)))
    (n : ℕ) (s : List Bool) : τ n (a n) = τ (zigzagEnd n s) (a (zigzagEnd n s)) := by
  exact (vacuum_level_const τ d hτ a ha n).trans (vacuum_level_const τ d hτ a ha _).symm

end WeakEquiv

end QOU.Torsion
