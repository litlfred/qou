/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.FlagGroupFunctions

/-!
# The Hecke algebra of the flags: the full statement

`flags_of_modular_lattice` is the part for a finite modular lattice with `q + 1` elements in every
interval of length two. `flags_of_module` is the part for the submodules of `Sⁿ⁺¹`, with Iwahori's
theorem. `hecke_algebra_of_flags` states both.
-/

set_option autoImplicit false

namespace QOU.FlagHecke

open MaximalChains MaximalChains.Chain Equiv QOU.LinkCarrier QOU.SchurWeyl.HeckeCoset
  QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.PresTwBasis

/-- The position of flags, the product rule, the Hecke algebra and the numbers of flags, for a
modular lattice in which every interval of length two has `q + 1` middle elements. -/
theorem flags_of_modular_lattice {Λ : Type*} [Lattice Λ] [BoundedOrder Λ] [IsModularLattice Λ] {n : ℕ}
    [Fintype (Chain Λ (n + 1))] [DecidableEq (Chain Λ (n + 1))]
    [∀ i : Fin n, DecidableRel (Nbr (Λ := Λ) i)] (R : Type*) [CommRing R] {q : ℕ} (hq : HasOrder Λ q) :
    (∀ c d : Chain Λ (n + 1), (∀ (i : Fin (n + 1)) (k : ℕ), (c.pos d i : ℕ) ≤ k ↔ d (i + 1) ≤ d i ⊔ c (k + 1)) ∧
      (c.pos d = 1 ↔ c = d)) ∧
    (∀ (w : Perm (Fin (n + 1))) (i : Fin n), posOp (Λ := Λ) R w * flagOp R i =
      if w i.castSucc < w i.succ then posOp R (w * adjT i)
      else ((q : R) - 1) • posOp R w + (q : R) • posOp R (w * adjT i)) ∧
    ((∀ i : Fin n, (flagOp (Λ := Λ) R i - (q : R) • 1) * (flagOp R i + 1) = 0) ∧
      (∀ a b : Fin n, (b : ℕ) = a + 1 →
        flagOp (Λ := Λ) R a * flagOp R b * flagOp R a = flagOp R b * flagOp R a * flagOp R b) ∧
      (∀ a b : Fin n, (a : ℕ) + 2 ≤ b → flagOp (Λ := Λ) R a * flagOp R b = flagOp R b * flagOp R a) ∧
      (∀ i : Fin n, heckeHom (Λ := Λ) R hq (pgen n _ _ i) = flagOp R i) ∧
      (∀ w, heckeHom (Λ := Λ) R hq (Tw n _ _ w) = posOp R w) ∧
      (Nontrivial R → 0 < q → Nonempty (Chain Λ (n + 1)) →
        Function.Injective (heckeHom (Λ := Λ) (n := n) R hq)) ∧
      (Nontrivial R → ∀ M : Op R (Chain Λ (n + 1)), M ∈ (heckeHom (Λ := Λ) R hq).range ↔
        ∃ κ : Perm (Fin (n + 1)) → R, ∀ c d, ent M c d = κ (c.pos d))) ∧
    ∀ c : Chain Λ (n + 1),
      (∀ w, (Finset.univ.filter fun d => c.pos d = w).card = q ^ ninv w) ∧
      Fintype.card (Chain Λ (n + 1)) = ∑ w : Perm (Fin (n + 1)), q ^ ninv w ∧
      (0 < q → ∀ w, ∃ d, c.pos d = w) := by
  refine ⟨fun c d => ⟨c.pos_le_iff d, c.pos_eq_one_iff d⟩, posOp_mul_flagOp R hq,
    ⟨fun i => ?_, fun a b h => ?_, fun a b h => ?_, heckeHom_pgen R hq, heckeHom_Tw R hq,
      fun _ h0 ⟨c⟩ => heckeHom_injective_of_pos R hq h0 c, fun _ => mem_range_heckeHom R hq⟩,
    fun c => ⟨card_pos hq c, card_chain hq c, fun h0 => exists_pos_eq hq h0 c⟩⟩
  · rw [sub_mul, mul_add, mul_add, flagOp_quad R hq i]
    simp only [mul_one, smul_mul_assoc, one_mul, sub_smul, one_smul]
    abel
  · rw [flagOp_mul_mul R hq (Or.inl h), flagOp_mul_mul R hq (Or.inr h), adjT_braid h]
  · rw [flagOp_mul R hq (by rintro rfl; omega), flagOp_mul R hq (by rintro rfl; omega), adjT_comm h]

