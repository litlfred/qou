import QOU.MathlibExt.Bombieri.Bound
import Mathlib.Algebra.BigOperators.Group.Finset.Indicator

/-!
# Bombieri's bound, twisted

The same count with the relation `Σ uⱼ ^ q₀ τ(yⱼ) = 0` for a `k`-linear `τ` carrying `L(n P₀)`
into `L(B')`, `deg B' = n`: it bounds the places where `y ^ Q ≡ τ y` for all `y ∈ L(n P₀)`.
With `τ = id` these are the places of degree one; with `τ` an automorphism `σ`, the places
whose Frobenius is `σ`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k] [Fintype k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

/-- The linear-algebra step, twisted: a nontrivial relation `Σ uⱼ ^ q₀ τ yⱼ = 0`. -/
theorem exists_relation_twisted (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P₀ : HeightOneSpectrum R₁)
    (hP₀ : primeDeg k P₀ = 1) (q₀ : ℕ) (hq₀ : (g + 1) ^ 2 < q₀) (τ : F →ₗ[k] F)
    (B' : Divisor R₁ R₂) (hB'deg : deg k B' = (q₀ + 2 * g : ℕ))
    (hτ : ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)), τ y ∈ L k F B') :
    ∃ (J : Finset ℕ) (u y : ℕ → F), (∀ j ∈ J, j ≤ q₀ - 1) ∧
      (∀ j ∈ J, u j ≠ 0 ∧ ord F P₀ (u j) = -j) ∧ (∀ j ∈ J, u j ∈ L k F (pt R₂ P₀ (q₀ - 1 : ℕ))) ∧
      (∀ j ∈ J, y j ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ))) ∧ (∃ j ∈ J, y j ≠ 0) ∧
      ∑ j ∈ J, u j ^ q₀ * τ (y j) = 0 := by
  have hq₀1 : 1 ≤ q₀ := by nlinarith
  set m := q₀ - 1 with hm
  set n := q₀ + 2 * g with hn
  set N := q₀ * m + n with hN
  set T : Divisor R₁ R₂ := q₀ • pt R₂ P₀ m + B' with hT
  have hTdeg : deg k T = N := by
    rw [hT, deg_add, hB'deg]
    have : deg k (q₀ • pt R₂ P₀ (m : ℤ)) = q₀ * m := by rw [nsmul_pt, deg_pt P₀ hP₀]
    rw [this, hN, hn]; push_cast; ring
  have hmZ : (m : ℤ) = q₀ - 1 := by omega
  obtain ⟨J, hJ, hJcard⟩ := exists_jumps (1 - (g : ℤ)) hχ hL0 P₀ hP₀ m
  have hJmem : ∀ j ∈ J, ∃ x ∈ L k F (pt R₂ P₀ j), x ∉ L k F (pt R₂ P₀ ((j : ℤ) - 1)) :=
    fun j hj => (hJ j hj).2
  choose! u hu1 hu2 using hJmem
  have hJm : ∀ j ∈ J, j ≤ m := fun j hj => (hJ j hj).1
  have hord : ∀ j ∈ J, u j ≠ 0 ∧ ord F P₀ (u j) = -j := fun j hj =>
    ord_of_jump P₀ j (hu1 j hj) (hu2 j hj)
  have huL : ∀ j ∈ J, u j ∈ L k F (pt R₂ P₀ m) := fun j hj =>
    L_mono (pt_mono P₀ (by exact_mod_cast hJm j hj)) (hu1 j hj)
  obtain ⟨_, _, en⟩ := hχ (pt R₂ P₀ n)
  obtain ⟨_, _, em⟩ := hχ (pt R₂ P₀ m)
  obtain ⟨_, _, eN⟩ := hχ T
  let Ψs : (J → L k F (pt R₂ P₀ n)) →ₗ[k] F :=
    ∑ j : J, (LinearMap.mulLeft k (u j ^ q₀)) ∘ₗ τ ∘ₗ (L k F (pt R₂ P₀ n)).subtype ∘ₗ
      LinearMap.proj j
  have hΨs : ∀ y, Ψs y = ∑ j : J, u j ^ q₀ * τ (y j : F) := by
    intro y; simp [Ψs]
  have hrange : LinearMap.range Ψs ≤ L k F T := by
    rintro _ ⟨y, rfl⟩
    rw [hΨs]
    refine Submodule.sum_mem _ fun j _ => ?_
    exact mul_mem_L (pow_mem_L (huL j j.2) q₀) (hτ _ (y j).2)
  have hdimV : Module.finrank k (J → L k F (pt R₂ P₀ n)) =
      J.card * Module.finrank k (L k F (pt R₂ P₀ n)) := by
    rw [Module.finrank_pi_fintype]; simp
  have hrn := LinearMap.finrank_range_add_finrank_ker Ψs
  have hr := Submodule.finrank_mono hrange
  have hlN := finrank_L_eq_of_deg (1 - (g : ℤ)) hχ hL0 P₀ (D := T) (by
    rw [hTdeg, hN, hn]; push_cast; rw [hmZ]; nlinarith)
  rw [hTdeg] at hlN
  rw [deg_pt P₀ hP₀] at en em
  have hh1 := Int.natCast_nonneg (Module.finrank k (H1 k F (pt R₂ P₀ n)))
  have hh2 := Int.natCast_nonneg (Module.finrank k (H1 k F (pt R₂ P₀ m)))
  have hker : 0 < Module.finrank k (LinearMap.ker Ψs) := by
    have ha : (q₀ : ℤ) - g ≤ Module.finrank k (L k F (pt R₂ P₀ m)) := by linarith
    have hb : (q₀ : ℤ) + g + 1 ≤ Module.finrank k (L k F (pt R₂ P₀ n)) := by
      have hnZ : (n : ℤ) = q₀ + 2 * g := by rw [hn]; push_cast; ring
      linarith
    have hNZ : (N : ℤ) = q₀ * (q₀ - 1) + q₀ + 2 * g := by
      rw [hN, hn]; push_cast; rw [hmZ]; ring
    have hrZ : (Module.finrank k (LinearMap.range Ψs) : ℤ) ≤
        Module.finrank k (L k F T) := by exact_mod_cast hr
    have hrnZ : (Module.finrank k (LinearMap.range Ψs) : ℤ) +
        Module.finrank k (LinearMap.ker Ψs) =
          J.card * Module.finrank k (L k F (pt R₂ P₀ n)) := by
      have : Module.finrank k (LinearMap.range Ψs) + Module.finrank k (LinearMap.ker Ψs) =
          J.card * Module.finrank k (L k F (pt R₂ P₀ n)) := by rw [← hdimV]; exact hrn
      exact_mod_cast this
    have := bomb_arith g q₀ hq₀ ha hb (by exact_mod_cast hJcard) (hrZ.trans (by rw [hlN, hNZ]))
      hrnZ
    exact_mod_cast this
  obtain ⟨y, hy, hy0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (Submodule.one_le_finrank_iff.1 hker)
  have hΨy : ∑ j : J, u j ^ q₀ * τ (y j : F) = 0 := by rw [← hΨs]; exact LinearMap.mem_ker.1 hy
  obtain ⟨j₀, hj₀⟩ := Function.ne_iff.1 hy0
  have hj₀' : (y j₀ : F) ≠ 0 := fun h => hj₀ (Subtype.ext h)
  let y' : ℕ → F := fun j => if h : j ∈ J then (y ⟨j, h⟩ : F) else 0
  have hy' : ∀ j : J, y' j = y j := fun j => by simp [y']
  refine ⟨J, u, y', hJm, hord, huL, fun j hj => ?_, ⟨j₀, j₀.2, by rw [hy']; exact hj₀'⟩, ?_⟩
  · rw [hy' ⟨j, hj⟩]; exact (y ⟨j, hj⟩).2
  · rw [← Finset.sum_coe_sort J]
    simp_rw [hy']
    exact hΨy

theorem one_le_ord_sum {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra R F]
    [IsFractionRing R F] {ι : Type*} [DecidableEq ι] (v : HeightOneSpectrum R) (s : Finset ι)
    (a z : ι → F) (ha : ∀ i ∈ s, a i ≠ 0 → 0 ≤ ord F v (a i))
    (hz : ∀ i ∈ s, z i ≠ 0 → 1 ≤ ord F v (z i)) (hne : ∑ i ∈ s, a i * z i ≠ 0) :
    1 ≤ ord F v (∑ i ∈ s, a i * z i) := by
  rcases rest_ord v (fun i => a i * z i) 0 s (fun i hi hw => by
      have ha0 : a i ≠ 0 := left_ne_zero_of_mul hw
      have hz0 : z i ≠ 0 := right_ne_zero_of_mul hw
      rw [ord_mul v ha0 hz0]; linarith [ha i hi ha0, hz i hi hz0]) with h | h
  · exact absurd h hne
  · omega

/-- The twisted auxiliary function. -/
theorem aux_function_twisted (g : ℕ) (P₀ : HeightOneSpectrum R₁) (q₀ : ℕ) (hq₀1 : 1 ≤ q₀)
    (hfrob : ∀ a b : F, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀) (τ : F →ₗ[k] F)
    (J : Finset ℕ) (u y : ℕ → F) (hJm : ∀ j ∈ J, j ≤ q₀ - 1)
    (hord : ∀ j ∈ J, u j ≠ 0 ∧ ord F P₀ (u j) = -j)
    (huL : ∀ j ∈ J, u j ∈ L k F (pt R₂ P₀ (q₀ - 1 : ℕ)))
    (hyL : ∀ j ∈ J, y j ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ))) (hy0 : ∃ j ∈ J, y j ≠ 0)
    (hrel : ∑ j ∈ J, u j ^ q₀ * τ (y j) = 0)
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂)) (hP : P₀ ∉ S₁)
    (hS₁ : ∀ v ∈ S₁, ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)),
      y ^ (q₀ ^ 2) - τ y ≠ 0 → 1 ≤ ord F v (y ^ (q₀ ^ 2) - τ y))
    (hS₂ : ∀ w ∈ S₂, ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)),
      y ^ (q₀ ^ 2) - τ y ≠ 0 → 1 ≤ ord F w (y ^ (q₀ ^ 2) - τ y)) :
    ∃ f : F, f ≠ 0 ∧ f ∈ L k F (pt R₂ P₀ ((q₀ * (q₀ - 1) + q₀ ^ 2 * (q₀ + 2 * g) : ℕ))) ∧
      (∀ v ∈ S₁, (q₀ : ℤ) ≤ ord F v f) ∧ (∀ w ∈ S₂, (q₀ : ℤ) ≤ ord F w f) := by
  set Q := q₀ ^ 2 with hQdef
  set f := ∑ j ∈ J, u j ^ q₀ * y j ^ Q with hfdef
  have hf0 : f ≠ 0 :=
    frobSum_ne_zero P₀ hq₀1 (hqm_aux q₀ hq₀1) J hJm u hord y hy0
  have hfh : f = (∑ j ∈ J, u j * y j ^ q₀) ^ q₀ := by
    have := map_sum (powHom q₀ (by omega) hfrob) (fun j => u j * y j ^ q₀) J
    simp only [powHom, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk] at this
    rw [this, hfdef]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [mul_pow, ← pow_mul, hQdef, sq]
  have hfs : f = ∑ j ∈ J, u j ^ q₀ * (y j ^ Q - τ (y j)) := by
    simp only [mul_sub, Finset.sum_sub_distrib, hrel, sub_zero, hfdef]
  refine ⟨f, hf0, ?_, ?_, ?_⟩
  · refine Submodule.sum_mem _ fun j hj => ?_
    have h1 := mul_mem_L (pow_mem_L (huL j hj) q₀) (pow_mem_L (hyL j hj) Q)
    refine L_mono (le_of_eq ?_) h1
    rw [nsmul_pt, nsmul_pt, pt_add]; push_cast; ring_nf
  · intro v hv
    have hvP : v ≠ P₀ := fun h => hP (h ▸ hv)
    have h1 : 1 ≤ ord F v f := by
      rw [hfs] at hf0 ⊢
      refine one_le_ord_sum v J _ _ (fun j hj hu0 => ?_) (fun j hj hz0 => hS₁ v hv _ (hyL j hj) hz0)
        hf0
      have hpow := pow_mem_L (huL j hj) q₀
      rw [nsmul_pt] at hpow
      exact ((mem_U₁_pt_iff P₀ _ hu0).1 hpow.1).1 v hvP
    rw [hfh, ord_pow] at h1 ⊢
    exact le_of_one_le_mul hq₀1 h1
  · intro w hw
    have h1 : 1 ≤ ord F w f := by
      rw [hfs] at hf0 ⊢
      refine one_le_ord_sum w J _ _ (fun j hj hu0 => ?_) (fun j hj hz0 => hS₂ w hw _ (hyL j hj) hz0)
        hf0
      have hpow := pow_mem_L (huL j hj) q₀
      rw [nsmul_pt] at hpow
      have := (mem_chartIdeal_iff_ord (R := R₂) (E := 0) hu0).1 hpow.2 w
      simpa using this
    rw [hfh, ord_pow] at h1 ⊢
    exact le_of_one_le_mul hq₀1 h1

