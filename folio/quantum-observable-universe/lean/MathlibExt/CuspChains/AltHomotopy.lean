/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Alt

/-!
# Antisymmetrisation is homotopic to multiplication by a factorial

On tuples of length `n` the signed sum `alt` of the permutations and the multiplication by `n!` are
homotopic, over any commutative ring: there are maps `altH` that raise the length by one with
`d (altH c) = alt c - n! • c - n • altH (d c)` (`d_altH`).

The value on a tuple `s` is a cone with apex the first point of `s`. So `altH` commutes with maps of
points (`push_altH`), and it keeps the points in a given set (`altH_mem_on`).

This is stronger than `alt_sub_mem_rel`, which compares the two maps only modulo permutations.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains Equiv

variable {R : Type} [CommRing R] {X S : Type}

variable (R X) in
/-- The homotopy between `alt` and `n!`. -/
def altH : ∀ n : ℕ, C R X n →ₗ[R] C R X (n + 1)
  | 0 => 0
  | n + 1 => linearCombination R fun s => K R (s 0)
      (alt R X (n + 1) (single s 1) - (n + 1).factorial • single s 1 - (n + 1) • altH n (dS R s))

theorem altH_single {n : ℕ} (s : Fin (n + 1) → X) : altH R X (n + 1) (single s 1) = K R (s 0)
    (alt R X (n + 1) (single s 1) - (n + 1).factorial • single s 1 -
      (n + 1) • altH R X n (d R X n (single s 1))) := by simp [altH]

theorem alt_zero (c : C R X 0) : alt R X 0 c = c := by
  suffices h : alt R X 0 = LinearMap.id from LinearMap.congr_fun h c
  refine chain_ext fun s => ?_
  have e : ∀ π : Perm (Fin 0), s ∘ π = s := fun π => Subsingleton.elim _ _
  simp [alt_single, e, sgn]

/-- `alt` changes sign under odd permutations. -/
theorem alt_comp {n : ℕ} (s : Fin n → X) (π : Perm (Fin n)) :
    alt R X n (single (s ∘ π) 1) = sgn R π • alt R X n (single s 1) := by
  rw [alt_single, alt_single, Finset.smul_sum, ← Equiv.sum_comp (Equiv.mulLeft π)
    fun ρ : Perm (Fin n) => sgn R π • sgn R ρ • single (s ∘ ρ) (1 : R)]
  refine Finset.sum_congr rfl fun ρ _ => ?_
  rw [Equiv.coe_mulLeft, smul_smul, sgn, sgn, sgn, ← Int.cast_mul, ← Units.val_mul,
    Perm.sign_mul, ← mul_assoc, Int.units_mul_self, one_mul]
  rfl

/-- **The homotopy.** -/
theorem d_altH : ∀ {n : ℕ} (c : C R X (n + 1)), d R X (n + 1) (altH R X (n + 1) c) =
    alt R X (n + 1) c - (n + 1).factorial • c - (n + 1) • altH R X n (d R X n c) := by
  intro n
  induction n with
  | zero =>
    intro c
    suffices h : d R X 1 ∘ₗ altH R X 1 = alt R X 1 - (0 + 1).factorial • LinearMap.id -
        (0 + 1) • altH R X 0 ∘ₗ d R X 0 from LinearMap.congr_fun h c
    refine chain_ext fun s => ?_
    have h := d_alt (single s (1 : R))
    simp only [zero_add, one_smul, alt_zero] at h
    have h0 : d R X 0 (alt R X (0 + 1) (single s 1) - (0 + 1).factorial • single s 1 -
        (0 + 1) • altH R X 0 (d R X 0 (single s 1))) = 0 := by
      simp only [altH, zero_add, Nat.factorial_one, one_smul, LinearMap.zero_apply, sub_zero, map_sub]
      exact sub_eq_zero.2 h
    simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply]
    rw [altH_single, d_K, h0, map_zero, sub_zero]
  | succ n ih =>
    intro c
    suffices h : d R X (n + 2) ∘ₗ altH R X (n + 2) = alt R X (n + 2) -
        (n + 2).factorial • LinearMap.id - (n + 1 + 1) • altH R X (n + 1) ∘ₗ d R X (n + 1) from
      LinearMap.congr_fun h c
    refine chain_ext fun s => ?_
    simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply]
    have h0 : d R X (n + 1) (alt R X (n + 1 + 1) (single s 1) - (n + 1 + 1).factorial • single s 1 -
        (n + 1 + 1) • altH R X (n + 1) (d R X (n + 1) (single s 1))) = 0 := by
      rw [map_sub, map_sub, map_nsmul, map_nsmul, ih, d_d, map_zero, smul_zero, sub_zero, d_alt,
        Nat.factorial_succ (n + 1), mul_smul, ← smul_sub, ← smul_sub, sub_self, smul_zero]
    rw [altH_single, d_K, h0, map_zero, sub_zero]