section Module

variable {A S V : Type*} [Ring A] [AddCommGroup S] [Module A S] [AddCommGroup V] [Module A V]
  [IsSimpleModule A S] {n : ℕ} [Finite (S →ₗ[A] S)] [Fintype (Chain (Submodule A V) (n + 1))]
  [DecidableEq (Chain (Submodule A V) (n + 1))] [∀ i : Fin n, DecidableRel (Nbr (Λ := Submodule A V) i)]
  (R : Type*) [CommRing R]

/-- The orbits of the pairs of flags, Iwahori's theorem, the double cosets and the functions on the
automorphism group, for a module isomorphic to `Sⁿ⁺¹` with `S` simple. -/
theorem flags_of_module (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V)) :
    (HasOrder (Submodule A V) (Nat.card (S →ₗ[A] S)) ∧
      ∀ c d c' d' : Chain (Submodule A V) (n + 1),
        c.pos d = c'.pos d' ↔ ∃ g : V ≃ₗ[A] V, g • c = c' ∧ g • d = d') ∧
    (Nontrivial R →
      Function.Injective (heckeHom (n := n) R (hasOrder_of_equiv h)) ∧
      ∀ M : Op R (Chain (Submodule A V) (n + 1)),
        M ∈ (heckeHom (n := n) R (hasOrder_of_equiv h)).range ↔
          ∀ (g : V ≃ₗ[A] V) (f : Sp R (Chain (Submodule A V) (n + 1))) c,
            M (fun d => f (g • d)) c = M f (g • c)) ∧
    (Nat.card (Chain (Submodule A V) (n + 1)) =
        ∑ w : Perm (Fin (n + 1)), Nat.card (S →ₗ[A] S) ^ ninv w ∧
      ∀ c : Chain (Submodule A V) (n + 1),
        (∑ w : Perm (Fin (n + 1)), Nat.card (S →ₗ[A] S) ^ ninv w) *
          Nat.card (MulAction.stabilizer (V ≃ₗ[A] V) c) = Nat.card (V ≃ₗ[A] V)) ∧
    ∀ c : Chain (Submodule A V) (n + 1),
      (∀ g g' : V ≃ₗ[A] V, c.pos (g • c) = c.pos (g' • c) ↔
        ∃ b b' : V ≃ₗ[A] V, b • c = c ∧ b' • c = c ∧ g' = b * g * b') ∧
      (∀ w : Perm (Fin (n + 1)), ∃ g : V ≃ₗ[A] V, c.pos (g • c) = w) ∧
      (∃ s : Chain (Submodule A V) (n + 1) → (V ≃ₗ[A] V), ∀ d, s d • c = d) ∧
      ∀ s : Chain (Submodule A V) (n + 1) → (V ≃ₗ[A] V), (∀ d, s d • c = d) →
        (∀ (s' : Chain (Submodule A V) (n + 1) → (V ≃ₗ[A] V)), (∀ d, s' d • c = d) →
          ∀ φ ψ : (V ≃ₗ[A] V) → R, BiInvariant c φ → BiInvariant c ψ → conv s φ ψ = conv s' φ ψ) ∧
        (Nontrivial R →
          (∀ x y g, heckeFn R h c (x + y) g = heckeFn R h c x g + heckeFn R h c y g) ∧
          (∀ (r : R) x g, heckeFn R h c (r • x) g = r * heckeFn R h c x g) ∧
          (∀ x y, heckeFn R h c (x * y) = conv s (heckeFn R h c x) (heckeFn R h c y)) ∧
          (∀ g, heckeFn R h c 1 g = if g • c = c then 1 else 0) ∧
          Function.Injective (heckeFn R h c) ∧
          Set.range (heckeFn R h c) = {φ | BiInvariant c φ} ∧
          ∀ w g, heckeFn R h c (Tw n _ _ w) g = if c.pos (g • c) = w then 1 else 0) :=
  ⟨⟨hasOrder_of_equiv h, pos_eq_iff h⟩,
    fun _ => ⟨heckeHom_injective_flags R h, mem_range_iff_equivariant R h⟩,
    ⟨card_flags h, card_flags_mul_card_stabilizer h⟩,
    fun c => ⟨mem_doubleCoset_iff h c, exists_pos_smul h c, exists_section h c, fun _ hs =>
      ⟨fun _ hs' _ _ hφ hψ => conv_section hφ hψ hs hs', fun _ => iwahori_group_functions R h c hs⟩⟩⟩

end Module

/-- **The Hecke algebra of the flags.** First the statements for a modular lattice, then those for a
module isomorphic to `Sⁿ⁺¹` with `S` simple. For `S = A` the number of endomorphisms is the number of
elements of `A`, which gives Iwahori's theorem for the general linear group of a finite field. -/
theorem hecke_algebra_of_flags (R : Type*) [CommRing R] (n : ℕ) :
    (∀ {Λ : Type*} [Lattice Λ] [BoundedOrder Λ] [IsModularLattice Λ] [Fintype (Chain Λ (n + 1))]
      [DecidableEq (Chain Λ (n + 1))] [∀ i : Fin n, DecidableRel (Nbr (Λ := Λ) i)] {q : ℕ}
      (hq : HasOrder Λ q),
      (∀ c d : Chain Λ (n + 1), (∀ (i : Fin (n + 1)) (k : ℕ), (c.pos d i : ℕ) ≤ k ↔ d (i + 1) ≤ d i ⊔ c (k + 1)) ∧
        (c.pos d = 1 ↔ c = d)) ∧
      (∀ (w : Perm (Fin (n + 1))) (i : Fin n), posOp (Λ := Λ) R w * flagOp R i =
        if w i.castSucc < w i.succ then posOp R (w * adjT i)
        else ((q : R) - 1) • posOp R w + (q : R) • posOp R (w * adjT i)) ∧
      ((∀ i : Fin n, (flagOp (Λ := Λ) R i - (q : R) • 1) * (flagOp R i + 1) = 0) ∧
        (∀ a b : Fin n, (b : ℕ) = a + 1 →
          flagOp (Λ := Λ) R a * flagOp R b * flagOp R a = flagOp R b * flagOp R a * flagOp R b) ∧
        (∀ a b : Fin n, (a : ℕ) + 2 ≤ b → flagOp (Λ := Λ) R a * flagOp R b = flagOp R b * flagOp R a) ∧
        (∀ i : Fin n, heckeHom (Λ := Λ) R hq (pgen n _ _ i) = flagOp R i) ∧
        (∀ w, heckeHom (Λ := Λ) R hq (Tw n _ _ w) = posOp R w) ∧
        (Nontrivial R → 0 < q → Nonempty (Chain Λ (n + 1)) →
          Function.Injective (heckeHom (Λ := Λ) (n := n) R hq)) ∧
        (Nontrivial R → ∀ M : Op R (Chain Λ (n + 1)), M ∈ (heckeHom (Λ := Λ) R hq).range ↔
          ∃ κ : Perm (Fin (n + 1)) → R, ∀ c d, ent M c d = κ (c.pos d))) ∧
      ∀ c : Chain Λ (n + 1),
        (∀ w, (Finset.univ.filter fun d => c.pos d = w).card = q ^ ninv w) ∧
        Fintype.card (Chain Λ (n + 1)) = ∑ w : Perm (Fin (n + 1)), q ^ ninv w ∧
        (0 < q → ∀ w, ∃ d, c.pos d = w)) ∧
    (∀ {A S V : Type*} [Ring A] [AddCommGroup S] [Module A S] [AddCommGroup V] [Module A V]
      [IsSimpleModule A S] [Finite (S →ₗ[A] S)] [Fintype (Chain (Submodule A V) (n + 1))]
      [DecidableEq (Chain (Submodule A V) (n + 1))]
      [∀ i : Fin n, DecidableRel (Nbr (Λ := Submodule A V) i)]
      (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V)),
      (HasOrder (Submodule A V) (Nat.card (S →ₗ[A] S)) ∧
        ∀ c d c' d' : Chain (Submodule A V) (n + 1),
          c.pos d = c'.pos d' ↔ ∃ g : V ≃ₗ[A] V, g • c = c' ∧ g • d = d') ∧
      (Nontrivial R →
        Function.Injective (heckeHom (n := n) R (hasOrder_of_equiv h)) ∧
        ∀ M : Op R (Chain (Submodule A V) (n + 1)),
          M ∈ (heckeHom (n := n) R (hasOrder_of_equiv h)).range ↔
            ∀ (g : V ≃ₗ[A] V) (f : Sp R (Chain (Submodule A V) (n + 1))) c,
              M (fun d => f (g • d)) c = M f (g • c)) ∧
      (Nat.card (Chain (Submodule A V) (n + 1)) =
          ∑ w : Perm (Fin (n + 1)), Nat.card (S →ₗ[A] S) ^ ninv w ∧
        ∀ c : Chain (Submodule A V) (n + 1),
          (∑ w : Perm (Fin (n + 1)), Nat.card (S →ₗ[A] S) ^ ninv w) *
            Nat.card (MulAction.stabilizer (V ≃ₗ[A] V) c) = Nat.card (V ≃ₗ[A] V)) ∧
      ∀ c : Chain (Submodule A V) (n + 1),
        (∀ g g' : V ≃ₗ[A] V, c.pos (g • c) = c.pos (g' • c) ↔
          ∃ b b' : V ≃ₗ[A] V, b • c = c ∧ b' • c = c ∧ g' = b * g * b') ∧
        (∀ w : Perm (Fin (n + 1)), ∃ g : V ≃ₗ[A] V, c.pos (g • c) = w) ∧
        (∃ s : Chain (Submodule A V) (n + 1) → (V ≃ₗ[A] V), ∀ d, s d • c = d) ∧
        ∀ s : Chain (Submodule A V) (n + 1) → (V ≃ₗ[A] V), (∀ d, s d • c = d) →
          (∀ (s' : Chain (Submodule A V) (n + 1) → (V ≃ₗ[A] V)), (∀ d, s' d • c = d) →
            ∀ φ ψ : (V ≃ₗ[A] V) → R, BiInvariant c φ → BiInvariant c ψ → conv s φ ψ = conv s' φ ψ) ∧
          (Nontrivial R →
            (∀ x y g, heckeFn R h c (x + y) g = heckeFn R h c x g + heckeFn R h c y g) ∧
            (∀ (r : R) x g, heckeFn R h c (r • x) g = r * heckeFn R h c x g) ∧
            (∀ x y, heckeFn R h c (x * y) = conv s (heckeFn R h c x) (heckeFn R h c y)) ∧
            (∀ g, heckeFn R h c 1 g = if g • c = c then 1 else 0) ∧
            Function.Injective (heckeFn R h c) ∧
            Set.range (heckeFn R h c) = {φ | BiInvariant c φ} ∧
            ∀ w g, heckeFn R h c (Tw n _ _ w) g = if c.pos (g • c) = w then 1 else 0)) ∧
    ∀ {A : Type*} [Ring A], Nat.card (A →ₗ[A] A) = Nat.card A :=
  ⟨fun hq => flags_of_modular_lattice R hq, fun h => flags_of_module R h, card_end_self⟩

end QOU.FlagHecke
