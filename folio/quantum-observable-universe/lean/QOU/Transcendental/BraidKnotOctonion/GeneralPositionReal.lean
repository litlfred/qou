/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GeneralPosition
import BraidKnotOctonion.Topology.PL.SignedIntersection
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Topology.Algebra.Polynomial

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Euclidean-`ℝ³` topological & metric wrappers for `GeneralPosition`

Derives `dense_eval_ne_zero`, `dense_generalPosition`, `isOpen_generalPosition`,
`exists_generalPosition_near`, and `iota_eventually_eq_of_continuousAt` over `ℝ` directly from
the constructive `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` theorems in
`BraidKnotOctonion.Topology.PL.GeneralPosition` (`0` `AnalyticAt` imports).
-/

namespace QOU.MathlibExt.PL

open Filter Topology MvPolynomial

section Density

variable {σ : Type*} [Fintype σ]

/-- Evaluation of a real multivariate polynomial is continuous on `σ → ℝ`. -/
theorem continuous_mvPolynomial_eval (P : MvPolynomial σ ℝ) :
    Continuous (fun y : σ → ℝ => eval y P) := by
  induction P using MvPolynomial.induction_on with
  | C a => simpa only [eval_C] using continuous_const
  | add p q hp hq => simp only [map_add]; exact hp.add hq
  | mul_X p i hp =>
    simp only [map_mul, eval_X]; exact hp.mul (continuous_apply i)

/-- The non-vanishing set of a real polynomial is open. -/
theorem isOpen_eval_ne_zero (P : MvPolynomial σ ℝ) :
    IsOpen {x : σ → ℝ | eval x P ≠ 0} :=
  isOpen_ne_fun (continuous_mvPolynomial_eval P) continuous_const

/-- **The complement of the zero set of a nonzero real polynomial is dense** (proved from
`exists_eval_ne_zero_near_field`, without `AnalyticAt`). -/
theorem dense_eval_ne_zero {P : MvPolynomial σ ℝ} (hP : P ≠ 0) :
    Dense {x : σ → ℝ | eval x P ≠ 0} := by
  rw [Metric.dense_iff]
  intro x ε hε
  obtain ⟨y, hy_box, hy_ne⟩ := exists_eval_ne_zero_near_field hP x hε
  refine ⟨y, ?_, hy_ne⟩
  rw [Metric.mem_ball, dist_pi_lt_iff hε]
  intro i
  simpa [Real.dist_eq] using hy_box i

/-- **The complement of finitely many zero sets of nonzero real polynomials is dense.** -/
theorem dense_forall_eval_ne_zero {ι : Type*} (s : Finset ι) (P : ι → MvPolynomial σ ℝ)
    (hP : ∀ i ∈ s, P i ≠ 0) :
    Dense {x : σ → ℝ | ∀ i ∈ s, eval x (P i) ≠ 0} := by
  have hprod : (∏ i ∈ s, P i) ≠ 0 := Finset.prod_ne_zero_iff.2 hP
  refine Dense.mono ?_ (dense_eval_ne_zero hprod)
  intro x hx
  simpa [map_prod, Finset.prod_ne_zero_iff] using hx

/-- The complement of finitely many polynomial zero sets is open. -/
theorem isOpen_forall_eval_ne_zero {ι : Type*} (s : Finset ι) (P : ι → MvPolynomial σ ℝ) :
    IsOpen {x : σ → ℝ | ∀ i ∈ s, eval x (P i) ≠ 0} := by
  have : {x : σ → ℝ | ∀ i ∈ s, eval x (P i) ≠ 0} = ⋂ i ∈ s, {x | eval x (P i) ≠ 0} := by
    ext x; simp
  rw [this]
  exact isOpen_biInter_finset fun i _ => isOpen_eval_ne_zero (P i)

end Density

section Configurations

variable {ι : Type*}

/-- Rearranging the coordinates of a configuration in `ℝ³` is a homeomorphism. -/
def coordsHomeomorph : (ι → Fin 3 → ℝ) ≃ₜ (ι × Fin 3 → ℝ) where
  toFun := coordsR
  invFun y a c := y (a, c)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun p => (continuous_apply p.2).comp (continuous_apply p.1)
  continuous_invFun := continuous_pi fun a => continuous_pi fun c => continuous_apply (a, c)

variable [Fintype ι] [DecidableEq ι]

theorem dense_det4_ne_zero (Q : Finset (ι × ι × ι × ι))
    (hQ : ∀ t ∈ Q, Distinct4 t.1 t.2.1 t.2.2.1 t.2.2.2) :
    Dense {x : ι → Fin 3 → ℝ | ∀ t ∈ Q, det4 (x t.1) (x t.2.1) (x t.2.2.1) (x t.2.2.2) ≠ 0} := by
  have hd := dense_forall_eval_ne_zero Q (fun t => det4PolyR (R := ℝ) t.1 t.2.1 t.2.2.1 t.2.2.2)
    fun t ht => det4PolyR_ne_zero (hQ t ht)
  have := hd.preimage (coordsHomeomorph (ι := ι)).isOpenMap
  have hc : ∀ x : ι → Fin 3 → ℝ, coordsHomeomorph x = coordsR x := fun _ => rfl
  convert this using 1
  ext x
  simp [hc, eval_det4PolyR, det4R, det4]

