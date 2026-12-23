import Mathlib.GroupTheory.CosetCover
import Mathlib.Tactic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Topology.Instances.Real.Lemmas
import QOU.Nuclear.CoulombNeedsZRemoval

/-!
# Compiled drafts behind the second batch of proof-pullback verdicts (2026-12-23)

Not part of the library: evidence for the entries of this folder marked `"checked": "lean"`.
Compiled with Lean v4.24.0; standard axioms only.
-/

namespace ProofPullbackChecks2

/-! ## General position without measure theory (`Shape.GenPos.exists_step`) -/

/-- **Finitely many proper affine subspaces do not fill any segment in a suitable direction.**
Over an ordered field `K` and any `K`-module: a direction `v` outside the finitely many proper
submodules `S i` exists because `K` is infinite, and each line `x + t v` then meets each `p i + S i`
at most once. So arbitrarily small `t > 0` avoid them all. -/
theorem exists_small_avoiding {K V ι : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [AddCommGroup V] [Module K V] [Finite ι] (S : ι → Submodule K V) (hS : ∀ i, S i ≠ ⊤)
    (p : ι → V) (x : V) :
    ∃ v : V, ∀ δ : K, 0 < δ → ∃ t, 0 < t ∧ t < δ ∧ ∀ i, x + t • v - p i ∉ S i := by
  obtain ⟨v, hv⟩ : ∃ v, ∀ i, v ∉ S i := by
    by_contra h
    push_neg at h
    obtain ⟨i, hi⟩ := Subspace.exists_eq_top_of_iUnion_eq_univ (p := S)
      (Set.eq_univ_of_forall fun v => Set.mem_iUnion.mpr (h v))
    exact hS i hi
  refine ⟨v, fun δ hδ => ?_⟩
  have hfin : (⋃ i, {t : K | x + t • v - p i ∈ S i}).Finite := by
    refine Set.finite_iUnion fun i => Set.Subsingleton.finite fun s hs t ht => ?_
    by_contra hst
    have h := (S i).sub_mem hs ht
    rw [show x + s • v - p i - (x + t • v - p i) = (s - t) • v by rw [sub_smul]; abel] at h
    exact hv i (((S i).smul_mem_iff (sub_ne_zero.mpr hst)).mp h)
  obtain ⟨t, ht, hn⟩ := (Set.Ioo_infinite hδ).exists_notMem_finite hfin
  exact ⟨t, ht.1, ht.2, fun i hi => hn (Set.mem_iUnion.mpr ⟨i, hi⟩)⟩

/-- **`KZHolonomy.exists_avoid_submodules` without a measure**, for every topological real vector
space: a non-empty open set contains a point outside finitely many proper submodules. -/
theorem exists_avoid_of_isOpen {V ι : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]
    [ContinuousAdd V] [ContinuousSMul ℝ V] [Finite ι] (S : ι → Submodule ℝ V) (hS : ∀ i, S i ≠ ⊤)
    {O : Set V} (hO : IsOpen O) (hne : O.Nonempty) : ∃ p ∈ O, ∀ i, p ∉ S i := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨v, hv⟩ := exists_small_avoiding S hS (fun _ => 0) x
  have hc : Continuous fun t : ℝ => x + t • v := by fun_prop
  obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.mp (hO.preimage hc) 0 (by simpa using hx)
  obtain ⟨t, h0, h1, h2⟩ := hv δ hδ
  exact ⟨x + t • v, hb (by simpa [abs_of_pos h0] using h1), fun i => by simpa using h2 i⟩

/-! ## One comparison for alternating functions (`tauFn_cob_any_triple_of_face`) -/

/-- Two functions of three indices that change sign under the two adjacent swaps and agree on
`(a, b, c)` agree on every triple of distinct elements of `{a, b, c}`. -/
theorem alternating_eq_of_eq {V A : Type*} [AddCommGroup A] {F G : V → V → V → A}
    (hF : ∀ i j k, F j i k = -F i j k) (hF' : ∀ i j k, F i k j = -F i j k)
    (hG : ∀ i j k, G j i k = -G i j k) (hG' : ∀ i j k, G i k j = -G i j k)
    {a b c : V} (h : F a b c = G a b c) {i j k : V}
    (hi : i = a ∨ i = b ∨ i = c) (hj : j = a ∨ j = b ∨ j = c) (hk : k = a ∨ k = b ∨ k = c)
    (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) : F i j k = G i j k := by
  have h1 : F b a c = G b a c := by rw [hF, hG, h]
  have h2 : F a c b = G a c b := by rw [hF', hG', h]
  have h3 : F b c a = G b c a := by rw [hF', hG', h1]
  have h4 : F c a b = G c a b := by rw [hF, hG, h2]
  have h5 : F c b a = G c b a := by rw [hF, hG, h3]
  rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
    rcases hk with rfl | rfl | rfl <;> first | assumption | exact absurd rfl ‹_›

/-- The coboundary of an antisymmetric function has both sign rules. -/
theorem cob_alternating {V A : Type*} [AddCommGroup A] {τ : V → V → A}
    (h : ∀ i j, τ j i = -τ i j) (i j k : V) :
    τ j i + τ i k - τ j k = -(τ i j + τ j k - τ i k) ∧
      τ i k + τ k j - τ i j = -(τ i j + τ j k - τ i k) := by
  rw [h i j, h j k]; constructor <;> abel

/-! ## Irrationality from one lemma (`implies_single_irrational`) -/

/-- If no rational polynomial relation holds between `x, y, z`, no monomial other than `1` takes a
rational value. The three fields of `implies_single_irrational` are the cases
`(1,0,0)`, `(0,1,0)`, `(0,0,1)`. -/
theorem monomial_ne_rat {K : Type*} [Field K] [CharZero K] {x y z : K}
    (H : ∀ (S : Finset (ℕ × ℕ × ℕ)) (f : ℕ × ℕ × ℕ → ℚ), (∀ e, e ∉ S → f e = 0) →
      (S.sum fun e => (f e : K) * x ^ e.1 * y ^ e.2.1 * z ^ e.2.2) = 0 → ∀ e, f e = 0)
    {e : ℕ × ℕ × ℕ} (he : e ≠ 0) (r : ℚ) : (r : K) ≠ x ^ e.1 * y ^ e.2.1 * z ^ e.2.2 := by
  intro hr
  have h := H {e, 0} (Pi.single e 1 - Pi.single 0 r)
    (fun d hd => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hd
      simp [hd.1, hd.2])
    (by rw [Finset.sum_pair he]; simp [he, he.symm, hr, mul_assoc]) e
  simp [he] at h

/-! ## The `Z`-channel bound over an ordered field
(`nuclear_z_channel_coulomb_isolation_280_digits`) -/

open QOU.QBeta.CoulombNeedsZRemoval in
/-- The four bounds hold with `8 lam` for every `lam ≥ 0` in an ordered field; the exponential
enters only through the size of `lam`. -/
theorem z_channel_bounds {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {g2 gp2 lam : K} (hg : 0 < g2) (hlo : (1 / 4) * g2 ≤ gp2) (hhi : gp2 ≤ g2) (hl : 0 ≤ lam) :
    let e2 := g2 * gp2 / (g2 + gp2)
    0 < e2 ∧ |exch g2 gp2 lam (1 / 2) (1 / 2) - e2| / e2 ≤ 8 * lam ∧
      |exch g2 gp2 lam (1 / 2) (-1 / 2)| / e2 ≤ 8 * lam ∧
      |exch g2 gp2 lam (-1 / 2) (-1 / 2)| / e2 ≤ 8 * lam ∧
      |exch g2 gp2 lam (1 / 2) (-1 / 2) - exch g2 gp2 lam (-1 / 2) (-1 / 2)| / e2 ≤ 8 * lam := by
  intro e2
  have hp : 0 < gp2 := by linarith
  have hs : 0 < g2 + gp2 := by linarith
  have he : 0 < e2 := div_pos (mul_pos hg hp) hs
  have hse : g2 + gp2 ≤ 16 * e2 := by
    rw [mul_div_assoc', le_div_iff₀ hs]; nlinarith
  -- it is enough to bound each numerator by `lam (g² + g'²) / 2`
  have key : ∀ X, |X| ≤ lam * (g2 + gp2) / 2 → |X| / e2 ≤ 8 * lam := fun X hX => by
    rw [div_le_iff₀ he]; nlinarith [mul_le_mul_of_nonneg_left hse hl]
  have h1 : 0 ≤ lam * g2 := mul_nonneg hl hg.le
  have h2 := mul_nonneg hl (sub_nonneg.mpr hhi)
  have h3 := mul_nonneg hl hp.le
  refine ⟨he, key _ ?_, key _ ?_, key _ ?_, key _ ?_⟩
  · rw [show exch g2 gp2 lam (1 / 2) (1 / 2) - e2 =
      lam * (g2 - gp2) * ((g2 - gp2) / (g2 + gp2)) / 4 by unfold exch q; simp only [e2]; field_simp; ring]
    have h5 : 0 ≤ (g2 - gp2) / (g2 + gp2) := div_nonneg (by linarith) hs.le
    have h6 : (g2 - gp2) / (g2 + gp2) ≤ 1 := by rw [div_le_one hs]; linarith
    rw [abs_of_nonneg (div_nonneg (mul_nonneg h2 h5) (by norm_num))]
    linarith [mul_le_mul_of_nonneg_left h6 h2]
  · rw [show exch g2 gp2 lam (1 / 2) (-1 / 2) = -(lam * (g2 - gp2)) / 4 by
      unfold exch q; field_simp; ring, abs_le]
    constructor <;> linarith
  · rw [show exch g2 gp2 lam (-1 / 2) (-1 / 2) = lam * (g2 + gp2) / 4 by
      unfold exch q; field_simp; ring, abs_le]
    constructor <;> linarith
  · rw [show exch g2 gp2 lam (1 / 2) (-1 / 2) - exch g2 gp2 lam (-1 / 2) (-1 / 2) =
      -(lam * g2) / 2 by unfold exch q; field_simp; ring, abs_le]
    constructor <;> linarith

/-! ## Two proofs over any ordered field, by changing the field only

`shiftedOneTerm_bounds` and `Polygon.exists_fill`. The one edit is that the grid index is found by
`Nat.find` below `p` instead of by the floor of a real number, so no Archimedean axiom is used. -/

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
/-- Per-mode `m`-series summand of `(1 - q) log((q; q)_n⁻¹)`. -/
def shiftedOneTerm (q : K) (n m : ℕ) : K :=
  (1 - q) * (q ^ (m + 1) / ((m : K) + 1) * ((q ^ ((m + 1) * n) - 1) / (q ^ (m + 1) - 1)))


theorem shiftedOneTerm_eq_geom {q : K} (hq0 : 0 < q) (hq1 : q < 1) (n m : ℕ) :
    shiftedOneTerm q n m =
      (q ^ (m + 1) / ∑ j ∈ Finset.range (m + 1), q ^ j) *
        (1 - q ^ ((m + 1) * n)) / ((m : K) + 1) := by
  set S : K := ∑ j ∈ Finset.range (m + 1), q ^ j
  have hS1 : 1 ≤ S := by
    have h0 : (0 : ℕ) ∈ Finset.range (m + 1) := Finset.mem_range.mpr (Nat.succ_pos m)
    have := Finset.single_le_sum (fun j _ => pow_nonneg hq0.le j) h0
    simpa using this
  have hSne : S ≠ 0 := by linarith
  have h1qne : 1 - q ≠ 0 := by linarith
  have hgm : q ^ (m + 1) - 1 = -((1 - q) * S) := by
    have := geom_sum_mul q (m + 1)
    linarith
  have hqmne : q ^ (m + 1) - 1 ≠ 0 := by rw [hgm]; exact neg_ne_zero.mpr (mul_ne_zero h1qne hSne)
  have hmne : ((m : K) + 1) ≠ 0 := by positivity
  unfold shiftedOneTerm
  rw [hgm]
  field_simp
  ring


theorem shiftedOneTerm_bounds {q : K} (hq0 : 0 < q) (hq1 : q < 1) (n m : ℕ) :
    0 ≤ shiftedOneTerm q n m ∧
      shiftedOneTerm q n m ≤ 1 / ((m : K) + 1) ^ 2 ∧
      1 / ((m : K) + 1) ^ 2 - shiftedOneTerm q n m ≤ (1 - q) + q ^ n := by
  set S : K := ∑ j ∈ Finset.range (m + 1), q ^ j
  have hm_pos : (0 : K) < (m : K) + 1 := by positivity
  have hS1 : 1 ≤ S := by
    have h0 : (0 : ℕ) ∈ Finset.range (m + 1) := Finset.mem_range.mpr (Nat.succ_pos m)
    have := Finset.single_le_sum (fun j _ => pow_nonneg hq0.le j) h0
    simpa using this
  have hSpos : 0 < S := by linarith
  have hS_lo : ((m : K) + 1) * q ^ (m + 1) ≤ S := by
    calc ((m : K) + 1) * q ^ (m + 1)
        = ∑ _j ∈ Finset.range (m + 1), q ^ (m + 1) := by
            simp [Finset.sum_const, Nat.cast_add, Nat.cast_one]
      _ ≤ ∑ j ∈ Finset.range (m + 1), q ^ j := by
            refine Finset.sum_le_sum (fun j hj => ?_)
            exact pow_le_pow_of_le_one hq0.le hq1.le
              (Nat.le_of_lt (Finset.mem_range.mp hj))
  have hS_hi : S ≤ (m : K) + 1 := by
    calc ∑ j ∈ Finset.range (m + 1), q ^ j
        ≤ ∑ _j ∈ Finset.range (m + 1), (1 : K) :=
          Finset.sum_le_sum (fun j _ => pow_le_one₀ hq0.le hq1.le)
      _ = (m : K) + 1 := by simp
  set u : K := q ^ (m + 1) / S
  set v : K := 1 - q ^ ((m + 1) * n)
  have hu0 : 0 ≤ u := div_nonneg (pow_nonneg hq0.le _) hSpos.le
  have hu_hi : u ≤ 1 / ((m : K) + 1) := by
    rw [div_le_div_iff₀ hSpos hm_pos, one_mul, mul_comm]
    exact hS_lo
  have hv0 : 0 ≤ v := by
    have : q ^ ((m + 1) * n) ≤ 1 := pow_le_one₀ hq0.le hq1.le
    linarith
  have hv_hi : v ≤ 1 := by
    have : 0 ≤ q ^ ((m + 1) * n) := pow_nonneg hq0.le _
    linarith
  rw [shiftedOneTerm_eq_geom hq0 hq1 n m]
  change 0 ≤ u * v / ((m : K) + 1) ∧
    u * v / ((m : K) + 1) ≤ 1 / ((m : K) + 1) ^ 2 ∧
    1 / ((m : K) + 1) ^ 2 - u * v / ((m : K) + 1) ≤ (1 - q) + q ^ n
  refine ⟨div_nonneg (mul_nonneg hu0 hv0) hm_pos.le, ?_, ?_⟩
  · have huv : u * v ≤ 1 / ((m : K) + 1) := by
      calc u * v ≤ (1 / ((m : K) + 1)) * 1 :=
            mul_le_mul hu_hi hv_hi hv0 (by positivity)
        _ = 1 / ((m : K) + 1) := mul_one _
    calc u * v / ((m : K) + 1)
        ≤ (1 / ((m : K) + 1)) / ((m : K) + 1) :=
          div_le_div_of_nonneg_right huv hm_pos.le
      _ = 1 / ((m : K) + 1) ^ 2 := by rw [div_div, sq]
  · -- Bernoulli lower bound on `q^{m+1}` and `q^{(m+1)n} ≤ q^n`
    have hbern : 1 - ((m : K) + 1) * (1 - q) ≤ q ^ (m + 1) := by
      have h := one_add_mul_le_pow (a := -(1 - q)) (by linarith) (m + 1)
      have heq : 1 + -(1 - q) = q := by ring
      rw [heq] at h
      push_cast at h
      linarith
    have hu_lo : 1 / ((m : K) + 1) - (1 - q) ≤ u := by
      have hstep1 : q ^ (m + 1) / ((m : K) + 1) ≤ q ^ (m + 1) / S :=
        div_le_div_of_nonneg_left (pow_nonneg hq0.le _) hSpos hS_hi
      have hstep2 : 1 / ((m : K) + 1) - (1 - q) ≤ q ^ (m + 1) / ((m : K) + 1) := by
        rw [le_div_iff₀ hm_pos]
        have : (1 / ((m : K) + 1) - (1 - q)) * ((m : K) + 1) =
            1 - ((m : K) + 1) * (1 - q) := by field_simp
        linarith
      exact le_trans hstep2 hstep1
    have hqmn : q ^ ((m + 1) * n) ≤ q ^ n :=
      pow_le_pow_of_le_one hq0.le hq1.le (Nat.le_mul_of_pos_left n (Nat.succ_pos m))
    have hv_lo : 1 - q ^ n ≤ v := by simp only [v]; linarith
    have hgap : 1 / ((m : K) + 1) - u * v ≤ (1 - q) + q ^ n := by
      have h1 : 1 / ((m : K) + 1) - u ≤ 1 - q := by linarith
      have h2 : u * (1 - v) ≤ q ^ n := by
        have h1v : 1 - v ≤ q ^ n := by linarith
        have hu1 : u ≤ 1 := le_trans hu_hi (by rw [div_le_one hm_pos]; linarith)
        calc u * (1 - v) ≤ 1 * q ^ n :=
              mul_le_mul hu1 h1v (by linarith) zero_le_one
          _ = q ^ n := one_mul _
      linarith
    have hdiv : 1 / ((m : K) + 1) ^ 2 - u * v / ((m : K) + 1) =
        (1 / ((m : K) + 1) - u * v) / ((m : K) + 1) := by
      field_simp
    rw [hdiv]
    calc (1 / ((m : K) + 1) - u * v) / ((m : K) + 1)
        ≤ ((1 - q) + q ^ n) / ((m : K) + 1) :=
          div_le_div_of_nonneg_right hgap hm_pos.le
      _ ≤ (1 - q) + q ^ n :=
          div_le_self (by linarith [pow_nonneg hq0.le n]) (by linarith [Nat.cast_nonneg (α := K) m])

/-- **Filling a separated set of times with a grid.** A finite `R ⊆ [0, 1 - 2/p]` containing
`0` with points `2/p` apart extends to a `1/p`-separated `S ⊆ [0, 1 - 1/p]` in which every point
is followed within `3/p` by another point or by `1`. -/
theorem exists_fill (R : Finset K) {p : ℕ} (hp : 0 < p)
    (hR : ∀ x ∈ R, 0 ≤ x ∧ x ≤ 1 - 2 / p) (hRsep : ∀ x ∈ R, ∀ y ∈ R, x < y → 2 / p ≤ y - x) :
    ∃ S : Finset K, R ⊆ S ∧ (∀ x ∈ S, 0 ≤ x ∧ x ≤ 1 - 1 / p) ∧
      (∀ x ∈ S, ∀ y ∈ S, x < y → 1 / p ≤ y - x) ∧
      (∀ x ∈ S, ∃ y, x < y ∧ y ≤ x + 3 / p ∧ (y ∈ S ∨ y = 1)) := by
  classical
  have hpR : (0 : K) < p := by exact_mod_cast hp
  set γ : K := 1 / p with hγ
  have hγ0 : 0 < γ := by positivity
  have h2γ : 2 / (p : K) = 2 * γ := by rw [hγ]; ring
  have h3γ : 3 / (p : K) = 3 * γ := by rw [hγ]; ring
  rw [h2γ] at hR hRsep
  rw [h3γ]
  set R' := insert (1 : K) R with hR'
  have hR'sep : ∀ a ∈ R', ∀ b ∈ R', a < b → 2 * γ ≤ b - a := by
    intro a ha b hb hab
    rcases Finset.mem_insert.mp ha with rfl | ha <;> rcases Finset.mem_insert.mp hb with rfl | hb
    · exact absurd hab (lt_irrefl _)
    · linarith [(hR b hb).2]
    · linarith [(hR a ha).2]
    · exact hRsep a ha b hb hab
  set G := (Finset.range p).image fun j : ℕ => (j : K) / p with hG
  set keep : K → Prop := fun g => ∀ r ∈ R', γ ≤ |g - r| with hkeep
  set S := R ∪ G.filter keep with hS
  have hgrid : ∀ j : ℕ, j < p → (j : K) / p ∈ G := fun j hj =>
    Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hj, rfl⟩
  have hjγ : ∀ j : ℕ, (j : K) / p = j * γ := fun j => by rw [hγ]; ring
  have hmemS : ∀ g ∈ G, keep g → g ∈ S := fun g hg hk =>
    Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hg, hk⟩)
  refine ⟨S, Finset.subset_union_left, ?_, ?_, ?_⟩
  · intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact ⟨(hR x hx).1, by linarith [(hR x hx).2]⟩
    · obtain ⟨hxG, hxk⟩ := Finset.mem_filter.mp hx
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hxG
      have hj' : (j : K) < p := by exact_mod_cast Finset.mem_range.mp hj
      have h1 := hxk 1 (Finset.mem_insert_self _ _)
      have hlt : (j : K) / p < 1 := by rw [div_lt_one hpR]; exact hj'
      rw [abs_of_neg (by linarith)] at h1
      exact ⟨by positivity, by linarith⟩
  · intro x hx y hy hxy
    rcases Finset.mem_union.mp hx with hx | hx <;> rcases Finset.mem_union.mp hy with hy | hy
    · linarith [hRsep x hx y hy hxy]
    · have := (Finset.mem_filter.mp hy).2 x (Finset.mem_insert_of_mem hx)
      rwa [abs_of_pos (by linarith)] at this
    · have := (Finset.mem_filter.mp hx).2 y (Finset.mem_insert_of_mem hy)
      rwa [abs_of_neg (by linarith), neg_sub] at this
    · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hx).1
      obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hy).1
      rw [hjγ, hjγ] at hxy ⊢
      have hij : (i : K) < j := lt_of_mul_lt_mul_right hxy hγ0.le
      have : i < j := by exact_mod_cast hij
      have : (i : K) + 1 ≤ j := by exact_mod_cast this
      nlinarith
  · intro x hx
    have hx1 : x ≤ 1 - γ := by
      rcases Finset.mem_union.mp hx with hx | hx
      · linarith [(hR x hx).2]
      · obtain ⟨hxG, hxk⟩ := Finset.mem_filter.mp hx
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hxG
        have hj' : (j : K) < p := by exact_mod_cast Finset.mem_range.mp hj
        have h1 := hxk 1 (Finset.mem_insert_self _ _)
        have hlt : (j : K) / p < 1 := by rw [div_lt_one hpR]; exact hj'
        rw [abs_of_neg (by linarith)] at h1
        linarith
    have hx0 : 0 ≤ x := by
      rcases Finset.mem_union.mp hx with hx | hx
      · exact (hR x hx).1
      · obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hx).1; positivity
    obtain ⟨j, hj1, hj2⟩ : ∃ j : ℕ, x * p < j ∧ (j : K) ≤ x * p + 1 := by
      have hex : ∃ j : ℕ, x * p < j := ⟨p, by nlinarith⟩
      refine ⟨Nat.find hex, Nat.find_spec hex, ?_⟩
      have h0 : Nat.find hex ≠ 0 := fun h => by
        have := Nat.find_spec hex; rw [h] at this; push_cast at this; nlinarith
      have := Nat.find_min hex (Nat.pred_lt h0)
      rw [not_lt, Nat.pred_eq_sub_one, Nat.cast_pred (Nat.pos_of_ne_zero h0)] at this
      linarith
    have hg1a : x < j * γ := by rw [hγ, ← div_eq_mul_one_div, lt_div_iff₀ hpR]; exact hj1
    have hg1b : (j : K) * γ ≤ x + γ := by
      rw [hγ, ← div_eq_mul_one_div, div_le_iff₀ hpR, add_mul, one_div_mul_cancel hpR.ne']; linarith
    -- a helper: a grid point below `1` that is not kept has a nearby point of `R'`
    have hcase : ∀ i : ℕ, x < i * γ → (i : K) * γ ≤ x + 3 * γ →
        (∃ y, x < y ∧ y ≤ x + 3 * γ ∧ (y ∈ S ∨ y = 1)) ∨
          ∃ r ∈ R', |(i : K) * γ - r| < γ := by
      intro i hi1 hi2
      by_cases hip : i < p
      · by_cases hk : keep ((i : K) / p)
        · exact Or.inl ⟨i * γ, hi1, hi2, Or.inl (by rw [← hjγ]; exact hmemS _ (hgrid i hip) hk)⟩
        · right
          simp only [keep, not_forall, not_le] at hk
          obtain ⟨r, hr, hr'⟩ := hk
          exact ⟨r, hr, by rwa [← hjγ]⟩
      · have : (p : K) ≤ i := by exact_mod_cast not_lt.mp hip
        have h1 : 1 ≤ (i : K) * γ := by
          rw [hγ, ← div_eq_mul_one_div, le_div_iff₀ hpR]; linarith
        exact Or.inl ⟨1, by linarith, by linarith, Or.inr rfl⟩
    have hR'S : ∀ r ∈ R', r ∈ S ∨ r = 1 := fun r hr => by
      rcases Finset.mem_insert.mp hr with rfl | hr
      · exact Or.inr rfl
      · exact Or.inl (Finset.mem_union_left _ hr)
    rcases hcase j hg1a (by linarith) with h | ⟨r, hr, hrj⟩
    · exact h
    rw [abs_lt] at hrj
    by_cases hrx : x < r
    · exact ⟨r, hrx, by linarith, hR'S r hr⟩
    push_neg at hrx
    have hg2a : x < ((j + 1 : ℕ) : K) * γ := by push_cast; linarith
    have hg2b : ((j + 1 : ℕ) : K) * γ ≤ x + 3 * γ := by push_cast; linarith
    rcases hcase (j + 1) hg2a hg2b with h | ⟨r', hr', hrj'⟩
    · exact h
    push_cast at hrj'
    rw [abs_lt] at hrj'
    have hne : r < r' := by
      by_contra hle
      push_neg at hle
      rcases hle.lt_or_eq with hlt | heq
      · have := hR'sep r' hr' r hr hlt; linarith
      · rw [heq] at hrj'; linarith
    have := hR'sep r hr r' hr' hne
    exact ⟨r', by linarith, by linarith, hR'S r' hr'⟩

end OrderedField

end ProofPullbackChecks2

#print axioms ProofPullbackChecks2.shiftedOneTerm_bounds
#print axioms ProofPullbackChecks2.exists_fill

#print axioms ProofPullbackChecks2.exists_small_avoiding
#print axioms ProofPullbackChecks2.exists_avoid_of_isOpen
#print axioms ProofPullbackChecks2.alternating_eq_of_eq
#print axioms ProofPullbackChecks2.monomial_ne_rat
#print axioms ProofPullbackChecks2.z_channel_bounds