/-- A degree sum that is at most `-a` on `S` and nonpositive elsewhere. The support of `E` is
compared with a finite set containing it and `S`, so equality of places need not be decidable. -/
theorem chart_sum_le_w {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    (E : HeightOneSpectrum R →₀ ℤ) (S : Finset (HeightOneSpectrum R)) (a : ℤ)
    (hS : ∀ v ∈ S, E v ≤ -a) (hrest : ∀ v ∉ S, E v ≤ 0) :
    (E.sum fun v n => n * (primeDeg k v : ℤ)) ≤ -a * ∑ v ∈ S, (primeDeg k v : ℤ) := by
  set T : Finset (HeightOneSpectrum R) :=
    (E.support.finite_toSet.union S.finite_toSet).toFinset
  have hET : E.support ⊆ T := fun v hv => by
    rw [Set.Finite.mem_toFinset]; exact Or.inl hv
  have hST : S ⊆ T := fun v hv => by
    rw [Set.Finite.mem_toFinset]; exact Or.inr hv
  rw [Finsupp.sum_of_support_subset E hET _ (by simp), Finset.mul_sum,
    ← Finset.sum_indicator_subset (fun v => -a * (primeDeg k v : ℤ)) hST]
  refine Finset.sum_le_sum fun v _ => ?_
  by_cases hv : v ∈ S
  · rw [Set.indicator_of_mem (Finset.mem_coe.2 hv)]
    exact mul_le_mul_of_nonneg_right (hS v hv) (by positivity)
  · rw [Set.indicator_of_notMem (fun h => hv (Finset.mem_coe.1 h))]
    exact mul_nonpos_of_nonpos_of_nonneg (hrest v hv) (by positivity)

/-- `chart_sum_le_w` with one more place `P` of degree one, where `E P ≤ b`. -/
theorem chart_sum_le_w' {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    (E : HeightOneSpectrum R →₀ ℤ) (S : Finset (HeightOneSpectrum R)) (a b : ℤ)
    (P : HeightOneSpectrum R) (hP : P ∉ S) (hPdeg : primeDeg k P = 1) (hEP : E P ≤ b)
    (hS : ∀ v ∈ S, E v ≤ -a) (hrest : ∀ v ∉ S, v ≠ P → E v ≤ 0) :
    (E.sum fun v n => n * (primeDeg k v : ℤ)) ≤ b - a * ∑ v ∈ S, (primeDeg k v : ℤ) := by
  have e : E = (E - Finsupp.single P (E P)) + Finsupp.single P (E P) := by abel
  rw [e, Finsupp.sum_add_index' (by simp) (fun _ _ _ => add_mul _ _ _), Finsupp.sum_single_index
    (by simp), hPdeg]
  have := chart_sum_le_w (k := k) (E - Finsupp.single P (E P)) S a (fun v hv => by
      have hvP : v ≠ P := fun h => hP (h ▸ hv)
      simp [Finsupp.single_eq_of_ne' (Ne.symm hvP), hS v hv]) (fun v hv => by
      by_cases hvP : v = P
      · subst hvP; simp
      · simp [Finsupp.single_eq_of_ne' (Ne.symm hvP), hrest v hv hvP])
  push_cast
  linarith

/-- Counting zeros against poles, weighted by degree. -/
theorem count_zeros_w (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (P₀ : HeightOneSpectrum R₁) (hP₀ : primeDeg k P₀ = 1) (a : ℤ) (M : ℕ)
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂)) (hP : P₀ ∉ S₁)
    {f : F} (hf0 : f ≠ 0) (hfL : f ∈ L k F (pt R₂ P₀ M))
    (hz1 : ∀ v ∈ S₁, a ≤ ord F v f) (hz2 : ∀ w ∈ S₂, a ≤ ord F w f) :
    a * ((∑ v ∈ S₁, (primeDeg k v : ℤ)) + ∑ w ∈ S₂, (primeDeg k w : ℤ)) ≤ M := by
  obtain ⟨hpole1, hpoleP⟩ := (mem_U₁_pt_iff P₀ M hf0).1 hfL.1
  have hpole2 : ∀ w : HeightOneSpectrum R₂, 0 ≤ ord F w f := by
    intro w
    have := (mem_chartIdeal_iff_ord (R := R₂) (E := 0) hf0).1 hfL.2 w
    simpa using this
  have hdeg := deg_pdiv_of (1 - (g : ℤ)) hf0 0 (hχ 0) (hχ _)
  have hE1 : ∀ v, (pdiv R₁ R₂ f).1 v = -ord F v f := fun v => divOf_apply _ v
  have hE2 : ∀ w, (pdiv R₁ R₂ f).2 w = -ord F w f := fun w => divOf_apply _ w
  have b1 := chart_sum_le_w' (k := k) (pdiv R₁ R₂ f).1 S₁ a M P₀ hP hP₀
    (by rw [hE1]; linarith)
    (fun v hv => by rw [hE1]; linarith [hz1 v hv])
    (fun v _ hvP => by rw [hE1]; linarith [hpole1 v hvP])
  have b2 := chart_sum_le_w (k := k) (pdiv R₁ R₂ f).2 S₂ a
    (fun w hw => by rw [hE2]; linarith [hz2 w hw])
    (fun w _ => by rw [hE2]; linarith [hpole2 w])
  unfold deg at hdeg
  linarith

/-- **Bombieri's bound, twisted and weighted by degree.** -/
theorem bombieri_twisted (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P₀ : HeightOneSpectrum R₁)
    (hP₀ : primeDeg k P₀ = 1) (q₀ : ℕ) (hq₀ : (g + 1) ^ 2 < q₀)
    (hfrob : ∀ a b : F, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀) (τ : F →ₗ[k] F)
    (B' : Divisor R₁ R₂) (hB'deg : deg k B' = (q₀ + 2 * g : ℕ))
    (hτ : ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)), τ y ∈ L k F B')
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂)) (hP : P₀ ∉ S₁)
    (hS₁ : ∀ v ∈ S₁, ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)),
      y ^ (q₀ ^ 2) - τ y ≠ 0 → 1 ≤ ord F v (y ^ (q₀ ^ 2) - τ y))
    (hS₂ : ∀ w ∈ S₂, ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)),
      y ^ (q₀ ^ 2) - τ y ≠ 0 → 1 ≤ ord F w (y ^ (q₀ ^ 2) - τ y)) :
    (∑ v ∈ S₁, (primeDeg k v : ℤ)) + (∑ w ∈ S₂, (primeDeg k w : ℤ)) + 1 ≤
      q₀ ^ 2 + (2 * g + 1) * q₀ := by
  have hq₀1 : 1 ≤ q₀ := by nlinarith
  obtain ⟨J, u, y, hJm, hord, huL, hyL, hy0, hrel⟩ :=
    exists_relation_twisted g hχ hL0 P₀ hP₀ q₀ hq₀ τ B' hB'deg hτ
  obtain ⟨f, hf0, hfL, hz1, hz2⟩ := aux_function_twisted g P₀ q₀ hq₀1 hfrob τ J u y hJm hord
    huL hyL hy0 hrel S₁ S₂ hP hS₁ hS₂
  have key := count_zeros_w g hχ P₀ hP₀ q₀ _ S₁ S₂ hP hf0 hfL hz1 hz2
  have hmZ : ((q₀ - 1 : ℕ) : ℤ) = q₀ - 1 := by omega
  have hq₀pos : (0 : ℤ) < q₀ := by exact_mod_cast hq₀1
  push_cast [hmZ] at key
  have h2 := le_of_mul_le_mul_left (a := (q₀ : ℤ))
    (b := (∑ v ∈ S₁, (primeDeg k v : ℤ)) + ∑ w ∈ S₂, (primeDeg k w : ℤ))
    (c := q₀ - 1 + q₀ * (q₀ + 2 * g)) (by linarith) hq₀pos
  nlinarith

end RiemannRoch
