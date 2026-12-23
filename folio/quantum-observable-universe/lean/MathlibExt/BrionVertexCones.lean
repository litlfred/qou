/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ConeHalfOpenCover
import MathlibExt.LatticeFunctionTorsion

/-!
# Brion's theorem: a polytope is the sum of its vertex cones, up to torsion

Let `v₁, …, vₙ` be vectors at height one, none a non-negative combination of the others, and let
`p : A → W` place a lattice `A` at a fixed height `t ≥ 0`, compatibly with the differences
`vᵢ - vₖ`. The slice of the cone at height `t` is the `t`-fold polytope with vertices `vᵢ`. The
*vertex cone* at `vᵢ` is the set of points that enter the cone when `vᵢ` is added often enough.

`isTorsion_slice_sub`: the indicator function of the slice minus the sum of the indicator functions
of the vertex cones is a torsion element of the module of functions on `A`. So every
integer-point transform that is additive and kills periodic functions satisfies Brion's formula.

The proof splits the cone into half-open simplicial cones. In a simplicial cone the coordinates have
sum `t ≥ 0`, so they cannot all violate their inequality; expanding the product gives the
simplex as an alternating sum over the inequalities that are kept, and a term that drops two of them
is periodic.
-/

set_option autoImplicit false

namespace MathlibExt.BrionVertexCones

open Finset LexMinimalCone GenericConeDecomposition ConeHalfOpenCover LatticeFunctionTorsion

open scoped Classical in
/-- The indicator function of a set of lattice points. -/
noncomputable def ind {A : Type*} (P : A → Prop) (x : A) : ℤ := if P x then 1 else 0

theorem ind_of {A : Type*} {P : A → Prop} {x : A} (h : P x) : ind P x = 1 := if_pos h

theorem ind_of_not {A : Type*} {P : A → Prop} {x : A} (h : ¬ P x) : ind P x = 0 := if_neg h

theorem ind_congr {A B : Type*} {P : A → Prop} {Q : B → Prop} {x : A} {y : B}
    (h : P x ↔ Q y) : ind P x = ind Q y := by
  by_cases hx : P x
  · rw [ind_of hx, ind_of (h.1 hx)]
  · rw [ind_of_not hx, ind_of_not (mt h.2 hx)]

variable {n : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W] {A : Type*} [AddCommGroup A]

/-- The points whose coordinates in `F` satisfy the inequalities with index in `J`. -/
def Part (v : Fin n → W) (e : Fin n → ℚ) (F J : Finset (Fin n)) (y : W) : Prop :=
  ∃ a, SuppIn F a ∧ comb v a = y ∧ ∀ k ∈ J, Kept (e k) (a k)

theorem halfOpenAt_iff_part {v : Fin n → W} {F : Finset (Fin n)} (hF : Good v F) {e : Fin n → ℚ}
    (he : SuppIn F e) (y : W) : HalfOpenAt v F (comb v e) y ↔ Part v e F F y := by
  constructor
  · rintro ⟨a, c, ha, hc, hay, hce, h⟩
    obtain rfl := coords_unique hF hc he hce
    exact ⟨a, ha, hay, h⟩
  · rintro ⟨a, ha, hay, h⟩
    exact ⟨a, e, ha, he, hay, rfl, h⟩

theorem ht_comb {v : Fin n → W} {ht : W →ₗ[ℚ] ℚ} (hv : ∀ i, ht (v i) = 1) (a : Fin n → ℚ) :
    ht (comb v a) = ∑ i, a i := by simp [comb, hv]

