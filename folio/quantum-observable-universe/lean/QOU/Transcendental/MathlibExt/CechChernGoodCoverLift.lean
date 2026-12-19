/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CechChernClassH2
import MathlibExt.CechH2ColimitAndBundleClassification
import QOU.Transcendental.MathlibExt.CechLocalLog
import QOU.Core.CutLimit
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.MetricSpace.Basic

/-!
# Good-Cover Real Lifts (`IsRealLift`) and Principal $U(1)$-Bundle Chern Classification

Completes open items **4(a)** and **4(c)** ($G = U(1)$ specialization) of bean `qou-bvxd`
(parent `qou-533l`) with `0 sorry` and `0` custom axioms. Lives inside `QOU/Transcendental/`
because it uses `Circle.exp`, `Complex.arg`, and `Real.pi` (per the strangler-boundary gate
`scripts/transcendental-boundary-audit.py`):

1. **§1 — Item 4(a): Homotopy Lifting via Slit-Plane `arg` / `CechLocalLog` & Good-Cover `IsRealLift`:**
   - Proves **`exists_continuous_realLift_of_homotopic_const`**: on **any** topological space `Y`
     (with no compactness, metrizability, or paracompactness hypotheses on `Y`, and without
     Mathlib's unproved `IsCoveringMap Circle.exp` TODO), every continuous map `f : C(Y, Circle)`
     homotopic to a constant map admits a global continuous real angle lift `F : C(Y, ℝ)` with
     `Circle.exp (F y) = f y` for all `y : Y`.
     *Proof:* Tube-lemma compactness of `unitInterval = [0, 1]` yields around each `y₀ ∈ Y` an
     open neighborhood `W ∋ y₀` and step count `N ≥ 1` on which telescoping step ratios avoid
     `-1 = Circle.exp π` (`Circle.mem_slitPlane_of_ne`), giving local homotopy lifts via
     `Complex.arg` that agree on overlaps by `intermediate_value_Icc` uniqueness (`unique_unitInterval_exp_lift`).
   - Deduces **`exists_continuous_realLift_of_contractible`** (`[ContractibleSpace Y]`) and
     **`exists_continuous_realLift_of_nonempty_contractible`** (`Nonempty Y → ContractibleSpace Y`,
     handling empty overlaps vacuously).
   - Defines `HasNullHomotopicOverlaps U`, `IsGoodOverlapCover U`, and `IsGoodCover U`, proving
     **`exists_isRealLift_of_nullHomotopicOverlaps`** and **`exists_isRealLift_of_goodOverlapCover`**:
     every `U(1)`-cocycle `γ` on a good cover `U` constructively inhabits `IsRealLift γ ξ` on `U`
     itself (discharging the `IsRealLift` hypothesis of `CechChernClass.chernClass` without
     refining `U`!).

2. **§2 — Item 4(c) ($G = U(1)$): Connecting Principal $U(1)$-Transition Cocycles to `CechChernClass` & `CechH2 U ℤ`:**
   - Identifies `contGrpPresheaf X G = Cech.contPresheaf X G` definitionally and proves the exact
     bridge `contMultIntEquivLocConst` between `C(T, Multiplicative ℤ)` and
     `LocConstMap T ℤ`, inducing the group isomorphism
     `cechGerbeH2IntEquivCechH2 : CechGerbe.H2 U (contPresheaf X (Multiplicative ℤ)) ≃ (CechH2 U ℤ)`.
   - On any `IsGoodCover U`, constructs the unconditional connecting homomorphism
     `principalCircleChernCechH2Hom : Additive (CechH1 U Circle) →+ CechH2 U ℤ` (and its
     composition `principalCircleChernColimHom` into `CechH2Colim X ℤ`), proves agreement with
     `CechChernClass.chernClass` / `CechChernClassH2.chernH2`, and proves **exactness**:
     `principalCircleChernCechH2Hom [c] = 0` iff `c` lifts to a real `TransitionCocycle U (Multiplicative ℝ)`.

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou items 2-3 (bean qou-bvxd)
-/

set_option autoImplicit false

namespace CechChernGoodCoverLift

open CategoryTheory Opposite TopologicalSpace Complex Filter Topology
open _root_.CentralExtension
open CentralExtension.Cech
open CentralExtension.CechGerbe
open _root_.MathlibExt.CechH2ColimitAndBundleClassification

/-! ## §1. Null-Homotopic & Good-Cover Continuous Real Lifts (`IsRealLift`) -/

section HomotopyLift

/-- `Circle.exp π ≠ 1` (`-1 ≠ 1` on the unit circle). -/
theorem circle_exp_pi_ne_one : _root_.Circle.exp Real.pi ≠ 1 := by
  intro h
  have hc : ((_root_.Circle.exp Real.pi : _root_.Circle) : ℂ) = ((1 : _root_.Circle) : ℂ) :=
    congrArg Subtype.val h
  rw [_root_.Circle.coe_exp, Complex.exp_pi_mul_I] at hc
  norm_num [(_root_.Circle.coe_one)] at hc

/-- Two continuous lifts `[0, 1] → ℝ` of the same `Circle`-valued path with equal initial value at
`0` coincide on all of `[0, 1]`. -/
theorem unique_unitInterval_exp_lift (α β : unitInterval → ℝ)
    (hα : Continuous α) (hβ : Continuous β) (h0 : α 0 = β 0)
    (hexp : ∀ s : unitInterval, _root_.Circle.exp (α s) = _root_.Circle.exp (β s)) :
    ∀ s : unitInterval, α s = β s := by
  let clamp : C(ℝ, unitInterval) :=
    ⟨fun t => ⟨max 0 (min 1 t), ⟨le_max_left 0 _, max_le zero_le_one (min_le_left 1 t)⟩⟩,
      (continuous_const.max (continuous_const.min continuous_id)).subtype_mk _⟩
  let g : ℝ → ℝ := fun t => α (clamp t) - β (clamp t)
  have hg_cont : Continuous g := (hα.comp clamp.continuous).sub (hβ.comp clamp.continuous)
  have hg0 : g 0 = 0 := by
    have hc0 : clamp 0 = (0 : unitInterval) := by
      ext; simp [clamp]
    dsimp only [g]
    rw [hc0, h0, sub_self]
  have hg_exp : ∀ t : ℝ, _root_.Circle.exp (g t) = 1 := fun t => by
    dsimp only [g]
    rw [sub_eq_add_neg, _root_.Circle.exp_add, _root_.Circle.exp_neg, hexp (clamp t),
      mul_inv_cancel]
  intro s
  have hcs : clamp s.1 = s := by
    ext
    exact (max_eq_right (le_min zero_le_one s.2.1)).trans (min_eq_right s.2.2)
  suffices hgs : g s.1 = 0 by
    dsimp only [g] at hgs
    rw [hcs] at hgs
    exact sub_eq_zero.mp hgs
  obtain ⟨m, hm⟩ := _root_.Circle.exp_eq_one.mp (hg_exp s.1)
  by_contra hne
  have hm0 : m ≠ 0 := by
    rintro rfl
    simp at hm
    exact hne hm
  rcases lt_or_gt_of_ne hm0 with hlt | hgt
  · have hm_le : (m : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hlt
    have hgs_le : g s.1 ≤ -Real.pi := by
      have h2pi_pos : 0 ≤ 2 * Real.pi := by positivity
      calc g s.1 = (m : ℝ) * (2 * Real.pi) := hm
        _ ≤ (-1 : ℝ) * (2 * Real.pi) := mul_le_mul_of_nonneg_right hm_le h2pi_pos
        _ ≤ -Real.pi := by linarith [Real.pi_pos]
    have hmem : -Real.pi ∈ Set.Icc (g s.1) (g 0) :=
      ⟨hgs_le, by rw [hg0]; linarith [Real.pi_pos]⟩
    obtain ⟨t, _, hgt_eq⟩ := intermediate_value_Icc' s.2.1 hg_cont.continuousOn hmem
    have hexp_t := hg_exp t
    rw [hgt_eq, _root_.Circle.exp_neg, inv_eq_one] at hexp_t
    exact circle_exp_pi_ne_one hexp_t
  · have hm_ge : (1 : ℝ) ≤ m := by exact_mod_cast Int.add_one_le_iff.mpr hgt
    have hpi_le : Real.pi ≤ g s.1 := by
      have h2pi_pos : 0 ≤ 2 * Real.pi := by positivity
      calc Real.pi ≤ (1 : ℝ) * (2 * Real.pi) := by linarith [Real.pi_pos]
        _ ≤ (m : ℝ) * (2 * Real.pi) := mul_le_mul_of_nonneg_right hm_ge h2pi_pos
        _ = g s.1 := hm.symm
    have hmem : Real.pi ∈ Set.Icc (g 0) (g s.1) :=
      ⟨by rw [hg0]; exact Real.pi_pos.le, hpi_le⟩
    obtain ⟨t, _, hgt_eq⟩ := intermediate_value_Icc s.2.1 hg_cont.continuousOn hmem
    have hexp_t := hg_exp t
    rw [hgt_eq] at hexp_t
    exact circle_exp_pi_ne_one hexp_t

/-- Clamped subdivision point `((min k N : ℝ) / N) * s ∈ [0, 1]` for `N ≥ 1`. -/
noncomputable def clampedStep (N k : ℕ) (hN : 0 < N) (s : unitInterval) : unitInterval :=
  ⟨((min k N : ℕ) : ℝ) / (N : ℝ) * s.1, by
    have hNpos : (0 : ℝ) < N := Nat.cast_pos.mpr hN
    have hdiv0 : 0 ≤ ((min k N : ℕ) : ℝ) / (N : ℝ) :=
      div_nonneg (Nat.cast_nonneg _) hNpos.le
    have hdiv1 : ((min k N : ℕ) : ℝ) / (N : ℝ) ≤ 1 :=
      (div_le_one hNpos).mpr (Nat.cast_le.mpr (Nat.min_le_right k N))
    exact ⟨mul_nonneg hdiv0 s.2.1, mul_le_one₀ hdiv1 s.2.1 s.2.2⟩⟩

theorem continuous_clampedStep (N k : ℕ) (hN : 0 < N) :
    Continuous (clampedStep N k hN) :=
  (continuous_const.mul continuous_subtype_val).subtype_mk _

theorem clampedStep_zero_idx (N : ℕ) (hN : 0 < N) (s : unitInterval) :
    clampedStep N 0 hN s = 0 := by
  ext; simp [clampedStep]

theorem clampedStep_self_idx (N : ℕ) (hN : 0 < N) (s : unitInterval) :
    clampedStep N N hN s = s := by
  ext
  have hNne : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  simp [clampedStep, div_self hNne]

theorem clampedStep_zero_val (N k : ℕ) (hN : 0 < N) :
    clampedStep N k hN 0 = 0 := by
  ext; simp [clampedStep]

theorem dist_clampedStep_succ_le (N k : ℕ) (hN : 0 < N) (s : unitInterval) :
    dist (clampedStep N (k + 1) hN s) (clampedStep N k hN s) ≤ 1 / (N : ℝ) := by
  have hNpos : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  change |(((min (k + 1) N : ℕ) : ℝ) / (N : ℝ) * s.1 -
      ((min k N : ℕ) : ℝ) / (N : ℝ) * s.1)| ≤ 1 / (N : ℝ)
  by_cases hk : k < N
  · have h1 : min (k + 1) N = k + 1 := Nat.min_eq_left (Nat.succ_le_of_lt hk)
    have h2 : min k N = k := Nat.min_eq_left hk.le
    rw [h1, h2]
    have hdiff : (((k + 1 : ℕ) : ℝ) / (N : ℝ) * s.1 - (k : ℝ) / (N : ℝ) * s.1) =
        s.1 / (N : ℝ) := by
      push_cast; ring
    rw [hdiff, abs_of_nonneg (div_nonneg s.2.1 hNpos.le)]
    exact div_le_div_of_nonneg_right s.2.2 hNpos.le
  · have hkN : N ≤ k := le_of_not_gt hk
    rw [Nat.min_eq_right (Nat.le_succ_of_le hkN), Nat.min_eq_right hkN, sub_self, abs_zero]
    positivity

/-- If two points `u, v : Circle` satisfy `‖u - w‖ < 1/2` and `‖v - w‖ < 1/2`, then
`u * v⁻¹ ≠ Circle.exp π` (`-1`). -/
theorem circle_div_ne_exp_pi_of_close (u v w : _root_.Circle)
    (hu : ‖(u : ℂ) - (w : ℂ)‖ < 1 / 2) (hv : ‖(v : ℂ) - (w : ℂ)‖ < 1 / 2) :
    u * v⁻¹ ≠ _root_.Circle.exp Real.pi := by
  intro h
  have huv : u = _root_.Circle.exp Real.pi * v := eq_mul_of_mul_inv_eq h
  have hc : (u : ℂ) = -(v : ℂ) := by
    rw [huv, _root_.Circle.coe_mul, _root_.Circle.coe_exp, Complex.exp_pi_mul_I]
    ring
  have hlt : ‖(u : ℂ) - (v : ℂ)‖ < 1 := by
    calc ‖(u : ℂ) - (v : ℂ)‖
        = ‖((u : ℂ) - (w : ℂ)) + ((w : ℂ) - (v : ℂ))‖ := by ring_nf
      _ ≤ ‖(u : ℂ) - (w : ℂ)‖ + ‖(w : ℂ) - (v : ℂ)‖ := norm_add_le _ _
      _ = ‖(u : ℂ) - (w : ℂ)‖ + ‖(v : ℂ) - (w : ℂ)‖ := by rw [norm_sub_rev (w : ℂ) (v : ℂ)]
      _ < 1 / 2 + 1 / 2 := add_lt_add hu hv
      _ = 1 := by norm_num
  rw [hc, show -(v : ℂ) - (v : ℂ) = (-2 : ℂ) * (v : ℂ) by ring, norm_mul,
    _root_.Circle.norm_coe] at hlt
  norm_num at hlt

/-- **Tube-Lemma Local Subdivision Existence:**
Given a continuous map `H : unitInterval × Y → Circle` and `y₀ : Y`, there exist an open
neighborhood `W ∋ y₀` and `N > 0` such that on `W` any two times within `1 / N` have ratio
avoiding `Circle.exp π = -1`. -/
theorem exists_tube_subdivision {Y : Type*} [TopologicalSpace Y]
    (H : C(unitInterval × Y, _root_.Circle)) (y₀ : Y) :
    ∃ (W : Set Y) (N : ℕ), IsOpen W ∧ y₀ ∈ W ∧ 0 < N ∧
      ∀ (p q : unitInterval) (y : Y),
        dist p q ≤ 1 / (N : ℝ) → y ∈ W →
          H (q, y) * (H (p, y))⁻¹ ≠ _root_.Circle.exp Real.pi := by
  have hnhd : ∀ t : unitInterval,
      ∃ (ε : ℝ) (W : Set Y), 0 < ε ∧ IsOpen W ∧ y₀ ∈ W ∧
        ∀ (p : unitInterval) (y : Y), p ∈ Metric.ball t ε → y ∈ W →
          ‖(H (p, y) : ℂ) - (H (t, y₀) : ℂ)‖ < 1 / 2 := by
    intro t
    let O : Set (unitInterval × Y) :=
      { r | ‖(H r : ℂ) - (H (t, y₀) : ℂ)‖ < 1 / 2 }
    have hO_open : IsOpen O :=
      isOpen_lt ((continuous_subtype_val.comp H.continuous).sub continuous_const).norm
        continuous_const
    have htO : (t, y₀) ∈ O := by
      change ‖(H (t, y₀) : ℂ) - (H (t, y₀) : ℂ)‖ < 1 / 2
      rw [sub_self, norm_zero]
      norm_num
    obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp (hO_open.mem_nhds htO)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hu
    obtain ⟨W, hWv, hWo, hyW⟩ := mem_nhds_iff.mp hv
    exact ⟨ε, W, hε, hWo, hyW, fun p y hp hy => huv ⟨hball hp, hWv hy⟩⟩
  choose ε W hε hWo hyW hclose using hnhd
  obtain ⟨S, _, hScov⟩ := isCompact_univ.elim_nhds_subcover
    (fun t => Metric.ball t (ε t / 2))
    (fun t _ => Metric.ball_mem_nhds t (half_pos (hε t)))
  have hSne : S.Nonempty := by
    have h0 : (0 : unitInterval) ∈ ⋃ t ∈ S, Metric.ball t (ε t / 2) :=
      hScov (Set.mem_univ 0)
    obtain ⟨t, ht, _⟩ := Set.mem_iUnion₂.mp h0
    exact ⟨t, ht⟩
  let Wy₀ : Set Y := ⋂ t ∈ S, W t
  have hWy₀_open : IsOpen Wy₀ := isOpen_biInter_finset fun t _ => hWo t
  have hy₀_mem : y₀ ∈ Wy₀ := Set.mem_iInter₂.mpr fun t _ => hyW t
  let δ : ℝ := S.inf' hSne (fun t => ε t / 2)
  have hδ : 0 < δ := (Finset.lt_inf'_iff hSne).mpr fun t _ => half_pos (hε t)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨Wy₀, n + 1, hWy₀_open, hy₀_mem, Nat.succ_pos n, fun p q y hpq hy => ?_⟩
  have hN_lt : 1 / ((n + 1 : ℕ) : ℝ) < δ := by simpa using hn
  have hpq_lt : dist p q < δ := lt_of_le_of_lt hpq hN_lt
  obtain ⟨t, htS, hpt⟩ := Set.mem_iUnion₂.mp (hScov (Set.mem_univ p))
  have hδ_le : δ ≤ ε t / 2 := Finset.inf'_le (fun s => ε s / 2) htS
  have hqt : q ∈ Metric.ball t (ε t) := by
    rw [Metric.mem_ball] at hpt ⊢
    calc dist q t ≤ dist q p + dist p t := dist_triangle q p t
      _ = dist p q + dist p t := by rw [dist_comm q p]
      _ < δ + ε t / 2 := add_lt_add hpq_lt hpt
      _ ≤ ε t / 2 + ε t / 2 := add_le_add_left hδ_le _
      _ = ε t := add_halves (ε t)
  have hpt' : p ∈ Metric.ball t (ε t) :=
    Metric.ball_subset_ball (by linarith [hε t]) hpt
  have hyWt : y ∈ W t := Set.mem_iInter₂.mp hy t htS
  exact circle_div_ne_exp_pi_of_close (H (q, y)) (H (p, y)) (H (t, y₀))
    (hclose t q y hqt hyWt) (hclose t p y hpt' hyWt)

/-- Local homotopy lift `unitInterval × ↑W → ℝ` built by summing slit-plane arguments over `N`
subdivision steps. -/
noncomputable def localHomotopyLift {Y : Type*} [TopologicalSpace Y]
    (c : _root_.Circle) (H : C(unitInterval × Y, _root_.Circle))
    (W : Set Y) (N : ℕ) (hN : 0 < N) : unitInterval × W → ℝ :=
  fun p =>
    Complex.arg (c : ℂ) +
      ∑ k ∈ Finset.range N,
        Complex.arg
          ((H (clampedStep N (k + 1) hN p.1, p.2.1) *
            (H (clampedStep N k hN p.1, p.2.1))⁻¹ : _root_.Circle) : ℂ)

theorem continuous_localHomotopyLift {Y : Type*} [TopologicalSpace Y]
    (c : _root_.Circle) (H : C(unitInterval × Y, _root_.Circle))
    (W : Set Y) (N : ℕ) (hN : 0 < N)
    (havoid : ∀ (p q : unitInterval) (y : Y),
      dist p q ≤ 1 / (N : ℝ) → y ∈ W →
        H (q, y) * (H (p, y))⁻¹ ≠ _root_.Circle.exp Real.pi) :
    Continuous (localHomotopyLift c H W N hN) := by
  unfold localHomotopyLift
  refine continuous_const.add (continuous_finset_sum _ fun k _ => ?_)
  let ratio : unitInterval × W → _root_.Circle := fun p =>
    H (clampedStep N (k + 1) hN p.1, p.2.1) * (H (clampedStep N k hN p.1, p.2.1))⁻¹
  have hratio_cont : Continuous ratio :=
    (H.continuous.comp
      (((continuous_clampedStep N (k + 1) hN).comp continuous_fst).prodMk
        (continuous_subtype_val.comp continuous_snd))).mul
      ((H.continuous.comp
        (((continuous_clampedStep N k hN).comp continuous_fst).prodMk
          (continuous_subtype_val.comp continuous_snd))).inv)
  rw [continuous_iff_continuousAt]
  intro p
  have hne : ratio p ≠ _root_.Circle.exp Real.pi :=
    havoid (clampedStep N k hN p.1) (clampedStep N (k + 1) hN p.1) p.2.1
      (by rw [dist_comm]; exact dist_clampedStep_succ_le N k hN p.1) p.2.2
  have hslit : (ratio p : ℂ) ∈ slitPlane :=
    CentralExtension.Circle.mem_slitPlane_of_ne (ratio p) hne
  exact ContinuousAt.comp (g := Complex.arg) (Complex.continuousAt_arg hslit)
    (continuous_subtype_val.comp hratio_cont).continuousAt

theorem exp_localHomotopyLift {Y : Type*} [TopologicalSpace Y]
    (c : _root_.Circle) (H : C(unitInterval × Y, _root_.Circle))
    (hH0 : ∀ y : Y, H (0, y) = c)
    (W : Set Y) (N : ℕ) (hN : 0 < N) (p : unitInterval × W) :
    _root_.Circle.exp (localHomotopyLift c H W N hN p) = H (p.1, p.2.1) := by
  have hstep : ∀ m : ℕ,
      _root_.Circle.exp
        (Complex.arg (c : ℂ) +
          ∑ k ∈ Finset.range m,
            Complex.arg
              ((H (clampedStep N (k + 1) hN p.1, p.2.1) *
                (H (clampedStep N k hN p.1, p.2.1))⁻¹ : _root_.Circle) : ℂ)) =
        H (clampedStep N m hN p.1, p.2.1) := by
    intro m
    induction m with
    | zero =>
      rw [Finset.sum_range_zero, add_zero, _root_.Circle.exp_arg, clampedStep_zero_idx, hH0]
    | succ m ih =>
      rw [Finset.sum_range_succ, ← add_assoc, _root_.Circle.exp_add, ih, _root_.Circle.exp_arg,
        mul_comm (H (clampedStep N m hN p.1, p.2.1)), inv_mul_cancel_right]
  simpa [localHomotopyLift, clampedStep_self_idx N hN p.1] using hstep N

theorem localHomotopyLift_zero {Y : Type*} [TopologicalSpace Y]
    (c : _root_.Circle) (H : C(unitInterval × Y, _root_.Circle))
    (W : Set Y) (N : ℕ) (hN : 0 < N) (y : W) :
    localHomotopyLift c H W N hN (0, y) = Complex.arg (c : ℂ) := by
  unfold localHomotopyLift
  suffices hsum :
      (∑ k ∈ Finset.range N,
        Complex.arg
          ((H (clampedStep N (k + 1) hN 0, y.1) *
            (H (clampedStep N k hN 0, y.1))⁻¹ : _root_.Circle) : ℂ)) = 0 by
    rw [hsum, add_zero]
  refine Finset.sum_eq_zero fun k _ => ?_
  rw [clampedStep_zero_val, clampedStep_zero_val, mul_inv_cancel, _root_.Circle.coe_one,
    Complex.arg_one]

/-- **Global Real Angle Lift of Any Null-Homotopic Circle Map (`exists_continuous_realLift_of_homotopic_const`,
Bean `qou-bvxd` 4a):**
For **any** topological space `Y` and any `f : C(Y, Circle)` homotopic to a constant map, there
exists a continuous map `F : C(Y, ℝ)` such that `Circle.exp (F y) = f y` for all `y : Y`. -/
theorem exists_continuous_realLift_of_homotopic_const {Y : Type*} [TopologicalSpace Y]
    (f : C(Y, _root_.Circle)) (c : _root_.Circle)
    (h : f.Homotopic (ContinuousMap.const Y c)) :
    ∃ F : C(Y, ℝ), ∀ y : Y, _root_.Circle.exp (F y) = f y := by
  have H : ContinuousMap.Homotopy (ContinuousMap.const Y c) f :=
    Nonempty.some h.symm
  choose W N hWo hyW hN havoid using fun y₀ : Y => exists_tube_subdivision H.toContinuousMap y₀
  let Φ : ∀ y₀ : Y, unitInterval × W y₀ → ℝ := fun y₀ =>
    localHomotopyLift c H.toContinuousMap (W y₀) (N y₀) (hN y₀)
  have hΦ_cont : ∀ y₀ : Y, Continuous (Φ y₀) := fun y₀ =>
    continuous_localHomotopyLift c H.toContinuousMap (W y₀) (N y₀) (hN y₀) (havoid y₀)
  have hΦ_exp : ∀ (y₀ : Y) (s : unitInterval) (y : W y₀),
      _root_.Circle.exp (Φ y₀ (s, y)) = H.toContinuousMap (s, y.1) := fun y₀ s y =>
    exp_localHomotopyLift c H.toContinuousMap (fun z => H.apply_zero z) (W y₀) (N y₀) (hN y₀) (s, y)
  have hΦ_zero : ∀ (y₀ : Y) (y : W y₀), Φ y₀ (0, y) = Complex.arg (c : ℂ) := fun y₀ y =>
    localHomotopyLift_zero c H.toContinuousMap (W y₀) (N y₀) (hN y₀) y
  have hΦ_agree : ∀ (y₁ y₂ : Y) (z : Y) (hz₁ : z ∈ W y₁) (hz₂ : z ∈ W y₂) (s : unitInterval),
      Φ y₁ (s, ⟨z, hz₁⟩) = Φ y₂ (s, ⟨z, hz₂⟩) := by
    intro y₁ y₂ z hz₁ hz₂
    refine unique_unitInterval_exp_lift
      (fun s => Φ y₁ (s, ⟨z, hz₁⟩))
      (fun s => Φ y₂ (s, ⟨z, hz₂⟩))
      ((hΦ_cont y₁).comp (continuous_id.prodMk continuous_const))
      ((hΦ_cont y₂).comp (continuous_id.prodMk continuous_const))
      ((hΦ_zero y₁ ⟨z, hz₁⟩).trans (hΦ_zero y₂ ⟨z, hz₂⟩).symm)
      (fun s => (hΦ_exp y₁ s ⟨z, hz₁⟩).trans (hΦ_exp y₂ s ⟨z, hz₂⟩).symm)
  let Ffun : Y → ℝ := fun y => Φ y (1, ⟨y, hyW y⟩)
  have hF_cont : Continuous Ffun := by
    rw [continuous_iff_continuousAt]
    intro y₀
    refine ContinuousOn.continuousAt ?_ ((hWo y₀).mem_nhds (hyW y₀))
    rw [continuousOn_iff_continuous_domRestrict]
    have hres : Set.domRestrict (W y₀) Ffun = fun z : W y₀ => Φ y₀ (1, z) := by
      funext z
      exact hΦ_agree z.1 y₀ z.1 (hyW z.1) z.2 1
    rw [hres]
    exact (hΦ_cont y₀).comp (continuous_const.prodMk continuous_id)
  refine ⟨⟨Ffun, hF_cont⟩, fun y => ?_⟩
  dsimp only [ContinuousMap.coe_mk, Ffun]
  rw [hΦ_exp y 1 ⟨y, hyW y⟩]
  exact H.apply_one y

/-- Every continuous map from a `ContractibleSpace` into `Circle` lifts continuously to `ℝ`. -/
theorem exists_continuous_realLift_of_contractible {Y : Type*} [TopologicalSpace Y]
    [ContractibleSpace Y] (f : C(Y, _root_.Circle)) :
    ∃ F : C(Y, ℝ), ∀ y : Y, _root_.Circle.exp (F y) = f y := by
  let e : ContinuousMap.HomotopyEquiv Y Unit :=
    Nonempty.some (ContractibleSpace.hequiv_unit Y)
  have hconst_eq : f.comp (e.invFun.comp e.toFun) = ContinuousMap.const Y (f (e.invFun ())) := by
    apply ContinuousMap.ext
    intro y
    exact congrArg (fun u : Unit => f (e.invFun u)) (Subsingleton.elim _ _)
  have hhom : f.Homotopic (ContinuousMap.const Y (f (e.invFun ()))) := by
    rw [← hconst_eq]
    exact (ContinuousMap.Homotopic.refl f).comp e.left_inv.symm
  exact exists_continuous_realLift_of_homotopic_const f (f (e.invFun ())) hhom

/-- Every continuous map `Y → Circle` lifts continuously to `ℝ` whenever `Nonempty Y → ContractibleSpace Y`
(covering both contractible spaces and the empty space vacuously). -/
theorem exists_continuous_realLift_of_nonempty_contractible {Y : Type*} [TopologicalSpace Y]
    (hY : Nonempty Y → ContractibleSpace Y) (f : C(Y, _root_.Circle)) :
    ∃ F : C(Y, ℝ), ∀ y : Y, _root_.Circle.exp (F y) = f y := by
  by_cases hne : Nonempty Y
  · letI : ContractibleSpace Y := hY hne
    exact exists_continuous_realLift_of_contractible f
  · haveI : IsEmpty Y := not_nonempty_iff.mp hne
    exact ⟨⟨fun y => isEmptyElim y, continuous_iff_continuousAt.mpr fun y => isEmptyElim y⟩,
      fun y => isEmptyElim y⟩

end HomotopyLift

/-! ### Good Covers and Constructive Inhabitation of `Cech.IsRealLift` -/

section GoodCoverRealLift

variable {X : Type} [TopologicalSpace X] {I : Type}

/-- An open family `U : I → Opens X` has **null-homotopic overlaps** if on every nonempty pairwise
intersection `U i ⊓ U j`, every continuous map into `Circle` is homotopic to a constant. -/
def HasNullHomotopicOverlaps (U : I → Opens X) : Prop :=
  ∀ (i j : I) (f : C((U i ⊓ U j : Opens X), _root_.Circle)),
    Nonempty (U i ⊓ U j : Opens X) →
      ∃ c : _root_.Circle, f.Homotopic (ContinuousMap.const _ c)

/-- An open family `U : I → Opens X` is a **good-overlap cover** if every nonempty pairwise
intersection `U i ⊓ U j` is contractible (`ContractibleSpace`). -/
def IsGoodOverlapCover (U : I → Opens X) : Prop :=
  ∀ i j : I, Nonempty (U i ⊓ U j : Opens X) → ContractibleSpace (U i ⊓ U j : Opens X)

/-- A **good cover** (`IsGoodCover U`): every nonempty member `U i` and every nonempty pairwise
intersection `U i ⊓ U j` is contractible. -/
def IsGoodCover (U : I → Opens X) : Prop :=
  (∀ i : I, Nonempty (U i : Opens X) → ContractibleSpace (U i : Opens X)) ∧
    IsGoodOverlapCover U

theorem IsGoodOverlapCover.hasNullHomotopicOverlaps {U : I → Opens X}
    (hU : IsGoodOverlapCover U) : HasNullHomotopicOverlaps U := by
  intro i j f hne
  letI : ContractibleSpace (U i ⊓ U j : Opens X) := hU i j hne
  let e : ContinuousMap.HomotopyEquiv (U i ⊓ U j : Opens X) Unit :=
    Nonempty.some (ContractibleSpace.hequiv_unit _)
  have hconst_eq : f.comp (e.invFun.comp e.toFun) = ContinuousMap.const _ (f (e.invFun ())) := by
    apply ContinuousMap.ext
    intro y
    exact congrArg (fun u : Unit => f (e.invFun u)) (Subsingleton.elim _ _)
  refine ⟨f (e.invFun ()), ?_⟩
  rw [← hconst_eq]
  exact (ContinuousMap.Homotopic.refl f).comp e.left_inv.symm

theorem exists_overlap_realLift_of_nullHomotopicOverlaps {U : I → Opens X}
    (hU : HasNullHomotopicOverlaps U) (i j : I)
    (f : C((U i ⊓ U j : Opens X), _root_.Circle)) :
    ∃ F : C((U i ⊓ U j : Opens X), ℝ), ∀ x, _root_.Circle.exp (F x) = f x := by
  by_cases hne : Nonempty (U i ⊓ U j : Opens X)
  · obtain ⟨c, hc⟩ := hU i j f hne
    exact exists_continuous_realLift_of_homotopic_const f c hc
  · haveI : IsEmpty (U i ⊓ U j : Opens X) := not_nonempty_iff.mp hne
    exact ⟨⟨fun x => isEmptyElim x, continuous_iff_continuousAt.mpr fun x => isEmptyElim x⟩,
      fun x => isEmptyElim x⟩

/-- Chosen `OneCochain (contPresheaf X (Multiplicative ℝ)) U` lifting `γ` on a cover with
null-homotopic overlaps. -/
noncomputable def nullHomotopicRealLift {U : I → Opens X} (hU : HasNullHomotopicOverlaps U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U) :
    PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U :=
  let overlap : ∀ i j : I, C((U i ⊓ U j : Opens X), _root_.Circle) := fun i j =>
    sec (γ.ev i j (homOfLE inf_le_left) (homOfLE inf_le_right))
  let F : ∀ i j : I, C((U i ⊓ U j : Opens X), ℝ) := fun i j =>
    Classical.choose (exists_overlap_realLift_of_nullHomotopicOverlaps hU i j (overlap i j))
  { ev := fun i j T a b =>
      (⟨fun x => Multiplicative.ofAdd (F i j ⟨x.1, a.le x.2, b.le x.2⟩),
        continuous_ofAdd.comp
          ((F i j).continuous.comp
            (continuous_subtype_val.subtype_mk fun x => ⟨a.le x.2, b.le x.2⟩))⟩ :
        C(T, Multiplicative ℝ))
    ev_precomp := fun _ _ _ _ _ _ _ => ContinuousMap.ext fun _ => rfl }

theorem isRealLift_nullHomotopicRealLift {U : I → Opens X} (hU : HasNullHomotopicOverlaps U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U) :
    IsRealLift γ (nullHomotopicRealLift hU γ) := by
  intro i j T a b
  apply ContinuousMap.ext
  intro x
  let overlap : C((U i ⊓ U j : Opens X), _root_.Circle) :=
    sec (γ.ev i j (homOfLE inf_le_left) (homOfLE inf_le_right))
  have hspec := Classical.choose_spec
    (exists_overlap_realLift_of_nullHomotopicOverlaps hU i j overlap)
    ⟨x.1, a.le x.2, b.le x.2⟩
  have hT : T ≤ U i ⊓ U j := le_inf a.le b.le
  have e := γ.ev_precomp i j (homOfLE hT) (homOfLE inf_le_left) (homOfLE inf_le_right)
  have e' := congrArg (fun G : (contPresheaf X _root_.Circle).obj (op T) => sec G x) e
  change _root_.Circle.exp
      (Classical.choose (exists_overlap_realLift_of_nullHomotopicOverlaps hU i j overlap)
        ⟨x.1, a.le x.2, b.le x.2⟩) =
    sec (γ.ev i j a b) x
  rw [hspec]
  exact e'

/-- **Existence of `IsRealLift` on Null-Homotopic Overlap Covers (`Bean qou-bvxd` 4a):**
Every `U(1)`-cocycle on `U` admits a local real lift `IsRealLift γ ξ` on `U` itself. -/
theorem exists_isRealLift_of_nullHomotopicOverlaps {U : I → Opens X}
    (hU : HasNullHomotopicOverlaps U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U) :
    ∃ ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U, IsRealLift γ ξ :=
  ⟨nullHomotopicRealLift hU γ, isRealLift_nullHomotopicRealLift hU γ⟩

/-- **Good-Cover Existence of `IsRealLift` (`exists_isRealLift_of_goodOverlapCover`, Bean `qou-bvxd` 4a):**
On any cover `U` whose nonempty pairwise overlaps `U i ⊓ U j` are contractible, every `U(1)`
1-cocycle `γ` constructively admits `IsRealLift γ ξ` on `U`, discharging the lift hypothesis of
`CechChernClass.chernClass`. -/
theorem exists_isRealLift_of_goodOverlapCover {U : I → Opens X}
    (hU : IsGoodOverlapCover U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U) :
    ∃ ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U, IsRealLift γ ξ :=
  exists_isRealLift_of_nullHomotopicOverlaps hU.hasNullHomotopicOverlaps γ

/-- Unconditional first Chern class in `H2 U (contPresheaf X (Multiplicative ℤ))` on a
good-overlap cover `U` (no `IsRealLift` hypothesis required). -/
noncomputable def chernH2OfGoodOverlapCover {U : I → Opens X} (hU : IsGoodOverlapCover U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U) :
    H2 U (contPresheaf X (Multiplicative ℤ)) :=
  chernH2 γ (nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ)
    (isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ)

/-- Independence of `chernH2OfGoodOverlapCover` from any user-supplied real lift `(ξ, hξ)`. -/
theorem chernH2OfGoodOverlapCover_eq_chernH2 {U : I → Opens X} (hU : IsGoodOverlapCover U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hξ : IsRealLift γ ξ) :
    chernH2OfGoodOverlapCover hU γ = chernH2 γ ξ hξ :=
  chernH2_indep_lift γ ξ hξ _ _

end GoodCoverRealLift

/-! ## §2. Principal $U(1)$-Transition Cocycles (`CechH1 U Circle`) ↔ `CechChernClass` & `CechH2 U ℤ` -/

section PrincipalCircleChernBridge

variable {X : Type} [TopologicalSpace X] {I : Type}

/-- Definitional equality between `contGrpPresheaf X G` (from `CechH2ColimitAndBundleClassification`)
and `Cech.contPresheaf X G` (from `CechChernClass`). -/
theorem contGrpPresheaf_eq_contPresheaf (G : Type) [TopologicalSpace G] [Group G]
    [IsTopologicalGroup G] :
    contGrpPresheaf X G = contPresheaf X G := rfl

/-- Extensionality for `CechGerbe.TwoCocycle` via its underlying `TwoCochain`. -/
theorem twoCocycle_ext {C : Type*} [Category C] {F : Cᵒᵖ ⥤ GrpCat} {J : Type*} {V : J → C}
    {c₁ c₂ : TwoCocycle V F} (h : c₁.toTwoCochain = c₂.toTwoCochain) :
    c₁ = c₂ := by
  rcases c₁ with ⟨tc₁, _⟩
  rcases c₂ with ⟨tc₂, _⟩
  dsimp only at h
  subst h
  rfl

/-- Exact bijection between principal $U(1)$-bundle `TransitionCocycle U Circle` and
`PresheafOfGroups.OneCocycle (contPresheaf X Circle) U`. -/
noncomputable def circleTransitionEquivOneCocycle (U : I → Opens X) :
    TransitionCocycle U _root_.Circle ≃
      PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U :=
  transitionCocycleEquivOneCocycle U _root_.Circle

/-- Every continuous map `C(V, Multiplicative ℤ)` is locally constant (`LocConstMap V ℤ`),
and conversely, giving an exact additive isomorphism `Additive C(V, Multiplicative ℤ) ≃+ LocConstMap V ℤ`. -/
def contMultIntEquivLocConst (V : Opens X) :
    Additive C(V, Multiplicative ℤ) ≃+ LocConstMap V ℤ where
  toFun f :=
    { toFun := fun x => Multiplicative.toAdd ((Additive.toMul f : C(V, Multiplicative ℤ)) x)
      isLocConst := fun x => by
        let F : C(V, Multiplicative ℤ) := Additive.toMul f
        have hopen : IsOpen (F ⁻¹' ({F x} : Set (Multiplicative ℤ))) :=
          (isOpen_discrete ({F x} : Set (Multiplicative ℤ))).preimage F.continuous
        obtain ⟨W, hWo, hW_eq⟩ := isOpen_induced_iff.mp hopen
        refine ⟨⟨W, hWo⟩, ?_, fun y hy => ?_⟩
        · have hxpre : x ∈ Subtype.val ⁻¹' W := by rw [hW_eq]; rfl
          exact hxpre
        · have hypre : y ∈ Subtype.val ⁻¹' W := hy
          rw [hW_eq] at hypre
          exact congrArg Multiplicative.toAdd hypre }
  invFun g := Additive.ofMul
    ⟨fun x => Multiplicative.ofAdd (g x), by
      rw [continuous_iff_continuousAt]
      intro x
      obtain ⟨W, hxW, hW⟩ := g.isLocConst x
      have hV : IsOpen { y : V | y.1 ∈ W } := W.isOpen.preimage continuous_subtype_val
      refine ContinuousOn.continuousAt ?_ (hV.mem_nhds hxW)
      rw [continuousOn_iff_continuous_domRestrict]
      have hconst : Set.domRestrict { y : V | y.1 ∈ W } (fun y : V => Multiplicative.ofAdd (g y)) =
          fun _ => Multiplicative.ofAdd (g x) := by
        funext z
        exact congrArg Multiplicative.ofAdd (hW z.1 z.2)
      rw [hconst]
      exact continuous_const⟩
  left_inv f := by
    apply Additive.toMul.injective
    ext x
    simp
  right_inv g := by
    ext x
    simp
  map_add' _ _ := by
    ext x
    rfl

/-- Canonical evaluation of a `OneCochain (contPresheaf X (Multiplicative ℤ))` on `U i ⊓ U j`. -/
def oneCochainIntOverlapFn {U : I → Opens X}
    (α : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U) (i j : I) :
    C((U i ⊓ U j : Opens X), Multiplicative ℤ) :=
  sec (α.ev i j (homOfLE inf_le_left) (homOfLE inf_le_right))

theorem sec_oneCochainInt_ev_eq {U : I → Opens X}
    (α : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U) (i j : I)
    {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j) (t : T) :
    sec (α.ev i j a b) t = oneCochainIntOverlapFn α i j ⟨t.1, a.le t.2, b.le t.2⟩ := by
  have hT : T ≤ U i ⊓ U j := le_inf a.le b.le
  have e := α.ev_precomp i j (homOfLE hT) (homOfLE inf_le_left) (homOfLE inf_le_right)
  exact (congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op T) => sec F t) e).symm

/-- Canonical evaluation of a `TwoCochain (contPresheaf X (Multiplicative ℤ))` on `U i ⊓ U j ⊓ U k`. -/
def twoCochainIntOverlapFn {U : I → Opens X}
    (c : TwoCochain U (contPresheaf X (Multiplicative ℤ))) (i j k : I) :
    C((U i ⊓ U j ⊓ U k : Opens X), Multiplicative ℤ) :=
  sec (c.ev i j k
    (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
    (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
    (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k)))

theorem sec_twoCochainInt_ev_eq {U : I → Opens X}
    (c : TwoCochain U (contPresheaf X (Multiplicative ℤ))) (i j k : I)
    {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k) (t : T) :
    sec (c.ev i j k a b d) t =
      twoCochainIntOverlapFn c i j k ⟨t.1, ⟨a.le t.2, b.le t.2⟩, d.le t.2⟩ := by
  have hT : T ≤ U i ⊓ U j ⊓ U k := le_inf (le_inf a.le b.le) d.le
  have e := c.ev_precomp i j k (homOfLE hT)
    (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
    (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
    (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
  exact (congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op T) => sec F t) e).symm

/-- Transport a multiplicative `TwoCocycle U (contPresheaf X (Multiplicative ℤ))` into the
additive `CechTwoCocycle U ℤ` of `CechH2ColimitAndBundleClassification`. -/
def twoCocycleToCechTwoCocycleInt {U : I → Opens X}
    (c : TwoCocycle U (contPresheaf X (Multiplicative ℤ))) :
    CechTwoCocycle U ℤ :=
  ⟨fun i j k =>
      contMultIntEquivLocConst (U i ⊓ U j ⊓ U k)
        (Additive.ofMul (twoCochainIntOverlapFn c.toTwoCochain i j k)), by
    rw [mem_cechTwoCocycle_iff]
    intro i j k l x hi hj hk hl
    let T : Opens X := U i ⊓ U j ⊓ U k ⊓ U l
    let pt : T := ⟨x, ⟨⟨hi, hj⟩, hk⟩, hl⟩
    let a : T ⟶ U i := homOfLE (((inf_le_left : T ≤ U i ⊓ U j ⊓ U k).trans inf_le_left).trans inf_le_left)
    let b : T ⟶ U j := homOfLE (((inf_le_left : T ≤ U i ⊓ U j ⊓ U k).trans inf_le_left).trans inf_le_right)
    let c₀ : T ⟶ U k := homOfLE ((inf_le_left : T ≤ U i ⊓ U j ⊓ U k).trans inf_le_right)
    let d : T ⟶ U l := homOfLE (inf_le_right : T ≤ U l)
    have hcoc := congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op T) =>
      Multiplicative.toAdd (sec F pt)) (c.cocycle i j k l a b c₀ d)
    change Multiplicative.toAdd (sec (c.ev i j k a b c₀) pt * sec (c.ev i k l a c₀ d) pt) =
      Multiplicative.toAdd (sec (c.ev j k l b c₀ d) pt * sec (c.ev i j l a b d) pt) at hcoc
    rw [toAdd_mul, toAdd_mul,
      sec_twoCochainInt_ev_eq c.toTwoCochain i j k a b c₀ pt,
      sec_twoCochainInt_ev_eq c.toTwoCochain i k l a c₀ d pt,
      sec_twoCochainInt_ev_eq c.toTwoCochain j k l b c₀ d pt,
      sec_twoCochainInt_ev_eq c.toTwoCochain i j l a b d pt] at hcoc
    exact hcoc⟩

/-- Inverse transport from `CechTwoCocycle U ℤ` to `TwoCocycle U (contPresheaf X (Multiplicative ℤ))`. -/
def cechTwoCocycleIntToTwoCocycle {U : I → Opens X} (c : CechTwoCocycle U ℤ) :
    TwoCocycle U (contPresheaf X (Multiplicative ℤ)) where
  ev i j k _ a b d :=
    (Additive.toMul ((contMultIntEquivLocConst (U i ⊓ U j ⊓ U k)).symm (c.1 i j k))).comp
      ⟨Set.inclusion (le_inf (le_inf a.le b.le) d.le), continuous_inclusion _⟩
  ev_precomp _ _ _ _ _ _ _ _ _ := ContinuousMap.ext fun _ => rfl
  cocycle i j k l _ a b c₀ d := by
    apply ContinuousMap.ext
    intro x
    have h := (mem_cechTwoCocycle_iff c.1).mp c.2 i j k l x.1 (a.le x.2) (b.le x.2) (c₀.le x.2)
      (d.le x.2)
    exact Multiplicative.toAdd.injective h

/-- **Exact Bijection `H2 U (contPresheaf X (Multiplicative ℤ)) ≃ CechH2 U ℤ`:**
Identifies `CechGerbe.H2` of `C(-, ℤ)` with the additive Čech group `CechH2 U ℤ`. -/
def cechGerbeH2IntEquivCechH2 (U : I → Opens X) :
    H2 U (contPresheaf X (Multiplicative ℤ)) ≃ CechH2 U ℤ where
  toFun := Quot.lift
    (fun c => cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt c))
    (by
      rintro c₁ c₂ ⟨α, hα⟩
      symm
      rw [← sub_eq_zero, ← map_sub, cechH2Mk_eq_zero_iff]
      refine ⟨fun i j =>
        contMultIntEquivLocConst (U i ⊓ U j) (Additive.ofMul (oneCochainIntOverlapFn α i j)), ?_⟩
      funext i j k; ext ⟨x, ⟨hi, hj⟩, hk⟩
      let T : Opens X := U i ⊓ U j ⊓ U k
      let pt : T := ⟨x, ⟨hi, hj⟩, hk⟩
      let a : T ⟶ U i := homOfLE ((inf_le_left : T ≤ U i ⊓ U j).trans inf_le_left)
      let b : T ⟶ U j := homOfLE ((inf_le_left : T ≤ U i ⊓ U j).trans inf_le_right)
      let d : T ⟶ U k := homOfLE (inf_le_right : T ≤ U k)
      have h := congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op T) =>
        Multiplicative.toAdd (sec F pt)) (hα i j k a b d)
      change Multiplicative.toAdd (sec (c₂.ev i j k a b d) pt) =
        Multiplicative.toAdd
          (sec (c₁.ev i j k a b d) pt *
            (sec (α.ev i j a b) pt * sec (α.ev j k b d) pt * (sec (α.ev i k a d) pt)⁻¹)) at h
      rw [toAdd_mul, toAdd_mul, toAdd_mul, toAdd_inv,
        sec_twoCochainInt_ev_eq c₂.toTwoCochain i j k a b d pt,
        sec_twoCochainInt_ev_eq c₁.toTwoCochain i j k a b d pt,
        sec_oneCochainInt_ev_eq α i j a b pt,
        sec_oneCochainInt_ev_eq α j k b d pt,
        sec_oneCochainInt_ev_eq α i k a d pt] at h
      simp only [cechD1_apply]
      change Multiplicative.toAdd (oneCochainIntOverlapFn α i j ⟨x, hi, hj⟩) +
          Multiplicative.toAdd (oneCochainIntOverlapFn α j k ⟨x, hj, hk⟩) -
          Multiplicative.toAdd (oneCochainIntOverlapFn α i k ⟨x, hi, hk⟩) =
        Multiplicative.toAdd (twoCochainIntOverlapFn c₂.toTwoCochain i j k ⟨x, ⟨hi, hj⟩, hk⟩) -
          Multiplicative.toAdd (twoCochainIntOverlapFn c₁.toTwoCochain i j k ⟨x, ⟨hi, hj⟩, hk⟩)
      linarith)
  invFun := Quotient.lift
    (fun c => (cechTwoCocycleIntToTwoCocycle c).class)
    (by
      intro c₁ c₂ hrel
      have hmem : -c₁ + c₂ ∈ CechTwoCoboundary U ℤ :=
        QuotientAddGroup.leftRel_apply.mp hrel
      obtain ⟨α, hα⟩ := hmem
      apply Quot.sound
      refine ⟨{ ev := fun i j _ a b =>
                  (Additive.toMul ((contMultIntEquivLocConst (U i ⊓ U j)).symm (α i j))).comp
                    ⟨Set.inclusion (le_inf a.le b.le), continuous_inclusion _⟩
                ev_precomp := fun _ _ _ _ _ _ _ => ContinuousMap.ext fun _ => rfl },
        fun i j k _ a b d => ContinuousMap.ext fun x => ?_⟩
      have hpt := congrArg
        (fun f : CechTwoCochain U ℤ => f i j k ⟨x.1, ⟨a.le x.2, b.le x.2⟩, d.le x.2⟩)
        (congrArg Subtype.val hα)
      simp only [cechD1ToCocycle, AddMonoidHom.coe_mk, ZeroHom.coe_mk, cechD1_apply,
        AddSubgroup.coe_add, AddSubgroup.coe_neg, Pi.add_apply, Pi.neg_apply,
        LocConstMap.add_apply, LocConstMap.neg_apply] at hpt
      apply Multiplicative.toAdd.injective
      change c₂.1 i j k ⟨x.1, ⟨a.le x.2, b.le x.2⟩, d.le x.2⟩ =
        c₁.1 i j k ⟨x.1, ⟨a.le x.2, b.le x.2⟩, d.le x.2⟩ +
          (α i j ⟨x.1, a.le x.2, b.le x.2⟩ + α j k ⟨x.1, b.le x.2, d.le x.2⟩ -
            α i k ⟨x.1, a.le x.2, d.le x.2⟩)
      linarith)
  left_inv := Quot.ind fun c => by
    change (cechTwoCocycleIntToTwoCocycle (twoCocycleToCechTwoCocycleInt c)).class = c.class
    apply congrArg TwoCocycle.class
    apply twoCocycle_ext
    ext i j k T a b d
    apply ContinuousMap.ext
    intro x
    have hT : T ≤ U i ⊓ U j ⊓ U k := le_inf (le_inf a.le b.le) d.le
    have e := c.ev_precomp i j k (homOfLE hT)
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
    exact congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op T) => sec F x) e
  right_inv q := Quotient.inductionOn q fun c => by
    apply congrArg (cechH2Mk U ℤ)
    ext i j k x
    rfl

