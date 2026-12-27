/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Module.Injective
import Mathlib.NumberTheory.Padics.Complex

/-!
# Algebraic lemmas for Coleman's theorem

Characteristic zero of `ℚ_p`-algebras, sequences built step by step, and the injectivity of rational
vector spaces as abelian groups. No analysis enters.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

section padic

variable (p : ℕ) [hp : Fact p.Prime] (R : Type*) [CommRing R] [Nontrivial R] [Algebra ℚ_[p] R]

include hp in
/-- A nonzero `ℚ_p`-algebra has characteristic zero. -/
theorem charZero_of_padic : CharZero R :=
  Algebra.charZero_of_charZero ℚ_[p] R

variable {p R} in
include hp in
/-- The prime `p` is not zero in a nonzero `ℚ_p`-algebra. -/
theorem natCast_p_ne_zero : (p : R) ≠ 0 := by
  haveI := charZero_of_padic p R
  exact_mod_cast hp.out.ne_zero

end padic

/-- A sequence built step by step, with a property `P` of every term and a relation `Q` between
consecutive terms. -/
theorem exists_seq_of_step {α : Type*} {P : ℕ → α → Prop} {Q : ℕ → α → α → Prop} {a : α}
    (h0 : P 0 a) (h : ∀ n x, P n x → ∃ y, P (n + 1) y ∧ Q n x y) :
    ∃ f : ℕ → α, f 0 = a ∧ (∀ n, P n (f n)) ∧ ∀ n, Q n (f n) (f (n + 1)) := by
  choose g hg hq using h
  let F : (n : ℕ) → {x // P n x} := fun n =>
    Nat.rec ⟨a, h0⟩ (fun n x => ⟨g n x.1 x.2, hg n x.1 x.2⟩) n
  exact ⟨fun n => (F n).1, rfl, fun n => (F n).2, fun n => hq n (F n).1 (F n).2⟩

/-- Negative integer powers as powers of the inverse. -/
theorem zpow_neg_natCast_succ {G : Type*} [DivisionMonoid G] (y : G) (k : ℕ) :
    y ^ (-((k : ℤ) + 1)) = y⁻¹ ^ (k + 1) := by
  have : ((k : ℤ) + 1) = ((k + 1 : ℕ) : ℤ) := by push_cast; rfl
  rw [this, zpow_neg, zpow_natCast, inv_pow]

/-- A rational vector space is an injective abelian group: Baer's criterion holds. -/
theorem baer_of_rat (M : Type*) [AddCommGroup M] [Module ℚ M] : Module.Baer ℤ M := fun I g => by
  rcases IsPrincipalIdealRing.principal I with ⟨m, rfl⟩
  by_cases h0 : m = 0
  · subst h0
    refine ⟨0, fun n hn => ?_⟩
    rw [Submodule.span_zero_singleton] at hn
    have : (⟨n, by rwa [Submodule.span_zero_singleton]⟩ : Submodule.span ℤ {(0 : ℤ)}) = 0 :=
      Subtype.ext hn
    exact (map_zero g).symm.trans (congrArg g this.symm)
  let gₘ := g ⟨m, Submodule.subset_span (Set.mem_singleton _)⟩
  refine ⟨LinearMap.toSpanSingleton ℤ M ((m : ℚ)⁻¹ • gₘ), fun n hn => ?_⟩
  rcases Submodule.mem_span_singleton.mp hn with ⟨k, rfl⟩
  have hm : (m : ℚ) ≠ 0 := by exact_mod_cast h0
  have e : (⟨k • m, hn⟩ : Submodule.span ℤ {m}) =
      k • ⟨m, Submodule.subset_span (Set.mem_singleton _)⟩ := rfl
  rw [LinearMap.toSpanSingleton_apply, e, map_zsmul]
  show (k * m) • ((m : ℚ)⁻¹ • gₘ) = k • gₘ
  rw [mul_smul, ← Int.cast_smul_eq_zsmul ℚ m, smul_smul, mul_inv_cancel₀ hm, one_smul]


end MathlibExt.ColemanPolylog
