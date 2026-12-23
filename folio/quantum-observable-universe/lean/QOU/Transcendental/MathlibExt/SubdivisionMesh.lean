import QOU.Transcendental.MathlibExt.Subdivision
import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Topology.Instances.NNReal.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The mesh of the barycentric subdivision

Subdividing an affine `m`-simplex multiplies the mesh by at most `m / (m + 1)`
(`TopCat.sd_mem_span`). So for every open cover of a simplex an iterated subdivision is a combination
of affine simplices each of which lies in a set of the cover (`TopCat.exists_iterate_sd_mem_span`).
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

/-- The coordinates of a point of the simplex, as real numbers. -/
def coord (x : simplex.{u} n) (i : Fin (n + 1)) : ℝ := (x.down.1 i : NNReal)

theorem coord_comb (t : simplex.{u} m) (v : Fin (m + 1) → simplex.{u} n) (i : Fin (n + 1)) :
    coord (comb t v) i = ∑ j, coord t j * coord (v j) i := by
  simp only [coord, comb_apply, NNReal.coe_sum, NNReal.coe_mul]

theorem coord_nonneg (x : simplex.{u} n) (i : Fin (n + 1)) : 0 ≤ coord x i := NNReal.coe_nonneg _

theorem sum_coord (x : simplex.{u} n) : ∑ i, coord x i = 1 := by
  have h : ∑ i, x.down.1 i = 1 := x.down.2
  simpa [coord] using congrArg NNReal.toReal h

/-- A convex combination of numbers `≤ c` is `≤ c`. -/
theorem sum_coord_mul_le (t : simplex.{u} m) (f : Fin (m + 1) → ℝ) (c : ℝ) (h : ∀ j, f j ≤ c) :
    ∑ j, coord t j * f j ≤ c := calc
  _ ≤ ∑ j, coord t j * c :=
    Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (h j) (coord_nonneg t j)
  _ = c := by rw [← Finset.sum_mul, sum_coord, one_mul]

theorem le_sum_coord_mul (t : simplex.{u} m) (f : Fin (m + 1) → ℝ) (c : ℝ) (h : ∀ j, c ≤ f j) :
    c ≤ ∑ j, coord t j * f j := calc
  c = ∑ j, coord t j * c := by rw [← Finset.sum_mul, sum_coord, one_mul]
  _ ≤ _ := Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (h j) (coord_nonneg t j)

/-- The tuples with coordinates in the ranges of the coordinates of `v`, of mesh at most `δ`. -/
def Fine (v : Fin (m + 1) → simplex.{u} n) (δ : ℝ) (w : Fin (l + 1) → simplex.{u} n) : Prop :=
  (∀ a b i, coord (w a) i - coord (w b) i ≤ δ) ∧
    ∀ a i c, ((∀ j, coord (v j) i ≤ c) → coord (w a) i ≤ c) ∧
      ((∀ j, c ≤ coord (v j) i) → c ≤ coord (w a) i)

theorem coord_centre (v : Fin (m + 1) → simplex.{u} n) (i : Fin (n + 1)) :
    ((m : ℝ) + 1) * coord (centre n m v) i = ∑ j, coord (v j) i := by
  have h : ((m : ℝ) + 1) ≠ 0 := by positivity
  rw [centre, coord_comb, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  change ((m : ℝ) + 1) * ((((m : NNReal) + 1)⁻¹ : NNReal) * coord (v j) i) = _
  rw [NNReal.coe_inv, NNReal.coe_add, NNReal.coe_natCast, NNReal.coe_one, mul_inv_cancel_left₀ h]

/-- The distance of the centre to the other vertices, and conversely. -/
theorem centre_sub (v : Fin (m + 1) → simplex.{u} n) {δ : ℝ}
    (h : ∀ a b i, coord (v a) i - coord (v b) i ≤ δ) (j : Fin (m + 1)) (i : Fin (n + 1)) :
    coord (v j) i - coord (centre n m v) i ≤ m / (m + 1) * δ ∧
      coord (centre n m v) i - coord (v j) i ≤ m / (m + 1) * δ := by
  have p : (0 : ℝ) < m + 1 := by positivity
  have c := coord_centre v i
  have s (f : Fin (m + 1) → ℝ) (h0 : f j = 0) (h1 : ∀ a, f a ≤ δ) : ∑ a, f a ≤ m * δ := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j), h0, zero_add]
    refine (Finset.sum_le_card_nsmul _ _ δ fun a _ => h1 a).trans ?_
    simp [Finset.card_erase_of_mem]
  have s1 := s (fun a => coord (v j) i - coord (v a) i) (sub_self _) fun a => h _ _ _
  have s2 := s (fun a => coord (v a) i - coord (v j) i) (sub_self _) fun a => h _ _ _
  rw [Finset.sum_sub_distrib, ← c] at s1 s2
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_add,
    Nat.cast_one] at s1 s2
  rw [div_mul_eq_mul_div, le_div_iff₀ p, le_div_iff₀ p]
  constructor <;> linarith