theorem cechGerbeH2IntEquivCechH2_one (U : I → Opens X) :
    cechGerbeH2IntEquivCechH2 U 1 = 0 := by
  change cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt TwoCocycle.one) = 0
  have hzero : twoCocycleToCechTwoCocycleInt (U := U) TwoCocycle.one = 0 := by
    ext i j k x
    rfl
  rw [hzero, map_zero]

theorem cechGerbeH2IntEquivCechH2_eq_zero_iff {U : I → Opens X}
    (z : H2 U (contPresheaf X (Multiplicative ℤ))) :
    cechGerbeH2IntEquivCechH2 U z = 0 ↔ z = 1 := by
  rw [← cechGerbeH2IntEquivCechH2_one U]
  exact (cechGerbeH2IntEquivCechH2 U).apply_eq_iff_eq

/-- Additive Čech first Chern class in `CechH2 U ℤ` of a principal $U(1)$-transition cocycle on a
good-overlap cover `U`. -/
noncomputable def principalCircleChernOnCocycle {U : I → Opens X} (hU : IsGoodOverlapCover U)
    (c : TransitionCocycle U _root_.Circle) : CechH2 U ℤ :=
  cechGerbeH2IntEquivCechH2 U
    (chernH2OfGoodOverlapCover hU (circleTransitionEquivOneCocycle U c))