/-- The homotopy commutes with maps of points. -/
theorem push_altH (f : X → S) : ∀ {n : ℕ} (c : C R X n),
    push R f (n + 1) (altH R X n c) = altH R S n (push R f n c) := by
  intro n
  induction n with
  | zero => intro c; simp [altH]
  | succ n ih =>
    intro c
    suffices h : push R f (n + 2) ∘ₗ altH R X (n + 1) = altH R S (n + 1) ∘ₗ push R f (n + 1) from
      LinearMap.congr_fun h c
    refine chain_ext fun s => ?_
    simp only [LinearMap.comp_apply]
    rw [altH_single, push_K, push_single, altH_single, ← push_single f s, ← push_d, ← ih, ← push_alt]
    simp only [map_sub, map_nsmul, Function.comp_apply]

theorem altH_mem_on {B : Set X} : ∀ {n : ℕ} {c : C R X n}, c ∈ onSet R B n →
    altH R X n c ∈ onSet R B (n + 1) := by
  intro n
  induction n with
  | zero => intro c _; simp [altH]
  | succ n ih =>
    intro c hc
    refine mem_of_single _ _ (fun s hs => ?_) hc
    have h : single s (1 : R) ∈ onSet R B (n + 1) := single_mem (P := {s | ∀ i, s i ∈ B}) hs 1
    rw [altH_single]
    exact K_mem_on (hs 0) (Submodule.sub_mem _ (Submodule.sub_mem _ (alt_mem_on h)
      (Submodule.smul_of_tower_mem _ _ h)) (Submodule.smul_of_tower_mem _ _ (ih (Cusps.d_mem_on h))))

variable {Γ : Type} [Group Γ] [MulAction Γ X]

/-- A map that commutes with translations keeps the differences of translates. -/
theorem trans_of_push {n m : ℕ} (f : C R X n →ₗ[R] C R X m)
    (h : ∀ (g : Γ) c, tr R g m (f c) = f (tr R g n c)) {c : C R X n} (hc : c ∈ trans R X Γ n) :
    f c ∈ trans R X Γ m := by
  refine (trans_le_comap f _ fun s g => ?_ : _ ≤ (trans R X Γ m).comap f) hc
  rw [← tr_single g s, ← h]
  exact tr_sub_mem g _

theorem altH_mem_trans {n : ℕ} {c : C R X n} (hc : c ∈ trans R X Γ n) :
    altH R X n c ∈ trans R X Γ (n + 1) := trans_of_push _ (fun _ c => push_altH _ c) hc

/-- The prism of a map that commutes with the group commutes with translations. -/
theorem tr_prism {r : X → X} (hr : ∀ (g : Γ) x, r (g • x) = g • r x) (g : Γ) : ∀ {n : ℕ} (c : C R X n),
    tr R g (n + 1) (prism R r n c) = prism R r n (tr R g n c) := by
  intro n
  induction n with
  | zero => intro c; simp [prism]
  | succ n ih =>
    intro c
    suffices h : tr R g (n + 2) ∘ₗ prism R r (n + 1) = prism R r (n + 1) ∘ₗ tr R g (n + 1) from
      LinearMap.congr_fun h c
    refine eq_of_K fun x s => ?_
    have e : (g • ·) ∘ r = r ∘ (g • ·) := funext fun x => (hr g x).symm
    simp only [LinearMap.comp_apply]
    rw [prism_K, map_sub, push_K, push_K, push_K, push_K, prism_K, ih, push_push, push_push, e, hr]

theorem prism_mem_trans {r : X → X} (hr : ∀ (g : Γ) x, r (g • x) = g • r x) {n : ℕ} {c : C R X n}
    (hc : c ∈ trans R X Γ n) : prism R r n c ∈ trans R X Γ (n + 1) :=
  trans_of_push _ (fun g c => tr_prism hr g c) hc

end MathlibExt.CuspChains
