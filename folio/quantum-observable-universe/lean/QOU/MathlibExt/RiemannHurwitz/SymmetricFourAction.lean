import Mathlib.Tactic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.RingTheory.AlgebraTower

/-!
# Three sign-changing functions for a group `S₄`

`S₄` acts on an algebra `E` by automorphisms and preserves a subspace `A` of dimension 3 in which
the normal four-group fixes only `0`. Then `A` has a basis `f₀, f₁, f₂` on which the four-group acts
by signs, and every element of `S₄` permutes the squares `fᵢ²` (`exists_eigen`).

## Why

The four-group acts on `A` through its three nontrivial characters. The elements of order 3 permute
the characters, so each eigenspace is one line. An element that fixes the first character lies in a
group of order 8 in which all squares are `1` or `a`; so it multiplies `f₀` by `± 1`.
-/

set_option autoImplicit false

open Equiv

namespace SymmetricFour

/-- `(0 1)(2 3)`. -/
def a : Perm (Fin 4) := swap 0 1 * swap 2 3
/-- `(0 2)(1 3)`. -/
def b : Perm (Fin 4) := swap 0 2 * swap 1 3
/-- An element of order 3 with `r a r⁻¹ = b` and `r b r⁻¹ = a b`. -/
def r : Perm (Fin 4) := swap 1 2 * swap 2 3

theorem r_cube : r ^ 3 = 1 := by decide
theorem a_sq : a * a = 1 := by decide
theorem b_sq : b * b = 1 := by decide
theorem ab_comm : a * b = b * a := by decide
theorem a_r : a * r = r * (a * b) := by decide
theorem b_r : b * r = r * a := by decide

/-- Every element is `rʲ t r⁻ⁱ` with `t` in the centraliser of `a`. -/
theorem decomposition : ∀ s : Perm (Fin 4), ∃ p : Perm (Fin 3), ∀ i : Fin 3,
    ∃ t : Perm (Fin 4),
    s * r ^ (i : ℕ) = r ^ (p i : ℕ) * t ∧ a * t = t * a ∧ (t * t = 1 ∨ t * t = a) ∧
      (b * t = t * b ∨ b * t = t * (a * b)) := by decide

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  (Φ : Perm (Fin 4) →* (E ≃ₐ[k] E)) (A : Submodule k E)

/-- The functions in `A` fixed by `a` and negated by `b`. -/
def U : Submodule k E where
  carrier := {f | f ∈ A ∧ Φ a f = f ∧ Φ b f = -f}
  zero_mem' := ⟨A.zero_mem, map_zero _, by simp⟩
  add_mem' := fun ⟨h1, h2, h3⟩ ⟨h4, h5, h6⟩ =>
    ⟨A.add_mem h1 h4, by rw [map_add, h2, h5], by rw [map_add, h3, h6, neg_add]⟩
  smul_mem' := fun c f ⟨h1, h2, h3⟩ => ⟨A.smul_mem c h1, by rw [map_smul, h2], by
    rw [map_smul, h3, smul_neg]⟩

theorem mul_apply (s t : Perm (Fin 4)) (f : E) : Φ (s * t) f = Φ s (Φ t f) := by
  rw [map_mul]; rfl

variable {Φ A} (hA : ∀ s, ∀ f ∈ A, Φ s f ∈ A)

theorem a_r_apply {f : E} (hf : f ∈ U Φ A) : Φ a (Φ r f) = -Φ r f := by
  rw [← mul_apply, a_r, mul_apply, mul_apply, hf.2.2, map_neg, hf.2.1, map_neg]

theorem b_r_apply {f : E} (hf : f ∈ U Φ A) : Φ b (Φ r f) = Φ r f := by
  rw [← mul_apply, b_r, mul_apply, hf.2.1]

theorem a_r2_apply {f : E} (hf : f ∈ U Φ A) : Φ a (Φ (r ^ 2) f) = -Φ (r ^ 2) f := by
  rw [← mul_apply, show a * r ^ 2 = r ^ 2 * b by decide, mul_apply, hf.2.2, map_neg]

theorem b_r2_apply {f : E} (hf : f ∈ U Φ A) : Φ b (Φ (r ^ 2) f) = -Φ (r ^ 2) f := by
  rw [← mul_apply, show b * r ^ 2 = r ^ 2 * (a * b) by decide, mul_apply, mul_apply, hf.2.2,
    map_neg, hf.2.1, map_neg]

variable [CharZero k]

