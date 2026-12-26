/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ConeTransform
import MathlibExt.LatticeConeCount

/-!
# Reciprocity for the integer-point transforms of cones and slices

Let `w₁, …, wₘ` be vectors in a rational space, `K` the cone they span, `K°` its relative interior
and `D` its dimension. A lattice `A` is placed in the space by an affine map `p` whose linear part
takes lattice vectors `gₖ` to `wₖ`.

* `exists_cover_interior`: one family of simplicial cones, made half-open in two opposite ways,
  decomposes both `K` and `K°`.
* `stanley`: the product `∏ₖ (1 - z^gₖ)` kills the function `1_K(p x) - (-1)^D 1_K°(-p x)`. So
  `stanley_value`: if `σ` is the transform of the lattice points of `K`, then that of `K°` at `1/z`
  is `(-1)^D σ(z)`. This is Stanley's reciprocity theorem for rational cones, with a rational apex
  allowed (Beck and Kunze, arXiv 2505.22900, Theorem 14 and the variant used in Theorem 12). The
  cone need not be pointed, simplicial or of full dimension.
* `isTorsion_open_slice`: Brion's theorem at a negative height.

In a half-open simplicial cone the alternating sum over the inequalities that are kept is the
indicator function of the points that violate all of them. These are the negatives of the points of
the opposite half-open cone, and a term that drops an inequality is periodic.
-/

set_option autoImplicit false

namespace MathlibExt.LatticeConeReciprocity

open Finset LexMinimalCone GenericConeDecomposition ConeHalfOpenCover LatticeFunctionTorsion
  BrionVertexCones LatticeConeCount ConeTransform

/-! ### The relative interior of a cone -/

section Cone

variable {n : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W]

/-- `x` is a combination with positive coefficients: it lies in the relative interior of the
cone. -/
def InOpenCone (v : Fin n → W) (x : W) : Prop := ∃ a : Fin n → ℚ, (∀ i, 0 < a i) ∧ comb v a = x

/-- The points that stay in the cone when moved against an interior direction are the interior
points. -/
theorem stays_neg_iff (v : Fin n → W) {c : Fin n → ℚ} (hc : ∀ i, 0 < c i) (x : W) :
    Stays v (-comb v c) x ↔ InOpenCone v x := by
  constructor
  · rintro ⟨N, hN⟩
    obtain ⟨b, hb, hbx⟩ := hN N le_rfl
    have h0 : (0 : ℚ) < 1 / ((N : ℚ) + 1) := by positivity
    refine ⟨b + (1 / ((N : ℚ) + 1)) • c, fun i => add_pos_of_nonneg_of_pos (hb i) (by
      simpa using mul_pos h0 (hc i)), ?_⟩
    rw [comb_add, comb_smul, hbx, smul_neg, neg_add_cancel_right]
  · rintro ⟨a, ha, rfl⟩
    choose N hN using fun i => exists_nat_gt (c i / a i)
    refine ⟨univ.sup N, fun m hm => ⟨a - (1 / ((m : ℚ) + 1)) • c, fun i => ?_, by
      rw [comb_sub, comb_smul, smul_neg, sub_eq_add_neg]⟩⟩
    have h1 : (N i : ℚ) ≤ m := by exact_mod_cast (le_sup (mem_univ i)).trans hm
    have h2 := (div_lt_iff₀ (ha i)).1 ((hN i).trans_le h1)
    have h3 : (0 : ℚ) < (m : ℚ) + 1 := by positivity
    simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_nonneg]
    rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ h3]
    linarith [ha i]

