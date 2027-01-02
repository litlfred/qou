/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LatticeConeCount
import MathlibExt.RootLatticeGrowthA
import MathlibExt.WellCoordinatedLattice

/-!
# Reciprocity for the crystal balls of a lattice

Let `S` be a finite set of steps in a lattice `M` of dimension `d ≥ 1`, such that every lattice
point is a non-negative rational combination of steps. The fractional height of a lattice point is
the least weight of such a combination, so the points of fractional height at most `r` are the
lattice points of the `r`-fold dilate of the convex hull of `S`.

`crystalBall_reciprocity` proves that the number `G'(r)` of points of fractional height at most `r`
is a polynomial `g` of degree `d` in `r ≥ 1`, that `(-1) ^ d * g (-r)` is the number `I'(r)` of
points of fractional height less than `r`, and that the number `S'(r)` of points of fractional height
exactly `r` is a polynomial of degree `d - 1`. `contactPolytope_reciprocity` is the case of the
minimal vectors of a lattice they span ([conway-sloane1997], Theorem 2.4).

In dimension at most four heights are whole numbers (`inOpenDilate_succ_iff`), so `coordination_numbers`
gives the number of points at distance `r` from the origin as an even or odd polynomial, and in
dimension three it is `(S 1 - 2) r ^ 2 + 2` (`coordination_numbers_three`).

The first two parts are `LatticeConeCount.exists_poly` for the cone over `S`. The degree of `S'` is
seen on a facet: some linear form is at most one on `S` and equal to one on `d` independent steps,
and the combinations of these with natural coefficients of sum `r` all have height `r`.

-- Ref: [conway-sloane1997] J. H. Conway, N. J. A. Sloane, Low-dimensional lattices VII:
--      Coordination sequences, Proc. R. Soc. Lond. A 453 (1997), 2369–2389, Theorem 2.4.
-/

set_option autoImplicit false

namespace MathlibExt.CrystalBall

open Finset Polynomial MathlibExt.LexMinimalCone MathlibExt.GenericConeDecomposition
  MathlibExt.LatticeConeCount MathlibExt.WellCoordinated

/-! ### Heights in rational coordinates -/

section Coordinates

variable {n d : ℕ} (s : Fin n → Fin d → ℤ)

/-- `z` is a non-negative combination of the `s i` of weight at most `τ`. -/
def HtLE (z : Fin d → ℚ) (τ : ℚ) : Prop :=
  ∃ a : Fin n → ℚ, (∀ i, 0 ≤ a i) ∧ (∀ j, ∑ i, a i * s i j = z j) ∧ ∑ i, a i ≤ τ

/-- `z` is a non-negative combination of the `s i` of weight less than `τ`. -/
def HtLT (z : Fin d → ℚ) (τ : ℚ) : Prop :=
  ∃ a : Fin n → ℚ, (∀ i, 0 ≤ a i) ∧ (∀ j, ∑ i, a i * s i j = z j) ∧ ∑ i, a i < τ

variable {s}

theorem comb_vec_eq_iff {a : Fin n → ℚ} {z : Fin d → ℚ} {τ : ℚ} :
    comb (vec s) a = (z, τ) ↔ (∀ j, ∑ i, a i * s i j = z j) ∧ ∑ i, a i = τ := by
  rw [comb_vec, Prod.mk.injEq, funext_iff]

variable {p : Fin n → ℚ} (hp : ∀ i, 0 < p i) (hp0 : ∀ j, ∑ i, p i * s i j = 0) (hn : 0 < n)
include hp hp0 hn

omit hp0 in
theorem sum_weights_pos : 0 < ∑ i, p i := sum_pos (fun i _ => hp i) ⟨⟨0, hn⟩, mem_univ _⟩