theorem principalCircleChernOnCocycle_one {U : I → Opens X} (hU : IsGoodOverlapCover U) :
    principalCircleChernOnCocycle hU 1 = 0 := by
  rw [principalCircleChernOnCocycle, cechGerbeH2IntEquivCechH2_eq_zero_iff]
  unfold chernH2OfGoodOverlapCover
  rw [chernH2_eq_one_iff]
  refine ⟨{ ev := fun _ _ _ _ _ => 1
            ev_precomp := fun _ _ _ _ _ _ _ => rfl
            ev_trans := fun _ _ _ _ _ _ _ => mul_one 1 }, ?_⟩
  intro _ _ T _ _
  exact map_one ((expExtension X).π.app (op T)).hom

theorem principalCircleChernOnCocycle_mul {U : I → Opens X} (hU : IsGoodOverlapCover U)
    (c₁ c₂ : TransitionCocycle U _root_.Circle) :
    principalCircleChernOnCocycle hU (c₁ * c₂) =
      principalCircleChernOnCocycle hU c₁ + principalCircleChernOnCocycle hU c₂ := by
  let γ₁ := circleTransitionEquivOneCocycle U c₁
  let γ₂ := circleTransitionEquivOneCocycle U c₂
  let ξ₁ := nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ₁
  let ξ₂ := nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ₂
  have hξ₁ : IsRealLift γ₁ ξ₁ := isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ₁
  have hξ₂ : IsRealLift γ₂ ξ₂ := isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ₂
  have hmul_eq : circleTransitionEquivOneCocycle U (c₁ * c₂) =
      mulOneCocycle contPresheaf_comm γ₁ γ₂ := by
    apply oneCocycle_ext
    ext i j T a b
    rfl
  let ξ₁₂ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U := ξ₁ * ξ₂
  have hξ₁₂ : IsRealLift (circleTransitionEquivOneCocycle U (c₁ * c₂)) ξ₁₂ := by
    rw [hmul_eq]
    intro i j T a b
    simp only [ξ₁₂, PresheafOfGroups.OneCochain.mul_ev, map_mul, hξ₁ i j a b, hξ₂ i j a b]
    rfl
  have hindep : chernH2OfGoodOverlapCover hU (circleTransitionEquivOneCocycle U (c₁ * c₂)) =
      chernH2 (circleTransitionEquivOneCocycle U (c₁ * c₂)) ξ₁₂ hξ₁₂ :=
    chernH2OfGoodOverlapCover_eq_chernH2 hU _ ξ₁₂ hξ₁₂
  dsimp only [principalCircleChernOnCocycle]
  rw [hindep]
  change cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt (chernCocycle _ ξ₁₂ hξ₁₂)) =
    cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt (chernCocycle γ₁ ξ₁ hξ₁)) +
      cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt (chernCocycle γ₂ ξ₂ hξ₂))
  rw [← map_add]
  congr 1
  ext i j k x
  have hmul_c := chernClass_mul γ₁ ξ₁ hξ₁ γ₂ ξ₂ hξ₂ i j k
    (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
    (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
    (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
  have hcoc_eq : (chernCocycle (circleTransitionEquivOneCocycle U (c₁ * c₂)) ξ₁₂ hξ₁₂).ev i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k)) =
    (chernClass γ₁ ξ₁ hξ₁).ev i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k)) *
    (chernClass γ₂ ξ₂ hξ₂).ev i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k)) := by
    rw [← hmul_c]
    apply (expExtension X).injective
    have sA := (expExtension X).ι_obstruction (circleTransitionEquivOneCocycle U (c₁ * c₂))
      ξ₁₂ hξ₁₂ i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
    have sB := (expExtension X).ι_obstruction (mulOneCocycle contPresheaf_comm γ₁ γ₂)
      (ξ₁ * ξ₂) (fun a₀ b₀ T₀ f₀ g₀ => by
        simp only [PresheafOfGroups.OneCochain.mul_ev, map_mul, hξ₁ a₀ b₀ f₀ g₀,
          hξ₂ a₀ b₀ f₀ g₀]; rfl) i j k
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
    exact sA.trans sB.symm
  have hpt := congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op (U i ⊓ U j ⊓ U k)) =>
    Multiplicative.toAdd (sec F x)) hcoc_eq
  exact hpt