omit [DecidableEq ι] in
theorem isOpen_det4_ne_zero (Q : Finset (ι × ι × ι × ι)) :
    IsOpen {x : ι → Fin 3 → ℝ | ∀ t ∈ Q, det4 (x t.1) (x t.2.1) (x t.2.2.1) (x t.2.2.2) ≠ 0} := by
  have := (isOpen_forall_eval_ne_zero Q
    (fun t => det4PolyR (R := ℝ) t.1 t.2.1 t.2.2.1 t.2.2.2)).preimage
      (coordsHomeomorph (ι := ι)).continuous
  have hc : ∀ x : ι → Fin 3 → ℝ, coordsHomeomorph x = coordsR x := fun _ => rfl
  convert this using 1
  ext x
  simp [hc, eval_det4PolyR, det4R, det4]

/-- **Configurations in general position are dense.** -/
theorem dense_generalPosition : Dense {x : ι → Fin 3 → ℝ | GeneralPosition x} := by
  have := dense_det4_ne_zero (ι := ι) distinctQuads fun t ht => mem_distinctQuads.1 ht
  convert this using 1
  ext x
  exact generalPosition_iff x

/-- Configurations in general position form an open set. -/
theorem isOpen_generalPosition : IsOpen {x : ι → Fin 3 → ℝ | GeneralPosition x} := by
  have := isOpen_det4_ne_zero (ι := ι) distinctQuads
  convert this using 1
  ext x
  exact generalPosition_iff x

/-- Every configuration in `ℝ³` has configurations in general position arbitrarily close to it. -/
theorem exists_generalPosition_near (x : ι → Fin 3 → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ y, GeneralPosition y ∧ dist x y < ε := by
  obtain ⟨y, hy, hd⟩ := Metric.mem_closure_iff.1 (dense_generalPosition (ι := ι) x) ε hε
  exact ⟨y, hy, hd⟩

end Configurations

section LocalConstancy

theorem continuous_det4 {X : Type*} [TopologicalSpace X] {a b c d : X → Fin 3 → ℝ}
    (ha : Continuous a) (hb : Continuous b) (hc : Continuous c) (hd : Continuous d) :
    Continuous fun t => det4 (a t) (b t) (c t) (d t) := by
  unfold det4
  fun_prop

theorem continuousAt_det4 {X : Type*} [TopologicalSpace X] {a b c d : X → Fin 3 → ℝ} {t₀ : X}
    (ha : ContinuousAt a t₀) (hb : ContinuousAt b t₀) (hc : ContinuousAt c t₀)
    (hd : ContinuousAt d t₀) :
    ContinuousAt (fun t => det4 (a t) (b t) (c t) (d t)) t₀ := by
  have hD : Continuous fun z : (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) =>
      det4 z.1 z.2.1 z.2.2.1 z.2.2.2 :=
    continuous_det4 continuous_fst (continuous_fst.comp continuous_snd)
      (continuous_fst.comp (continuous_snd.comp continuous_snd))
      (continuous_snd.comp (continuous_snd.comp continuous_snd))
  exact hD.continuousAt.comp (ha.prodMk (hb.prodMk (hc.prodMk hd)))

theorem posB_eventually_eq {X : Type*} [TopologicalSpace X] {f : X → ℝ} {t₀ : X}
    (hf : ContinuousAt f t₀) (h0 : f t₀ ≠ 0) : ∀ᶠ t in 𝓝 t₀, posB (f t) = posB (f t₀) := by
  rcases lt_or_gt_of_ne h0 with h | h
  · filter_upwards [hf.eventually (gt_mem_nhds h)] with t ht
    simp [posB, not_lt.2 ht.le, not_lt.2 h.le]
  · filter_upwards [hf.eventually (lt_mem_nhds h)] with t ht
    simp [posB, ht, h]

theorem iota_eventually_eq_of_continuousAt {X : Type*} [TopologicalSpace X]
    {p q a b c : X → Fin 3 → ℝ} {t₀ : X}
    (hp : ContinuousAt p t₀) (hq : ContinuousAt q t₀) (ha : ContinuousAt a t₀)
    (hb : ContinuousAt b t₀) (hc : ContinuousAt c t₀)
    (h1 : det4 (a t₀) (b t₀) (c t₀) (p t₀) ≠ 0) (h2 : det4 (a t₀) (b t₀) (c t₀) (q t₀) ≠ 0)
    (h3 : det4 (p t₀) (q t₀) (a t₀) (b t₀) ≠ 0) (h4 : det4 (p t₀) (q t₀) (b t₀) (c t₀) ≠ 0)
    (h5 : det4 (p t₀) (q t₀) (c t₀) (a t₀) ≠ 0) :
    ∀ᶠ t in 𝓝 t₀, iota (p t) (q t) (a t) (b t) (c t) = iota (p t₀) (q t₀) (a t₀) (b t₀) (c t₀) := by
  filter_upwards [posB_eventually_eq (continuousAt_det4 ha hb hc hp) h1,
    posB_eventually_eq (continuousAt_det4 ha hb hc hq) h2,
    posB_eventually_eq (continuousAt_det4 hp hq ha hb) h3,
    posB_eventually_eq (continuousAt_det4 hp hq hb hc) h4,
    posB_eventually_eq (continuousAt_det4 hp hq hc ha) h5] with t e1 e2 e3 e4 e5
  unfold iota
  rw [e1, e2, e3, e4, e5]

abbrev Pt5 : Type :=
  (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ)

theorem iota_eventually_eq {p q a b c : Fin 3 → ℝ}
    (h1 : det4 a b c p ≠ 0) (h2 : det4 a b c q ≠ 0) (h3 : det4 p q a b ≠ 0)
    (h4 : det4 p q b c ≠ 0) (h5 : det4 p q c a ≠ 0) :
    ∀ᶠ z in 𝓝 (p, q, a, b, c),
      iota z.1 z.2.1 z.2.2.1 z.2.2.2.1 z.2.2.2.2 = iota p q a b c := by
  have c1 : Continuous fun z : Pt5 => z.1 := continuous_fst
  have c2 : Continuous fun z : Pt5 => z.2.1 := continuous_fst.comp continuous_snd
  have c3 : Continuous fun z : Pt5 => z.2.2.1 :=
    continuous_fst.comp (continuous_snd.comp continuous_snd)
  have c4 : Continuous fun z : Pt5 => z.2.2.2.1 :=
    continuous_fst.comp (continuous_snd.comp (continuous_snd.comp continuous_snd))
  have c5 : Continuous fun z : Pt5 => z.2.2.2.2 :=
    continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_snd))
  exact iota_eventually_eq_of_continuousAt (X := Pt5) (t₀ := (p, q, a, b, c))
    c1.continuousAt c2.continuousAt c3.continuousAt c4.continuousAt c5.continuousAt
    h1 h2 h3 h4 h5