include hA in
/-- `U` is a line. -/
theorem finrank_U (h3 : Module.finrank k A = 3) (hne : U Φ A ≠ ⊥) :
    Module.finrank k (U Φ A) = 1 := by
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  haveI : FiniteDimensional k A := Module.finite_of_finrank_pos (by omega)
  have hUA : U Φ A ≤ A := fun f hf => hf.1
  haveI : FiniteDimensional k (U Φ A) := Submodule.finiteDimensional_of_le hUA
  let m : (U Φ A × U Φ A × U Φ A) →ₗ[k] A :=
    { toFun := fun u => ⟨u.1.1 + Φ r u.2.1.1 + Φ (r ^ 2) u.2.2.1,
        A.add_mem (A.add_mem u.1.2.1 (hA _ _ u.2.1.2.1)) (hA _ _ u.2.2.2.1)⟩
      map_add' := fun u v => by
        refine Subtype.ext ?_
        simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, map_add]
        ring
      map_smul' := fun c u => by
        refine Subtype.ext ?_
        simp only [Prod.smul_fst, Prod.smul_snd, Submodule.coe_smul, RingHom.id_apply,
          smul_add, Algebra.smul_def, map_mul, AlgEquiv.commutes]
        ring }
  have hm : Function.Injective m := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    rintro ⟨u, v, w⟩ h
    have h0 : u.1 + Φ r v.1 + Φ (r ^ 2) w.1 = 0 := congrArg Subtype.val h
    have h1 := congrArg (Φ a) h0
    have h2 := congrArg (Φ b) h0
    rw [map_add, map_add, u.2.2.1, a_r_apply v.2, a_r2_apply w.2, map_zero] at h1
    rw [map_add, map_add, u.2.2.2, b_r_apply v.2, b_r2_apply w.2, map_zero] at h2
    have two : (2 : E) ≠ 0 := two_ne_zero
    have e1 : u.1 = 0 := (mul_eq_zero.1 (show (2 : E) * u.1 = 0 by
      linear_combination h0 + h1)).resolve_left two
    have e2 : Φ r v.1 = 0 := (mul_eq_zero.1 (show (2 : E) * Φ r v.1 = 0 by
      linear_combination h0 + h2)).resolve_left two
    have e3 : Φ (r ^ 2) w.1 = 0 := by linear_combination h0 - e1 - e2
    have e2' : v.1 = 0 := (map_eq_zero_iff _ (AlgEquiv.injective _)).1 e2
    have e3' : w.1 = 0 := (map_eq_zero_iff _ (AlgEquiv.injective _)).1 e3
    exact Prod.ext (Subtype.ext e1) (Prod.ext (Subtype.ext e2') (Subtype.ext e3'))
  have h4 := LinearMap.finrank_le_finrank_of_injective hm
  rw [Module.finrank_prod, Module.finrank_prod, h3] at h4
  have h5 : 0 < Module.finrank k (U Φ A) := by
    haveI : Nontrivial (U Φ A) := (Submodule.nontrivial_iff_ne_bot).2 hne
    exact Module.finrank_pos
  omega

