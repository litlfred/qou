/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.AdicCompletion.Basic
import Mathlib.RingTheory.Flat.EquationalCriterion
import Mathlib.RingTheory.Noetherian.OfPrime
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Flatness and finiteness along one complete parameter

Let `x` be an element of a commutative ring `S`.

* `flat_of_regular_complete`: let `S` be Noetherian, and `A` an `S`-module that is `x`-adically
  complete and on which `x` is not a zero divisor. If `A/xA` is flat over `S/xS`, then `A` is flat
  over `S`.
* `isNoetherianRing_of_complete`: if `S` is `x`-adically complete and `S/xS` is Noetherian, then
  `S` is Noetherian. In particular `k[[X]]` is Noetherian for `k` Noetherian.

Both use successive approximation (`exists_eq_of_step`). For flatness let `Σ fᵢ aᵢ = 0` be a relation
in `A`. By flatness of `A/xA` the vector `a` is a combination of syzygies `s` of `f` modulo `x`, up
to `x a'`. Writing `f·s = x g` and cancelling `x` gives a relation in `A` for the longer family
`(g, f)`, which generates the ideal `(I : x)`, where `I = (f)`. By Noetherian induction we may assume
`(I : x) = I`. Then `g` is a combination of `f`, so `s` can be corrected to a syzygy of `f`, and `a`
is a combination of syzygies of `f` up to `x a''`, with `a''` again a relation.

The statements are classical (the Stacks Project, *More on Algebra*, on limits of flat modules; the
proof here avoids the Artin–Rees lemma and `Tor`).
-/

set_option autoImplicit false

namespace MathlibExt.RegularComplete

open Finset

variable {S : Type*} [CommRing S] {x : S}

theorem mem_pow_smul_top_iff {M : Type*} [AddCommGroup M] [Module S M] (n : ℕ) (z : M) :
    z ∈ (Ideal.span {x} ^ n • ⊤ : Submodule S M) ↔ ∃ y, z = x ^ n • y := by
  rw [Ideal.span_singleton_pow, Submodule.ideal_span_singleton_smul]
  constructor
  · rintro ⟨y, _, rfl⟩
    exact ⟨y, rfl⟩
  · rintro ⟨y, rfl⟩
    exact ⟨y, trivial, rfl⟩