/-- **The decomposition of a cone and of its interior.** The half-open cones for a direction `u`
cover the cone, and those for `-u` cover its relative interior. -/
theorem exists_cover_interior (v : Fin n → W) : ∃ (c : Fin n → ℚ) (G : Finset (Finset (Fin n))),
    (∀ i, 0 < c i) ∧ (∀ F ∈ G, Good v F ∧ F.card = Module.finrank ℚ (spanOn v univ) ∧
      ∃ e, SuppIn F e ∧ comb v e = comb v c ∧ ∀ i ∈ F, e i ≠ 0) ∧
      (∀ x, InCone v x ↔ ∃ F ∈ G, HalfOpenAt v F (comb v c) x) ∧
      ∀ x, InOpenCone v x ↔ ∃ F ∈ G, HalfOpenAt v F (-comb v c) x := by
  have hspan : Spans (restr v) univ := by
    rintro ⟨x, a, ha, hax⟩
    exact ⟨a, ha, (comb_restr_eq_iff v a _).2 hax⟩
  obtain ⟨c, hc, hu⟩ := exists_generic hspan
  have hcc : ((comb (restr v) c : spanOn v univ) : W) = comb v c := coe_comb_restr v c
  have hhalf : ∀ F (u x : spanOn v univ), HalfOpenAt (restr v) F u x ↔
      HalfOpenAt v F (u : W) x := fun F u x => by
    simp only [HalfOpenAt, comb_restr_eq_iff]
  have hG : ∀ F, F ∈ (Set.toFinite {F | GoodBasis (restr v) F}).toFinset ↔
      GoodBasis (restr v) F := fun F => by simp
  have hneg : ((-comb (restr v) c : spanOn v univ) : W) = -comb v c := by
    rw [Submodule.coe_neg, hcc]
  refine ⟨c, (Set.toFinite {F | GoodBasis (restr v) F}).toFinset, hc, fun F hF => ?_,
    fun x => ?_, fun x => ?_⟩
  · have hF := (hG F).1 hF
    obtain ⟨e, he, hec⟩ := hF.2 (comb (restr v) c)
    refine ⟨fun m hm => hF.1 m ((comb_restr_eq_iff v m 0).2 hm), ?_, e, he, ?_,
      fun i hi => hu.coord_ne_zero hF.1 he hec hi⟩
    · rw [← card_eq_finrank hF, Fintype.card_coe]
    · rw [comb_restr_eq_iff, hcc] at hec; exact hec
  · have hcone : InCone (restr v) (comb (restr v) c) := ⟨c, fun i => (hc i).le, rfl⟩
    constructor
    · rintro ⟨a, ha, rfl⟩
      have h1 : InCone (restr v) (comb (restr v) a) := ⟨a, ha, rfl⟩
      obtain ⟨F, hF, h2⟩ := (stays_iff hu).1 (stays_of_inCone hcone h1)
      rw [hhalf, hcc, coe_comb_restr] at h2
      exact ⟨F, (hG F).2 hF, h2⟩
    · rintro ⟨F, -, a, e, ha, -, hax, -, hpos⟩
      refine ⟨a, fun i => ?_, hax⟩
      by_cases hi : i ∈ F
      · exact (hpos i hi).1
      · rw [ha i hi]
  · constructor
    · rintro ⟨a, ha, rfl⟩
      have h1 : InOpenCone (restr v) (comb (restr v) a) := ⟨a, ha, rfl⟩
      obtain ⟨F, hF, h2⟩ := (stays_iff hu.neg).1 ((stays_neg_iff _ hc _).2 h1)
      rw [hhalf, hneg, coe_comb_restr] at h2
      exact ⟨F, (hG F).2 hF, h2⟩
    · rintro ⟨F, hF, h⟩
      obtain ⟨a, -, ha, -, hax, -⟩ := id h
      let y : spanOn v univ := ⟨x, a, fun j hj => absurd (mem_univ j) hj, hax⟩
      have h1 : HalfOpenAt (restr v) F (-comb (restr v) c) y := (hhalf _ _ _).2 (by rwa [hneg])
      obtain ⟨b, hb, hby⟩ := (stays_neg_iff _ hc _).1 ((stays_iff hu.neg).2 ⟨F, (hG F).1 hF, h1⟩)
      exact ⟨b, hb, (comb_restr_eq_iff v b y).1 hby⟩

/-- All inequalities fail. -/
def NoneKept (v : Fin n → W) (e : Fin n → ℚ) (F : Finset (Fin n)) (y : W) : Prop :=
  ∃ a, SuppIn F a ∧ comb v a = y ∧ ∀ k ∈ F, ¬ Kept (e k) (a k)

