import MathlibExt.OrderedConeCocycle
import MathlibExt.SubdivisionDetection
import QOU.Transcendental.MathlibExt.SingularLebesgue
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.Order.Filter.Germ.Basic
import Mathlib.Analysis.Normed.Module.Convex

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp MathlibExt.OrderedConeCocycle MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains

/-- An affine geometry of dimension `d` on a space `Y`: an embedding (up to separation) of `Y` in an
affine hyperplane `φ = 1` of `ℝᵈ⁺¹`. The Euclidean space `ℝᵈ` and the Klein model of hyperbolic
space are examples; geodesic simplices are the traces of the linear simplices. -/
structure Geom (d : ℕ) (Y : Type*) [TopologicalSpace Y] where
  L : Y → Fin (d + 1) → ℝ
  φ : (Fin (d + 1) → ℝ) →ₗ[ℝ] ℝ
  φ_L : ∀ y, φ (L y) = 1
  ind : IsInducing L

variable {d : ℕ} {Y : Type*} [TopologicalSpace Y] (g : Geom d Y)

/-- The geodesic convex hull of finitely many points. -/
def Geom.hull {ι : Type*} [Fintype ι] (v : ι → Y) : Set Y := {y | g.L y ∈ cone (K := ℝ) (g.L ∘ v)}

/-- The degree at `y` of the geodesic simplex with vertices `v`. -/
def Geom.dg (v : Fin (d + 1) → Y) (y : Y) : ℤ := deg (g.L ∘ v) (g.L y)

/-- A set that contains the hull of each finite family of its points. -/
def Geom.Conv (C : Set Y) : Prop :=
  ∀ (ι : Type) [Fintype ι] (v : ι → Y), (∀ i, v i ∈ C) → g.hull v ⊆ C