/-- In a complete module every series `Σ xⁱ cᵢ` converges. -/
theorem exists_tsum {A : Type*} [AddCommGroup A] [Module S A] [IsAdicComplete (Ideal.span {x}) A]
    (c : ℕ → A) : ∃ a, ∀ n, ∃ y, a = ∑ i ∈ range n, x ^ i • c i + x ^ n • y := by
  have hc : ∀ {m n : ℕ}, m ≤ n → (∑ i ∈ range m, x ^ i • c i) ≡ (∑ i ∈ range n, x ^ i • c i)
      [SMOD (Ideal.span {x} ^ m • ⊤ : Submodule S A)] := fun {m n} hmn => by
    refine SModEq.symm (SModEq.sub_mem.2 ?_)
    rw [← sum_range_add_sum_Ico _ hmn, add_sub_cancel_left]
    refine Submodule.sum_mem _ fun i hi => (mem_pow_smul_top_iff m _).2
      ⟨x ^ (i - m) • c i, ?_⟩
    rw [smul_smul, ← pow_add, Nat.add_sub_cancel' (mem_Ico.1 hi).1]
  obtain ⟨a, ha⟩ := IsPrecomplete.prec' _ hc
  refine ⟨a, fun n => ?_⟩
  obtain ⟨y, hy⟩ := (mem_pow_smul_top_iff n _).1 (SModEq.sub_mem.1 (ha n).symm)
  exact ⟨y, by rw [← hy, add_sub_cancel]⟩

/-- **Successive approximation.** Let `N` be a set of vectors over a separated module, each of
which lies in the image of the linear map `T`, up to `x` times a vector of `N`. Then `N` lies in
the image of `T`, if the source of `T` is complete. -/
theorem exists_eq_of_step {A M ι : Type*} [AddCommGroup A] [Module S A] [AddCommGroup M]
    [Module S M] [IsAdicComplete (Ideal.span {x}) A] [IsHausdorff (Ideal.span {x}) M] {m : ℕ}
    (T : (Fin m → A) →ₗ[S] (ι → M)) (N : (ι → M) → Prop)
    (step : ∀ a, N a → ∃ b a', N a' ∧ a = T b + x • a') (a : ι → M) (ha : N a) :
    ∃ b, a = T b := by
  choose! b r hN hstep using step
  let s : ℕ → (ι → M) := fun n => r^[n] a
  have hs : ∀ n, N (s n) := fun n => by
    induction n with
    | zero => exact ha
    | succ n ih => change N (r^[n + 1] a); rw [Function.iterate_succ_apply']; exact hN _ ih
  have hsum : ∀ n, a = T (∑ i ∈ range n, x ^ i • b (s i)) + x ^ n • s n := fun n => by
    induction n with
    | zero => rw [range_zero, sum_empty, map_zero, pow_zero, one_smul, zero_add]; rfl
    | succ n ih =>
      have h : s n = T (b (s n)) + x • s (n + 1) := by
        change _ = _ + x • r^[n + 1] a
        rw [Function.iterate_succ_apply']; exact hstep _ (hs n)
      rw [sum_range_succ, map_add, map_smul, pow_succ, mul_smul, add_assoc, ← smul_add, ← h]
      exact ih
  choose β hβ using fun j => exists_tsum (x := x) (fun i => b (s i) j)
  choose y hy using hβ
  refine ⟨β, sub_eq_zero.1 (funext fun i => ?_)⟩
  refine IsHausdorff.haus ‹_› _ fun n => SModEq.zero.2 ((mem_pow_smul_top_iff n _).2
    ⟨(s n - T fun j => y j n) i, ?_⟩)
  have hβ' : β = ∑ i ∈ range n, x ^ i • b (s i) + x ^ n • fun j => y j n := funext fun j => by
    rw [Pi.add_apply, Finset.sum_apply]
    exact hy j n
  rw [← Pi.smul_apply, smul_sub, ← map_smul]
  refine congrFun ?_ i
  rw [hβ', map_add, sub_add_eq_sub_sub, sub_left_inj, sub_eq_iff_eq_add']
  exact hsum n

/-! ### Noetherian rings -/

/-- **A ring that is complete along one element, with Noetherian quotient, is Noetherian.** -/
theorem isNoetherianRing_of_complete [IsAdicComplete (Ideal.span {x}) S] {k : Type*} [CommRing k]
    [IsNoetherianRing k] {φ : S →+* k} (hφ : Function.Surjective φ)
    (hker : ∀ s, φ s = 0 ↔ ∃ t, s = x * t) : IsNoetherianRing S := by
  refine IsNoetherianRing.of_prime fun P hP => ?_
  obtain ⟨m, g, hg⟩ := Submodule.fg_iff_exists_fin_generating_family.1
    ((isNoetherianRing_iff_ideal_fg k).1 ‹_› (P.map φ))
  have hgP : ∀ j, ∃ p ∈ P, φ p = g j := fun j =>
    (Ideal.mem_map_iff_of_surjective φ hφ).1 (hg ▸ Submodule.subset_span ⟨j, rfl⟩)
  choose p hpP hp using hgP
  -- every element of `P` is a combination of the `p j`, up to a multiple of `x`
  have key : ∀ a ∈ P, ∃ (b : Fin m → S) (t : S), a = ∑ j, b j * p j + x * t := fun a ha => by
    have h : φ a ∈ Submodule.span k (Set.range g) := hg ▸ Ideal.mem_map_of_mem φ ha
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun k).1 h
    choose b hb using fun j => hφ (c j)
    obtain ⟨t, ht⟩ := (hker (a - ∑ j, b j * p j)).1 (by
      rw [map_sub, map_sum, sub_eq_zero, ← hc]
      exact sum_congr rfl fun j _ => by rw [map_mul, hb, hp, smul_eq_mul])
    exact ⟨b, t, by rw [← ht, add_sub_cancel]⟩
  by_cases hx : x ∈ P
  · refine Submodule.fg_def.2 ⟨insert x (Set.range p), (Set.finite_range p).insert x,
      le_antisymm (Submodule.span_le.2 (Set.insert_subset hx (Set.range_subset_iff.2 hpP)))
        fun a ha => ?_⟩
    obtain ⟨b, t, rfl⟩ := key a ha
    exact add_mem (sum_mem fun j _ => Ideal.mul_mem_left _ _ (Ideal.subset_span (Or.inr ⟨j, rfl⟩)))
      (Ideal.mul_mem_right _ _ (Ideal.subset_span (Or.inl rfl)))
  · let T : (Fin m → S) →ₗ[S] (Unit → S) :=
      LinearMap.pi fun _ => Fintype.linearCombination S p
    refine Submodule.fg_iff_exists_fin_generating_family.2 ⟨m, p, le_antisymm
      (Submodule.span_le.2 (Set.range_subset_iff.2 hpP)) fun a ha => ?_⟩
    obtain ⟨b, hb⟩ := exists_eq_of_step (x := x) T (fun v => v () ∈ P) (fun v hv => by
      obtain ⟨b, t, h⟩ := key (v ()) hv
      refine ⟨b, fun _ => t, ?_, funext fun _ => h⟩
      refine (hP.mem_or_mem (x := x) (y := t) ?_).resolve_left hx
      rw [show x * t = v () - ∑ j, b j * p j from (sub_eq_of_eq_add' h).symm]
      exact sub_mem hv (sum_mem fun j _ => Ideal.mul_mem_left _ _ (hpP j))) (fun _ => a) ha
    exact (Submodule.mem_span_range_iff_exists_fun S).2 ⟨b, (congrFun hb ()).symm⟩

/-! ### Flatness -/

/-- **Flatness along one complete parameter.** Let `S` be Noetherian and `A` an `S`-module that is
`x`-adically complete, on which `x` is not a zero divisor. If `A/xA = O` is flat over `S/xS = k`,
then `A` is flat over `S`. -/
theorem flat_of_regular_complete [IsNoetherianRing S] {A : Type*} [AddCommGroup A] [Module S A]
    [IsAdicComplete (Ideal.span {x}) A] (hreg : ∀ a : A, x • a = 0 → a = 0)
    {k O : Type*} [CommRing k] [AddCommGroup O] [Module k O] [Module.Flat k O] {φ : S →+* k}
    (hφ : Function.Surjective φ) (hφk : ∀ s, φ s = 0 → ∃ t, s = x * t)
    {π : A →ₛₗ[φ] O} (hπ : Function.Surjective π) (hπk : ∀ a, π a = 0 → ∃ b, a = x • b) :
    Module.Flat S A := by
  -- the claim, for families generating a given ideal
  suffices H : ∀ (I : Ideal S) (ι : Type) [Fintype ι] (f : ι → S) (a : ι → A),
      Ideal.span (Set.range f) = I → ∑ i, f i • a i = 0 → Module.IsTrivialRelation f a from
    Module.Flat.of_forall_isTrivialRelation fun {l f a} h => H _ (Fin l) f a rfl h
  intro I
  induction I using WellFoundedGT.induction with
  | _ I ih =>
  intro ι _ f a hI ha
  -- the first approximation
  have first : ∀ a : ι → A, ∑ i, f i • a i = 0 → ∃ (m : ℕ) (s : ι → Fin m → S)
      (g : Fin m → S) (b : Fin m → A) (a' : ι → A), (∀ i, a i = ∑ j, s i j • b j + x • a' i) ∧
      (∀ j, ∑ i, f i * s i j = x * g j) ∧ ∑ j, g j • b j + ∑ i, f i • a' i = 0 := by
    intro a ha
    have h0 : ∑ i, φ (f i) • π (a i) = 0 := by
      rw [← map_zero π, ← ha, map_sum]
      exact sum_congr rfl fun i _ => (map_smulₛₗ π _ _).symm
    obtain ⟨m, s₀, b₀, h1, h2⟩ := Module.Flat.isTrivialRelation_of_sum_smul_eq_zero h0
    choose s hs using fun i j => hφ (s₀ i j)
    choose b hb using fun j => hπ (b₀ j)
    choose a' ha' using fun i => hπk (a i - ∑ j, s i j • b j) (by
      rw [map_sub, map_sum, sub_eq_zero]
      refine (h1 i).trans ?_
      exact sum_congr rfl fun j _ => by rw [map_smulₛₗ, hs, hb])
    choose g hg using fun j => hφk (∑ i, f i * s i j) (by
      rw [map_sum, ← h2 j]
      exact sum_congr rfl fun i _ => by rw [map_mul, hs])
    have ha'' : ∀ i, a i = ∑ j, s i j • b j + x • a' i := fun i => by rw [← ha', add_sub_cancel]
    refine ⟨m, s, g, b, a', ha'', hg, hreg _ ?_⟩
    rw [← ha, smul_add, smul_sum, smul_sum]
    simp_rw [ha'', smul_add, smul_sum, sum_add_distrib]
    congr 1
    · rw [sum_comm]
      refine sum_congr rfl fun j _ => ?_
      rw [smul_smul, ← hg, sum_smul]
      exact sum_congr rfl fun i _ => (smul_smul _ _ _).symm
    · exact sum_congr rfl fun i _ => smul_comm _ _ _
  by_cases hsat : ∀ g, x * g ∈ I → g ∈ I
  · -- `(I : x) = I`: successive approximation with generators of the syzygies of `f`
    let F : (ι → S) →ₗ[S] S := Fintype.linearCombination S f
    have hF : ∀ v, F v = ∑ i, f i * v i := fun v => by
      rw [Fintype.linearCombination_apply]
      exact sum_congr rfl fun i _ => mul_comm _ _
    obtain ⟨m, κ, hκ⟩ := Submodule.fg_iff_exists_fin_generating_family.1
      (IsNoetherian.noetherian (LinearMap.ker F))
    let T : (Fin m → A) →ₗ[S] (ι → A) := LinearMap.pi fun i =>
      ∑ j, κ j i • LinearMap.proj j
    have hT : ∀ b i, T b i = ∑ j, κ j i • b j := fun b i => by
      simp [T, LinearMap.sum_apply]
    obtain ⟨b, hb⟩ := exists_eq_of_step (x := x) T (fun a => ∑ i, f i • a i = 0) (fun a ha => by
      obtain ⟨n, s, g, b, a', h1, h2, h3⟩ := first a ha
      have hgI : ∀ j, ∃ t : ι → S, ∑ i, f i * t i = g j := fun j => by
        have : g j ∈ Ideal.span (Set.range f) := hI ▸ hsat _ (by
          rw [← h2, ← hI]
          exact sum_mem fun i _ => Ideal.mul_mem_right _ _ (Ideal.subset_span ⟨i, rfl⟩))
        obtain ⟨t, ht⟩ := (Submodule.mem_span_range_iff_exists_fun S).1 this
        exact ⟨t, by rw [← ht]; exact sum_congr rfl fun i _ => mul_comm _ _⟩
      choose t ht using hgI
      -- the corrected syzygies `s - x t`
      have hz : ∀ j, (fun i => s i j - x * t j i) ∈ LinearMap.ker F := fun j => by
        rw [LinearMap.mem_ker, hF]
        simp_rw [mul_sub, sum_sub_distrib, h2]
        rw [← ht, mul_sum, sub_eq_zero]
        exact sum_congr rfl fun i _ => by ring
      rw [← hκ] at hz
      choose c hc using fun j => (Submodule.mem_span_range_iff_exists_fun S).1 (hz j)
      have hc' : ∀ i j, s i j = ∑ r, c j r * κ r i + x * t j i := fun i j => by
        have := congrFun (hc j) i
        rw [Finset.sum_apply] at this
        exact (eq_sub_iff_add_eq.1 this).symm
      refine ⟨fun r => ∑ j, c j r • b j, fun i => ∑ j, t j i • b j + a' i, ?_, funext fun i => ?_⟩
      · rw [← h3]
        simp_rw [smul_add, sum_add_distrib, smul_sum]
        rw [sum_comm]
        congr 1
        refine sum_congr rfl fun j _ => ?_
        rw [← ht, sum_smul]
        exact sum_congr rfl fun i _ => smul_smul _ _ _
      · rw [Pi.add_apply, hT, Pi.smul_apply, h1, smul_add, ← add_assoc]
        congr 1
        simp_rw [hc', add_smul, sum_add_distrib, smul_sum, sum_smul]
        congr 1
        · rw [sum_comm]
          exact sum_congr rfl fun r _ => sum_congr rfl fun j _ => by rw [smul_smul, mul_comm]
        · exact sum_congr rfl fun j _ => mul_smul _ _ _) a ha
    refine ⟨m, fun i j => κ j i, b, fun i => by rw [← hT]; exact congrFun hb i, fun j => ?_⟩
    rw [← hF]
    exact LinearMap.mem_ker.1 (hκ ▸ Submodule.subset_span ⟨j, rfl⟩)
  · -- `I < (I : x)`: a relation for the longer family
    push_neg at hsat
    obtain ⟨g₀, hg₀, hg₀I⟩ := hsat
    obtain ⟨s₀, hs₀⟩ : ∃ t : ι → S, ∑ i, f i * t i = x * g₀ := by
      obtain ⟨t, ht⟩ := (Submodule.mem_span_range_iff_exists_fun S).1 (hI ▸ hg₀)
      exact ⟨t, by rw [← ht]; exact sum_congr rfl fun i _ => mul_comm _ _⟩
    obtain ⟨m, s, g, b, a', h1, h2, h3⟩ := first a ha
    let f' : Option (Fin m) ⊕ ι → S := Sum.elim (fun o => o.elim g₀ g) f
    let a'' : Option (Fin m) ⊕ ι → A := Sum.elim (fun o => o.elim 0 b) a'
    have hlt : I < Ideal.span (Set.range f') := by
      refine lt_of_le_of_ne ?_ fun h => hg₀I (h ▸ Ideal.subset_span ⟨Sum.inl none, rfl⟩)
      rw [← hI]
      exact Ideal.span_mono (Set.range_subset_iff.2 fun i => ⟨Sum.inr i, rfl⟩)
    obtain ⟨n, c, y, h4, h5⟩ := ih _ hlt _ f' a'' rfl (by
      rw [Fintype.sum_sum_type, Fintype.sum_option]
      simpa [f', a''] using h3)
    have h4b : ∀ j, b j = ∑ r, c (Sum.inl (some j)) r • y r := fun j => h4 (Sum.inl (some j))
    have h40 : 0 = ∑ r, c (Sum.inl none) r • y r := h4 (Sum.inl none)
    have h4a : ∀ i, a' i = ∑ r, c (Sum.inr i) r • y r := fun i => h4 (Sum.inr i)
    have h5' : ∀ r, g₀ * c (Sum.inl none) r + ∑ j, g j * c (Sum.inl (some j)) r +
        ∑ i, f i * c (Sum.inr i) r = 0 := fun r => by
      have := h5 r
      rwa [Fintype.sum_sum_type, Fintype.sum_option] at this
    refine ⟨n, fun i r => s₀ i * c (Sum.inl none) r + ∑ j, s i j * c (Sum.inl (some j)) r +
      x * c (Sum.inr i) r, y, fun i => ?_, fun r => ?_⟩
    · simp_rw [add_smul, sum_add_distrib, mul_smul, ← smul_sum, ← h40, ← h4a, smul_zero, zero_add]
      rw [h1]
      congr 1
      simp_rw [h4b, smul_sum, sum_smul]
      rw [sum_comm]
      exact sum_congr rfl fun r _ => sum_congr rfl fun j _ => (mul_smul _ _ _).symm
    · have e1 : ∑ i, f i * (s₀ i * c (Sum.inl none) r) = x * (g₀ * c (Sum.inl none) r) := by
        rw [← mul_assoc, ← hs₀, sum_mul]
        exact sum_congr rfl fun i _ => (mul_assoc _ _ _).symm
      have e2 : ∑ i, f i * ∑ j, s i j * c (Sum.inl (some j)) r =
          x * ∑ j, g j * c (Sum.inl (some j)) r := by
        simp_rw [mul_sum]
        rw [sum_comm]
        refine sum_congr rfl fun j _ => ?_
        rw [← mul_assoc, ← h2, sum_mul]
        exact sum_congr rfl fun i _ => (mul_assoc _ _ _).symm
      have e3 : ∑ i, f i * (x * c (Sum.inr i) r) = x * ∑ i, f i * c (Sum.inr i) r := by
        rw [mul_sum]
        exact sum_congr rfl fun i _ => mul_left_comm _ _ _
      simp_rw [mul_add, sum_add_distrib]
      rw [e1, e2, e3, ← mul_add, ← mul_add, h5', mul_zero]

end MathlibExt.RegularComplete