/-- The points that violate all inequalities are the negatives of the points of the opposite
half-open cone. -/
theorem noneKept_neg_iff {v : Fin n → W} {F : Finset (Fin n)} (hF : Good v F) {e : Fin n → ℚ}
    (he : SuppIn F e) (h0 : ∀ i ∈ F, e i ≠ 0) (y : W) :
    NoneKept v e F (-y) ↔ HalfOpenAt v F (-comb v e) y := by
  have hneg : ∀ a : Fin n → ℚ, comb v (-a) = -comb v a := fun a => by
    rw [← neg_one_smul ℚ a, comb_smul, neg_one_smul]
  have hs : ∀ {a : Fin n → ℚ}, SuppIn F a → SuppIn F (-a) := fun ha i hi => by simp [ha i hi]
  have hkept : ∀ i ∈ F, ∀ α : ℚ, ¬ Kept (e i) (-α) ↔ Kept (-e i) α := fun i hi α => by
    have h1 := h0 i hi
    unfold Kept
    constructor
    · intro h
      rcases lt_trichotomy α 0 with h2 | h2 | h2
      · exact absurd ⟨by linarith, fun h3 => absurd h3 (by linarith)⟩ h
      · subst h2
        refine ⟨le_rfl, fun _ => ?_⟩
        have h3 : ¬ 0 < e i := fun h3 => h ⟨by simp, fun _ => h3⟩
        exact neg_pos.2 (lt_of_le_of_ne (not_lt.1 h3) h1)
      · exact ⟨h2.le, fun h3 => absurd h3 h2.ne'⟩
    · rintro ⟨h2, h3⟩ ⟨h4, h5⟩
      have h6 : α = 0 := by linarith
      have := h3 h6
      have := h5 (by rw [h6, neg_zero])
      linarith
  rw [← hneg, halfOpenAt_iff_part hF (hs he)]
  constructor
  · rintro ⟨a, ha, hay, h⟩
    exact ⟨-a, hs ha, by rw [hneg, hay, neg_neg], fun k hk =>
      (hkept k hk _).1 (by simpa using h k hk)⟩
  · rintro ⟨a, ha, hay, h⟩
    exact ⟨-a, hs ha, by rw [hneg, hay], fun k hk => (hkept k hk _).2 (h k hk)⟩

/-- The alternating sum over the kept inequalities is the indicator function of the points that
violate all of them. -/
theorem sum_part_eq (v : Fin n → W) {F : Finset (Fin n)} (hF : Good v F) (e : Fin n → ℚ) (y : W) :
    ∑ J ∈ F.powerset, (-1 : ℤ) ^ J.card * ind (Part v e F J) y = ind (NoneKept v e F) y := by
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
    by_cases h : ∀ k ∈ F, ¬ Kept (e k) (a k)
    · rw [ind_of (show NoneKept v e F y from ⟨a, ha, hay, h⟩)]
      exact prod_eq_one fun k hk => by simp [h k hk]
    · push_neg at h
      obtain ⟨k, hk, hkept⟩ := h
      rw [ind_of_not]
      · exact prod_eq_zero hk (by simp [hkept])
      · rintro ⟨a', ha', hay', h'⟩
        rw [coords_unique hF ha' ha (hay'.trans hay.symm)] at h'
        exact h' k hk hkept
  · rw [ind_of_not fun ⟨a, ha, hay, _⟩ => hspan ⟨a, ha, hay⟩]
    refine sum_eq_zero fun J _ => ?_
    rw [ind_of_not fun ⟨a, ha, hay, _⟩ => hspan ⟨a, ha, hay⟩, mul_zero]

end Cone

/-! ### Brion's theorem at a negative height -/

section Slice

variable {n : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W] {A : Type*} [AddCommGroup A]
  {v : Fin n → W} {s : Fin n → A} {p : A → W}
  (hp : ∀ x i k, p (x - (s i - s k)) = p x - (v i - v k))
  [NoZeroDivisors (AddMonoidAlgebra ℤ A)]