theorem iota_locally_const {p q a b c : Fin 3 → ℝ}
    (h1 : det4 a b c p ≠ 0) (h2 : det4 a b c q ≠ 0) (h3 : det4 p q a b ≠ 0)
    (h4 : det4 p q b c ≠ 0) (h5 : det4 p q c a ≠ 0) :
    ∃ ε > 0, ∀ p' q' a' b' c' : Fin 3 → ℝ, dist p' p < ε → dist q' q < ε → dist a' a < ε →
      dist b' b < ε → dist c' c < ε → iota p' q' a' b' c' = iota p q a b c := by
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 (iota_eventually_eq h1 h2 h3 h4 h5)
  refine ⟨ε, hε, fun p' q' a' b' c' dp dq da db dc => ?_⟩
  refine hball (y := (p', q', a', b', c')) ?_
  simp only [Prod.dist_eq, max_lt_iff]
  exact ⟨dp, dq, da, db, dc⟩

theorem iota_eq_of_isPreconnected {X : Type*} [TopologicalSpace X]
    {p q a b c : X → Fin 3 → ℝ} (hp : Continuous p) (hq : Continuous q) (ha : Continuous a)
    (hb : Continuous b) (hc : Continuous c) {S : Set X} (hS : IsPreconnected S)
    (h1 : ∀ t ∈ S, det4 (a t) (b t) (c t) (p t) ≠ 0) (h2 : ∀ t ∈ S, det4 (a t) (b t) (c t) (q t) ≠ 0)
    (h3 : ∀ t ∈ S, det4 (p t) (q t) (a t) (b t) ≠ 0) (h4 : ∀ t ∈ S, det4 (p t) (q t) (b t) (c t) ≠ 0)
    (h5 : ∀ t ∈ S, det4 (p t) (q t) (c t) (a t) ≠ 0) {s t : X} (hs : s ∈ S) (ht : t ∈ S) :
    iota (p s) (q s) (a s) (b s) (c s) = iota (p t) (q t) (a t) (b t) (c t) := by
  haveI : PreconnectedSpace S := Subtype.preconnectedSpace hS
  let f : S → ℤ := fun u => iota (p u) (q u) (a u) (b u) (c u)
  have hf : IsLocallyConstant f := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro u
    exact iota_eventually_eq_of_continuousAt (X := S) (t₀ := u)
      (p := fun v => p v) (q := fun v => q v) (a := fun v => a v) (b := fun v => b v)
      (c := fun v => c v)
      (hp.comp continuous_subtype_val).continuousAt (hq.comp continuous_subtype_val).continuousAt
      (ha.comp continuous_subtype_val).continuousAt (hb.comp continuous_subtype_val).continuousAt
      (hc.comp continuous_subtype_val).continuousAt
      (h1 u u.2) (h2 u u.2) (h3 u u.2) (h4 u u.2) (h5 u u.2)
  exact hf.apply_eq_of_preconnectedSpace ⟨s, hs⟩ ⟨t, ht⟩

end LocalConstancy

end QOU.MathlibExt.PL
