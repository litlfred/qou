import QOU.Transcendental.MathlibExt.CompactSurface.PointMap
import QOU.Transcendental.MathlibExt.CompactSurface.Differential
import QOU.MathlibExt.RiemannHurwitz.QuarticPoints

/-!
# Homogeneous coordinates as local holomorphic lifts

For functions `z₀, …, zₙ`, not all zero, on a compact Riemann surface, `lift z x₀` is the map
`y ↦ (zᵢ / zⱼ)(y)`, where `zⱼ` has the smallest order at `x₀`. It is holomorphic near `x₀`, and
`lift z x₀ y` and `lift z y y` differ by a factor.

Archimedean step: T3 lift_change
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- `F` has the value `c` at `x`. -/
def Val (x : X) (F : Mero X) (c : ℂ) : Prop := Near (ord x) 1 (F - algebraMap ℂ _ c)

theorem Val.unique {x : X} {F : Mero X} {c d : ℂ} (h : Val x F c) (h' : Val x F d) : c = d :=
  Near.value_unique (ord_mem x).1 (ord_mem x).2.2 h h'

theorem Val.mul {x : X} {F G : Mero X} {c d : ℂ} (h : Val x F c) (h' : Val x G d) :
    Val x (F * G) (c * d) :=
  KleinFourQuartic.value_mul (ord_mem x).1 (ord_mem x).2.2 h h'

theorem Val.add {x : X} {F G : Mero X} {c d : ℂ} (h : Val x F c) (h' : Val x G d) :
    Val x (F + G) (c + d) :=
  KleinFourQuartic.value_add (ord_mem x).1 (ord_mem x).2.2 h h'

theorem Val.const (x : X) (c : ℂ) : Val x (algebraMap ℂ _ c) c := .inl (sub_self _)

theorem val_regular {F : Mero X} {x : X} (h : 0 ≤ ord x F) : Val x F (regular F x) :=
  near_regular h

theorem Val.sum {ι : Type*} (s : Finset ι) {x : X} {F : ι → Mero X} {c : ι → ℂ}
    (h : ∀ i, Val x (F i) (c i)) : Val x (∑ i ∈ s, F i) (∑ i ∈ s, c i) := by
  induction s using Finset.cons_induction with
  | empty => rw [Finset.sum_empty, Finset.sum_empty, ← map_zero (algebraMap ℂ (Mero X))]
             exact Val.const x 0
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons]; exact (h a).add ih

/-- The condition `0 ≤ ord F` is open. -/
theorem eventually_ord_nonneg {F : Mero X} {x : X} (h : 0 ≤ ord x F) :
    ∀ᶠ y in 𝓝 x, 0 ≤ ord y F := by
  by_cases h0 : F = 0
  · exact Eventually.of_forall fun y => by rw [h0, ord_zero]
  filter_upwards [eventually_nhdsWithin_iff.1 (eventually_ord_eq_zero h0 x)] with y hy
  by_cases hyx : y = x
  · rw [hyx]; exact h
  · exact (hy hyx).ge

/-- The derivative at a simple zero of `F - F x` is not zero. -/
theorem deriv_regular_ne_zero {F : Mero X} {x : X} (hF : F ≠ 0) (h : ord x F = 1) :
    deriv (fun w => regular F ((chartAt ℂ x).symm w)) (chartAt ℂ x x) ≠ 0 := by
  set g : ℂ → ℂ := fun w => regular F ((chartAt ℂ x).symm w) with hg
  have hga : AnalyticAt ℂ g (chartAt ℂ x x) := (regular_spec F (mk_rep F) x).2 (by omega)
  have ho : meromorphicOrderAt g (chartAt ℂ x x) = (1 : ℤ) := by
    refine Eq.trans (ordAt_congr (regular_spec F (mk_rep F) x).1) ?_
    rw [ordAt_eq_of_mk (mk_rep F) hF x, h]
  have h1 := order_deriv hga.meromorphicAt one_ne_zero ho
  obtain ⟨c, hc0, hc⟩ := (tendsto_ne_zero_iff_meromorphicOrderAt_eq_zero
    hga.deriv.meromorphicAt).2 (by rw [h1]; rfl)
  rw [tendsto_nhds_unique (hga.deriv.continuousAt.tendsto.mono_left
    (nhdsWithin_le_nhds (s := {chartAt ℂ x x}ᶜ))) hc]
  exact hc0

variable {n : ℕ}

/-- `zⱼ` has the smallest order at `x`. -/
def IsMin (z : Fin (n + 1) → Mero X) (x : X) (j : Fin (n + 1)) : Prop :=
  z j ≠ 0 ∧ ∀ i, z i ≠ 0 → ord x (z j) ≤ ord x (z i)

theorem exists_isMin {z : Fin (n + 1) → Mero X} (hz : z ≠ 0) (x : X) : ∃ j, IsMin z x j := by
  obtain ⟨i₀, hi₀⟩ := Function.ne_iff.1 hz
  obtain ⟨j, hj, h⟩ := Set.exists_min_image {i | z i ≠ 0} (fun i => ord x (z i))
    (Set.toFinite _) ⟨i₀, hi₀⟩
  exact ⟨j, hj, h⟩

theorem ord_div (x : X) {F G : Mero X} (hF : F ≠ 0) (hG : G ≠ 0) :
    ord x (F / G) = ord x F - ord x G := by
  rw [div_eq_mul_inv, (ord_mem x).1.mul _ _ hF (inv_ne_zero hG), (ord_mem x).1.inv hG]; ring

theorem IsMin.nonneg {z : Fin (n + 1) → Mero X} {x : X} {j : Fin (n + 1)} (h : IsMin z x j)
    (i : Fin (n + 1)) : 0 ≤ ord x (z i / z j) := by
  by_cases h0 : z i = 0
  · rw [h0, zero_div, ord_zero]
  · rw [ord_div x h0 h.1]; exact sub_nonneg.2 (h.2 i h0)

/-- The lift, with a choice `j` of the smallest coordinate at every point. -/
noncomputable def lift (z : Fin (n + 1) → Mero X) (j : X → Fin (n + 1)) (x₀ y : X) :
    Fin (n + 1) → ℂ := fun i => regular (z i / z (j x₀)) y

variable {z : Fin (n + 1) → Mero X} {j : X → Fin (n + 1)} (hj : ∀ x, IsMin z x (j x))
include hj

theorem val_lift (x : X) (i : Fin (n + 1)) : Val x (z i / z (j x)) (lift z j x x i) :=
  val_regular ((hj x).nonneg i)

theorem lift_self (x : X) : lift z j x x (j x) = 1 := by
  refine (val_lift hj x (j x)).unique ?_
  have := Val.const x 1
  rwa [map_one, ← div_self (hj x).1] at this

theorem lift_ne_zero (x : X) : lift z j x x ≠ 0 := fun h => by
  have := lift_self hj x
  rw [h] at this
  exact zero_ne_one this

/-- A combination of the coordinates. -/
theorem val_comb (x : X) (a : Fin (n + 1) → ℂ) :
    Val x ((∑ i, a i • z i) / z (j x)) (∑ i, a i * lift z j x x i) := by
  have h : (∑ i, a i • z i) / z (j x) = ∑ i, algebraMap ℂ _ (a i) * (z i / z (j x)) := by
    rw [Finset.sum_div]
    exact Finset.sum_congr rfl fun i _ => by rw [Algebra.smul_def, mul_div_assoc]
  rw [h]
  exact Val.sum _ fun i => (Val.const x (a i)).mul (val_lift hj x i)

/-- **The lifts at different points agree up to a factor.** -/
theorem lift_change (x₀ : X) : ∀ᶠ x in 𝓝 x₀, (∀ i, 0 ≤ ord x (z i / z (j x₀))) ∧
    ∃ c : ℂ, c ≠ 0 ∧ lift z j x₀ x = c • lift z j x x := by
  have h1 : ∀ᶠ x in 𝓝 x₀, ∀ i, 0 ≤ ord x (z i / z (j x₀)) :=
    eventually_all.2 fun i => eventually_ord_nonneg ((hj x₀).nonneg i)
  filter_upwards [h1] with x hx
  have h2 : ∀ i, lift z j x₀ x i = lift z j x₀ x (j x) * lift z j x x i := fun i => by
    have h3 := (val_regular (hx (j x))).mul (val_lift hj x i)
    rw [mul_comm, div_mul_div_cancel₀ (hj x).1] at h3
    exact (val_regular (hx i)).unique h3
  refine ⟨hx, lift z j x₀ x (j x), fun h0 => ?_, funext h2⟩
  have h3 := h2 (j x₀)
  rw [h0, zero_mul] at h3
  have h4 : lift z j x₀ x (j x₀) = 1 := by
    refine (val_regular (hx (j x₀))).unique ?_
    have := Val.const x 1
    rwa [map_one, ← div_self (hj x₀).1] at this
  exact one_ne_zero (h4.symm.trans h3)

end CompactSurface