include hp in
/-- At a negative height the parts that drop one inequality add up to the points that violate all
of them, up to sign and torsion. -/
theorem isTorsion_simplex_neg (hs : Function.Injective s) {ht : W →ₗ[ℚ] ℚ}
    (hv : ∀ i, ht (v i) = 1) {F : Finset (Fin n)} (hF : Good v F) {e : Fin n → ℚ}
    (hy : ∀ x, ht (p x) < 0) :
    IsTorsion fun x => ∑ i ∈ F, ind (Part v e F (F.erase i)) (p x) +
      (-1 : ℤ) ^ F.card * ind (NoneKept v e F) (p x) := by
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
  have heq : (fun x => ∑ i ∈ F, ind (Part v e F (F.erase i)) (p x) +
      (-1 : ℤ) ^ F.card * ind (NoneKept v e F) (p x)) =
      ((-1 : ℤ) ^ F.card) • ∑ J ∈ F.powerset \ S, ((-1 : ℤ) ^ J.card) • g J := by
    funext x
    have h0 := sum_part_eq v hF e (p x)
    have hzero : ind (Part v e F F) (p x) = 0 := ind_of_not fun ⟨a, ha, hax, h⟩ => by
      have h1 := hy x
      rw [← hax, ht_comb hv] at h1
      refine absurd h1 (not_lt.2 (sum_nonneg fun k _ => ?_))
      by_cases hk : k ∈ F
      · exact (h k hk).1
      · rw [ha k hk]
    have hnot : F ∉ F.image F.erase := fun h => by
      obtain ⟨i, hi, h⟩ := mem_image.1 h
      have h1 : i ∈ F.erase i := by rw [show F.erase i = F from h]; exact hi
      exact notMem_erase i F h1
    have hinj : Set.InjOn F.erase F := fun i hi j hj h => by
      by_contra hne
      have h1 : i ∈ F.erase j := mem_erase.2 ⟨hne, hi⟩
      exact notMem_erase i F ((show F.erase i = F.erase j from h) ▸ h1)
    rw [← sum_sdiff hS, sum_insert hnot, sum_image hinj, hzero, mul_zero, zero_add] at h0
    have h1 : ∀ i ∈ F, (-1 : ℤ) ^ (F.erase i).card * ind (Part v e F (F.erase i)) (p x) =
        -(-1 : ℤ) ^ F.card * ind (Part v e F (F.erase i)) (p x) := fun i hi => by
      have h2 : F.card = (F.erase i).card + 1 := (card_erase_add_one hi).symm
      rw [h2, pow_succ]; ring
    rw [sum_congr rfl h1, ← mul_sum] at h0
    have hsq : ((-1 : ℤ) ^ F.card) * (-1 : ℤ) ^ F.card = 1 := by
      rw [← pow_add, ← two_mul, pow_mul]; simp
    simp only [Pi.smul_apply, Finset.sum_apply, smul_eq_mul, g]
    linear_combination (-(∑ i ∈ F, ind (Part v e F (F.erase i)) (p x))) * hsq -
      (-1 : ℤ) ^ F.card * h0
  rw [heq]
  exact htor.zsmul _

