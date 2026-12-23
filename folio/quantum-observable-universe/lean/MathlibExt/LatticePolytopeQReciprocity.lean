/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.QEhrhartPolynomial

/-!
# Reciprocity for the weighted lattice points of a polytope

Let `P` be a lattice polytope of dimension `D` in `ℤᵈ`, with vertices `sᵢ`, and let `ℓ` be an
integral linear form that takes different values at the ends of every edge. Write
`W(t, q) = Σ q^ℓ(x)` over the lattice points `x` of `t P`, and `W°(t, q)` for the sum over the
relative interior of `t P`.

* `vertex_reciprocity`: if `ρᵢ` is the value at `q^ℓ` of the integer-point transform of the vertex
  cone at `sᵢ`, then `Σᵢ ρᵢ q^(-t ℓ(sᵢ)) = (-1)^D W°(t, q⁻¹)` for `t ≥ 1`. For `t ≥ 0` the sum
  `Σᵢ ρᵢ q^(t ℓ(sᵢ))` is `W(t, q)`.
* `chapoton_reciprocity`: the polynomial `L` with `L([t]) = W(t, q)` for `t ≥ 0` has
  `L([-t]) = (-1)^D W°(t, q⁻¹)` for `t ≥ 1` (Chapoton, arXiv 1301.1844, Theorem 2.5).

The proof is Brion's theorem at a negative height. In a half-open simplicial cone, a point of
negative height violates some inequality, and the alternating sum over the inequalities that are
kept is the indicator function of the points that violate all of them. These are the negatives of
the points of the opposite half-open cone, and the opposite half-open cones decompose the relative
interior.
-/

set_option autoImplicit false

namespace MathlibExt.LatticePolytopeQReciprocity

open Finset Polynomial LexMinimalCone GenericConeDecomposition ConeHalfOpenCover
  LatticeFunctionTorsion BrionVertexCones LatticeConeCount PolytopeEdges
  LatticePolytopeVertexFormula PPartitionLinearExtension OrderPolytopeQEhrhart QEhrhartPolynomial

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

/-! ### Reciprocity -/

variable {n d : ℕ} {R : Type*} [CommRing R]

/-- The lattice points of the relative interior of the `t`-fold polytope: the combinations of the
vertices with positive coefficients of sum `t`. -/
def interiorPts (s : Fin n → Fin d → ℤ) (t : ℕ) : Set (Fin d → ℤ) :=
  {x | ∃ a : Fin n → ℚ, (∀ k, 0 < a k) ∧ ∑ k, a k = t ∧ comb (ratPts s) a = rat x}

/-- The dimension of the polytope with vertices `s`: one less than the dimension of the cone over
it. -/
noncomputable def dim (s : Fin n → Fin d → ℤ) : ℕ := Module.finrank ℚ (spanOn (vec s) univ) - 1

theorem dim_add_one (hn : 0 < n) (s : Fin n → Fin d → ℤ) :
    dim s + 1 = Module.finrank ℚ (spanOn (vec s) univ) := by
  refine Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.2 fun h0 => ?_)
  have h1 := Module.finrank_zero_iff.1 h0
  have h2 : restr (vec s) ⟨0, hn⟩ = 0 := Subsingleton.elim _ _
  have h3 := congrArg (fun x : spanOn (vec s) univ => (x : (Fin d → ℚ) × ℚ).2) h2
  exact one_ne_zero (α := ℚ) h3

/-- A polytope whose cone spans the space has dimension `d`. -/
theorem dim_eq {s : Fin n → Fin d → ℤ} (hs : Spans (vec s) univ) : dim s = d := by
  have h1 : spanOn (vec s) univ = ⊤ := eq_top_iff.2 fun x _ => hs x
  rw [dim, h1, finrank_top, Module.finrank_prod, Module.finrank_fin_fun, Module.finrank_self,
    Nat.add_sub_cancel]

theorem inOpenCone_vec_iff {s : Fin n → Fin d → ℤ} {x : Fin d → ℤ} {t : ℕ} :
    InOpenCone (vec s) (pt x t) ↔ x ∈ interiorPts s t := by
  refine exists_congr fun a => and_congr_right fun _ => ?_
  rw [comb_ratPts, pt, Prod.mk.injEq, and_comm]; rfl

theorem interiorPts_subset (hn : 0 < n) (s : Fin n → Fin d → ℤ) (t : ℕ) :
    interiorPts s t ⊆ latticePts s t := fun _ ⟨a, ha, h1, h2⟩ =>
  (mem_latticePts_iff hn).2 (inCone_vec_iff.2 ⟨a, fun k => (ha k).le, h1, h2⟩)