/-- **Gauge Invariance on Good Covers:**
Gauge-equivalent principal $U(1)$-transition cocycles on a good cover `U` induce identical first
Chern classes in `CechH2 U ℤ`. -/
theorem principalCircleChernOnCocycle_gauge_inv {U : I → Opens X} (hU : IsGoodCover U)
    {c₁ c₂ : TransitionCocycle U _root_.Circle} (hg : GaugeEquiv c₁ c₂) :
    principalCircleChernOnCocycle hU.2 c₁ = principalCircleChernOnCocycle hU.2 c₂ := by
  obtain ⟨h, hh⟩ := hg
  choose s hs using fun i : I =>
    exists_continuous_realLift_of_nonempty_contractible (hU.1 i) (h i)
  let sSec : ∀ i : I, (contPresheaf X (Multiplicative ℝ)).obj (op (U i)) := fun i =>
    (⟨fun x => Multiplicative.ofAdd (s i x), continuous_ofAdd.comp (s i).continuous⟩ :
      C(U i, Multiplicative ℝ))
  let γ₁ := circleTransitionEquivOneCocycle U c₁
  let γ₂ := circleTransitionEquivOneCocycle U c₂
  let ξ₁ := nullHomotopicRealLift hU.2.hasNullHomotopicOverlaps γ₁
  have hξ₁ : IsRealLift γ₁ ξ₁ := isRealLift_nullHomotopicRealLift hU.2.hasNullHomotopicOverlaps γ₁
  have hconj : ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      γ₂.ev i j a b =
        (expExtension X).π.app (op T) ((contPresheaf X (Multiplicative ℝ)).map a.op (sSec i)) *
          γ₁.ev i j a b *
          ((expExtension X).π.app (op T)
            ((contPresheaf X (Multiplicative ℝ)).map b.op (sSec j)))⁻¹ := by
    intro i j T a b
    apply ContinuousMap.ext
    intro x
    change c₂.g i j ⟨x.1, a.le x.2, b.le x.2⟩ =
      _root_.Circle.exp (s i ⟨x.1, a.le x.2⟩) * c₁.g i j ⟨x.1, a.le x.2, b.le x.2⟩ *
        (_root_.Circle.exp (s j ⟨x.1, b.le x.2⟩))⁻¹
    rw [hs i ⟨x.1, a.le x.2⟩, hs j ⟨x.1, b.le x.2⟩, hh i j x.1 (a.le x.2) (b.le x.2)]
  have heq : chernH2OfGoodOverlapCover hU.2 γ₂ = chernH2OfGoodOverlapCover hU.2 γ₁ := by
    rw [chernH2OfGoodOverlapCover_eq_chernH2 hU.2 γ₂ (conjLift ξ₁ sSec)
      (isRealLift_conjLift γ₁ ξ₁ hξ₁ sSec γ₂ hconj)]
    unfold chernH2OfGoodOverlapCover
    apply congrArg TwoCocycle.class
    apply twoCocycle_ext
    ext i j k T a b d
    exact congrArg (fun F => F.ev i j k a b d)
      (chernClass_conj γ₁ ξ₁ hξ₁ sSec γ₂ hconj)
  dsimp only [principalCircleChernOnCocycle]
  rw [heq]