include hp in
/-- **Brion's theorem at a negative height.** The vertex cones add up to the negative of the open
slice, up to sign and torsion. -/
theorem isTorsion_open_slice (hs : Function.Injective s) {ht : W →ₗ[ℚ] ℚ}
    (hv : ∀ i, ht (v i) = 1)
    (hvert : ∀ i, ∀ a : Fin n → ℚ, (∀ k, 0 ≤ a k) → comb v a = v i → a = Pi.single i 1)
    (hy : ∀ x, ht (p x) < 0) :
    IsTorsion fun x => ∑ i, ind (VertexCone v i) (p x) +
      (-1 : ℤ) ^ Module.finrank ℚ (spanOn v univ) * ind (InOpenCone v) (-p x) := by
  obtain ⟨c, G, hc, hG, hcov, hint⟩ := exists_cover_interior v
  choose! e he using fun F hF => (hG F hF).2.2
  have hGood : ∀ F ∈ G, Good v F := fun F hF => (hG F hF).1
  have hsum := isTorsion_sum G _ fun F hF =>
    isTorsion_simplex_neg (e := e F) hp hs hv (hGood F hF) hy
  convert hsum using 1
  funext x
  rw [Finset.sum_apply, sum_add_distrib]
  congr 1
  · -- the vertex cones
    rw [sum_comm' (t' := univ) (s' := fun i => G.filter (i ∈ ·)) (by simp)]
    refine sum_congr rfl fun i _ => ?_
    obtain ⟨hex, hof⟩ := vertexCone_iff hGood (fun F hF => ⟨(he F hF).1, (he F hF).2.1⟩) hcov
      (hvert i) (p x)
    by_cases hx : VertexCone v i (p x)
    · obtain ⟨F, ⟨hF, hi, hFx⟩, huniq⟩ := hex hx
      rw [sum_eq_single_of_mem F (mem_filter.2 ⟨hF, hi⟩) fun F' hF' hne => ind_of_not fun h =>
        hne (huniq F' ⟨(mem_filter.1 hF').1, (mem_filter.1 hF').2, h⟩)]
      rw [ind_of hx, ind_of hFx]
    · rw [ind_of_not hx, sum_eq_zero fun F hF => ind_of_not fun h =>
        hx (hof F (mem_filter.1 hF).1 (mem_filter.1 hF).2 h)]
  · -- the open slice
    have : ∀ F ∈ G, (-1 : ℤ) ^ F.card * ind (NoneKept v (e F) F) (p x) =
        (-1 : ℤ) ^ Module.finrank ℚ (spanOn v univ) *
          ind (HalfOpenAt v F (-comb v c)) (-p x) := fun F hF => by
      rw [(hG F hF).2.1]
      congr 1
      refine ind_congr ?_
      rw [← (he F hF).2.1, ← noneKept_neg_iff (hGood F hF) (he F hF).1 (he F hF).2.2, neg_neg]
    rw [sum_congr rfl this, ← mul_sum]
    congr 1
    by_cases hx : InOpenCone v (-p x)
    · obtain ⟨F, hF, hFx⟩ := (hint _).1 hx
      rw [sum_eq_single_of_mem F hF fun F' hF' hne => ind_of_not fun h =>
        hne (halfOpenAt_unique (hGood F' hF') (hGood F hF) h hFx)]
      rw [ind_of hx, ind_of hFx]
    · rw [ind_of_not hx, sum_eq_zero fun F hF => ind_of_not fun h => hx ((hint _).2 ⟨F, hF, h⟩)]

end Slice

/-! ### Stanley's reciprocity theorem -/

section Stanley

variable {m : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W] {A : Type*} [AddCommGroup A]
  {g : Fin m → A} {w : Fin m → W} (p : A → W) (hg : ∀ x k, p (x - g k) = p x - w k)

/-- A function with one of the periods `gₖ` is killed by the product. -/
theorem act_prod_of_period {f : A → ℤ} (i : Fin m) (h : ∀ x, f (x - g i) = f x) :
    act (∏ k, (1 - mon (g k))) f = 0 := by
  have h1 : act (1 - mon (g i)) f = 0 := by
    ext x; rw [act_one_sub_mon, h, sub_self]; rfl
  rw [← prod_erase_mul univ _ (mem_univ i), act_mul, h1, map_zero]

include hg in
/-- Dropping an inequality makes the function periodic. -/
theorem part_period {e : Fin m → ℚ} {F J : Finset (Fin m)} {i : Fin m} (hi : i ∈ F) (hiJ : i ∉ J)
    (x : A) : ind (Part w e F J) (p (x - g i)) = ind (Part w e F J) (p x) := by
  have key : ∀ (c : ℚ) (y : W), Part w e F J y → Part w e F J (y - c • w i) := by
    rintro c y ⟨a, ha, rfl, h⟩
    refine ⟨a - c • (Pi.single i 1 : Fin m → ℚ), fun j hj => ?_, ?_, fun j hj => ?_⟩
    · have h1 : j ≠ i := by rintro rfl; exact hj hi
      simp [ha j hj, h1]
    · rw [comb_sub, comb_smul]; simp [comb, Pi.single_apply]
    · have h1 : j ≠ i := by rintro rfl; exact hiJ hj
      simpa [h1] using h j hj
  rw [hg]
  refine ind_congr ⟨fun h => ?_, fun h => ?_⟩
  · simpa using key (-1) _ h
  · simpa using key 1 _ h

include hg in
/-- **Stanley's reciprocity theorem for cones.** The lattice points of a cone and the negatives of
the lattice points of its relative interior have the same transform, up to the sign `(-1)^D`. -/
theorem stanley : act (∏ k, (1 - mon (g k))) (fun x => ind (InCone w) (p x) -
    (-1 : ℤ) ^ Module.finrank ℚ (spanOn w univ) * ind (InOpenCone w) (-p x)) = 0 := by
  obtain ⟨c, G, -, hG, hcov, hint⟩ := exists_cover_interior w
  choose! e he using fun F hF => (hG F hF).2.2
  have hGood : ∀ F ∈ G, Good w F := fun F hF => (hG F hF).1
  have hsum : (fun x => ind (InCone w) (p x) -
      (-1 : ℤ) ^ Module.finrank ℚ (spanOn w univ) * ind (InOpenCone w) (-p x)) =
      ∑ F ∈ G, (-(-1 : ℤ) ^ F.card) • ∑ J ∈ F.powerset.erase F,
        ((-1 : ℤ) ^ J.card) • fun x => ind (Part w (e F) F J) (p x) := by
    funext x
    have h1 : ind (InCone w) (p x) = ∑ F ∈ G, ind (Part w (e F) F F) (p x) := by
      have : ∀ F ∈ G, ind (Part w (e F) F F) (p x) = ind (HalfOpenAt w F (comb w c)) (p x) :=
        fun F hF => by
          rw [← (he F hF).2.1]
          exact ind_congr (halfOpenAt_iff_part (hGood F hF) (he F hF).1 _).symm
      rw [sum_congr rfl this]
      by_cases hx : InCone w (p x)
      · obtain ⟨F, hF, hFx⟩ := (hcov _).1 hx
        rw [sum_eq_single_of_mem F hF fun F' hF' hne => ind_of_not fun h =>
          hne (halfOpenAt_unique (hGood F' hF') (hGood F hF) h hFx), ind_of hx, ind_of hFx]
      · rw [ind_of_not hx,
          sum_eq_zero fun F hF => ind_of_not fun h => hx ((hcov _).2 ⟨F, hF, h⟩)]
    have h2 : (-1 : ℤ) ^ Module.finrank ℚ (spanOn w univ) * ind (InOpenCone w) (-p x) =
        ∑ F ∈ G, (-1 : ℤ) ^ F.card * ind (NoneKept w (e F) F) (p x) := by
      have : ∀ F ∈ G, (-1 : ℤ) ^ F.card * ind (NoneKept w (e F) F) (p x) =
          (-1 : ℤ) ^ Module.finrank ℚ (spanOn w univ) *
            ind (HalfOpenAt w F (-comb w c)) (-p x) := fun F hF => by
        rw [(hG F hF).2.1]
        congr 1
        refine ind_congr ?_
        rw [← (he F hF).2.1, ← noneKept_neg_iff (hGood F hF) (he F hF).1 (he F hF).2.2, neg_neg]
      rw [sum_congr rfl this, ← mul_sum]
      congr 1
      by_cases hx : InOpenCone w (-p x)
      · obtain ⟨F, hF, hFx⟩ := (hint _).1 hx
        rw [sum_eq_single_of_mem F hF fun F' hF' hne => ind_of_not fun h =>
          hne (halfOpenAt_unique (hGood F' hF') (hGood F hF) h hFx), ind_of hx, ind_of hFx]
      · rw [ind_of_not hx,
          sum_eq_zero fun F hF => ind_of_not fun h => hx ((hint _).2 ⟨F, hF, h⟩)]
    rw [h1, h2, ← sum_sub_distrib, Finset.sum_apply]
    refine sum_congr rfl fun F hF => ?_
    have h3 := sum_part_eq w (hGood F hF) (e F) (p x)
    rw [← add_sum_erase _ _ (mem_powerset_self F)] at h3
    have hsq : ((-1 : ℤ) ^ F.card) * (-1 : ℤ) ^ F.card = 1 := by
      rw [← pow_add, ← two_mul, pow_mul]; simp
    simp only [Pi.smul_apply, Finset.sum_apply, smul_eq_mul]
    linear_combination (-(ind (Part w (e F) F F) (p x))) * hsq + (-1 : ℤ) ^ F.card * h3
  rw [hsum, map_sum]
  refine sum_eq_zero fun F _ => ?_
  rw [map_smul, map_sum, sum_eq_zero, smul_zero]
  intro J hJ
  obtain ⟨hne, hJ⟩ := mem_erase.1 hJ
  obtain ⟨i, hi, hiJ⟩ := exists_of_ssubset (lt_of_le_of_ne (mem_powerset.1 hJ) hne)
  rw [map_smul, act_prod_of_period i fun x => part_period p hg hi hiJ x, smul_zero]

variable {R : Type*} [CommRing R] [IsDomain R] {φ : AddMonoidAlgebra ℤ A →+* R}

/-- A value may be computed with any denominator. -/
theorem value_mul_eq {f : A → ℤ} {ρ : R} (h : HasValue φ f ρ) {D N : AddMonoidAlgebra ℤ A}
    (hN : act D f = fun x => N.coeff x) : ρ * φ D = φ N := by
  obtain ⟨D', N', hD', hf', hρ'⟩ := h
  have h1 : D' * N = D * N' := by
    refine AddMonoidAlgebra.ext (Finsupp.ext fun x => ?_)
    rw [← congrFun (act_coe D' N) x, ← congrFun (act_coe D N') x, ← hN, ← hf', ← act_mul,
      ← act_mul, mul_comm]
  have h2 := congrArg φ h1
  rw [map_mul, map_mul, ← hρ'] at h2
  refine mul_left_cancel₀ hD' ?_
  linear_combination -h2

include hg in
/-- **Stanley's reciprocity theorem for values.** Let `φ` not kill the denominator. If the transform
of the lattice points of the cone has the value `ρ` at `φ`, then that of the negatives of the
lattice points of the relative interior has the value `(-1)^D ρ`. -/
theorem stanley_value (hfin : {x | InZonotope w univ (p x)}.Finite)
    (hφ : φ (∏ k, (1 - mon (g k))) ≠ 0) {ρ : R}
    (hρ : HasValue φ (fun x => ind (InCone w) (p x)) ρ) :
    HasValue φ (fun x => ind (InOpenCone w) (-p x))
      ((-1) ^ Module.finrank ℚ (spanOn w univ) * ρ) := by
  obtain ⟨N, hN, -⟩ := exists_numerator p hg hfin
  set D := ∏ k, (1 - mon (g k)) with hD
  set r := Module.finrank ℚ (spanOn w univ)
  have h1 := value_mul_eq hρ hN
  have h2 : (fun x => ind (InCone w) (p x) - (-1 : ℤ) ^ r * ind (InOpenCone w) (-p x)) =
      (fun x => ind (InCone w) (p x)) - ((-1 : ℤ) ^ r) • fun x => ind (InOpenCone w) (-p x) := rfl
  have h3 := stanley p hg
  rw [h2, map_sub, map_smul, hN, sub_eq_zero] at h3
  have hsq : ((-1 : ℤ) ^ r) * (-1 : ℤ) ^ r = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
  refine ⟨D, ((-1 : ℤ) ^ r) • N, hφ, ?_, ?_⟩
  · have h4 := congrArg (((-1 : ℤ) ^ r) • ·) h3
    simp only [smul_smul, hsq, one_smul] at h4
    exact h4.symm
  · rw [map_zsmul, ← h1, zsmul_eq_mul]; push_cast; ring

end Stanley

end MathlibExt.LatticeConeReciprocity