/-- The weighted count `W°(t) = Σ q^ℓ(x)` over the lattice points of the relative interior of
`t P`. -/
noncomputable def interiorWeight (s : Fin n → Fin d → ℤ) (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (t : ℕ) :
    R := ∑ᶠ x ∈ interiorPts s t, ((q ^ ℓ x : Rˣ) : R)

theorem hasValue_interiorWeight [Nontrivial R] (hn : 0 < n) (s : Fin n → Fin d → ℤ)
    (ℓ : (Fin d → ℤ) →+ ℤ) (q : Rˣ) (t : ℕ) :
    HasValue (wt q ℓ) (fun x => ind (· ∈ interiorPts s t) (-x)) (interiorWeight s ℓ q⁻¹ t) := by
  have hfin := (finite_latticePts hn s t).subset (interiorPts_subset hn s t)
  have h := hasValue_coe (wt q ℓ) (∑ x ∈ hfin.toFinset, mon (-x))
  have h1 : wt q ℓ (∑ x ∈ hfin.toFinset, mon (-x)) = interiorWeight s ℓ q⁻¹ t := by
    rw [map_sum, sum_congr rfl fun x _ => wt_mon q ℓ (-x), interiorWeight,
      ← finsum_mem_coe_finset, Set.Finite.coe_toFinset]
    simp only [map_neg, zpow_neg, inv_zpow]
  have h2 : (fun x => (∑ y ∈ hfin.toFinset, mon (-y) : AddMonoidAlgebra ℤ (Fin d → ℤ)) x) =
      fun x => ind (· ∈ interiorPts s t) (-x) := by
    funext x
    show (∑ y ∈ hfin.toFinset, Finsupp.single (-y) (1 : ℤ)) x = _
    rw [Finsupp.finset_sum_apply]
    simp only [Finsupp.single_apply, neg_eq_iff_eq_neg, sum_ite_eq']
    by_cases hx : -x ∈ interiorPts s t
    · rw [if_pos (hfin.mem_toFinset.2 hx), ind_of hx]
    · rw [if_neg (mt hfin.mem_toFinset.1 hx), ind_of_not hx]
  rwa [h1, h2] at h

theorem vertexCone_add_iff {W : Type*} [AddCommGroup W] [Module ℚ W] (v : Fin n → W) (i : Fin n)
    (y : W) (t : ℕ) : VertexCone v i (y + (t : ℚ) • v i) ↔ VertexCone v i y := by
  constructor
  · rintro ⟨N, h⟩
    exact ⟨t + N, by rwa [Nat.cast_add, add_smul, ← add_assoc]⟩
  · rintro ⟨N, a, ha, hay⟩
    refine ⟨N, a + (t : ℚ) • (Pi.single i 1 : Fin n → ℚ), fun k => ?_, ?_⟩
    · refine add_nonneg (ha k) (mul_nonneg t.cast_nonneg ?_)
      by_cases hk : k = i <;> simp [Pi.single_apply, hk]
    · have h1 : comb v (Pi.single i 1) = v i := by simp [comb, Pi.single_apply]
      rw [comb_add, comb_smul, hay, h1]; abel

theorem hasValue_sign {A : Type*} [AddCommGroup A] (φ : AddMonoidAlgebra ℤ A →+* R) {f : A → ℤ}
    {ρ : R} (h : HasValue φ f ρ) (m : ℕ) :
    HasValue φ (fun x => (-1 : ℤ) ^ m * f x) ((-1) ^ m * ρ) := by
  rcases Nat.even_or_odd m with hm | hm
  · simpa only [hm.neg_one_pow, one_mul] using h
  · simpa only [hm.neg_one_pow, neg_one_mul] using h.neg φ

/-- **Reciprocity for the vertex formula.** At a negative argument `Σᵢ ρᵢ q^(t ℓ(sᵢ))` counts the
points of the relative interior, with weights `q^(-ℓ)`. -/
theorem vertex_reciprocity [IsDomain R] (hn : 0 < n) {s : Fin n → Fin d → ℤ} (hs : IsVertexList s)
    {ℓ : (Fin d → ℤ) →+ ℤ} {q : Rˣ} {ρ : Fin n → R}
    (hρ : ∀ i, HasValue (wt q ℓ) (ind (· ∈ vertexCone s i)) (ρ i)) {t : ℕ} (ht : 1 ≤ t) :
    ∑ i, ρ i * ((q ^ (-(t : ℤ) * ℓ (s i)) : Rˣ) : R) =
      (-1) ^ dim s * interiorWeight s ℓ q⁻¹ t := by
  have hv : ∀ i, (LinearMap.snd ℚ (Fin d → ℚ) ℚ) (vec s i) = 1 := fun _ => rfl
  have htor := isTorsion_open_slice (s := s) (p := fun x => -pt (-x) t) (v := vec s)
    (fun x i k => by ext j <;> simp [pt, vec]) hs.1 hv
    (fun i a h0 ha => by
      rw [comb_ratPts] at ha
      exact eq_single hs.inj hs.2 h0 (congrArg Prod.snd ha) (congrArg Prod.fst ha))
    (fun x => by
      have : (0 : ℚ) < t := by exact_mod_cast ht
      simpa [pt] using this)
  have hcone : ∀ i (x : Fin d → ℤ), VertexCone (vec s) i (-pt (-x) t) ↔
      x - (-(t • s i)) ∈ vertexCone s i := fun i x => by
    rw [← vertexCone_add_iff (vec s) i _ t]
    have h1 : -pt (-x) t + (t : ℚ) • vec s i = pt (x + t • s i) 0 := by
      ext j <;> simp [pt, vec]
    rw [h1, vertexCone_vec_iff, zero_smul, sub_zero, sub_neg_eq_add]
  have hsum := hasValue_sum (wt q ℓ) univ _ _ fun i _ => (hρ i).shift _ (-(t • s i))
  have hval : HasValue (wt q ℓ) (fun x : Fin d → ℤ =>
      ∑ i, ind (VertexCone (vec s) i) (-pt (-x) t) +
        (-1 : ℤ) ^ Module.finrank ℚ (spanOn (vec s) univ) *
          ind (InOpenCone (vec s)) (-(-pt (-x) t)))
      (∑ i, wt q ℓ (mon (-(t • s i))) * ρ i + (-1) ^ (dim s + 1) * interiorWeight s ℓ q⁻¹ t) := by
    have h1 := hsum.add _ (hasValue_sign (wt q ℓ) (hasValue_interiorWeight hn s ℓ q t) (dim s + 1))
    convert h1 using 1
    funext x
    rw [Pi.add_apply, Finset.sum_apply, dim_add_one hn]
    refine congrArg₂ _ (sum_congr rfl fun i _ => ind_congr (hcone i x)) (congrArg _ ?_)
    rw [neg_neg]
    exact ind_congr inOpenCone_vec_iff
  have h0 := hval.eq_zero_of_isTorsion _ htor
  have h2 : ∀ i, ρ i * ((q ^ (-(t : ℤ) * ℓ (s i)) : Rˣ) : R) =
      wt q ℓ (mon (-(t • s i))) * ρ i := fun i => by
    rw [wt_mon, map_neg, map_nsmul, nsmul_eq_mul, neg_mul, mul_comm]
  rw [sum_congr rfl fun i _ => h2 i]
  rw [pow_succ] at h0
  linear_combination h0

/-- `(q - 1)[k] + 1 = q ^ k` for every integer `k`. -/
theorem sub_one_mul_qz_int (q : Rˣ) (k : ℤ) :
    ((q : R) - 1) * qz q k + 1 = ((q ^ k : Rˣ) : R) := by
  have hstep : ∀ k : ℤ, ((q ^ (k + 1) : Rˣ) : R) = ((q ^ k : Rˣ) : R) * q := fun k => by
    rw [zpow_add_one, Units.val_mul]
  induction k using Int.induction_on with
  | zero => simp
  | succ k ih => rw [qz_succ, hstep]; linear_combination ih
  | pred k ih =>
    have h1 := qz_succ q (-(k : ℤ) - 1)
    have h2 := hstep (-(k : ℤ) - 1)
    rw [sub_add_cancel] at h1 h2
    rw [h1, h2] at ih
    linear_combination ih

/-- **Chapoton, Theorem 2.5.** Let `s` list the vertices of a lattice polytope of dimension `D` and
let the integral form `ℓ` be non-negative at the vertices and take different values at the ends of
every edge. The polynomial `L` with `L([t]) = Σ q^ℓ(x)`, over the lattice points of the `t`-fold
polytope for `t ≥ 0`, has `L([-t]) = (-1)^D Σ q^(-ℓ(x))`, over the lattice points of the relative
interior, for `t ≥ 1`. -/
theorem chapoton_reciprocity {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) (hn : 0 < n)
    {ℓ : (Fin d → ℤ) →+ ℤ} (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {L : (RatFunc ℚ)[X]}
    (hL : ∀ t : ℕ, L.eval (qz ratQ t) = weight s ℓ ratQ t) {t : ℕ} (ht : 1 ≤ t) :
    L.eval (qz ratQ (-(t : ℤ))) = (-1) ^ dim s * interiorWeight s ℓ ratQ⁻¹ t := by
  choose ρ hρ using exists_value hs hℓ
  have h1 : L = vertexPoly s ℓ ratQ ρ := by
    refine eq_of_infinite_eval_eq _ _ ((Set.infinite_range_of_injective qz_ratQ_injective).mono ?_)
    rintro _ ⟨t, rfl⟩
    exact (hL t).trans (by rw [eval_vertexPoly, beckKunze hn hs hpos hρ])
  rw [h1, eval_vertexPoly, ← vertex_reciprocity hn hs hρ ht]
  refine sum_congr rfl fun i _ => ?_
  obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (hpos i)
  rw [sub_one_mul_qz_int, hj, Int.toNat_natCast, zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val]

end MathlibExt.LatticePolytopeQReciprocity