/-- A combination may be made heavier by the positive relation. -/
theorem inCone_iff_htLE {z : Fin d → ℚ} {τ : ℚ} : InCone (vec s) (z, τ) ↔ HtLE s z τ := by
  constructor
  · rintro ⟨a, ha, h⟩
    obtain ⟨h1, h2⟩ := comb_vec_eq_iff.1 h
    exact ⟨a, ha, h1, h2.le⟩
  · rintro ⟨a, ha, h1, h2⟩
    have hP := sum_weights_pos hp hn
    have hδ : 0 ≤ (τ - ∑ i, a i) / ∑ i, p i := div_nonneg (sub_nonneg.2 h2) hP.le
    refine ⟨fun i => a i + (τ - ∑ i, a i) / (∑ i, p i) * p i,
      fun i => add_nonneg (ha i) (mul_nonneg hδ (hp i).le), comb_vec_eq_iff.2 ⟨fun j => ?_, ?_⟩⟩
    · simp only [add_mul, sum_add_distrib, mul_assoc, ← mul_sum, hp0, h1, mul_zero, add_zero]
    · rw [sum_add_distrib, ← mul_sum, div_mul_cancel₀ _ hP.ne']; ring

/-- A point of the cone stays there when moved against a positive direction exactly when its height
is less than allowed. -/
theorem stays_iff_htLT {c : Fin n → ℚ} (hc : ∀ i, 0 < c i) {z : Fin d → ℚ} {τ : ℚ} :
    Stays (vec s) (-comb (vec s) c) (z, τ) ↔ HtLT s z τ := by
  have hP := sum_weights_pos hp hn
  have hne : (univ : Finset (Fin n)).Nonempty := ⟨⟨0, hn⟩, mem_univ _⟩
  constructor
  · rintro ⟨N, hN⟩
    obtain ⟨a, ha, h⟩ := hN N le_rfl
    obtain ⟨κ, hκ0, hκ⟩ : ∃ κ : ℚ, 0 < κ ∧ ∀ i, κ * p i ≤ c i := by
      obtain ⟨i₀, -, h₀⟩ := exists_min_image univ (fun i => c i / p i) hne
      exact ⟨c i₀ / p i₀, div_pos (hc _) (hp _), fun i =>
        (le_div_iff₀ (hp i)).1 (h₀ i (mem_univ i))⟩
    set ε : ℚ := 1 / ((N : ℚ) + 1)
    have hε : 0 < ε := by positivity
    have h' : comb (vec s) (a + ε • c) = (z, τ) := by
      rw [comb_add, comb_smul, h]; simp
    obtain ⟨h1, h2⟩ := comb_vec_eq_iff.1 h'
    refine ⟨fun i => a i + ε * (c i - κ * p i), fun i =>
      add_nonneg (ha i) (mul_nonneg hε.le (sub_nonneg.2 (hκ i))), fun j => ?_, ?_⟩
    · have : ∀ i, (a i + ε * (c i - κ * p i)) * s i j =
          (a + ε • c) i * s i j - ε * κ * (p i * s i j) := fun i => by
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      rw [sum_congr rfl fun i _ => this i, sum_sub_distrib, h1, ← mul_sum, hp0, mul_zero, sub_zero]
    · have : ∀ i, a i + ε * (c i - κ * p i) = (a + ε • c) i - ε * κ * p i := fun i => by
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      rw [sum_congr rfl fun i _ => this i, sum_sub_distrib, h2, ← mul_sum]
      exact sub_lt_self _ (by positivity)
  · rintro ⟨a, ha, h1, h2⟩
    obtain ⟨K, hK0, hK⟩ : ∃ K : ℚ, 0 < K ∧ ∀ i, c i ≤ K * p i := by
      obtain ⟨i₀, -, h₀⟩ := exists_max_image univ (fun i => c i / p i) hne
      exact ⟨c i₀ / p i₀, div_pos (hc _) (hp _), fun i =>
        (div_le_iff₀ (hp i)).1 (h₀ i (mem_univ i))⟩
    obtain ⟨N, hN⟩ := exists_nat_gt (K * (∑ i, p i) / (τ - ∑ i, a i))
    refine ⟨N, fun m hm => ?_⟩
    set ε : ℚ := 1 / ((m : ℚ) + 1) with hεd
    have hε : 0 < ε := by positivity
    have hεK : ε * (K * ∑ i, p i) ≤ τ - ∑ i, a i := by
      have h3 : K * (∑ i, p i) / (τ - ∑ i, a i) ≤ (m : ℚ) + 1 := by
        have : (N : ℚ) ≤ m := by exact_mod_cast hm
        linarith
      rw [div_le_iff₀ (sub_pos.2 h2)] at h3
      rw [hεd, one_div, inv_mul_le_iff₀ (by positivity)]
      exact h3
    have hx : (z, τ) + ε • -comb (vec s) c =
        (fun j => z j - ε * ∑ i, c i * s i j, τ - ε * ∑ i, c i) := by
      rw [comb_vec]
      ext j <;> simp [sub_eq_add_neg]
    rw [hx]
    refine (inCone_iff_htLE hp hp0 hn).2 ⟨fun i => a i + ε * (K * p i - c i), fun i =>
      add_nonneg (ha i) (mul_nonneg hε.le (sub_nonneg.2 (hK i))), fun j => ?_, ?_⟩
    · have : ∀ i, (a i + ε * (K * p i - c i)) * s i j =
          a i * s i j + ε * K * (p i * s i j) - ε * (c i * s i j) := fun i => by ring
      rw [sum_congr rfl fun i _ => this i, sum_sub_distrib, sum_add_distrib, h1, ← mul_sum,
        ← mul_sum, hp0, mul_zero, add_zero]
    · have : ∀ i, a i + ε * (K * p i - c i) = a i + ε * (K * p i) - ε * c i := fun i => by ring
      rw [sum_congr rfl fun i _ => this i, sum_sub_distrib, sum_add_distrib, ← mul_sum, ← mul_sum,
        ← mul_sum]
      linarith

/-- The cone over spanning steps with a positive relation is full-dimensional. -/
theorem spans_vec (hs : ∀ y : Fin d → ℚ, ∃ a : Fin n → ℚ, ∀ j, ∑ i, a i * s i j = y j) :
    Spans (vec s) univ := by
  rintro ⟨y, τ⟩
  obtain ⟨a, ha⟩ := hs y
  have hP := sum_weights_pos hp hn
  refine ⟨fun i => a i + (τ - ∑ i, a i) / (∑ i, p i) * p i, fun i hi => absurd (mem_univ i) hi,
    comb_vec_eq_iff.2 ⟨fun j => ?_, ?_⟩⟩
  · simp only [add_mul, sum_add_distrib, mul_assoc, ← mul_sum, hp0, ha, mul_zero, add_zero]
  · rw [sum_add_distrib, ← mul_sum, div_mul_cancel₀ _ hP.ne']; ring

end Coordinates

/-! ### A facet -/

/-- **A facet with independent vertices.** If the vectors `w i` span and satisfy a positive
relation, some linear form is at most one on them, and those where it is one still span. -/
theorem exists_facet {n : ℕ} {V : Type*} [AddCommGroup V] [Module ℚ V] (w : Fin n → V)
    (hw : Submodule.span ℚ (Set.range w) = ⊤) {p : Fin n → ℚ} (hp : ∀ i, 0 < p i)
    (hp0 : ∑ i, p i • w i = 0) :
    ∃ f : V →ₗ[ℚ] ℚ, (∀ i, f (w i) ≤ 1) ∧ Submodule.span ℚ (w '' {i | f (w i) = 1}) = ⊤ := by
  let T : (V →ₗ[ℚ] ℚ) → Finset (Fin n) := fun f => univ.filter fun i => f (w i) = 1
  obtain ⟨f, hf, hmax⟩ : ∃ f : V →ₗ[ℚ] ℚ, (∀ i, f (w i) ≤ 1) ∧
      ∀ f' : V →ₗ[ℚ] ℚ, (∀ i, f' (w i) ≤ 1) → (T f').card ≤ (T f).card := by
    have hex : ∃ k, ∃ f : V →ₗ[ℚ] ℚ, (∀ i, f (w i) ≤ 1) ∧ n - (T f).card = k :=
      ⟨_, 0, fun i => by simp, rfl⟩
    obtain ⟨k, ⟨f, hf, hk⟩, hmin⟩ := WellFounded.has_min Nat.lt_wfRel.wf
      {k | ∃ f : V →ₗ[ℚ] ℚ, (∀ i, f (w i) ≤ 1) ∧ n - (T f).card = k} hex
    refine ⟨f, hf, fun f' hf' => ?_⟩
    have h1 : ¬ n - (T f').card < k := hmin _ ⟨f', hf', rfl⟩
    have h2 := card_le_univ (T f')
    have h3 := card_le_univ (T f)
    rw [Fintype.card_fin] at h2 h3
    omega
  refine ⟨f, hf, ?_⟩
  by_contra hne
  obtain ⟨g, hg, hker⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hne)
  -- the relation makes `g` positive somewhere
  obtain ⟨i₀, hi₀⟩ : ∃ i, 0 < g (w i) := by
    by_contra hc
    push_neg at hc
    have h1 : ∑ i, p i * g (w i) = 0 := by
      have := congrArg g hp0
      simpa using this
    have h2 := (sum_eq_zero_iff_of_nonpos fun i _ =>
      mul_nonpos_of_nonneg_of_nonpos (hp i).le (hc i)).1 h1
    refine hg (LinearMap.ext_on_range hw fun i => ?_)
    simpa [(hp i).ne'] using h2 i (mem_univ i)
  obtain ⟨i₁, hi₁, hmin⟩ := exists_min_image (univ.filter fun i => 0 < g (w i))
    (fun i => (1 - f (w i)) / g (w i)) ⟨i₀, by simpa using hi₀⟩
  have hg₁ : 0 < g (w i₁) := (mem_filter.1 hi₁).2
  set t := (1 - f (w i₁)) / g (w i₁) with ht
  have ht0 : 0 ≤ t := div_nonneg (sub_nonneg.2 (hf i₁)) hg₁.le
  have hf' : ∀ i, (f + t • g) (w i) ≤ 1 := fun i => by
    simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
    rcases lt_or_ge 0 (g (w i)) with h | h
    · have := (le_div_iff₀ h).1 (hmin i (by simpa using h))
      linarith
    · have := mul_nonpos_of_nonneg_of_nonpos ht0 h
      linarith [hf i]
  have hT : ∀ i ∈ T f, g (w i) = 0 := fun i hi =>
    hker (Submodule.subset_span ⟨i, (mem_filter.1 hi).2, rfl⟩)
  refine absurd (hmax _ hf') (not_le.2 (card_lt_card (Finset.ssubset_iff_of_subset ?_ |>.2
    ⟨i₁, ?_, fun h => hg₁.ne' (hT i₁ h)⟩)))
  · intro i hi
    have h1 := (mem_filter.1 hi).2
    refine mem_filter.2 ⟨mem_univ i, ?_⟩
    simp [h1, hT i hi]
  · refine mem_filter.2 ⟨mem_univ _, ?_⟩
    simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, ht]
    rw [div_mul_cancel₀ _ hg₁.ne']; ring

/-! ### Degrees -/

theorem eval_le_of_natDegree_le (q : ℚ[X]) {k : ℕ} (hq : q.natDegree ≤ k) {t : ℚ} (ht : 1 ≤ t) :
    q.eval t ≤ (∑ i ∈ range (k + 1), |q.coeff i|) * t ^ k := by
  rw [eval_eq_sum_range' (Nat.lt_succ_of_le hq), sum_mul]
  refine sum_le_sum fun i hi => ?_
  have h1 : t ^ i ≤ t ^ k := pow_le_pow_right₀ ht (Nat.lt_succ_iff.1 (mem_range.1 hi))
  exact (mul_le_mul_of_nonneg_right (le_abs_self _) (by positivity)).trans
    (mul_le_mul_of_nonneg_left h1 (abs_nonneg _))

/-- A polynomial that grows like `t ^ e` has degree at least `e`. -/
theorem le_natDegree_of_growth (q : ℚ[X]) {e : ℕ} {C : ℚ}
    (h : ∀ t : ℕ, 1 ≤ t → (t : ℚ) ^ e ≤ C * q.eval (t : ℚ)) (hC : 0 ≤ C) : e ≤ q.natDegree := by
  by_contra hlt
  push_neg at hlt
  obtain ⟨k, rfl⟩ : ∃ k, e = k + 1 := ⟨e - 1, by omega⟩
  let A := ∑ i ∈ range (k + 1), |q.coeff i|
  obtain ⟨t, ht⟩ := exists_nat_gt (C * A + 1)
  have hA : 0 ≤ A := sum_nonneg fun i _ => abs_nonneg _
  have ht1 : (1 : ℚ) < t := lt_of_le_of_lt (by linarith [mul_nonneg hC hA]) ht
  have h1 := h t (by exact_mod_cast ht1.le)
  have h2 := mul_le_mul_of_nonneg_left (eval_le_of_natDegree_le q (Nat.lt_succ_iff.1 hlt) ht1.le) hC
  have h3 : 0 < (t : ℚ) ^ k := by positivity
  have h4 : (t : ℚ) * t ^ k ≤ C * A * t ^ k := by
    rw [← pow_succ']; exact (h1.trans h2).trans_eq (mul_assoc _ _ _).symm
  linarith [le_of_mul_le_mul_right h4 h3]

/-- The difference `q(t) - (-1) ^ d q(-t)` loses the leading term. -/
theorem natDegree_reciprocity_sub_le {q : ℚ[X]} {e : ℕ} (hq : q.natDegree = e + 1) :
    (q - C ((-1) ^ (e + 1)) * q.comp (-X)).natDegree ≤ e := by
  have h1 : (q.comp (-X)).natDegree = e + 1 := by rw [natDegree_comp, hq]; simp
  refine Nat.lt_succ_iff.1 (lt_of_le_of_ne ((natDegree_sub_le _ _).trans
    (max_le hq.le ((natDegree_C_mul_le _ _).trans h1.le))) fun h => ?_)
  have h2 : (q - C ((-1) ^ (e + 1)) * q.comp (-X)).coeff (e + 1) = 0 := by
    have h3 : (q.comp (-X)).coeff (e + 1) = (-1) ^ (e + 1) * q.coeff (e + 1) := by
      have := comp_neg_X_leadingCoeff_eq q
      rwa [leadingCoeff, leadingCoeff, h1, hq] at this
    rw [coeff_sub, coeff_C_mul, h3, ← mul_assoc, ← mul_pow]; simp
  have h4 := leadingCoeff_eq_zero.1 ((congrArg _ h).trans h2)
  rw [h4] at h
  simp at h

/-! ### Lattices -/

/-- `u` is a combination of steps with non-negative rational coefficients `c v / N` of sum less than
`r`: its fractional height is less than `r`. -/
def InOpenDilate {M : Type*} [AddCommGroup M] (S : Set M) (r : ℕ) (u : M) : Prop :=
  ∃ (s : Finset M) (c : M → ℤ) (N : ℤ), 0 < N ∧ (∀ v ∈ s, v ∈ S ∧ 0 ≤ c v) ∧
    N • u = ∑ v ∈ s, c v • v ∧ ∑ v ∈ s, c v < N * r

/-- Finitely many rational numbers have a common denominator. -/
theorem exists_common_denominator {ι : Type*} [Fintype ι] (a : ι → ℚ) :
    ∃ (N : ℤ) (k : ι → ℤ), 0 < N ∧ ∀ i, (k i : ℚ) = N * a i := by
  refine ⟨∏ i, ((a i).den : ℤ), fun i => (∏ i, ((a i).den : ℤ)) / (a i).den * (a i).num,
    prod_pos fun i _ => by exact_mod_cast (a i).den_pos, fun i => ?_⟩
  obtain ⟨m, hm⟩ := dvd_prod_of_mem (fun i => ((a i).den : ℤ)) (mem_univ i)
  have h0 : ((a i).den : ℤ) ≠ 0 := by exact_mod_cast (a i).den_ne_zero
  dsimp only
  rw [hm, Int.mul_ediv_cancel_left _ h0]
  push_cast
  rw [← Rat.mul_den_eq_num (a i)]
  ring

section Lattice

variable {M : Type*} [AddCommGroup M] [DecidableEq M] {d : ℕ} (e : M ≃+ (Fin d → ℤ)) (S : Finset M)

/-- The steps, numbered. -/
noncomputable def step (i : Fin S.card) : M := S.equivFin.symm i

/-- The coordinates of the steps. -/
noncomputable def stepPt (i : Fin S.card) : Fin d → ℤ := e (step S i)

variable {S}

omit [AddCommGroup M] [DecidableEq M] in
theorem step_mem (i : Fin S.card) : step S i ∈ S := (S.equivFin.symm i).2

omit [AddCommGroup M] [DecidableEq M] in
theorem sum_step {A : Type*} [AddCommMonoid A] (F : M → A) : ∑ i, F (step S i) = ∑ v ∈ S, F v := by
  rw [← sum_coe_sort S, ← S.equivFin.symm.sum_comp]; rfl

variable {e}

theorem to_coords {t : Finset M} {c : M → ℤ} {N : ℤ} {u : M} (hN : 0 < N)
    (ht : ∀ v ∈ t, v ∈ (S : Set M) ∧ 0 ≤ c v) (hu : N • u = ∑ v ∈ t, c v • v) :
    ∃ a : Fin S.card → ℚ, (∀ i, 0 ≤ a i) ∧ (∀ j, ∑ i, a i * stepPt e S i j = (e u j : ℚ)) ∧
      N * ∑ i, a i = ((∑ v ∈ t, c v : ℤ) : ℚ) := by
  have hNQ : (0 : ℚ) < N := by exact_mod_cast hN
  have hsub : t ⊆ S := fun v hv => (ht v hv).1
  have key : ∀ F : M → ℚ, N * ∑ i, (if step S i ∈ t then (c (step S i) : ℚ) / N else 0) *
      F (step S i) = ∑ v ∈ t, (c v : ℚ) * F v := fun F => by
    rw [sum_step fun v => (if v ∈ t then (c v : ℚ) / N else 0) * F v, mul_sum,
      ← sum_subset hsub fun v _ hv => by simp [hv]]
    exact sum_congr rfl fun v hv => by rw [if_pos hv, ← mul_assoc, mul_div_cancel₀ _ hNQ.ne']
  refine ⟨fun i => if step S i ∈ t then (c (step S i) : ℚ) / N else 0, fun i => ?_, fun j => ?_, ?_⟩
  · dsimp only
    split_ifs with h
    · exact div_nonneg (by exact_mod_cast (ht _ h).2) hNQ.le
    · exact le_rfl
  · refine mul_left_cancel₀ hNQ.ne' ((key fun v => (e v j : ℚ)).trans ?_)
    have h1 := congrFun (congrArg e hu) j
    simp only [map_zsmul, map_sum, Pi.smul_apply, Finset.sum_apply, smul_eq_mul] at h1
    exact_mod_cast h1.symm
  · simpa using key fun _ => 1

theorem of_coords {a : Fin S.card → ℚ} {u : M} (ha : ∀ i, 0 ≤ a i)
    (hu : ∀ j, ∑ i, a i * stepPt e S i j = (e u j : ℚ)) :
    ∃ (c : M → ℤ) (N : ℤ), 0 < N ∧ (∀ v ∈ S, v ∈ (S : Set M) ∧ 0 ≤ c v) ∧
      N • u = ∑ v ∈ S, c v • v ∧ N * ∑ i, a i = ((∑ v ∈ S, c v : ℤ) : ℚ) := by
  obtain ⟨N, k, hN, hk⟩ := exists_common_denominator a
  have hNQ : (0 : ℚ) < N := by exact_mod_cast hN
  let c : M → ℤ := fun v => if h : v ∈ S then k (S.equivFin ⟨v, h⟩) else 0
  have hc : ∀ i, c (step S i) = k i := fun i => by
    simp only [c, dif_pos (step_mem i)]
    exact congrArg k (S.equivFin.apply_symm_apply i)
  have hk0 : ∀ i, 0 ≤ k i := fun i => by
    have : (0 : ℚ) ≤ k i := hk i ▸ mul_nonneg hNQ.le (ha i)
    exact_mod_cast this
  refine ⟨c, N, hN, fun v hv => ⟨hv, ?_⟩, e.injective (funext fun j => ?_), ?_⟩
  · simp only [c, dif_pos hv]; exact hk0 _
  · rw [← sum_step fun v => c v • v]
    simp only [map_zsmul, map_sum, Pi.smul_apply, Finset.sum_apply, smul_eq_mul, hc]
    have h1 : (N : ℚ) * e u j = ∑ i, (k i : ℚ) * stepPt e S i j := by
      rw [← hu j, mul_sum]; exact sum_congr rfl fun i _ => by rw [hk, mul_assoc]
    exact_mod_cast h1
  · rw [← sum_step fun v => c v]
    push_cast
    rw [mul_sum]
    exact sum_congr rfl fun i _ => by rw [hc, hk]

theorem inDilate_iff {r : ℕ} {u : M} :
    InDilate (S : Set M) r u ↔ HtLE (stepPt e S) (fun j => (e u j : ℚ)) r := by
  constructor
  · rintro ⟨t, c, N, hN, ht, hu, hr⟩
    obtain ⟨a, ha, h1, h2⟩ := to_coords (e := e) hN ht hu
    have hNQ : (0 : ℚ) < N := by exact_mod_cast hN
    refine ⟨a, ha, h1, le_of_mul_le_mul_left ?_ hNQ⟩
    rw [h2]; exact_mod_cast hr
  · rintro ⟨a, ha, hu, hr⟩
    obtain ⟨c, N, hN, hc, h1, h2⟩ := of_coords ha hu
    have hNQ : (0 : ℚ) < N := by exact_mod_cast hN
    refine ⟨S, c, N, hN, hc, h1, ?_⟩
    have := mul_le_mul_of_nonneg_left hr hNQ.le
    rw [h2] at this; exact_mod_cast this

theorem inOpenDilate_iff {r : ℕ} {u : M} :
    InOpenDilate (S : Set M) r u ↔ HtLT (stepPt e S) (fun j => (e u j : ℚ)) r := by
  constructor
  · rintro ⟨t, c, N, hN, ht, hu, hr⟩
    obtain ⟨a, ha, h1, h2⟩ := to_coords (e := e) hN ht hu
    have hNQ : (0 : ℚ) < N := by exact_mod_cast hN
    refine ⟨a, ha, h1, lt_of_mul_lt_mul_left ?_ hNQ.le⟩
    rw [h2]; exact_mod_cast hr
  · rintro ⟨a, ha, hu, hr⟩
    obtain ⟨c, N, hN, hc, h1, h2⟩ := of_coords ha hu
    have hNQ : (0 : ℚ) < N := by exact_mod_cast hN
    refine ⟨S, c, N, hN, hc, h1, ?_⟩
    have := mul_lt_mul_of_pos_left hr hNQ
    rw [h2] at this; exact_mod_cast this

/-- When every lattice point has a height, the steps span over `ℚ`. -/
theorem steps_span (hS : ∀ u, ∃ r, InDilate (S : Set M) r u) (y : Fin d → ℚ) :
    ∃ a : Fin S.card → ℚ, ∀ j, ∑ i, a i * stepPt e S i j = y j := by
  obtain ⟨D, z, hD, hz⟩ := exists_common_denominator y
  have hDQ : (0 : ℚ) < D := by exact_mod_cast hD
  obtain ⟨r, hr⟩ := hS (e.symm z)
  obtain ⟨a, -, h1, -⟩ := (inDilate_iff (e := e)).1 hr
  refine ⟨fun i => a i / D, fun j => ?_⟩
  have h2 : _ = (e (e.symm z) j : ℚ) := h1 j
  rw [e.apply_symm_apply, hz] at h2
  dsimp only
  rw [sum_congr rfl fun i _ => div_mul_eq_mul_div _ _ _, ← sum_div, h2,
    mul_div_cancel_left₀ _ hDQ.ne']

/-- When every lattice point has a height, the steps satisfy a positive relation. -/
theorem exists_positive_relation (hS : ∀ u, ∃ r, InDilate (S : Set M) r u) :
    ∃ p : Fin S.card → ℚ, (∀ i, 0 < p i) ∧ ∀ j, ∑ i, p i * stepPt e S i j = 0 := by
  obtain ⟨r, hr⟩ := hS (-∑ v ∈ S, v)
  obtain ⟨a, ha, h1, -⟩ := (inDilate_iff (e := e)).1 hr
  refine ⟨fun i => a i + 1, fun i => by linarith [ha i], fun j => ?_⟩
  simp only [add_mul, one_mul, sum_add_distrib, h1]
  rw [← sum_step fun v => v]
  simp [stepPt, Finset.sum_apply]

omit [DecidableEq M] in
/-- Only finitely many lattice points have bounded height. -/
theorem finite_htLE (r : ℕ) : {u : M | HtLE (stepPt e S) (fun j => (e u j : ℚ)) r}.Finite := by
  let B : Fin d → ℤ := fun j => r * ∑ i, |stepPt e S i j|
  refine Set.Finite.of_finite_image ((Set.finite_Icc (-B) B).subset ?_) e.injective.injOn
  rintro _ ⟨u, ⟨a, ha, h1, h2⟩, rfl⟩
  have habs : ∀ j, |(e u j : ℚ)| ≤ B j := fun j => by
    rw [← show _ = (e u j : ℚ) from h1 j]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    simp only [B, Int.cast_mul, Int.cast_natCast, Int.cast_sum, Int.cast_abs]
    rw [mul_sum]
    refine sum_le_sum fun i _ => ?_
    rw [abs_mul, abs_of_nonneg (ha i)]
    exact mul_le_mul_of_nonneg_right ((single_le_sum (fun i _ => ha i) (mem_univ i)).trans h2)
      (abs_nonneg _)
  have habs' : ∀ j, |e u j| ≤ B j := fun j => by exact_mod_cast habs j
  exact ⟨fun j => (abs_le.1 (habs' j)).1, fun j => (abs_le.1 (habs' j)).2⟩

end Lattice

section Main

variable {M : Type*} [AddCommGroup M] [DecidableEq M] {d : ℕ}

/-- The points of height exactly `r` are at least as many as the monomials of degree `r` in `d + 1`
variables. -/
theorem choose_le_ncard_sphere (e : M ≃+ (Fin (d + 1) → ℤ)) {S : Finset M}
    (hS : ∀ u, ∃ r, InDilate (S : Set M) r u) (r : ℕ) :
    (d + r).choose d ≤ {u | InDilate (S : Set M) r u ∧ ¬ InOpenDilate (S : Set M) r u}.ncard := by
  obtain ⟨p, hp, hp0⟩ := exists_positive_relation (e := e) hS
  let w : Fin S.card → Fin (d + 1) → ℚ := fun i j => stepPt e S i j
  have hw : Submodule.span ℚ (Set.range w) = ⊤ := eq_top_iff.2 fun y _ => by
    obtain ⟨a, ha⟩ := steps_span (e := e) hS y
    have : y = ∑ i, a i • w i := funext fun j => by simp [w, ha]
    rw [this]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  obtain ⟨f, hf, hspan⟩ := exists_facet w hw hp (funext fun j => by simp [w, hp0])
  obtain ⟨x, hx, -, hli⟩ := Submodule.exists_fun_fin_finrank_span_eq ℚ (w '' {i | f (w i) = 1})
  have hcard : Fintype.card (Fin (Module.finrank ℚ
      (Submodule.span ℚ (w '' {i | f (w i) = 1})))) = d + 1 := by
    rw [hspan, Fintype.card_fin, finrank_top]; simp
  generalize Module.finrank ℚ (Submodule.span ℚ (w '' {i | f (w i) = 1})) = m at x hx hli hcard
  choose idx hidx hxi using hx
  let Φ : (Fin m → ℕ) → M := fun k => ∑ i, k i • step S (idx i)
  have hΦ : ∀ k, (fun j => (e (Φ k) j : ℚ)) = ∑ i, (k i : ℚ) • x i := fun k => funext fun j => by
    simp [Φ, ← hxi, w, stepPt, Finset.sum_apply]
  have hinj : Function.Injective Φ := fun k k' h => funext fun i => by
    have h1 : ∑ i, ((k i : ℚ) - k' i) • x i = 0 := by
      simp only [sub_smul, sum_sub_distrib]
      rw [← hΦ, ← hΦ, h, sub_self]
    have := Fintype.linearIndependent_iff.1 hli _ h1 i
    exact_mod_cast sub_eq_zero.1 this
  have hsum : ∀ (k : Fin m → ℕ) (F : Fin S.card → ℚ),
      ∑ l, (∑ i, if idx i = l then (k i : ℚ) else 0) * F l = ∑ i, (k i : ℚ) * F (idx i) :=
    fun k F => by
      simp only [sum_mul]
      rw [sum_comm]
      exact sum_congr rfl fun i _ => by simp [ite_mul]
  have hmem : ∀ k ∈ piAntidiag (univ : Finset (Fin m)) r,
      Φ k ∈ {u | InDilate (S : Set M) r u ∧ ¬ InOpenDilate (S : Set M) r u} := fun k hk => by
    have hk' : ∑ i, (k i : ℚ) = r := by exact_mod_cast (mem_piAntidiag.1 hk).1
    refine ⟨(inDilate_iff (e := e)).2 ⟨fun l => ∑ i, if idx i = l then (k i : ℚ) else 0,
      fun l => sum_nonneg fun i _ => by split_ifs <;> positivity, fun j => ?_, ?_⟩, fun h => ?_⟩
    · rw [hsum k fun l => (stepPt e S l j : ℚ)]
      refine Eq.trans ?_ (congrFun (hΦ k) j).symm
      simp [← hxi, w, Finset.sum_apply]
    · have := hsum k fun _ => 1
      simp only [mul_one] at this
      rw [this, hk']
    · obtain ⟨a, ha, h1, h2⟩ := (inOpenDilate_iff (e := e)).1 h
      have h3 : ∑ i, a i • w i = ∑ i, (k i : ℚ) • x i := by
        rw [← hΦ]; exact funext fun j => by simp [w, h1, Finset.sum_apply]
      have h4 := congrArg f h3
      have h5 : ∀ i, f (x i) = 1 := fun i => hxi i ▸ hidx i
      simp only [map_sum, map_smul, smul_eq_mul, h5, mul_one, hk'] at h4
      have h6 : ∑ i, a i * f (w i) ≤ ∑ i, a i := sum_le_sum fun i _ =>
        mul_le_of_le_one_right (ha i) (hf i)
      linarith
  have hfin : {u | InDilate (S : Set M) r u ∧ ¬ InOpenDilate (S : Set M) r u}.Finite :=
    (finite_htLE (e := e) (S := S) r).subset fun u hu => (inDilate_iff (e := e)).1 hu.1
  rw [← MathlibExt.RootLatticeA.card_piAntidiag_univ hcard r,
    ← card_image_of_injective _ hinj, ← Set.ncard_coe_finset]
  refine Set.ncard_le_ncard ?_ hfin
  rintro _ hu
  obtain ⟨k, hk, rfl⟩ := mem_image.1 (mem_coe.1 hu)
  exact hmem k hk

/-- **Conway–Sloane, Theorem 2.4**, for any finite set of steps: when every lattice point has a
fractional height, the numbers of points of height at most `r` and less than `r` are given by a
polynomial of degree `d + 1` and its reciprocal, and the number of points of height `r` is a
polynomial of degree `d`. Here `d + 1` is the dimension of the lattice. -/
theorem crystalBall_reciprocity (e : M ≃+ (Fin (d + 1) → ℤ)) (S : Finset M)
    (hS : ∀ u, ∃ r, InDilate (S : Set M) r u) :
    ∃ g σ : ℚ[X], g.natDegree = d + 1 ∧ σ.natDegree = d ∧ ∀ r : ℕ, 1 ≤ r →
      ({u | InDilate (S : Set M) r u}.ncard : ℚ) = g.eval (r : ℚ) ∧
      g.eval (-(r : ℚ)) = (-1) ^ (d + 1) * ({u | InOpenDilate (S : Set M) r u}.ncard : ℚ) ∧
      ({u | InDilate (S : Set M) r u ∧ ¬ InOpenDilate (S : Set M) r u}.ncard : ℚ) =
        σ.eval (r : ℚ) := by
  obtain ⟨p, hp, hp0⟩ := exists_positive_relation (e := e) hS
  have hspan := steps_span (e := e) hS
  have hn : 0 < S.card := Nat.pos_of_ne_zero fun h0 => by
    obtain ⟨a, ha⟩ := hspan 1
    have : IsEmpty (Fin S.card) := by rw [h0]; infer_instance
    simpa using ha 0
  obtain ⟨g, c, hg, hc, h1, h2⟩ := exists_poly (spans_vec hp hp0 hn hspan)
  -- transport from coordinates
  have hG : ∀ r : ℕ, 1 ≤ r → ({u | InDilate (S : Set M) r u}.ncard : ℚ) = g.eval (r : ℚ) :=
    fun r hr => by
      rw [← h1 r hr, ← Set.ncard_image_of_injective _ e.injective]
      congr 2
      ext z
      refine ⟨?_, fun h => ⟨e.symm z, ?_, e.apply_symm_apply z⟩⟩
      · rintro ⟨u, hu, rfl⟩
        exact (inCone_iff_htLE hp hp0 hn).2 ((inDilate_iff (e := e)).1 hu)
      · refine (inDilate_iff (e := e)).2 ?_
        rw [e.apply_symm_apply]
        exact (inCone_iff_htLE hp hp0 hn).1 h
  have hI : ∀ r : ℕ, 1 ≤ r → g.eval (-(r : ℚ)) =
      (-1) ^ (d + 1) * ({u | InOpenDilate (S : Set M) r u}.ncard : ℚ) := fun r hr => by
    rw [h2 r hr, ← Set.ncard_image_of_injective _ e.injective]
    congr 3
    ext z
    refine ⟨fun h => ⟨e.symm z, ?_, e.apply_symm_apply z⟩, ?_⟩
    · refine (inOpenDilate_iff (e := e)).2 ?_
      rw [e.apply_symm_apply]
      exact (stays_iff_htLT hp hp0 hn hc).1 h
    · rintro ⟨u, hu, rfl⟩
      exact (stays_iff_htLT hp hp0 hn hc).2 ((inOpenDilate_iff (e := e)).1 hu)
  let σ : ℚ[X] := g - C ((-1) ^ (d + 1)) * g.comp (-X)
  have hσ : ∀ r : ℕ, 1 ≤ r →
      ({u | InDilate (S : Set M) r u ∧ ¬ InOpenDilate (S : Set M) r u}.ncard : ℚ) =
        σ.eval (r : ℚ) := fun r hr => by
    have hsub : {u | InOpenDilate (S : Set M) r u} ⊆ {u | InDilate (S : Set M) r u} :=
      fun u ⟨s, c, N, hN, hc, hu, hr⟩ => ⟨s, c, N, hN, hc, hu, hr.le⟩
    have hfin : {u | InDilate (S : Set M) r u}.Finite :=
      (finite_htLE (e := e) (S := S) r).subset fun u hu => (inDilate_iff (e := e)).1 hu
    have h3 := Set.ncard_diff_add_ncard_of_subset hsub hfin
    have h4 : ({u | InDilate (S : Set M) r u ∧ ¬ InOpenDilate (S : Set M) r u}.ncard : ℚ) +
        {u | InOpenDilate (S : Set M) r u}.ncard = {u | InDilate (S : Set M) r u}.ncard := by
      exact_mod_cast h3
    have h5 : σ.eval (r : ℚ) = g.eval (r : ℚ) - (-1) ^ (d + 1) * g.eval (-(r : ℚ)) := by
      simp [σ, eval_comp]
    rw [h5, ← hG r hr, hI r hr, ← mul_assoc, ← mul_pow]
    simp only [mul_neg, mul_one, neg_neg, one_pow, one_mul]
    linarith
  refine ⟨g, σ, hg, le_antisymm (natDegree_reciprocity_sub_le hg)
    (le_natDegree_of_growth (C := d.factorial) σ (fun r hr => ?_) (by positivity)),
    fun r hr => ⟨hG r hr, hI r hr, hσ r hr⟩⟩
  rw [← hσ r hr]
  have h3 : r ^ d ≤ d.factorial * (d + r).choose d := by
    rw [Nat.add_comm d r, ← Nat.ascFactorial_eq_factorial_mul_choose]
    exact (Nat.pow_le_pow_left r.le_succ d).trans (Nat.pow_succ_le_ascFactorial (r + 1) d)
  exact_mod_cast h3.trans (Nat.mul_le_mul_left _ (choose_le_ncard_sphere e hS r))

omit [DecidableEq M] in
/-- The origin is the only point of height zero. -/
theorem sphere_zero [NoZeroSMulDivisors ℤ M] (S : Set M) :
    {u | InDilate S 0 u ∧ ¬ InOpenDilate S 0 u} = {0} := by
  ext u
  refine ⟨?_, ?_⟩
  · rintro ⟨⟨s, c, N, hN, hs, hu, h0⟩, -⟩
    rw [Nat.cast_zero, mul_zero] at h0
    have h1 := (sum_eq_zero_iff_of_nonneg fun v hv => (hs v hv).2).1
      (le_antisymm h0 (sum_nonneg fun v hv => (hs v hv).2))
    rw [sum_eq_zero fun v hv => by rw [h1 v hv, zero_smul]] at hu
    exact (eq_zero_or_eq_zero_of_smul_eq_zero hu).resolve_left hN.ne'
  · rintro rfl
    refine ⟨⟨∅, 0, 1, one_pos, by simp, by simp, by simp⟩, ?_⟩
    rintro ⟨s, c, N, hN, hs, -, h0⟩
    rw [Nat.cast_zero, mul_zero] at h0
    exact absurd h0 (not_lt.2 (sum_nonneg fun v hv => (hs v hv).2))

end Main

/-! ### The contact polytope -/

section Contact

variable {M R : Type*} [AddCommGroup M] [DecidableEq M] [CommRing R] [LinearOrder R]
  [IsStrictOrderedRing R] {B : M →ₗ[ℤ] M →ₗ[ℤ] R}

omit [DecidableEq M] in
/-- Minimal vectors that agree modulo two are equal up to sign. -/
theorem eq_or_eq_neg_of_isMinimal (hB : ∀ x y, B x y = B y x) (hpos : ∀ x, x ≠ 0 → 0 < B x x)
    {v w x : M} (hv : IsMinimal B v) (hw : IsMinimal B w) (h : v = w + (2 : ℤ) • x) :
    v = w ∨ v = -w := by
  by_cases hx : x = 0
  · left; rw [h, hx, smul_zero, add_zero]
  by_cases hy : w + x = 0
  · right; rw [h, eq_neg_of_add_eq_zero_right hy]; module
  exfalso
  have h1 := hv.2 _ hx
  have h2 := hv.2 _ hy
  have h3 := hw.2 _ hx
  have h4 := hw.2 _ hy
  have h5 := hpos _ hv.1
  have h6 : B v v = B w w + 4 * B w x + 4 * B x x := by
    rw [h]
    simp only [map_add, map_zsmul, LinearMap.add_apply, LinearMap.smul_apply, zsmul_eq_mul, hB x w]
    push_cast; ring
  have h7 : B (w + x) (w + x) = B w w + 2 * B w x + B x x := by
    simp only [map_add, LinearMap.add_apply, hB x w]; ring
  linarith [hpos _ hw.1]

omit [DecidableEq M] in
/-- A lattice has finitely many minimal vectors. -/
theorem finite_isMinimal {d : ℕ} (e : M ≃+ (Fin d → ℤ)) (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x) : {v | IsMinimal B v}.Finite := by
  let π : M → Fin d → ZMod 2 := fun v j => (e v j : ZMod 2)
  have hex : ∀ c : Fin d → ZMod 2, ∃ x : M, ∀ v, IsMinimal B v → π v = c → v = x ∨ v = -x := by
    intro c
    by_cases h : ∃ w, IsMinimal B w ∧ π w = c
    · obtain ⟨w, hw, hc⟩ := h
      refine ⟨w, fun v hv hvc => ?_⟩
      have h1 : ∀ j, ∃ k : ℤ, e v j - e w j = 2 * k := fun j => by
        have h2 : ((e w j : ℤ) : ZMod 2) = (e v j : ℤ) := congrFun (hc.trans hvc.symm) j
        exact (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ 2).1 h2
      choose k hk using h1
      refine eq_or_eq_neg_of_isMinimal (x := e.symm k) hB hpos hv hw (e.injective ?_)
      ext j
      simp only [map_add, map_zsmul, e.apply_symm_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      linarith [hk j]
    · exact ⟨0, fun v hv hvc => absurd ⟨v, hv, hvc⟩ h⟩
  choose x hx using hex
  refine (Set.finite_iUnion fun c => Set.toFinite {x c, -x c}).subset fun v hv => ?_
  exact Set.mem_iUnion.2 ⟨π v, hx _ v hv rfl⟩

omit [DecidableEq M] [IsStrictOrderedRing R] in
theorem isMinimal_neg {v : M} (hv : IsMinimal B v) : IsMinimal B (-v) :=
  ⟨neg_ne_zero.2 hv.1, fun x hx => by simpa using hv.2 x hx⟩

omit [IsStrictOrderedRing R] in
/-- In a lattice spanned over `ℚ` by its minimal vectors every point has a fractional height. -/
theorem exists_inDilate_of_wellRounded
    (hround : ∀ u : M, ∃ N : ℤ, N ≠ 0 ∧ N • u ∈ AddSubgroup.closure {v | IsMinimal B v}) (u : M) :
    ∃ r, InDilate {v | IsMinimal B v} r u := by
  have hneg : ∀ {r : ℕ} {x : M}, InBall {v | IsMinimal B v} r x →
      InBall {v | IsMinimal B v} r (-x) := fun {r x} ⟨l, hl, hm, hx⟩ =>
    ⟨l.map Neg.neg, by simpa using hl, fun v hv => by
      obtain ⟨w, hw, rfl⟩ := List.mem_map.1 hv
      exact isMinimal_neg (hm w hw), by rw [← hx, List.sum_neg]⟩
  have hball : ∀ x ∈ AddSubgroup.closure {v | IsMinimal B v},
      ∃ r, InBall {v | IsMinimal B v} r x := fun x hx => by
    induction hx using AddSubgroup.closure_induction with
    | mem x hx => exact ⟨1, by simpa using inBall_nsmul (S := {v | IsMinimal B v}) hx 1⟩
    | zero => exact ⟨0, [], by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨r, hr⟩ := hx
      obtain ⟨r', hr'⟩ := hy
      exact ⟨_, hr.add hr'⟩
    | neg x _ hx => exact hx.imp fun _ h => hneg h
  obtain ⟨N, hN, hu⟩ := hround u
  have hu' : |N| • u ∈ AddSubgroup.closure {v | IsMinimal B v} := by
    rcases abs_choice N with h | h <;> rw [h]
    · exact hu
    · rw [neg_smul]; exact neg_mem hu
  obtain ⟨r, hr⟩ := hball _ hu'
  obtain ⟨s, c, K, hK, hs, h1, h2⟩ := hr.inDilate
  have hN1 : 0 < |N| := abs_pos.2 hN
  refine ⟨r, s, c, K * |N|, mul_pos hK hN1, hs, by rw [mul_smul, h1], h2.trans ?_⟩
  have h3 : (0 : ℤ) ≤ K * r := by positivity
  nlinarith

/-- The origin is the only lattice point of fractional height zero. -/
theorem height_zero_iff {M : Type*} [AddCommGroup M] [NoZeroSMulDivisors ℤ M] {S : Set M} {u : M} :
    (InDilate S 0 u ∧ ¬ InOpenDilate S 0 u) ↔ u = 0 := by
  constructor
  · rintro ⟨⟨s, c, N, hN, hs, hu, hr⟩, -⟩
    have h0 : ∀ v ∈ s, c v = 0 := (Finset.sum_eq_zero_iff_of_nonneg fun v hv => (hs v hv).2).1
      (le_antisymm (by simpa using hr) (Finset.sum_nonneg fun v hv => (hs v hv).2))
    rw [Finset.sum_eq_zero fun v hv => by rw [h0 v hv, zero_smul]] at hu
    exact (smul_eq_zero.1 hu).resolve_left hN.ne'
  · rintro rfl
    refine ⟨⟨∅, 0, 1, one_pos, by simp, by simp, by simp⟩, ?_⟩
    rintro ⟨s, c, N, -, hs, -, hr⟩
    exact absurd hr (not_lt.2 (by simpa using Finset.sum_nonneg fun v hv => (hs v hv).2))

/-- **Conway–Sloane, Theorem 2.4.** Let the lattice `M` of dimension `d + 1` be spanned over `ℚ` by
its minimal vectors. The number of lattice points in the `r`-fold dilate of the contact polytope is
a polynomial `g` of degree `d + 1` in `r ≥ 1`, the number in its interior is
`(-1) ^ (d + 1) g (-r)`, and the number on its boundary is a polynomial of degree `d`. At `r = 0`
the number on the boundary is one.

Cited result: conway-sloane1997#theorem:2.4 -/
theorem contactPolytope_reciprocity [Module.Free ℤ M] [Module.Finite ℤ M] {d : ℕ}
    (hd : Module.finrank ℤ M = d + 1) (hB : ∀ x y, B x y = B y x) (hpos : ∀ x, x ≠ 0 → 0 < B x x)
    (hround : ∀ u : M, ∃ N : ℤ, N ≠ 0 ∧ N • u ∈ AddSubgroup.closure {v | IsMinimal B v}) :
    ∃ g σ : ℚ[X], g.natDegree = d + 1 ∧ σ.natDegree = d ∧
      {u | InDilate {v | IsMinimal B v} 0 u ∧ ¬ InOpenDilate {v | IsMinimal B v} 0 u}.ncard = 1 ∧
      ∀ r : ℕ, 1 ≤ r →
      ({u | InDilate {v | IsMinimal B v} r u}.ncard : ℚ) = g.eval (r : ℚ) ∧
      g.eval (-(r : ℚ)) =
        (-1) ^ (d + 1) * ({u | InOpenDilate {v | IsMinimal B v} r u}.ncard : ℚ) ∧
      ({u | InDilate {v | IsMinimal B v} r u ∧
        ¬ InOpenDilate {v | IsMinimal B v} r u}.ncard : ℚ) = σ.eval (r : ℚ) := by
  let e : M ≃+ (Fin (d + 1) → ℤ) := (Module.finBasisOfFinrankEq ℤ M hd).equivFun.toAddEquiv
  have hfin := finite_isMinimal e hB hpos
  have h := crystalBall_reciprocity e hfin.toFinset (by
    rw [hfin.coe_toFinset]; exact exists_inDilate_of_wellRounded hround)
  rw [hfin.coe_toFinset] at h
  obtain ⟨g, σ, hg, hσ, h⟩ := h
  refine ⟨g, σ, hg, hσ, ?_, h⟩
  haveI : NoZeroSMulDivisors ℤ M := ⟨fun {c x} hc => by
    have h1 : c • e x = 0 := by rw [← map_zsmul, hc, map_zero]
    exact (smul_eq_zero.1 h1).imp_right fun h2 => e.injective (h2.trans e.map_zero.symm)⟩
  simp only [height_zero_iff, Set.setOf_eq_eq_singleton, Set.ncard_singleton]

/-- **Coordination numbers in low dimension** ([conway-sloane1997], after Theorem 2.6): for a
lattice of dimension `d + 1 ≤ 4` spanned by its minimal vectors, the number of points within `r`
steps of the origin is a polynomial of degree `d + 1` in `r ≥ 1`, and the reciprocity of Theorem 2.4
holds for it. -/
theorem coordination_reciprocity [Module.Free ℤ M] [Module.Finite ℤ M] {d : ℕ}
    (hd : Module.finrank ℤ M = d + 1) (hd4 : d + 1 ≤ 4) (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x)
    (hround : ∀ u : M, ∃ N : ℤ, N ≠ 0 ∧ N • u ∈ AddSubgroup.closure {v | IsMinimal B v}) :
    ∃ g : ℚ[X], g.natDegree = d + 1 ∧ ∀ r : ℕ, 1 ≤ r →
      ({u | InBall {v | IsMinimal B v} r u}.ncard : ℚ) = g.eval (r : ℚ) ∧
      g.eval (-(r : ℚ)) =
        (-1) ^ (d + 1) * ({u | InOpenDilate {v | IsMinimal B v} r u}.ncard : ℚ) := by
  obtain ⟨g, σ, hg, -, -, h⟩ := contactPolytope_reciprocity hd hB hpos hround
  refine ⟨g, hg, fun r hr => ⟨?_, (h r hr).2.1⟩⟩
  rw [← (h r hr).1]
  congr 2
  ext u
  exact (wellCoordinated_of_finrank_le hB hpos (hd.trans_le hd4)).symm

/-- In dimension at most four, the interior of the `r`-fold dilate is the ball of radius `r - 1`. -/
theorem inOpenDilate_succ_iff [Module.Finite ℤ M] (hd : Module.finrank ℤ M ≤ 4)
    (hB : ∀ x y, B x y = B y x) (hpos : ∀ x, x ≠ 0 → 0 < B x x) {r : ℕ} {u : M} :
    InOpenDilate {v | IsMinimal B v} (r + 1) u ↔ InBall {v | IsMinimal B v} r u := by
  constructor
  · rintro ⟨s, c, N, hN, hs, hu, hr⟩
    obtain ⟨k, hk, hb⟩ := exists_inBall_of_lt hB hpos (card_le_four hd) hN hs hu hr
    exact hb.mono (Nat.le_of_lt_succ hk)
  · intro h
    obtain ⟨s, c, N, hN, hs, hu, hr⟩ := h.inDilate
    refine ⟨s, c, N, hN, hs, hu, hr.trans_lt (mul_lt_mul_of_pos_left ?_ hN)⟩
    exact_mod_cast Nat.lt_succ_self r

/-- Polynomials that agree at the positive integers are equal. -/
theorem eq_of_eval_nat {f g : ℚ[X]} (h : ∀ r : ℕ, 1 ≤ r → f.eval (r : ℚ) = g.eval (r : ℚ)) :
    f = g := by
  refine Polynomial.eq_of_infinite_eval_eq f g (Set.Infinite.mono (s := Set.range fun r : ℕ =>
    ((r + 1 : ℕ) : ℚ)) ?_ (Set.infinite_range_of_injective fun a b hab => ?_))
  · rintro _ ⟨r, rfl⟩
    exact h (r + 1) (Nat.le_add_left 1 r)
  · have : a + 1 = b + 1 := by exact_mod_cast hab
    omega

/-- **Coordination numbers** ([conway-sloane1997], after Theorem 2.6): for a lattice of dimension
`d + 1 ≤ 4` spanned over `ℚ` by its minimal vectors, the number of points at distance `r ≥ 1` from
the origin is a polynomial of degree `d` in `r` that is even or odd, with the parity of `d`, and
whose value at zero is `1 + (-1) ^ d`. -/
theorem coordination_numbers [Module.Free ℤ M] [Module.Finite ℤ M] {d : ℕ}
    (hd : Module.finrank ℤ M = d + 1) (hd4 : d + 1 ≤ 4) (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x)
    (hround : ∀ u : M, ∃ N : ℤ, N ≠ 0 ∧ N • u ∈ AddSubgroup.closure {v | IsMinimal B v}) :
    ∃ σ : ℚ[X], σ.natDegree = d ∧ (∀ x, σ.eval (-x) = (-1) ^ d * σ.eval x) ∧
      σ.eval 0 = 1 + (-1) ^ d ∧ ∀ r : ℕ, 1 ≤ r → ({u | InBall {v | IsMinimal B v} r u ∧
        ¬ InBall {v | IsMinimal B v} (r - 1) u}.ncard : ℚ) = σ.eval (r : ℚ) := by
  obtain ⟨g, σ, hg, hσ, -, h⟩ := contactPolytope_reciprocity hd hB hpos hround
  have hd4' := hd.trans_le hd4
  have hball : ∀ r u, InDilate {v | IsMinimal B v} r u ↔ InBall {v | IsMinimal B v} r u :=
    fun r u => wellCoordinated_of_finrank_le hB hpos hd4'
  have hopen : ∀ r u, InOpenDilate {v | IsMinimal B v} (r + 1) u ↔
      InBall {v | IsMinimal B v} r u := fun r u => inOpenDilate_succ_iff hd4' hB hpos
  simp only [hball] at h
  have hsign : ((-1 : ℚ) ^ (d + 1)) * (-1) ^ (d + 1) = 1 := by
    rw [← mul_pow]; norm_num
  -- the reciprocity between consecutive balls
  have hrec : g.comp (-X) = C ((-1) ^ (d + 1)) * g.comp (X - 1) := by
    have h1 : (g.comp (-X)).comp (X + 1) = (C ((-1) ^ (d + 1)) * g.comp (X - 1)).comp (X + 1) := by
      refine eq_of_eval_nat fun r hr => ?_
      have h2 := (h (r + 1) (Nat.le_add_left 1 r)).2.1
      simp only [hopen, (h r hr).1] at h2
      push_cast at h2
      simpa using h2
    have h3 := congrArg (fun f : ℚ[X] => f.comp (X - 1)) h1
    have h4 : (-1 + (1 - X) : ℚ[X]) = -X := by ring
    simpa [Polynomial.comp_assoc, h4] using h3
  have hrec' : ∀ x, g.eval (-x) = (-1) ^ (d + 1) * g.eval (x - 1) := fun x => by
    simpa using congrArg (fun f : ℚ[X] => f.eval x) hrec
  have hzero : {u : M | InBall {v | IsMinimal B v} 0 u} = {0} := by
    ext u
    constructor
    · rintro ⟨l, hl, -, rfl⟩
      rw [List.length_eq_zero_iff.1 (Nat.le_zero.1 hl)]; rfl
    · rintro rfl; exact ⟨[], by simp⟩
  have hg1 : g.eval (-1) = (-1) ^ (d + 1) := by
    have h2 := (h 1 le_rfl).2.1
    simp only [hopen 0, hzero, Set.ncard_singleton] at h2
    simpa using h2
  have hg0 : g.eval 0 = 1 := by
    have h2 := hrec' 1
    rw [hg1, sub_self] at h2
    calc g.eval 0 = (-1) ^ (d + 1) * (-1) ^ (d + 1) * g.eval 0 := by rw [hsign, one_mul]
      _ = 1 := by rw [mul_assoc, ← h2, hsign]
  -- the shells are the differences of the balls
  have hcount : ∀ r : ℕ, 1 ≤ r → ({u | InBall {v | IsMinimal B v} r u ∧
      ¬ InBall {v | IsMinimal B v} (r - 1) u}.ncard : ℚ) = σ.eval (r : ℚ) := fun r hr => by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hr
    have h2 := (h (k + 1) hr).2.2
    simpa only [hopen, Nat.add_sub_cancel] using h2
  have hfin : ∀ r : ℕ, 1 ≤ r → {u | InBall {v | IsMinimal B v} r u}.Finite := fun r _ => by
    let e : M ≃+ (Fin (d + 1) → ℤ) := (Module.finBasisOfFinrankEq ℤ M hd).equivFun.toAddEquiv
    have h0 := finite_isMinimal e hB hpos
    refine (finite_htLE (e := e) (S := h0.toFinset) r).subset fun u hu => ?_
    refine (inDilate_iff (e := e)).1 ?_
    rw [h0.coe_toFinset]
    exact (hball r u).2 hu
  have hdiff : σ = g - g.comp (X - 1) := by
    have h1 : σ.comp (X + 1) = (g - g.comp (X - 1)).comp (X + 1) := by
      refine eq_of_eval_nat fun r hr => ?_
      have hsub : {u | InBall {v | IsMinimal B v} r u} ⊆
          {u | InBall {v | IsMinimal B v} (r + 1) u} := fun u hu => hu.mono (Nat.le_succ r)
      have h2 := Set.ncard_diff_add_ncard_of_subset hsub (hfin (r + 1) (Nat.le_add_left 1 r))
      have h3 := hcount (r + 1) (Nat.le_add_left 1 r)
      have h4 : (({u | InBall {v | IsMinimal B v} (r + 1) u} \
          {u | InBall {v | IsMinimal B v} r u}).ncard : ℚ) = σ.eval ((r + 1 : ℕ) : ℚ) := h3
      have h5 : (({u | InBall {v | IsMinimal B v} (r + 1) u} \
          {u | InBall {v | IsMinimal B v} r u}).ncard : ℚ) +
          ({u | InBall {v | IsMinimal B v} r u}.ncard : ℚ) =
          ({u | InBall {v | IsMinimal B v} (r + 1) u}.ncard : ℚ) := by exact_mod_cast h2
      rw [h4, (h r hr).1, (h (r + 1) (Nat.le_add_left 1 r)).1] at h5
      push_cast at h5
      simp only [eval_comp, eval_sub, eval_add, eval_X, eval_one, add_sub_cancel_right]
      linarith
    have h3 := congrArg (fun f : ℚ[X] => f.comp (X - 1)) h1
    simpa [Polynomial.comp_assoc] using h3
  have hev : ∀ x, σ.eval x = g.eval x - g.eval (x - 1) := fun x => by
    rw [hdiff]; simp
  refine ⟨σ, hσ, fun x => ?_, ?_, hcount⟩
  · have h1 := hrec' x
    have h2 := hrec' (x + 1)
    rw [add_sub_cancel_right, neg_add] at h2
    rw [hev, hev, h1, sub_eq_add_neg (-x), h2]
    ring
  · rw [hev, hg0, zero_sub, hg1]; ring

/-- **Conway–Sloane, dimension three**: when the minimal vectors span the lattice over `ℚ`, the
number of points at distance `r ≥ 1` from the origin is `(S 1 - 2) r ^ 2 + 2`. -/
theorem coordination_numbers_three [Module.Free ℤ M] [Module.Finite ℤ M]
    (hd : Module.finrank ℤ M = 3) (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x)
    (hround : ∀ u : M, ∃ N : ℤ, N ≠ 0 ∧ N • u ∈ AddSubgroup.closure {v | IsMinimal B v}) (r : ℕ)
    (hr : 1 ≤ r) : ({u | InBall {v | IsMinimal B v} r u ∧
        ¬ InBall {v | IsMinimal B v} (r - 1) u}.ncard : ℚ) =
      (({u | InBall {v | IsMinimal B v} 1 u ∧ ¬ InBall {v | IsMinimal B v} 0 u}.ncard : ℚ) - 2) *
        (r : ℚ) ^ 2 + 2 := by
  obtain ⟨σ, hσ, hs, h0, h⟩ := coordination_numbers (d := 2) hd (by norm_num) hB hpos hround
  have hex : ∀ x, σ.eval x = σ.coeff 0 + σ.coeff 1 * x + σ.coeff 2 * x ^ 2 := fun x => by
    rw [Polynomial.eval_eq_sum_range, hσ]; simp [sum_range_succ]
  have h1 := h 1 le_rfl
  have h2 := hs 1
  rw [Nat.sub_self] at h1
  rw [h r hr, h1]
  rw [hex] at h0
  simp only [hex] at h2 ⊢
  norm_num at h0 h2 ⊢
  have h3 : σ.coeff 1 = 0 := by linarith
  rw [h0, h3]; ring

end Contact

end MathlibExt.CrystalBall