theorem sd_mem_span (v : Fin (m + 1) → simplex.{u} n) (δ : ℝ)
    (h : ∀ a b i, coord (v a) i - coord (v b) i ≤ δ) :
    SSet.indiscrete.sd k (centre n) m (SSet.single v) ∈ Submodule.span k
      (SSet.single '' {w : Fin (m + 1) → simplex.{u} n | Fine v (m / (m + 1) * δ) w}) := by
  have hδ : 0 ≤ δ := by simpa using h 0 0 0
  induction m generalizing δ with
  | zero =>
    refine Submodule.subset_span ⟨v, ⟨fun a b i => ?_, fun a i c => ⟨fun h => h a, fun h => h a⟩⟩, rfl⟩
    rw [Subsingleton.elim (α := Fin 1) a b, sub_self]; simp
  | succ m ih =>
    rw [SSet.indiscrete.sd_single, SSet.chains_d_single, map_sum, map_sum]
    refine Submodule.sum_mem _ fun p _ => ?_
    rw [map_zsmul, map_zsmul]
    refine zsmul_mem ?_ _
    have hf := ih (v ∘ p.succAbove) δ (fun a b i => h _ _ i) hδ
    have := Submodule.mem_map_of_mem (f := (SSet.indiscrete.cone (centre n (m + 1) v)).h k m) hf
    rw [Submodule.map_span] at this
    refine Submodule.span_mono ?_ this
    rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
    refine ⟨_, ⟨?_, ?_⟩, (SSet.Cone.h_single _ _).symm⟩
    · have hc := centre_sub v h
      have mono : (m : ℝ) / (m + 1) * δ ≤ ((m + 1 : ℕ) : ℝ) / ((m + 1 : ℕ) + 1) * δ := by
        refine mul_le_mul_of_nonneg_right ?_ hδ
        push_cast
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith
      intro a b i
      induction a using Fin.cases with
      | zero =>
        induction b using Fin.cases with
        | zero => exact (sub_self _).trans_le (by positivity)
        | succ b =>
          have := ((hw.2 b i (coord (centre n (m + 1) v) i - ((m + 1 : ℕ) : ℝ) /
            ((m + 1 : ℕ) + 1) * δ)).2 fun j => by
              have := (hc (p.succAbove j) i).2
              change _ ≤ coord (v (p.succAbove j)) i
              linarith)
          change coord (centre n (m + 1) v) i - coord (w b) i ≤ _
          linarith
      | succ a =>
        induction b using Fin.cases with
        | zero =>
          have := ((hw.2 a i (coord (centre n (m + 1) v) i + ((m + 1 : ℕ) : ℝ) /
            ((m + 1 : ℕ) + 1) * δ)).1 fun j => by
              have := (hc (p.succAbove j) i).1
              change coord (v (p.succAbove j)) i ≤ _
              linarith)
          change coord (w a) i - coord (centre n (m + 1) v) i ≤ _
          linarith
        | succ b => exact (hw.1 a b i).trans mono
    · intro a i c
      induction a using Fin.cases with
      | zero =>
        change (_ → coord (centre n (m + 1) v) i ≤ c) ∧ (_ → c ≤ coord (centre n (m + 1) v) i)
        rw [centre, coord_comb]
        exact ⟨sum_coord_mul_le _ _ _, le_sum_coord_mul _ _ _⟩
      | succ a => exact ⟨fun h => (hw.2 a i c).1 fun j => h _, fun h => (hw.2 a i c).2 fun j => h _⟩