/-- **Principal $U(1)$-Bundle First Chern Connecting Homomorphism (`principalCircleChernCechH2Hom`,
Bean `qou-bvxd` 4c):**
Canonical group homomorphism `δ : Ȟ¹(U; U(1)) →+ Ȟ²(U; ℤ)` on any good cover `U`, agreeing
with `CechChernClass.chernClass`. -/
noncomputable def principalCircleChernCechH2Hom {U : I → Opens X} (hU : IsGoodCover U) :
    Additive (CechH1 U _root_.Circle) →+ CechH2 U ℤ where
  toFun a := Quotient.liftOn (Additive.toMul a)
    (principalCircleChernOnCocycle hU.2)
    (fun _ _ hg => principalCircleChernOnCocycle_gauge_inv hU hg)
  map_zero' := principalCircleChernOnCocycle_one hU.2
  map_add' a₁ a₂ := by
    change Quotient.liftOn (Additive.toMul a₁ * Additive.toMul a₂)
        (principalCircleChernOnCocycle hU.2) _ =
      Quotient.liftOn (Additive.toMul a₁) (principalCircleChernOnCocycle hU.2) _ +
        Quotient.liftOn (Additive.toMul a₂) (principalCircleChernOnCocycle hU.2) _
    exact Quotient.inductionOn₂ (Additive.toMul a₁) (Additive.toMul a₂) fun c₁ c₂ =>
      principalCircleChernOnCocycle_mul hU.2 c₁ c₂

