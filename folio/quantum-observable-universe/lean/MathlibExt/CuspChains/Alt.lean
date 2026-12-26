/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Lift
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm

/-!
# Antisymmetrisation of chains of tuples

`alt s` is the sum of the permutations of a tuple `s` with their signs, over any commutative ring. No
factorial is inverted, so it commutes with the boundary up to a factor (`d_alt`):
`d (alt c) = (n + 1) • alt (d c)` for tuples of length `n + 1`. It kills tuples with a repeated entry
(`alt_eq_zero`), and modulo translates and signed permutations it is multiplication by the number of
permutations (`alt_sub_mem_rel`).

So a cycle `z` of cusp tuples has a multiple that lifts to a chain of tuples of points whose boundary
consists of translates and of tuples in one horoball only (`Cusps.exists_alt_lift`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains Equiv

variable {R : Type} [CommRing R] {X : Type}

variable (R) in
/-- The sign of a permutation in `R`. -/
abbrev sgn {n : ℕ} (π : Perm (Fin n)) : R := ((Perm.sign π : ℤ) : R)

variable (R X) in
/-- The signed sum of the permutations of a tuple. -/
def alt (n : ℕ) : C R X n →ₗ[R] C R X n :=
  linearCombination R fun s => ∑ π : Perm (Fin n), sgn R π • single (s ∘ π) 1

theorem alt_single {n : ℕ} (s : Fin n → X) :
    alt R X n (single s 1) = ∑ π : Perm (Fin n), sgn R π • single (s ∘ π) 1 := by simp [alt]

theorem push_alt {S : Type} (f : X → S) {n : ℕ} (c : C R X n) :
    push R f n (alt R X n c) = alt R S n (push R f n c) := by
  suffices h : push R f n ∘ₗ alt R X n = alt R S n ∘ₗ push R f n from LinearMap.congr_fun h c
  refine chain_ext fun s => ?_
  simp only [LinearMap.comp_apply, push_single, alt_single, map_sum, map_smul]
  rfl

/-- **A tuple with a repeated entry has antisymmetrisation zero.** -/
theorem alt_eq_zero {n : ℕ} {s : Fin n → X} (hs : ¬ Function.Injective s) :
    alt R X n (single s 1) = 0 := by
  obtain ⟨i, j, hij, hne⟩ : ∃ i j, s i = s j ∧ i ≠ j := by
    simpa [Function.Injective] using hs
  have hsw : s ∘ swap i j = s := by
    funext l
    rcases eq_or_ne l i with rfl | h1
    · simp [hij]
    · rcases eq_or_ne l j with rfl | h2
      · simp [hij]
      · simp [swap_apply_of_ne_of_ne h1 h2]
  rw [alt_single]
  refine Finset.sum_involution (fun π _ => swap i j * π) (fun π _ => ?_) (fun π _ _ h => ?_)
    (fun _ _ => Finset.mem_univ _) fun π _ => ?_
  · have e : s ∘ (swap i j * π : Perm (Fin n)) = s ∘ π := by
      rw [Perm.coe_mul, ← Function.comp_assoc, hsw]
    rw [e, ← add_smul]
    simp [sgn, Perm.sign_mul, Perm.sign_swap hne]
  · exact hne (swap_eq_one_iff.1 (mul_eq_right.1 h))
  · show swap i j * (swap i j * π) = π
    rw [← mul_assoc, swap_mul_self, one_mul]

theorem adj_not_injective : ∀ {n : ℕ} {s : Fin n → X}, Adj s → ¬ Function.Injective s
  | 0, _, h => h.elim
  | 1, _, h => h.elim
  | n + 2, s, h => fun hi => by
    rcases h with h | h
    · exact zero_ne_one (hi h)
    · exact adj_not_injective h (hi.comp (Fin.succ_injective _))

theorem alt_adj {n : ℕ} {c : C R X n} (hc : c ∈ adj R X n) : alt R X n c = 0 :=
  (Submodule.mem_bot R).1 (mem_of_single _ ⊥ (fun _ hs => (Submodule.mem_bot R).2
    (alt_eq_zero (adj_not_injective hs))) hc)

/-- The permutations of `n + 1` letters, by the image of `0` and a permutation of the others. -/
theorem bijective_perm (n : ℕ) : Function.Bijective fun p : Fin (n + 1) × Perm (Fin n) =>
    (p.1.cycleRange.symm * Perm.decomposeFin.symm (0, p.2) : Perm (Fin (n + 1))) := by
  refine (Fintype.bijective_iff_injective_and_card _).2 ⟨?_, by
    simp [Fintype.card_perm, Nat.factorial_succ]⟩
  rintro ⟨j, e⟩ ⟨j', e'⟩ h
  have h0 := congrArg (fun π : Perm (Fin (n + 1)) => π 0) h
  simp only [Perm.mul_apply, Perm.decomposeFin_symm_apply_zero, Fin.cycleRange_symm_zero] at h0
  subst h0
  have := Perm.decomposeFin.symm.injective (mul_left_cancel h)
  rw [Prod.ext_iff] at this
  exact Prod.ext rfl this.2

/-- **Antisymmetrisation and the boundary.** -/
theorem d_alt {n : ℕ} (c : C R X (n + 1)) :
    d R X n (alt R X (n + 1) c) = (n + 1) • alt R X n (d R X n c) := by
  suffices h : d R X n ∘ₗ alt R X (n + 1) = (n + 1) • (alt R X n ∘ₗ d R X n) from
    LinearMap.congr_fun h c
  refine chain_ext fun s => ?_
  let T : C R X n := ∑ π : Perm (Fin (n + 1)), sgn R π • single (s ∘ π ∘ Fin.succ) 1
  have h1 : d R X n (alt R X (n + 1) (single s 1)) = (n + 1) • T := by
    simp only [alt_single, map_sum, map_smul, d_single, dS, Finset.smul_sum]
    rw [Finset.sum_comm]
    have : ∀ i : Fin (n + 1), ∑ π : Perm (Fin (n + 1)),
        sgn R π • (-1 : R) ^ (i : ℕ) • single ((s ∘ π) ∘ i.succAbove) (1 : R) = T := fun i => by
      rw [← Equiv.sum_comp (Equiv.mulRight i.cycleRange)]
      refine Finset.sum_congr rfl fun π _ => ?_
      have e : (s ∘ (π * i.cycleRange : Perm (Fin (n + 1)))) ∘ i.succAbove = s ∘ π ∘ Fin.succ :=
        funext fun k => by simp [Fin.cycleRange_succAbove]
      rw [Equiv.coe_mulRight, e, smul_smul]
      congr 1
      simp only [sgn, Perm.sign_mul, Fin.sign_cycleRange]
      push_cast
      rw [mul_assoc, ← mul_pow]; simp
    rw [Finset.sum_congr rfl fun i _ => this i]
    simp
  have h2 : alt R X n (d R X n (single s 1)) = T := by
    simp only [d_single, dS, map_sum, map_smul, alt_single, Finset.smul_sum]
    rw [← Finset.sum_product', Finset.univ_product_univ]
    refine Eq.trans (Finset.sum_congr rfl fun p _ => ?_) ((bijective_perm n).sum_comp
      fun π : Perm (Fin (n + 1)) => sgn R π • single (s ∘ π ∘ Fin.succ) (1 : R))
    have e : s ∘ (p.1.cycleRange.symm * Perm.decomposeFin.symm (0, p.2) : Perm (Fin (n + 1))) ∘
        Fin.succ = (s ∘ p.1.succAbove) ∘ p.2 := funext fun k => by
      simp [Perm.decomposeFin_symm_apply_succ, Fin.cycleRange_symm_succ]
    rw [e, smul_smul]
    congr 1
    simp [sgn, Perm.sign_mul, Perm.sign_symm, Fin.sign_cycleRange]
  rw [LinearMap.comp_apply, h1, LinearMap.smul_apply, LinearMap.comp_apply, h2]

variable {Γ : Type} [Group Γ]

/-- Modulo translates and signed permutations, `alt` counts the permutations. -/
theorem alt_sub_mem_rel [MulAction Γ X] {n : ℕ} (c : C R X n) :
    alt R X n c - n.factorial • c ∈ rel R Γ X n := by
  let f : C R X n →ₗ[R] C R X n := alt R X n - n.factorial • LinearMap.id
  have : f c ∈ rel R Γ X n := mem_of_single (P := Set.univ) f _ (fun s _ => by
    have e : f (single s 1) = ∑ π : Perm (Fin n),
        sgn R π • (single (s ∘ π) 1 - sgn R π • single s 1) := by
      have h : ∀ π : Perm (Fin n), sgn R π • sgn R π • single s (1 : R) = single s 1 := fun π => by
        rw [smul_smul, sgn, ← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
      simp only [smul_sub, Finset.sum_sub_distrib, h]
      simp [f, alt_single, Fintype.card_perm]
    rw [e]
    exact Submodule.sum_mem _ fun π _ => Submodule.smul_mem _ _ (perm_mem_rel s π)) (by simp)
  exact this

theorem alt_mem_trans [MulAction Γ X] {n : ℕ} {c : C R X n} (hc : c ∈ trans R X Γ n) :
    alt R X n c ∈ trans R X Γ n := by
  refine (trans_le_comap (alt R X n) (trans R X Γ n) fun s g => ?_) hc
  have e : alt R X n (single (g • s) 1) = tr R g n (alt R X n (single s 1)) := by
    rw [tr, push_alt, push_single]; rfl
  rw [e]; exact tr_sub_mem g _

theorem alt_mem_on {B : Set X} {n : ℕ} {c : C R X n} (hc : c ∈ onSet R B n) :
    alt R X n c ∈ onSet R B n :=
  mem_of_single _ _ (fun s hs => by
    rw [alt_single]
    exact Submodule.sum_mem _ fun π _ => Submodule.smul_mem _ _
      (single_mem (P := {s | ∀ i, s i ∈ B}) (fun i => hs (π i)) 1)) hc

/-- Antisymmetrisation sends translates and signed permutations to translates. -/
theorem alt_rel [MulAction Γ X] {n : ℕ} {c : C R X n} (hc : c ∈ rel R Γ X n) :
    alt R X n c ∈ trans R X Γ n := by
  suffices h : rel R Γ X n ≤ (trans R X Γ n).comap (alt R X n) from h hc
  refine Submodule.span_le.2 ?_
  rintro _ ((⟨s, hs, rfl⟩ | ⟨s, g, rfl⟩) | ⟨s, π, rfl⟩)
  · rw [SetLike.mem_coe, Submodule.mem_comap, alt_eq_zero hs]; exact Submodule.zero_mem _
  · exact alt_mem_trans (Submodule.subset_span ⟨s, g, rfl⟩)
  · have e : alt R X n (single (s ∘ π) 1) = sgn R π • alt R X n (single s 1) := by
      rw [alt_single, alt_single, Finset.smul_sum, ← Equiv.sum_comp (Equiv.mulLeft π)
        fun ρ : Perm (Fin n) => sgn R π • sgn R ρ • single (s ∘ ρ) (1 : R)]
      refine Finset.sum_congr rfl fun ρ _ => ?_
      rw [Equiv.coe_mulLeft, smul_smul, sgn, sgn, sgn, ← Int.cast_mul, ← Units.val_mul,
        Perm.sign_mul, ← mul_assoc, Int.units_mul_self, one_mul]
      rfl
    rw [SetLike.mem_coe, Submodule.mem_comap, map_sub, map_smul, e, sub_self]
    exact Submodule.zero_mem _

variable {S Y : Type} [MulAction Γ S] [MulAction Γ Y]

variable (R) in
/-- The chains of tuples in one horoball. -/
def Cusps.on (H : Cusps Γ S Y) (n : ℕ) : Submodule R (C R Y n) :=
  supported R R {s | ∃ c, ∀ i, s i ∈ H.B c}

/-- **A multiple of a cycle of cusp tuples lifts to a cycle modulo the horoballs.** -/
theorem Cusps.exists_alt_lift (H : Cusps Γ S Y) {n : ℕ} {z : C R S (n + 2)}
    (hz : d R S (n + 1) z ∈ trans R S Γ (n + 1) ⊔ adj R S (n + 1)) :
    ∃ y : C R Y (n + 2), push R H.κ (n + 2) y = alt R S (n + 2) z ∧
      d R Y (n + 1) y ∈ trans R Y Γ (n + 1) ⊔ H.on R (n + 1) := by
  obtain ⟨x, hx, hd⟩ := H.exists_lift hz
  refine ⟨alt R Y (n + 2) x, ?_, ?_⟩
  · rw [push_alt, ← sub_eq_zero, ← map_sub, alt_adj hx]
  · have hl : H.loc R (n + 1) ≤ (trans R Y Γ (n + 1) ⊔ H.on R (n + 1)).comap (alt R Y (n + 1)) :=
      fun c hc => H.loc_le_comap _ _ (fun c h => by rw [alt_adj h]; exact Submodule.zero_mem _)
        (fun a c h => Submodule.mem_sup_right
          ((supported_mono fun s hs => ⟨a, hs⟩ : onSet R (H.B a) (n + 1) ≤ H.on R (n + 1))
            (alt_mem_on h))) hc
    have ht : trans R Y Γ (n + 1) ≤ (trans R Y Γ (n + 1) ⊔ H.on R (n + 1)).comap (alt R Y (n + 1)) :=
      fun c hc => Submodule.mem_sup_left (alt_mem_trans hc)
    have h3 : alt R Y (n + 1) (d R Y (n + 1) x) ∈ trans R Y Γ (n + 1) ⊔ H.on R (n + 1) :=
      sup_le ht hl hd
    rw [d_alt]
    exact nsmul_mem h3 _

/-- The same for a cycle modulo translates and signed permutations. -/
theorem Cusps.exists_alt_lift_rel (H : Cusps Γ S Y) {n : ℕ} {z : C R S (n + 2)}
    (hz : d R S (n + 1) z ∈ rel R Γ S (n + 1)) :
    ∃ y : C R Y (n + 2), push R H.κ (n + 2) y - ((n + 2).factorial ^ 2) • z ∈ rel R Γ S (n + 2) ∧
      d R Y (n + 1) y ∈ trans R Y Γ (n + 1) ⊔ H.on R (n + 1) := by
  obtain ⟨y, hy, hd⟩ := H.exists_alt_lift (z := alt R S (n + 2) z) (by
    rw [d_alt]; exact Submodule.mem_sup_left (nsmul_mem (alt_rel hz) _))
  refine ⟨y, ?_, hd⟩
  have h1 := alt_sub_mem_rel (Γ := Γ) (alt R S (n + 2) z)
  have h2 := nsmul_mem (alt_sub_mem_rel (Γ := Γ) z) (n + 2).factorial
  have := Submodule.add_mem _ h1 h2
  rwa [smul_sub, sub_add_sub_cancel, ← mul_nsmul', ← sq, ← hy] at this

end MathlibExt.CuspChains
