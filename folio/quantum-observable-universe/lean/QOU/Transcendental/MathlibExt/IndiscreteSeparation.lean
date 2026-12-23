import QOU.Transcendental.MathlibExt.RealizationNormalForm

/-!
# A free map moves small sets of the realization of an indiscrete simplicial set off themselves

`SSet.indiscrete D` has the `(n + 1)`-tuples in `D` as its `n`-simplices. A point of its realization
is a step function from the unit interval to `D`: the tuple gives the values, and the barycentric
coordinates give the lengths of the steps. For a fixed step function `p`, the measure of the set on
which `q` agrees with `p` is a continuous function of `q`. If `σ : D → D` has no fixed point, then `q`
and `σ ∘ q` agree nowhere, so they cannot both agree with `p` on more than half of the interval.

* `SSet.continuous_iff`: a function on a realization is continuous if it is so on each simplex.
* `SSet.exists_isOpen_disjoint`: every point of the realization of `indiscrete D` has a neighbourhood
  `U` such that every map `σ` without fixed points moves `U` off itself.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

/-- A function on the realization is continuous if and only if it is so on each simplex. -/
theorem continuous_iff {Z : Type*} [TopologicalSpace Z] (f : toTop.obj K → Z) :
    Continuous f ↔ ∀ n (x : K _⦋n⦌), Continuous fun t => f (pointOf x t) := by
  constructor
  · exact fun h n x => h.comp (charMap x).hom.continuous
  · exact fun h => continuous_def.mpr fun U hU =>
      (isOpen_iff _).mpr fun n x => hU.preimage (h n x)

section Sums

/-- The start of the step `i`. -/
def stepStart (a : Fin (n + 1) → ℝ) (i : Fin (n + 1)) : ℝ := ∑ j ∈ Finset.Iio i, a j

/-- The end of the step `i`. -/
def stepEnd (a : Fin (n + 1) → ℝ) (i : Fin (n + 1)) : ℝ := ∑ j ∈ Finset.Iic i, a j

theorem stepEnd_eq (a : Fin (n + 1) → ℝ) (i : Fin (n + 1)) : stepEnd a i = stepStart a i + a i := by
  rw [stepEnd, stepStart, ← Finset.Iio_insert, Finset.sum_insert (by simp), add_comm]

/-- The increments of a function over the steps of a lower set add up. -/
theorem sum_increment (a : Fin (n + 1) → ℝ) (G : ℝ → ℝ) (S : Finset (Fin (n + 1)))
    (hS : IsLowerSet (S : Set (Fin (n + 1)))) :
    ∑ j ∈ S, (G (stepEnd a j) - G (stepStart a j)) = G (∑ j ∈ S, a j) - G 0 := by
  induction S using Finset.induction_on_max with
  | h0 => simp
  | step i S hi ih =>
    have hSi : S = Finset.Iio i := by
      ext j
      refine ⟨fun h => Finset.mem_Iio.mpr (hi j h), fun h => ?_⟩
      have := hS (Finset.mem_Iio.mp h).le (Finset.mem_coe.mpr (Finset.mem_insert_self i S))
      exact (Finset.mem_insert.mp (Finset.mem_coe.mp this)).resolve_left (Finset.mem_Iio.mp h).ne
    have hn : i ∉ S := fun h => lt_irrefl _ (hi i h)
    have e : ∑ j ∈ S, a j = stepStart a i := by rw [hSi, stepStart]
    rw [Finset.sum_insert hn, Finset.sum_insert hn, ih (hSi ▸ by
      intro x y h hx; simp only [Finset.coe_Iio, Set.mem_Iio] at hx ⊢; exact h.trans_lt hx), e,
      stepEnd_eq, add_comm (a i)]
    ring

theorem sum_increment_univ (a : Fin (n + 1) → ℝ) (G : ℝ → ℝ) :
    ∑ j, (G (stepEnd a j) - G (stepStart a j)) = G (∑ j, a j) - G 0 :=
  sum_increment a G Finset.univ (by simp [isLowerSet_univ])

end Sums

variable {D : Type u}

/-- The sum, over the steps, of the increment of the function given by the value on the step. -/
def stepSum (W : D → ℝ → ℝ) (v : Fin (n + 1) → D) (a : Fin (n + 1) → ℝ) : ℝ :=
  ∑ i, (W (v i) (stepEnd a i) - W (v i) (stepStart a i))