/-- At a non-negative height some inequality holds, so the alternating sum vanishes. -/
theorem sum_part_eq_zero {v : Fin n → W} {ht : W →ₗ[ℚ] ℚ} (hv : ∀ i, ht (v i) = 1)
    {F : Finset (Fin n)} (hF : Good v F) {e : Fin n → ℚ} (he : SuppIn F e) (hpos : 0 < ∑ i, e i)
    {y : W} (hy : 0 ≤ ht y) : ∑ J ∈ F.powerset, (-1 : ℤ) ^ J.card * ind (Part v e F J) y = 0 := by
  classical
  by_cases hspan : ∃ a, SuppIn F a ∧ comb v a = y
  · obtain ⟨a, ha, hay⟩ := hspan
    have hpart : ∀ J, ind (Part v e F J) y = ∏ k ∈ J, if Kept (e k) (a k) then (1 : ℤ) else 0 := by
      intro J
      by_cases h : ∀ k ∈ J, Kept (e k) (a k)
      · rw [ind_of (show Part v e F J y from ⟨a, ha, hay, h⟩)]
        exact (prod_eq_one fun k hk => if_pos (h k hk)).symm
      · rw [ind_of_not]
        · push_neg at h
          obtain ⟨k, hk, hk'⟩ := h
          exact (prod_eq_zero hk (if_neg hk')).symm
        · rintro ⟨a', ha', hay', h'⟩
          rw [coords_unique hF ha' ha (hay'.trans hay.symm)] at h'
          exact h h'
    have : ∀ J ∈ F.powerset, (-1 : ℤ) ^ J.card * ind (Part v e F J) y =
        ∏ k ∈ J, -(if Kept (e k) (a k) then (1 : ℤ) else 0) := fun J _ => by
      rw [hpart, prod_neg]
    rw [sum_congr rfl this, ← prod_one_add]
    obtain ⟨k, hk, hkept⟩ : ∃ k ∈ F, Kept (e k) (a k) := by
      by_contra hcon
      push_neg at hcon
      have hle : ∀ k ∈ F, a k ≤ 0 := fun k hk => by
        by_contra h
        exact hcon k hk ⟨(not_le.1 h).le, fun h0 => absurd h0 (not_le.1 h).ne'⟩
      have hsum : ∀ b : Fin n → ℚ, SuppIn F b → ∑ i, b i = ∑ i ∈ F, b i := fun b hb =>
        (sum_subset (subset_univ F) fun i _ hi => hb i hi).symm
      rw [← hay, ht_comb hv, hsum a ha] at hy
      have h0 : ∀ k ∈ F, a k = 0 :=
        (sum_eq_zero_iff_of_nonpos hle).1 (le_antisymm (sum_nonpos hle) hy)
      rw [hsum e he] at hpos
      obtain ⟨k, hk, hek⟩ := exists_lt_of_sum_lt (f := fun _ => (0 : ℚ)) (by simpa using hpos)
      exact hcon k hk ⟨(h0 k hk).ge, fun _ => hek⟩
    exact prod_eq_zero hk (by simp [hkept])
  · refine sum_eq_zero fun J _ => ?_
    rw [ind_of_not, mul_zero]
    rintro ⟨a, ha, hay, -⟩
    exact hspan ⟨a, ha, hay⟩

section Slice

variable {v : Fin n → W} {s : Fin n → A} {p : A → W}
  (hp : ∀ x i k, p (x - (s i - s k)) = p x - (v i - v k))

include hp in
/-- Dropping two inequalities makes the function periodic. -/
theorem isTorsion_part (hs : Function.Injective s) {e : Fin n → ℚ} {F J : Finset (Fin n)}
    {i k : Fin n} (hi : i ∈ F) (hk : k ∈ F) (hik : i ≠ k) (hiJ : i ∉ J) (hkJ : k ∉ J) :
    IsTorsion fun x => ind (Part v e F J) (p x) := by
  classical
  have key : ∀ (y : W) (i k : Fin n), i ∈ F → k ∈ F → i ∉ J → k ∉ J → Part v e F J y →
      Part v e F J (y - (v i - v k)) := by
    rintro y i k hi hk hiJ hkJ ⟨a, ha, rfl, h⟩
    refine ⟨a - (Pi.single i 1 - Pi.single k 1), fun j hj => ?_, ?_, fun j hj => ?_⟩
    · have h1 : j ≠ i := by rintro rfl; exact hj hi
      have h2 : j ≠ k := by rintro rfl; exact hj hk
      simp [ha j hj, h1, h2]
    · rw [comb_sub, comb_sub]; simp [comb, Pi.single_apply]
    · have h1 : j ≠ i := by rintro rfl; exact hiJ hj
      have h2 : j ≠ k := by rintro rfl; exact hkJ hj
      simpa [h1, h2] using h j hj
  refine isTorsion_of_period (a := s i - s k) (sub_ne_zero.2 (hs.ne hik)) fun x => ?_
  rw [hp]
  refine ind_congr ⟨fun h => ?_, key _ i k hi hk hiJ hkJ⟩
  have := key _ k i hk hi hkJ hiJ h
  rwa [show p x - (v i - v k) - (v k - v i) = p x by abel] at this

variable [NoZeroDivisors (AddMonoidAlgebra ℤ A)]

include hp in
/-- **Brion's formula for a half-open simplex.** -/
theorem isTorsion_simplex (hs : Function.Injective s) {ht : W →ₗ[ℚ] ℚ} (hv : ∀ i, ht (v i) = 1)
    {F : Finset (Fin n)} (hF : Good v F) {e : Fin n → ℚ} (he : SuppIn F e) (hpos : 0 < ∑ i, e i)
    (hy : ∀ x, 0 ≤ ht (p x)) :
    IsTorsion fun x => ind (Part v e F F) (p x) - ∑ i ∈ F, ind (Part v e F (F.erase i)) (p x) := by
  classical
  let g : Finset (Fin n) → A → ℤ := fun J x => ind (Part v e F J) (p x)
  let S : Finset (Finset (Fin n)) := insert F (F.image F.erase)
  have hS : S ⊆ F.powerset := by
    intro J hJ
    rcases mem_insert.1 hJ with rfl | hJ
    · simp
    · obtain ⟨i, -, rfl⟩ := mem_image.1 hJ
      exact mem_powerset.2 (erase_subset _ _)
  have htor : IsTorsion (∑ J ∈ F.powerset \ S, ((-1 : ℤ) ^ J.card) • g J) := by
    refine isTorsion_sum _ _ fun J hJ => IsTorsion.zsmul ?_ _
    obtain ⟨hJF, hJS⟩ := mem_sdiff.1 hJ
    have hJF := mem_powerset.1 hJF
    have hne : J ≠ F := fun h => hJS (mem_insert.2 (.inl h))
    obtain ⟨i, hi, hiJ⟩ := exists_of_ssubset (lt_of_le_of_ne hJF hne)
    have hne' : J ≠ F.erase i := fun h =>
      hJS (mem_insert.2 (.inr (mem_image.2 ⟨i, hi, h.symm⟩)))
    obtain ⟨k, hk, hkJ⟩ := exists_of_ssubset
      (lt_of_le_of_ne (fun j hj => mem_erase.2 ⟨by rintro rfl; exact hiJ hj, hJF hj⟩) hne')
    exact isTorsion_part hp hs hi (mem_of_mem_erase hk) (ne_of_mem_erase hk).symm hiJ hkJ
  have heq : (fun x => ind (Part v e F F) (p x) - ∑ i ∈ F, ind (Part v e F (F.erase i)) (p x)) =
      (-(-1 : ℤ) ^ F.card) • ∑ J ∈ F.powerset \ S, ((-1 : ℤ) ^ J.card) • g J := by
    funext x
    have h0 := sum_part_eq_zero hv hF he hpos (hy x)
    have hnot : F ∉ F.image F.erase := fun h => by
      obtain ⟨i, hi, h⟩ := mem_image.1 h
      have h1 : i ∈ F.erase i := by rw [show F.erase i = F from h]; exact hi
      exact notMem_erase i F h1
    have hinj : Set.InjOn F.erase F := fun i hi j hj h => by
      by_contra hne
      have h1 : i ∈ F.erase j := mem_erase.2 ⟨hne, hi⟩
      exact notMem_erase i F ((show F.erase i = F.erase j from h) ▸ h1)
    rw [← sum_sdiff hS, sum_insert hnot, sum_image hinj] at h0
    have h1 : ∀ i ∈ F, (-1 : ℤ) ^ (F.erase i).card * ind (Part v e F (F.erase i)) (p x) =
        -(-1 : ℤ) ^ F.card * ind (Part v e F (F.erase i)) (p x) := fun i hi => by
      have h2 : F.card = (F.erase i).card + 1 := (card_erase_add_one hi).symm
      rw [h2, pow_succ]; ring
    rw [sum_congr rfl h1, ← mul_sum] at h0
    have hsq : ((-1 : ℤ) ^ F.card) * (-1 : ℤ) ^ F.card = 1 := by
      rw [← pow_add, ← two_mul, pow_mul]; simp
    simp only [Pi.smul_apply, Finset.sum_apply, smul_eq_mul, g]
    linear_combination (-(ind (Part v e F F) (p x) -
      ∑ i ∈ F, ind (Part v e F (F.erase i)) (p x))) * hsq + (-1 : ℤ) ^ F.card * h0
  rw [heq]
  exact htor.zsmul _

/-- The vertex cone at `vᵢ`: points that lie in the cone after adding `vᵢ` often enough. -/
def VertexCone (v : Fin n → W) (i : Fin n) (y : W) : Prop := ∃ N : ℕ, InCone v (y + (N : ℚ) • v i)

omit [NoZeroDivisors (AddMonoidAlgebra ℤ A)] in
/-- The parts that drop the inequality at `i` cover the vertex cone at `vᵢ` exactly once. -/
theorem vertexCone_iff {c : Fin n → ℚ} {G : Finset (Finset (Fin n))}
    (hG : ∀ F ∈ G, Good v F) {e : Finset (Fin n) → Fin n → ℚ}
    (he : ∀ F ∈ G, SuppIn F (e F) ∧ comb v (e F) = comb v c)
    (hcov : ∀ x, InCone v x ↔ ∃ F ∈ G, HalfOpenAt v F (comb v c) x) {i : Fin n}
    (hvert : ∀ a : Fin n → ℚ, (∀ k, 0 ≤ a k) → comb v a = v i → a = Pi.single i 1) (y : W) :
    (VertexCone v i y → ∃! F, F ∈ G ∧ i ∈ F ∧ Part v (e F) F (F.erase i) y) ∧
      ∀ F ∈ G, i ∈ F → Part v (e F) F (F.erase i) y → VertexCone v i y := by
  classical
  have hcov' : ∀ x, InCone v x ↔ ∃ F ∈ G, Part v (e F) F F x := fun x => by
    rw [hcov]
    refine exists_congr fun F => and_congr_right fun hF => ?_
    rw [← (he F hF).2, halfOpenAt_iff_part (hG F hF) (he F hF).1]
  have hadd : ∀ (a : Fin n → ℚ) (N : ℚ), comb v (a + N • Pi.single i 1) = comb v a + N • v i :=
    fun a N => by rw [comb_add, comb_smul]; simp [comb, Pi.single_apply]
  -- a part without the inequality at `i` is entered for all large `N`
  have henter : ∀ F ∈ G, i ∈ F → Part v (e F) F (F.erase i) y →
      ∃ N₀ : ℕ, ∀ N ≥ N₀, Part v (e F) F F (y + (N : ℚ) • v i) := by
    rintro F hF hi ⟨a, ha, rfl, h⟩
    obtain ⟨N₀, hN₀⟩ := exists_nat_gt (-a i)
    refine ⟨N₀, fun N hN => ⟨a + (N : ℚ) • Pi.single i 1, fun j hj => ?_, hadd a N,
      fun k hk => ?_⟩⟩
    · have : j ≠ i := by rintro rfl; exact hj hi
      simp [ha j hj, this]
    · by_cases hki : k = i
      · subst hki
        have : (N₀ : ℚ) ≤ N := by exact_mod_cast hN
        have h1 : 0 < a k + N := by linarith
        refine ⟨by simpa using h1.le, fun h0 => ?_⟩
        simp at h0; linarith
      · simpa [hki] using h k (mem_erase.2 ⟨hki, hk⟩)
  constructor
  · rintro ⟨N₁, hN₁⟩
    have hlarge : ∀ N ≥ N₁, ∃ F ∈ G, Part v (e F) F F (y + (N : ℚ) • v i) := fun N hN => by
      rw [← hcov']
      obtain ⟨a, ha, hay⟩ := hN₁
      refine ⟨a + ((N - N₁ : ℕ) : ℚ) • (Pi.single i 1 : Fin n → ℚ), fun k => ?_, ?_⟩
      · refine add_nonneg (ha k) (mul_nonneg (Nat.cast_nonneg _) ?_)
        by_cases hk : k = i <;> simp [Pi.single_apply, hk]
      · rw [hadd, hay, add_assoc, ← add_smul, Nat.cast_sub hN, add_sub_cancel]
    choose! F hFG hFp using hlarge
    obtain ⟨F₀, hF₀⟩ : ∃ F₀, ∀ M, ∃ N ≥ M, N₁ ≤ N ∧ F N = F₀ := by
      by_contra hcon
      push_neg at hcon
      choose M hM using hcon
      exact hM (F (max N₁ (univ.sup M))) (max N₁ (univ.sup M))
        ((le_sup (mem_univ _)).trans (le_max_right _ _)) (le_max_left _ _) rfl
    obtain ⟨N₂, -, h2, hF2⟩ := hF₀ 0
    obtain ⟨N₃, h23, h3, hF3⟩ := hF₀ (N₂ + 1)
    have hg : F₀ ∈ G := hF2 ▸ hFG N₂ h2
    obtain ⟨a₂, ha₂, hy₂, hk₂⟩ := hF2 ▸ hFp N₂ h2
    obtain ⟨a₃, ha₃, hy₃, hk₃⟩ := hF3 ▸ hFp N₃ h3
    have hlt : (0 : ℚ) < (N₃ : ℚ) - N₂ := sub_pos.2 (by exact_mod_cast h23)
    -- the coordinates of `vᵢ`
    obtain ⟨b, hb, hbv⟩ : ∃ b, SuppIn F₀ b ∧ comb v b = v i :=
      ⟨((N₃ : ℚ) - N₂)⁻¹ • (a₃ - a₂), (ha₃.sub ha₂).smul _, by
        rw [comb_smul, comb_sub, hy₂, hy₃, add_sub_add_left_eq_sub, ← sub_smul, smul_smul,
          inv_mul_cancel₀ hlt.ne', one_smul]⟩
    have hcoord : ∀ N a, SuppIn F₀ a → comb v a = y + (N : ℚ) • v i →
        a = a₂ + (N - N₂ : ℚ) • b := fun N a ha hay => by
      refine coords_unique (hG _ hg) ha (ha₂.add (hb.smul _)) ?_
      rw [hay, comb_add, comb_smul, hy₂, hbv, add_assoc, ← add_smul]; simp
    have hbpos : ∀ k, 0 ≤ b k := fun k => by
      by_cases hk : k ∈ F₀
      · by_contra hneg
        have hneg := not_le.1 hneg
        obtain ⟨M, hM⟩ := exists_nat_gt (a₂ k / -b k + N₂)
        obtain ⟨N, hNM, hN1, hFN⟩ := hF₀ M
        obtain ⟨a, ha, hay, hka⟩ := hFN ▸ hFp N hN1
        have h1 := (hka k hk).1
        rw [hcoord N a ha hay] at h1
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h1
        have h2 : (M : ℚ) ≤ N := by exact_mod_cast hNM
        have h3 : a₂ k / -b k < N - N₂ := by linarith
        rw [div_lt_iff₀ (neg_pos.2 hneg)] at h3
        linarith
      · rw [hb k hk]
    obtain rfl := hvert b hbpos hbv
    have hi : i ∈ F₀ := by
      by_contra hi
      simpa using hb i hi
    refine ⟨F₀, ⟨hg, hi, a₂ - (N₂ : ℚ) • Pi.single i 1, ha₂.sub (hb.smul _), ?_, fun k hk => ?_⟩,
      fun F' hF' => ?_⟩
    · rw [comb_sub, hy₂, comb_smul, hbv, add_sub_cancel_right]
    · simpa [ne_of_mem_erase hk] using hk₂ k (mem_of_mem_erase hk)
    · obtain ⟨M, hM⟩ := henter F' hF'.1 hF'.2.1 hF'.2.2
      obtain ⟨N, hNM, hN1, hFN⟩ := hF₀ M
      have h1 := hM N hNM
      have h2 := hFN ▸ hFp N hN1
      rw [← halfOpenAt_iff_part (hG _ hF'.1) (he _ hF'.1).1, (he _ hF'.1).2] at h1
      rw [← halfOpenAt_iff_part (hG _ hg) (he _ hg).1, (he _ hg).2] at h2
      exact halfOpenAt_unique (hG _ hF'.1) (hG _ hg) h1 h2
  · rintro F hF hi h
    obtain ⟨N, hN⟩ := henter F hF hi h
    exact ⟨N, (hcov' _).2 ⟨F, hF, hN N le_rfl⟩⟩

include hp in
/-- **Brion's theorem.** The slice of the cone minus the sum of the vertex cones is torsion. -/
theorem isTorsion_slice_sub (hn : 0 < n) (hs : Function.Injective s) {ht : W →ₗ[ℚ] ℚ}
    (hv : ∀ i, ht (v i) = 1)
    (hvert : ∀ i, ∀ a : Fin n → ℚ, (∀ k, 0 ≤ a k) → comb v a = v i → a = Pi.single i 1)
    (hy : ∀ x, 0 ≤ ht (p x)) :
    IsTorsion fun x => ind (InCone v) (p x) - ∑ i, ind (VertexCone v i) (p x) := by
  classical
  obtain ⟨c, G, hc, hG, hcov⟩ := exists_cover v
  choose! e he using fun F hF => (hG F hF).2
  have hGood : ∀ F ∈ G, Good v F := fun F hF => (hG F hF).1
  have hpos : ∀ F ∈ G, 0 < ∑ i, e F i := fun F hF => by
    rw [← ht_comb hv, (he F hF).2, ht_comb hv]
    have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    exact sum_pos (fun i _ => hc i) univ_nonempty
  have hsum := isTorsion_sum G _ fun F hF =>
    isTorsion_simplex hp hs hv (hGood F hF) (he F hF).1 (hpos F hF) hy
  convert hsum using 1
  funext x
  rw [Finset.sum_apply, sum_sub_distrib]
  congr 1
  · -- the slice
    have : ∀ F ∈ G, ind (Part v (e F) F F) (p x) = ind (HalfOpenAt v F (comb v c)) (p x) :=
      fun F hF => by
        rw [← (he F hF).2]
        exact ind_congr (halfOpenAt_iff_part (hGood F hF) (he F hF).1 _).symm
    rw [sum_congr rfl this]
    by_cases hx : InCone v (p x)
    · obtain ⟨F, hF, hFx⟩ := (hcov _).1 hx
      rw [sum_eq_single_of_mem F hF fun F' hF' hne => ind_of_not fun h =>
        hne (halfOpenAt_unique (hGood F' hF') (hGood F hF) h hFx)]
      rw [ind_of hx, ind_of hFx]
    · rw [ind_of_not hx,
        sum_eq_zero fun F hF => ind_of_not fun h => hx ((hcov _).2 ⟨F, hF, h⟩)]
  · -- the vertex cones
    rw [sum_comm' (t' := univ) (s' := fun i => G.filter (i ∈ ·)) (by simp)]
    refine sum_congr rfl fun i _ => ?_
    obtain ⟨hex, hof⟩ := vertexCone_iff hGood he hcov (hvert i) (p x)
    by_cases hx : VertexCone v i (p x)
    · obtain ⟨F, ⟨hF, hi, hFx⟩, huniq⟩ := hex hx
      rw [sum_eq_single_of_mem F (mem_filter.2 ⟨hF, hi⟩) fun F' hF' hne => ind_of_not fun h =>
        hne (huniq F' ⟨(mem_filter.1 hF').1, (mem_filter.1 hF').2, h⟩)]
      rw [ind_of hx, ind_of hFx]
    · rw [ind_of_not hx, sum_eq_zero fun F hF => ind_of_not fun h =>
        hx (hof F (mem_filter.1 hF).1 (mem_filter.1 hF).2 h)]

end Slice

end MathlibExt.BrionVertexCones