theorem iterate_sd_mem_span (N : ℕ) (v : Fin (m + 1) → simplex.{u} n) (δ : ℝ)
    (h : ∀ a b i, coord (v a) i - coord (v b) i ≤ δ) :
    (SSet.indiscrete.sd k (centre n) m)^[N] (SSet.single v) ∈ Submodule.span k
      (SSet.single '' {w : Fin (m + 1) → simplex.{u} n |
        ∀ a b i, coord (w a) i - coord (w b) i ≤ (m / (m + 1)) ^ N * δ}) := by
  induction N with
  | zero => exact Submodule.subset_span ⟨v, by simpa using h, rfl⟩
  | succ N ih =>
    rw [Function.iterate_succ_apply']
    have := Submodule.mem_map_of_mem (f := SSet.indiscrete.sd k (centre n) m) ih
    rw [Submodule.map_span] at this
    refine Submodule.span_le.mpr ?_ this
    rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
    refine Submodule.span_mono (Set.image_mono ?_) (sd_mem_span w _ hw)
    intro x hx a b i
    refine (hx.1 a b i).trans_eq ?_
    rw [pow_succ', mul_assoc]; rfl

/-- The simplex in the universe of `X` is the usual one. -/
def simplexHomeo (n : ℕ) : simplex.{u} n ≃ₜ (⦋n⦌ : SimplexCategory).toTopObj :=
  Homeomorph.ulift (X := (⦋n⦌ : SimplexCategory).toTopObj)

instance : CompactSpace (simplex.{u} n) := by
  have : CompactSpace (⦋n⦌ : SimplexCategory).toTopObj := by
    refine isCompact_iff_compactSpace.mp ((isCompact_univ_pi fun _ : Fin (n + 1) =>
      isCompact_Icc (a := (0 : NNReal)) (b := 1)).of_isClosed_subset ?_ ?_)
    · exact isClosed_eq (continuous_finset_sum _ fun i _ => continuous_apply i) continuous_const
    · intro f hf i _
      exact ⟨zero_le _, (Finset.single_le_sum (fun _ _ => zero_le _) (Finset.mem_univ i)).trans_eq hf⟩
  exact (simplexHomeo n).symm.compactSpace

/-- For every open cover of the simplex, an iterated subdivision is a combination of affine simplices
each of which lies in a set of the cover. -/
theorem exists_iterate_sd_mem_span (n : ℕ) (𝒱 : Set (Set (simplex.{u} n)))
    (ho : ∀ V ∈ 𝒱, IsOpen V) (hc : ∀ x, ∃ V ∈ 𝒱, x ∈ V) :
    ∃ N₀, ∀ N ≥ N₀, (SSet.indiscrete.sd k (centre n) n)^[N] (SSet.single (vertices n)) ∈
      Submodule.span k (SSet.single '' {w : Fin (n + 1) → simplex.{u} n |
        ∃ V ∈ 𝒱, Set.range (fun t => comb t w) ⊆ V}) := by
  let e := simplexHomeo.{u} n
  have : CompactSpace (⦋n⦌ : SimplexCategory).toTopObj := e.compactSpace
  obtain ⟨ε, hε, H⟩ := lebesgue_number_lemma_of_metric_sUnion
    (α := (⦋n⦌ : SimplexCategory).toTopObj) (s := Set.univ) (c := (e.symm ⁻¹' ·) '' 𝒱) isCompact_univ
    (by rintro _ ⟨V, hV, rfl⟩; exact (ho V hV).preimage e.symm.continuous)
    (fun x _ => by
      obtain ⟨V, hV, hx⟩ := hc (e.symm x)
      exact ⟨_, ⟨V, hV, rfl⟩, hx⟩)
  have r1 : (n : ℝ) / (n + 1) < 1 := (div_lt_one (by positivity)).mpr (by linarith)
  have r0 : (0 : ℝ) ≤ n / (n + 1) := by positivity
  obtain ⟨N₀, hN₀⟩ := exists_pow_lt_of_lt_one hε r1
  refine ⟨N₀, fun N hN => ?_⟩
  refine Submodule.span_mono (Set.image_mono fun w hw => ?_)
    (iterate_sd_mem_span N (vertices n) 1 fun a b i => ?_)
  · obtain ⟨_, ⟨V, hV, rfl⟩, h⟩ := H (e (w 0)) (Set.mem_univ _)
    refine ⟨V, hV, ?_⟩
    rintro _ ⟨t, rfl⟩
    refine h (?_ : e (comb t w) ∈ Metric.ball (e (w 0)) ε)
    rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff hε]
    intro i
    have hN' : ((n : ℝ) / (n + 1)) ^ N < ε := (pow_le_pow_of_le_one r0 r1.le hN).trans_lt hN₀
    have a1 := sum_coord_mul_le t (fun j => coord (w j) i) (coord (w 0) i + (n / (n + 1)) ^ N)
      fun j => by have := hw j 0 i; rw [mul_one] at this; linarith
    have a2 := le_sum_coord_mul t (fun j => coord (w j) i) (coord (w 0) i - (n / (n + 1)) ^ N)
      fun j => by have := hw 0 j i; rw [mul_one] at this; linarith
    rw [← coord_comb] at a1 a2
    change |coord (comb t w) i - coord (w 0) i| < ε
    rw [abs_lt]
    constructor <;> linarith
  · have h1 : coord (vertices.{u} n a) i ≤ 1 := by
      rw [← sum_coord (vertices n a)]
      exact Finset.single_le_sum (fun j _ => coord_nonneg _ j) (Finset.mem_univ i)
    linarith [coord_nonneg (vertices.{u} n b) i]

end TopCat