/-- The coordinates of a point of the simplex. -/
def coords (t : simplex.{u} n) (i : Fin (n + 1)) : ℝ := t.down.1 i

theorem coords_nonneg (t : simplex.{u} n) (i : Fin (n + 1)) : 0 ≤ coords t i := (t.down.1 i).2

theorem sum_coords (t : simplex.{u} n) : ∑ i, coords t i = 1 := by
  have h : ∑ i : Fin (n + 1), t.down.1 i = 1 := t.down.2
  have := congrArg NNReal.toReal h
  rwa [NNReal.coe_sum] at this

theorem continuous_coords (i : Fin (n + 1)) : Continuous fun t : simplex.{u} n => coords t i :=
  NNReal.continuous_coe.comp ((continuous_apply i).comp
    (continuous_subtype_val.comp continuous_uliftDown))

theorem coords_push (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m) (i : Fin (n + 1)) :
    coords (push θ t) i =
      ∑ j ∈ Finset.univ.filter (fun j : Fin (m + 1) => θ.toOrderHom j = i), coords t j :=
  (congrArg NNReal.toReal (push_apply θ t i)).trans (NNReal.coe_sum _ _)

theorem sum_coords_push (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m) (S : Finset (Fin (n + 1))) :
    ∑ i ∈ S, coords (push θ t) i =
      ∑ j ∈ Finset.univ.filter (fun j : Fin (m + 1) => θ.toOrderHom j ∈ S), coords t j := by
  simp only [coords_push]
  refine Eq.trans ?_ (Finset.sum_fiberwise_of_maps_to (t := S) (g := fun j => θ.toOrderHom j)
    (fun j hj => (Finset.mem_filter.mp hj).2) _)
  refine Finset.sum_congr rfl fun i hi => Finset.sum_congr ?_ fun _ _ => rfl
  ext j
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h => ⟨h ▸ hi, h⟩, fun h => h.2⟩