include hA in
/-- **The three functions.** -/
theorem exists_eigen (h3 : Module.finrank k A = 3)
    (hinv : ∀ f ∈ A, Φ a f = f → Φ b f = f → f = 0) :
    ∃ f : Fin 3 → E, (∀ i, f i ∈ A ∧ f i ≠ 0) ∧ (Φ a (f 0) = f 0 ∧ Φ a (f 1) = -f 1 ∧
      Φ a (f 2) = -f 2) ∧ (Φ b (f 0) = -f 0 ∧ Φ b (f 1) = f 1 ∧ Φ b (f 2) = -f 2) ∧
      ∀ s, ∃ p : Perm (Fin 3), ∀ i, Φ s (f i ^ 2) = f (p i) ^ 2 := by
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  have hne : U Φ A ≠ ⊥ := by
    intro hbot
    have hU : ∀ f ∈ A, Φ a f = f → Φ b f = -f → f = 0 := fun f h1 h2 h4 => by
      have : f ∈ U Φ A := ⟨h1, h2, h4⟩
      rwa [hbot, Submodule.mem_bot] at this
    have hU1 : ∀ f ∈ A, Φ a f = -f → Φ b f = f → f = 0 := fun f h1 h2 h4 => by
      refine (map_eq_zero_iff _ (AlgEquiv.injective (Φ (r ^ 2)))).1 (hU _ (hA _ _ h1) ?_ ?_)
      · rw [← mul_apply, show a * r ^ 2 = r ^ 2 * b by decide, mul_apply, h4]
      · rw [← mul_apply, show b * r ^ 2 = r ^ 2 * (a * b) by decide, mul_apply, mul_apply, h4,
          h2, map_neg]
    have hU2 : ∀ f ∈ A, Φ a f = -f → Φ b f = -f → f = 0 := fun f h1 h2 h4 => by
      refine (map_eq_zero_iff _ (AlgEquiv.injective (Φ r))).1 (hU _ (hA _ _ h1) ?_ ?_)
      · rw [← mul_apply, a_r, mul_apply, mul_apply, h4, map_neg, h2, neg_neg]
      · rw [← mul_apply, b_r, mul_apply, h2, map_neg]
    obtain ⟨⟨f, hf⟩, hf0⟩ : ∃ f : A, f ≠ 0 := by
      haveI : Nontrivial A := Module.nontrivial_of_finrank_pos (R := k) (by omega)
      exact exists_ne 0
    have haa : ∀ g, Φ a (Φ a g) = g := fun g => by rw [← mul_apply, a_sq, map_one]; rfl
    have hbb : ∀ g, Φ b (Φ b g) = g := fun g => by rw [← mul_apply, b_sq, map_one]; rfl
    have hab : ∀ g, Φ a (Φ b g) = Φ b (Φ a g) := fun g => by
      rw [← mul_apply, ab_comm, mul_apply]
    have m1 := hA a f hf
    have m2 := hA b f hf
    have m3 := hA b _ m1
    have e0 := hinv (f + Φ a f + Φ b f + Φ b (Φ a f))
      (A.add_mem (A.add_mem (A.add_mem hf m1) m2) m3)
      (by simp only [map_add, haa, hab]; ring) (by simp only [map_add, hbb]; ring)
    have e1 := hU (f + Φ a f - Φ b f - Φ b (Φ a f))
      (A.sub_mem (A.sub_mem (A.add_mem hf m1) m2) m3)
      (by simp only [map_add, map_sub, haa, hab]; ring)
      (by simp only [map_add, map_sub, hbb]; ring)
    have e2 := hU1 (f - Φ a f + Φ b f - Φ b (Φ a f))
      (A.sub_mem (A.add_mem (A.sub_mem hf m1) m2) m3)
      (by simp only [map_add, map_sub, haa, hab]; ring)
      (by simp only [map_add, map_sub, hbb]; ring)
    have e3 := hU2 (f - Φ a f - Φ b f + Φ b (Φ a f))
      (A.add_mem (A.sub_mem (A.sub_mem hf m1) m2) m3)
      (by simp only [map_add, map_sub, haa, hab]; ring)
      (by simp only [map_add, map_sub, hbb]; ring)
    have : (4 : E) * f = 0 := by linear_combination e0 + e1 + e2 + e3
    exact hf0 (Subtype.ext ((mul_eq_zero.1 this).resolve_left (by norm_num)))
  have h1 := finrank_U hA h3 hne
  obtain ⟨u, hu, hu0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  have hline : ∀ g ∈ U Φ A, ∃ c : k, c • u = g := fun g hg => by
    obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (⟨u, hu⟩ : U Φ A)
      (fun h => hu0 (congrArg Subtype.val h))).1 h1 ⟨g, hg⟩
    exact ⟨c, congrArg Subtype.val hc⟩
  refine ⟨fun i => Φ (r ^ (i : ℕ)) u, fun i => ⟨hA _ _ hu.1,
    (_root_.map_ne_zero_iff _ (AlgEquiv.injective _)).2 hu0⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩,
    fun s => ?_⟩
  · change Φ a (Φ (r ^ 0) u) = Φ (r ^ 0) u
    rw [pow_zero, map_one]; exact hu.2.1
  · change Φ a (Φ (r ^ 1) u) = -Φ (r ^ 1) u
    rw [pow_one]; exact a_r_apply hu
  · exact a_r2_apply hu
  · change Φ b (Φ (r ^ 0) u) = -Φ (r ^ 0) u
    rw [pow_zero, map_one]; exact hu.2.2
  · change Φ b (Φ (r ^ 1) u) = Φ (r ^ 1) u
    rw [pow_one]; exact b_r_apply hu
  · exact b_r2_apply hu
  · obtain ⟨p, hp⟩ := decomposition s
    refine ⟨p, fun i => ?_⟩
    obtain ⟨t, h2, hat, htt, hbt⟩ := hp i
    have hab : Φ (a * b) u = -u := by rw [mul_apply, hu.2.2, map_neg, hu.2.1]
    have htU : Φ t u ∈ U Φ A := by
      refine ⟨hA _ _ hu.1, by rw [← mul_apply, hat, mul_apply, hu.2.1], ?_⟩
      rcases hbt with h | h
      · rw [← mul_apply, h, mul_apply, hu.2.2, map_neg]
      · rw [← mul_apply, h, mul_apply, hab, map_neg]
    obtain ⟨c, hc⟩ := hline _ htU
    have hcc : (c * c) • u = u := by
      have h4 : Φ (t * t) u = u := by
        rcases htt with h | h
        · rw [h, map_one]; rfl
        · rw [h]; exact hu.2.1
      rw [mul_apply, ← hc, Algebra.smul_def, map_mul, AlgEquiv.commutes, ← Algebra.smul_def, ← hc,
        smul_smul] at h4
      exact h4
    have hsq : Φ t (u ^ 2) = u ^ 2 := by
      rw [map_pow, ← hc, Algebra.smul_def]
      rw [Algebra.smul_def, map_mul] at hcc
      linear_combination u * hcc
    change Φ s (Φ (r ^ (i : ℕ)) u ^ 2) = Φ (r ^ (p i : ℕ)) u ^ 2
    rw [← map_pow, ← mul_apply, h2, mul_apply, hsq, map_pow]

end SymmetricFour