@[simp] theorem principalCircleChernCechH2Hom_mk {U : I → Opens X} (hU : IsGoodCover U)
    (c : TransitionCocycle U _root_.Circle) :
    principalCircleChernCechH2Hom hU (Additive.ofMul (CechH1.mk c)) =
      principalCircleChernOnCocycle hU.2 c := rfl

/-- Composition of `principalCircleChernCechH2Hom` into the cover-independent filtered colimit
group `CechH2Colim X ℤ`. -/
noncomputable def principalCircleChernColimHom {U : I → Opens X} (hU : IsGoodCover U)
    (hcov : ∀ x : X, ∃ i : I, x ∈ U i) :
    Additive (CechH1 U _root_.Circle) →+ CechH2Colim X ℤ :=
  (CechH2Colim.toCechH2Colim U hcov).comp (principalCircleChernCechH2Hom hU)

/-- **Exactness at `Ȟ¹(U; U(1))` (`principalCircleChernCechH2Hom_eq_zero_iff`, Bean `qou-bvxd` 4a & 4c):**
On a good cover `U`, a principal $U(1)$-bundle class `[c] ∈ CechH1 U Circle` has vanishing first
Chern class in `CechH2 U ℤ` **if and only if** `c` lifts to a real `TransitionCocycle U (Multiplicative ℝ)`. -/
theorem principalCircleChernCechH2Hom_eq_zero_iff {U : I → Opens X} (hU : IsGoodCover U)
    (c : TransitionCocycle U _root_.Circle) :
    principalCircleChernCechH2Hom hU (Additive.ofMul (CechH1.mk c)) = 0 ↔
      ∃ η : TransitionCocycle U (Multiplicative ℝ),
        ∀ (i j : I) (x : (U i ⊓ U j : Opens X)),
          _root_.Circle.exp (Multiplicative.toAdd (η.g i j x)) = c.g i j x := by
  rw [principalCircleChernCechH2Hom_mk, principalCircleChernOnCocycle,
    cechGerbeH2IntEquivCechH2_eq_zero_iff, chernH2OfGoodOverlapCover, chernH2_eq_one_iff]
  constructor
  · rintro ⟨η', hη'⟩
    refine ⟨(transitionCocycleEquivOneCocycle U (Multiplicative ℝ)).symm η', fun i j x => ?_⟩
    have h := congrArg (fun F : C((U i ⊓ U j : Opens X), _root_.Circle) => F x)
      (hη' i j (homOfLE inf_le_left) (homOfLE inf_le_right))
    exact h
  · rintro ⟨η, hη⟩
    refine ⟨transitionCocycleEquivOneCocycle U (Multiplicative ℝ) η, fun i j T a b => ?_⟩
    apply ContinuousMap.ext
    intro x
    exact hη i j ⟨x.1, a.le x.2, b.le x.2⟩

/-- Located-cut certificate routing `nullHomotopicRealLift`: its induced integer Čech 2-cocycle
class agrees with `chernH2 γ ξ hξ` for every real lift `(ξ, hξ)`, and on every triple overlap point
`x ∈ U i ⊓ U j ⊓ U k` its exact integer 2-cocycle value converges as a constant rational sequence
cut (`QOU.Core.CutLimit.ConvergesTo`). -/
def nullHomotopicRealLift_chernCocycle_convergesTo {U : I → Opens X}
    (hU : IsGoodOverlapCover U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U) :
    PLift
      ((∀ (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
          (hξ : IsRealLift γ ξ),
          chernH2 γ (nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ)
            (isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ) =
            chernH2 γ ξ hξ) ∧
        ∀ (i j k : I) (x : (U i ⊓ U j ⊓ U k : Opens X)),
          let v : ℤ :=
            (twoCocycleToCechTwoCocycleInt
              (chernCocycle γ (nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ)
                (isRealLift_nullHomotopicRealLift hU.hasNullHomotopicOverlaps γ))).1 i j k x
          QOU.Core.CutLimit.ConvergesTo (fun _ : ℕ => (v : ℚ)) (v : ℚ)) :=
  ⟨⟨fun ξ hξ => chernH2OfGoodOverlapCover_eq_chernH2 hU γ ξ hξ,
    fun _ _ _ _ => QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
      rw [sub_self, abs_zero, zero_div]⟩⟩

end PrincipalCircleChernBridge

end CechChernGoodCoverLift