theorem stepSum_push (W : D → ℝ → ℝ) (θ : ⦋m⦌ ⟶ ⦋n⦌) (v : Fin (n + 1) → D) (t : simplex.{u} m) :
    stepSum W (v ∘ θ.toOrderHom) (coords t) = stepSum W v (coords (push θ t)) := by
  have low (S : Finset (Fin (n + 1))) (hS : IsLowerSet (S : Set (Fin (n + 1)))) : IsLowerSet
      ((Finset.univ.filter fun j : Fin (m + 1) => θ.toOrderHom j ∈ S : Finset (Fin (m + 1))) :
        Set (Fin (m + 1))) := by
    intro x y h hx
    have hx' := (Finset.mem_filter.mp (Finset.mem_coe.mp hx)).2
    exact Finset.mem_coe.mpr (Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, hS (θ.toOrderHom.monotone h) hx'⟩)
  unfold stepSum
  rw [← Finset.sum_fiberwise Finset.univ (fun j => θ.toOrderHom j)]
  refine Finset.sum_congr rfl fun i _ => ?_
  let G := W (v i)
  have e : ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j = i),
      (W ((v ∘ θ.toOrderHom) j) (stepEnd (coords t) j) -
        W ((v ∘ θ.toOrderHom) j) (stepStart (coords t) j)) =
      ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j = i),
        (G (stepEnd (coords t) j) - G (stepStart (coords t) j)) :=
    Finset.sum_congr rfl fun j hj => by
      have h : θ.toOrderHom j = i := (Finset.mem_filter.mp hj).2
      rw [Function.comp_apply, h]
  have a := sum_increment (coords t) G _ (low (Finset.Iic i) (by simpa using isLowerSet_Iic i))
  have b := sum_increment (coords t) G _ (low (Finset.Iio i) (by simpa using isLowerSet_Iio i))
  rw [← sum_coords_push] at a b
  have c : ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j ∈ Finset.Iic i),
      (G (stepEnd (coords t) j) - G (stepStart (coords t) j)) =
      ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j ∈ Finset.Iio i),
        (G (stepEnd (coords t) j) - G (stepStart (coords t) j)) +
      ∑ j ∈ Finset.univ.filter (fun j => θ.toOrderHom j = i),
        (G (stepEnd (coords t) j) - G (stepStart (coords t) j)) := by
    rw [← Finset.sum_union (Finset.disjoint_filter.mpr fun j _ h h' =>
      (Finset.mem_Iio.mp h).ne h')]
    refine Finset.sum_congr ?_ fun _ _ => rfl
    ext j
    simp [le_iff_lt_or_eq]
  rw [e]
  have aux {x y z w : ℝ} (h : x - z = y - z + w) : w = x - y := by linarith
  exact aux (a.symm.trans (c.trans (congrArg (· + _) b)))

/-- `stepSum`, as a function on the realization. -/
noncomputable def stepFun (W : D → ℝ → ℝ) (p : toTop.obj (indiscrete D)) : ℝ :=
  (descFun (S := ULift.{u} ℝ) (fun _ v t => ⟨stepSum W v (coords t)⟩)
    (fun _ _ θ v t => congrArg ULift.up (stepSum_push W θ v t)) p).down

theorem stepFun_pointOf (W : D → ℝ → ℝ) (v : indiscrete D _⦋n⦌) (t : simplex.{u} n) :
    stepFun W (pointOf v t) = stepSum W v (coords t) :=
  congrArg ULift.down (descFun_pointOf _ _ v t)

theorem continuous_stepFun (W : D → ℝ → ℝ) (hW : ∀ d, Continuous (W d)) :
    Continuous (stepFun W) := by
  rw [continuous_iff]
  intro n v
  simp only [stepFun_pointOf]
  refine continuous_finset_sum _ fun i _ => ((hW _).comp ?_).sub ((hW _).comp ?_)
  · exact continuous_finset_sum _ fun j _ => continuous_coords j
  · exact continuous_finset_sum _ fun j _ => continuous_coords j

/-! ### The measure of the agreement with a fixed step function -/

/-- The measure of the part of `[0, r]` on which the step function `(w, b)` has the value `d`. -/
noncomputable def level (w : Fin (m + 1) → D) (b : Fin (m + 1) → ℝ) (d : D) (r : ℝ) : ℝ :=
  ∑ j, Set.indicator {j | w j = d} (fun j => min r (stepEnd b j) - min r (stepStart b j)) j

theorem continuous_level (w : Fin (m + 1) → D) (b : Fin (m + 1) → ℝ) (d : D) :
    Continuous (level w b d) := by
  refine continuous_finset_sum _ fun j _ => ?_
  by_cases h : w j = d
  · simp only [Set.indicator_of_mem (show j ∈ {j | w j = d} from h)]
    fun_prop
  · simp only [Set.indicator_of_notMem (show j ∉ {j | w j = d} from h)]
    exact continuous_const

theorem overlap_nonneg {r r' a b : ℝ} (h : r ≤ r') (h' : a ≤ b) :
    0 ≤ (min r' b - min r' a) - (min r b - min r a) := by
  rcases le_total r a with h1 | h1 <;> rcases le_total r b with h2 | h2 <;>
    rcases le_total r' a with h3 | h3 <;> rcases le_total r' b with h4 | h4 <;>
    simp only [min_eq_left, min_eq_right, h1, h2, h3, h4] <;> linarith

variable {w : Fin (m + 1) → D} {b : Fin (m + 1) → ℝ}

theorem step_le (hb : ∀ j, 0 ≤ b j) (j : Fin (m + 1)) : stepStart b j ≤ stepEnd b j := by
  rw [stepEnd_eq]; linarith [hb j]

theorem level_sub (d : D) (r r' : ℝ) : level w b d r' - level w b d r =
    ∑ j, Set.indicator {j | w j = d} (fun j => (min r' (stepEnd b j) - min r' (stepStart b j)) -
      (min r (stepEnd b j) - min r (stepStart b j))) j := by
  rw [level, level, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  exact (congrFun (Set.indicator_sub _ _ _) j).symm

/-- Two different values are taken on disjoint sets. -/
theorem level_add_le (hb : ∀ j, 0 ≤ b j) {d d' : D} (hd : d ≠ d') {r r' : ℝ} (h₀ : 0 ≤ r)
    (h : r ≤ r') :
    (level w b d r' - level w b d r) + (level w b d' r' - level w b d' r) ≤ r' - r := by
  rw [level_sub, level_sub, ← Finset.sum_add_distrib]
  have e : ∑ j, ((min r' (stepEnd b j) - min r' (stepStart b j)) -
      (min r (stepEnd b j) - min r (stepStart b j))) ≤ r' - r := by
    rw [Finset.sum_sub_distrib, sum_increment_univ b (min r'), sum_increment_univ b (min r),
      min_eq_right (h₀.trans h), min_eq_right h₀]
    rcases le_total r (∑ j, b j) with h1 | h1 <;> rcases le_total r' (∑ j, b j) with h2 | h2 <;>
      simp only [min_eq_left, min_eq_right, h1, h2] <;> linarith
  refine (Finset.sum_le_sum fun j _ => ?_).trans e
  have hj := overlap_nonneg h (step_le hb j)
  by_cases h1 : w j = d
  · rw [Set.indicator_of_mem (show j ∈ {j | w j = d} from h1),
      Set.indicator_of_notMem (show j ∉ {j | w j = d'} from fun h2 => hd (h1.symm.trans h2)),
      add_zero]
  · rw [Set.indicator_of_notMem (show j ∉ {j | w j = d} from h1), zero_add]
    by_cases h2 : w j = d'
    · rw [Set.indicator_of_mem (show j ∈ {j | w j = d'} from h2)]
    · rw [Set.indicator_of_notMem (show j ∉ {j | w j = d'} from h2)]; exact hj

/-- A step function agrees with itself on the whole interval. -/
theorem le_level (hb : ∀ j, 0 ≤ b j) (i : Fin (m + 1)) :
    b i ≤ level w b (w i) (stepEnd b i) - level w b (w i) (stepStart b i) := by
  have h := step_le hb i
  rw [level_sub]
  refine le_trans ?_ (Finset.single_le_sum (fun j _ => ?_) (Finset.mem_univ i))
  swap
  · by_cases h2 : w j = w i
    · rw [Set.indicator_of_mem (show j ∈ {j | w j = w i} from h2)]
      exact overlap_nonneg h (step_le hb j)
    · rw [Set.indicator_of_notMem (show j ∉ {j | w j = w i} from h2)]
  rw [Set.indicator_of_mem (show i ∈ {j | w j = w i} from rfl), min_self, min_self,
    min_eq_right h, min_eq_left h]
  linarith [stepEnd_eq b i]

/-- Every point of the realization of `indiscrete D` has a neighbourhood `U` such that every map
without fixed points moves `U` off itself. -/
theorem exists_isOpen_disjoint (p : toTop.obj (indiscrete D)) :
    ∃ U : Set (toTop.obj (indiscrete D)), IsOpen U ∧ p ∈ U ∧
      ∀ σ : D → D, (∀ d, σ d ≠ d) → ∀ q ∈ U, toTop.map (indiscrete.map σ) q ∉ U := by
  obtain ⟨m, w, s, rfl⟩ := exists_pointOf p
  let F := stepFun (level w (coords s))
  refine ⟨{q | 1 / 2 < F q}, isOpen_lt continuous_const
    (continuous_stepFun _ (continuous_level w _)), ?_, fun σ hσ q hq hq' => ?_⟩
  · have : (1 : ℝ) ≤ F (pointOf w s) := by
      rw [show F (pointOf w s) = _ from stepFun_pointOf _ w s, ← sum_coords s]
      exact Finset.sum_le_sum fun i _ => le_level (coords_nonneg s) i
    exact lt_of_lt_of_le (by norm_num) this
  · obtain ⟨n, v, t, rfl⟩ := exists_pointOf q
    rw [toTop_map_pointOf] at hq'
    have h1 : 1 / 2 < stepSum (level w (coords s)) v (coords t) := by
      rw [← stepFun_pointOf]; exact hq
    have h2 : 1 / 2 < stepSum (level w (coords s)) (σ ∘ v) (coords t) := by
      rw [← stepFun_pointOf]; exact hq'
    have h3 : stepSum (level w (coords s)) v (coords t) +
        stepSum (level w (coords s)) (σ ∘ v) (coords t) ≤ 1 := by
      rw [stepSum, stepSum, ← Finset.sum_add_distrib, ← sum_coords t]
      refine Finset.sum_le_sum fun i _ => ?_
      refine (level_add_le (coords_nonneg s) (hσ (v i)).symm
        (Finset.sum_nonneg fun j _ => coords_nonneg t j) (step_le (coords_nonneg t) i)).trans ?_
      exact (sub_eq_of_eq_add' (stepEnd_eq (coords t) i)).le
    linarith

end SSet
