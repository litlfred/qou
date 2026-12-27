/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.MurphyBranching

/-!
# The modular branching rule: the full statement

`modular_branching_rule` states every item of the page of the same name. For a restricted partition
`μ` of `n + 1`, `Dm q (n + 1) μ` is the simple module `D^μ`, `Xm … n` is the last Jucys–Murphy
element, and the `i`-restriction is its generalised eigenspace for the quantum integer `[z]`, where
`z` has the residue `i`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyContents

open ModularBranching MisraMiwa MisraMiwa.Rows

universe u

variable {k : Type u} [Field k] {q : k} [Invertible q]

/-- The modules of the family have no proper stable subspaces. -/
theorem simp_Dm : ∀ (n : ℕ) (μ : Idx q n), Simp n (Tm q n μ) (Xm q n μ) ⊤
  | 0, _ => ⟨stab_top, (top_ne_bot : (⊤ : Submodule k k) ≠ ⊥), fun V _ _ hV =>
      (eq_bot_or_eq_top (show Submodule k k from V)).resolve_left hV⟩
  | _ + 1, p => simp_simpleHead p.2

variable [DecidableEq k] {e : ℕ}

/-- **The modular branching rule** over a field with quantum characteristic `e` (`e = 0` stands for
`∞`). The labels at level `n` are the `e`-restricted partitions of `n`, two quantum integers agree
exactly when their arguments are congruent modulo `e`, and the modules are simple.
(1) If `κ` arises from `μ` by removing the good node of residue `i`, the `i`-restriction of `D^μ` has
exactly one simple submodule, and it is isomorphic to `D^κ`. (2) If there is no good node of residue
`i`, the `i`-restriction is `0`. (3) `D^κ` embeds into the `i`-restriction exactly when `κ` arises
from `μ` in this way. -/
theorem modular_branching_rule (he : MurphyRestricted.IsQChar q e) :
    (∀ (n : ℕ) (l : Rows), l.card = n ∧ Rows.Restricted e l ↔ ∃ μ : Idx q n, rowsOf μ = l) ∧
    (qInt q (⅟q) 0 = 0 ∧ (∀ z : ℤ, qInt q (⅟q) (z + 1) = 1 + q * qInt q (⅟q) z) ∧
      ∀ z z' : ℤ, qInt q (⅟q) z = qInt q (⅟q) z' ↔ (z : ZMod e) = z') ∧
    (∀ (n : ℕ) (μ : Idx q n), Simp n (Tm q n μ) (Xm q n μ) ⊤) ∧
    ∀ (n : ℕ) (z : ℤ) (μ : Idx q (n + 1)),
      (∀ κ : Idx q n, Low (rowsOf κ) (z : ZMod e) (rowsOf μ) →
        ∃ f : Dm q n κ →ₗ[k] Dm q (n + 1) μ, Function.Injective f ∧
          Eqv n (Tm q n κ) (Xm q n κ) (Tm q (n + 1) μ) (Xm q (n + 1) μ) f ∧
          ∀ V, (Simp n (Tm q (n + 1) μ) (Xm q (n + 1) μ) V ∧
            V ≤ (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z)) ↔ V = LinearMap.range f) ∧
      ((¬ ∃ l, Low l (z : ZMod e) (rowsOf μ)) →
        (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z) = ⊥) ∧
      ∀ κ : Idx q n, (∃ f : Dm q n κ →ₗ[k] Dm q (n + 1) μ, Function.Injective f ∧
          Eqv n (Tm q n κ) (Xm q n κ) (Tm q (n + 1) μ) (Xm q (n + 1) μ) f ∧
          LinearMap.range f ≤ (Xm q (n + 1) μ n).maxGenEigenspace (qInt q (⅟q) z)) ↔
        Low (rowsOf κ) (z : ZMod e) (rowsOf μ) := by
  refine ⟨fun n l => ⟨fun h => exists_rowsOf he h.1 h.2, ?_⟩,
    ⟨qInt_zero, qInt_add_one (invOf_mul_self q), qInt_eq_iff_cast he⟩, simp_Dm, fun n z μ =>
    ⟨fun κ h => ?_, branching_zero he, fun κ => branching_iff he⟩⟩
  · rintro ⟨μ, rfl⟩
    exact ⟨card_rowsOf μ, restricted_rowsOf he μ⟩
  · obtain ⟨f, h1, h2, h3, h4⟩ := branching he h
    refine ⟨f, h1, h2, fun V => ⟨fun h => h4 V h.1 h.2, ?_⟩⟩
    rintro rfl
    exact ⟨(simp_Dm n κ).map_top h1 h2, h3⟩

end QOU.BraidKnot.MurphyContents