theorem Geom.exists_conv (y : Y) {U : Set Y} (hU : U ∈ 𝓝 y) :
    ∃ C, IsOpen C ∧ y ∈ C ∧ C ⊆ U ∧ g.Conv C := by
  rw [g.ind.nhds_eq_comap, mem_comap] at hU
  obtain ⟨T, hT, hTU⟩ := hU
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 hT
  refine ⟨g.L ⁻¹' Metric.ball (g.L y) ε, Metric.isOpen_ball.preimage g.ind.continuous,
    Metric.mem_ball_self hε, (preimage_mono hb).trans hTU, ?_⟩
  rintro ι _ v hv p ⟨r, hr, c, hc, h⟩
  have hsum : r = ∑ i, c i := by
    have := congrArg g.φ h
    simpa [g.φ_L] using this
  have h2 : g.L p = ∑ i, (r⁻¹ * c i) • (g.L ∘ v) i := by
    simp only [MulAction.mul_smul, ← Finset.smul_sum]
    rw [← h, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
  show g.L p ∈ Metric.ball (g.L y) ε
  rw [h2]
  refine (convex_ball _ _).sum_mem (fun i _ => mul_nonneg (inv_nonneg.2 hr.le) (hc i)) ?_
    fun i _ => hv i
  rw [← Finset.mul_sum, ← hsum, inv_mul_cancel₀ hr.ne']

theorem continuous_coord (X : Fin (d + 1) → Fin (d + 1) → ℝ) (i : Fin (d + 1)) :
    Continuous fun y => coord X y i := by
  unfold coord Matrix.vecMul dotProduct
  fun_prop

/-- The degree is locally constant off the hulls of the faces. -/
theorem Geom.dg_eventually_eq (v : Fin (d + 1) → Y) {x : Y}
    (hx : ∀ j : Fin (d + 1), x ∉ g.hull (v ∘ j.succAbove)) : ∀ᶠ y in 𝓝 x, g.dg v y = g.dg v x := by
  unfold Geom.dg
  by_cases hD : (Matrix.of (g.L ∘ v)).det = 0
  · simp [deg_of_det_eq_zero hD]
  have hc : ∀ i, Continuous fun y => (Matrix.of (g.L ∘ v)).det * coord (g.L ∘ v) (g.L y) i :=
    fun i => continuous_const.mul ((continuous_coord _ i).comp g.ind.continuous)
  by_cases hin : g.L x ∈ cone (K := ℝ) (g.L ∘ v)
  · have hpos : ∀ i, 0 < (Matrix.of (g.L ∘ v)).det * coord (g.L ∘ v) (g.L x) i := fun i =>
      lt_of_le_of_ne ((mem_cone_iff hD).1 hin i) fun h =>
        hx i (mem_cone_face hD hin ((mul_eq_zero.1 h.symm).resolve_left hD))
    filter_upwards [eventually_all.2 fun i => (hc i).continuousAt.eventually (lt_mem_nhds (hpos i))]
      with y hy
    rw [deg_of_mem hin, deg_of_mem ((mem_cone_iff hD).2 fun i => (hy i).le)]
  · obtain ⟨i, hi⟩ := not_forall.1 ((mem_cone_iff hD).not.1 hin)
    filter_upwards [(hc i).continuousAt.eventually (gt_mem_nhds (not_le.1 hi))] with y hy
    rw [deg_of_notMem hin, deg_of_notMem ((mem_cone_iff hD).not.2 fun h => hy.not_ge (h i))]

/-- The vertices of a singular simplex. -/
def vts {n : ℕ} (σ : C(Δ n, Y)) : Fin (n + 1) → Y := fun i => σ (vert n i)

theorem vts_act {m n : ℕ} (σ : (singular Y).S n) (w : Fin (m + 1) → Δ n) (i : Fin (m + 1)) :
    vts ((singular Y).act w σ) i = (show C(Δ n, Y) from σ) (w i) :=
  congrArg (show C(Δ n, Y) from σ) (lin_vert_apply w i)

/-- The singular simplices whose image lies in the cone on `d` vectors. -/
def Geom.flat : Sieve (singular Y) where
  P {n} (σ : C(Δ n, Y)) := ∃ W : Fin d → Fin (d + 1) → ℝ, ∀ t, g.L (σ t) ∈ cone (K := ℝ) W
  act_mem w _ h := h.imp fun _ hW t => hW (lin w t)

theorem Geom.dg_flat {σ : (singular Y).S d} (h : g.flat.P σ) : g.dg (vts σ) = 0 := by
  obtain ⟨W, hW⟩ := h
  funext y
  have : (Matrix.of (g.L ∘ vts σ)).det = 0 := det_eq_zero_of_mem_cone fun i => hW (vert d i)
  simp [Geom.dg, deg_of_det_eq_zero this]

/-- The faces of `σ` lie in the hulls of their vertices. (True for a geodesic simplex.) -/
def Geom.FaceStraight {n : ℕ} (σ : C(Δ (n + 1), Y)) : Prop :=
  ∀ (j : Fin (n + 2)) t, σ (lin (fv n j) t) ∈ g.hull (vts σ ∘ j.succAbove)

/-! ### The cocycle -/

variable [MeasurableSpace Y] (ν : Measure Y)

/-- Hyperplane sections are null. -/
def Geom.NullPlanes : Prop := ∀ ψ : Fin (d + 1) → ℝ, ψ ≠ 0 → ν {y | g.L y ⬝ᵥ ψ = 0} = 0

variable {g ν}

/-- **The cocycle identity almost everywhere.** -/
theorem Geom.ae_sum_dg (hν : g.NullPlanes ν) (u : Fin (d + 2) → Y) :
    ∀ᵐ y ∂ν, ∑ j : Fin (d + 2), (-1 : ℤ) ^ (j : ℕ) * g.dg (u ∘ j.succAbove) y = 0 := by
  have h : ∀ᵐ y ∂ν, ∀ i j, i ≠ j → ¬ Special (g.L ∘ u) i j (g.L y) := by
    rw [ae_all_iff]; intro i; rw [ae_all_iff]; intro j
    by_cases hij : i = j
    · exact Eventually.of_forall fun _ h => absurd hij h
    · obtain ⟨ψ, hψ, hk⟩ := exists_kill_special (g.L ∘ u) hij
      filter_upwards [compl_mem_ae_iff.2 (hν ψ hψ)] with y hy _ hs using hy (hk _ hs)
  filter_upwards [h] with y hy
  exact sum_deg_faces (g.L ∘ u) g.φ (fun k => by simp [g.φ_L]) hy

section germ

variable (g) {k : Type*} [CommRing k] {N : Type*} [AddCommGroup N] [Module k N] (n₀ : N)
  (l : Filter Y)

/-- The degree of a chain, as a germ of functions along the filter `l`. -/
def Geom.degGerm : SC (singular Y) k d →ₗ[k] Germ l N :=
  linearCombination k fun σ => ((fun y => g.dg (vts σ) y • n₀ : Y → N) : Germ l N)

omit [MeasurableSpace Y] in
theorem Geom.degGerm_single (σ : (singular Y).S d) :
    g.degGerm (k := k) n₀ l (single σ 1) = ((fun y => g.dg (vts σ) y • n₀ : Y → N) : Germ l N) := by
  simp [Geom.degGerm]

variable {g l}

theorem Geom.degGerm_sbd (hν : g.NullPlanes ν) (hl : l ≤ ae ν) (y : SC (singular Y) k (d + 1)) :
    g.degGerm (k := k) n₀ l (sbd d y) = 0 := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, add_zero]
  | single τ c =>
    rw [← smul_single_one, map_smul, map_smul, sbd_single, map_sum]
    simp only [map_smul, Geom.degGerm_single]
    have h : (∑ i : Fin (d + 2), ((-1 : k) ^ (i : ℕ)) •
        ((fun y => g.dg (vts ((singular Y).act (fv d i) τ)) y • n₀ : Y → N) : Germ l N)) =
        ((fun y => (∑ j : Fin (d + 2), (-1 : ℤ) ^ (j : ℕ) * g.dg (vts τ ∘ j.succAbove) y) • n₀ :
          Y → N) : Germ l N) := by
      have e : ∀ F : Fin (d + 2) → Y → N, (∑ i, ((F i : Y → N) : Germ l N)) =
          ((∑ i, F i : Y → N) : Germ l N) := fun F =>
        (map_sum (Germ.coeAddHom l) F Finset.univ).symm
      refine (e fun i => ((-1 : k) ^ (i : ℕ)) • fun y =>
        g.dg (vts ((singular Y).act (fv d i) τ)) y • n₀).trans (congrArg _ (funext fun y => ?_))
      rw [Finset.sum_apply, Finset.sum_smul]
      refine Finset.sum_congr rfl fun i _ => ?_
      have hv : vts ((singular Y).act (fv d i) τ) = vts τ ∘ i.succAbove :=
        funext fun a => vts_act τ (fv d i) a
      rw [Pi.smul_apply, hv, MulAction.mul_smul]
      rcases neg_one_pow_eq_or k (i : ℕ) with h | h <;>
        rcases Nat.even_or_odd (i : ℕ) with h' | h' <;>
        simp [h'.neg_one_pow]
    have h0 : (fun y => (∑ j : Fin (d + 2), (-1 : ℤ) ^ (j : ℕ) * g.dg (vts τ ∘ j.succAbove) y) • n₀)
        =ᶠ[l] fun _ => (0 : N) := by
      filter_upwards [hl (Geom.ae_sum_dg hν (vts τ))] with y hy
      rw [hy, zero_smul]
    rw [h, Germ.coe_eq.2 h0]
    exact smul_zero c

omit [MeasurableSpace Y] in
theorem Geom.degGerm_flat {σ : (singular Y).S d} (h : g.flat.P σ) :
    g.degGerm (k := k) n₀ l (single σ 1) = 0 := by
  rw [Geom.degGerm_single, g.dg_flat h]
  simp only [Pi.zero_apply, zero_smul]; rfl

end germ

/-! ### Small simplices away from a point -/

/-- The Lebesgue condition for a simplex whose image is covered. -/
theorem exists_leb_of_range {X : Type*} [TopologicalSpace X] {ι : Type*} {U : ι → Set X} {n : ℕ}
    (σ : C(Δ n, X)) (hU : ∀ t, ∃ α, U α ∈ 𝓝 (σ t)) : ∃ r, Leb (inSets U) σ r := by
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric (isCompact_univ_toTopObj n)
    (c := fun α => σ ⁻¹' interior (U α)) (fun α => isOpen_interior.preimage σ.continuous)
    (fun x _ => by
      obtain ⟨α, hα⟩ := hU x
      exact mem_iUnion.2 ⟨α, mem_interior_iff_mem_nhds.2 hα⟩)
  obtain ⟨r, hr⟩ := exists_pow_lt_of_lt_one hδ (q_lt_one n)
  refine ⟨r, fun a v hv => ?_⟩
  obtain ⟨α, hα⟩ := hball (v 0) (mem_univ _)
  refine ⟨α, ?_⟩
  rintro _ ⟨t, rfl⟩
  have : lin v t ∈ Metric.ball (v 0) δ :=
    Metric.mem_ball.2 ((dist_lin_le v t).trans_lt (hv.trans_lt hr))
  exact interior_subset (hα this)

/-- The sets away from `x`: convex, with complement a neighbourhood of `x`. -/
def Geom.away {d : ℕ} {Y : Type*} [TopologicalSpace Y] (g : Geom d Y) (x : Y) :
    Sieve (singular Y) :=
  inSets fun C : {C : Set Y // g.Conv C ∧ Cᶜ ∈ 𝓝 x} => C.1

end MathlibExt.StraightDegree
