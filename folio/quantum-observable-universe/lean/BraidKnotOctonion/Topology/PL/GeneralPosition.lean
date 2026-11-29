/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Topology.LocallyConstant.Basic
import BraidKnotOctonion.Topology.PL.SignedIntersection

set_option autoImplicit false

/-!
# General position is dense, and crossing signs are locally constant

Two facts used to remove the general-position hypotheses from the PL linking number.

## Density

For a finite type `σ` and a nonzero real polynomial `P` in the variables `σ`, the set where `P`
does not vanish is open and dense in `σ → ℝ` (`dense_eval_ne_zero`). The proof is the identity
theorem: `x ↦ P(x)` is analytic on the connected space `σ → ℝ`, so if it vanished on an open set
it would vanish everywhere, and a polynomial over an infinite domain that vanishes everywhere is
zero (`MvPolynomial.funext`). A finite family of nonzero polynomials is handled through their
product (`dense_forall_eval_ne_zero`).

For point configurations `x : ι → ℝ³` the orientation `det4 (x i) (x j) (x k) (x l)` is a
polynomial in the coordinates, nonzero when `i, j, k, l` are distinct (`det4Poly_ne_zero`). Hence
configurations in which every four distinct points are affinely independent are open and dense
(`dense_generalPosition`, `isOpen_generalPosition`).

## Local constancy of crossing signs

`iota p q a b c` depends only on the signs of five orientations. Each is a continuous function of
the five points, so while all five are nonzero `iota` does not change under a small perturbation of
the points: as a filter statement along any continuous family (`iota_eventually_eq_of_continuousAt`),
at a point of `(ℝ³)⁵` (`iota_eventually_eq`), with an explicit radius (`iota_locally_const`), and
along a preconnected set of parameters, such as a path (`iota_eq_of_isPreconnected`).

Everything is proved; nothing is assumed.
-/

namespace QOU.MathlibExt.PL

open Filter Topology MvPolynomial

/-! ### Density of the complement of polynomial zero sets -/

section Density

variable {σ : Type*} [Fintype σ]

/-- Evaluation of a real polynomial is analytic on `σ → ℝ`. -/
theorem analyticAt_mvPolynomial_eval (P : MvPolynomial σ ℝ) (x : σ → ℝ) :
    AnalyticAt ℝ (fun y : σ → ℝ => eval y P) x := by
  induction P using MvPolynomial.induction_on with
  | C a => simpa using (analyticAt_const : AnalyticAt ℝ (fun _ : σ → ℝ => a) x)
  | add p q hp hq => simpa using hp.add hq
  | mul_X p i hp =>
    have hi : AnalyticAt ℝ (fun y : σ → ℝ => y i) x :=
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : σ => ℝ) i).analyticAt x
    simpa using hp.mul hi

/-- Evaluation of a real polynomial is continuous on `σ → ℝ`. -/
theorem continuous_mvPolynomial_eval (P : MvPolynomial σ ℝ) :
    Continuous (fun y : σ → ℝ => eval y P) :=
  continuous_iff_continuousAt.2 fun x => (analyticAt_mvPolynomial_eval P x).continuousAt

/-- A real polynomial that vanishes on a neighbourhood of one point is zero. -/
theorem mvPolynomial_eq_zero_of_eventually {P : MvPolynomial σ ℝ} {x₀ : σ → ℝ}
    (h : ∀ᶠ y in 𝓝 x₀, eval y P = 0) : P = 0 := by
  have hA : AnalyticOnNhd ℝ (fun y : σ → ℝ => eval y P) Set.univ :=
    fun x _ => analyticAt_mvPolynomial_eval P x
  have hEq := hA.eqOn_zero_of_preconnected_of_eventuallyEq_zero isPreconnected_univ
    (Set.mem_univ x₀) h
  apply MvPolynomial.funext
  intro x
  simpa using hEq (Set.mem_univ x)

/-- The non-vanishing set of a real polynomial is open. -/
theorem isOpen_eval_ne_zero (P : MvPolynomial σ ℝ) :
    IsOpen {x : σ → ℝ | eval x P ≠ 0} :=
  isOpen_ne_fun (continuous_mvPolynomial_eval P) continuous_const

/-- **The complement of the zero set of a nonzero real polynomial is dense.** -/
theorem dense_eval_ne_zero {P : MvPolynomial σ ℝ} (hP : P ≠ 0) :
    Dense {x : σ → ℝ | eval x P ≠ 0} := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  by_contra hcon
  apply hP
  apply mvPolynomial_eq_zero_of_eventually (x₀ := x)
  filter_upwards [hU.mem_nhds hx] with y hy
  by_contra hne
  exact hcon ⟨y, hy, hne⟩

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

/-! ### Orientations as polynomials, and generic point configurations -/

section Configurations

variable {ι : Type*}

/-- The coordinate `c` of the point `a`, as a polynomial in all coordinates of a configuration. -/
noncomputable abbrev cX (a : ι) (c : Fin 3) : MvPolynomial (ι × Fin 3) ℝ := X (a, c)

/-- `det4` of the points `i, j, k, l` of a configuration, as a polynomial in its coordinates. -/
noncomputable def det4Poly (i j k l : ι) : MvPolynomial (ι × Fin 3) ℝ :=
  (cX j 0 - cX i 0) * ((cX k 1 - cX i 1) * (cX l 2 - cX i 2) - (cX k 2 - cX i 2) * (cX l 1 - cX i 1)) -
  (cX j 1 - cX i 1) * ((cX k 0 - cX i 0) * (cX l 2 - cX i 2) - (cX k 2 - cX i 2) * (cX l 0 - cX i 0)) +
  (cX j 2 - cX i 2) * ((cX k 0 - cX i 0) * (cX l 1 - cX i 1) - (cX k 1 - cX i 1) * (cX l 0 - cX i 0))

/-- The coordinates of a configuration of points of `ℝ³`, as one vector. -/
def coords (x : ι → Fin 3 → ℝ) : ι × Fin 3 → ℝ := fun p => x p.1 p.2

theorem eval_det4Poly (x : ι → Fin 3 → ℝ) (i j k l : ι) :
    eval (coords x) (det4Poly i j k l) = det4 (x i) (x j) (x k) (x l) := by
  simp [det4Poly, det4, coords, cX]

/-- Four indices are pairwise distinct. -/
def Distinct4 (i j k l : ι) : Prop :=
  i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l ∧ k ≠ l

instance [DecidableEq ι] (i j k l : ι) : Decidable (Distinct4 i j k l) := by
  unfold Distinct4; infer_instance

/-- `det4Poly i j k l` is a nonzero polynomial when the four indices are distinct: placing
`i, j, k, l` at `0, e₀, e₁, e₂` gives orientation `1`. -/
theorem det4Poly_ne_zero [DecidableEq ι] {i j k l : ι} (h : Distinct4 i j k l) :
    det4Poly i j k l ≠ 0 := by
  obtain ⟨hij, hik, hil, hjk, hjl, hkl⟩ := h
  intro h0
  let x : ι → Fin 3 → ℝ := fun a =>
    if a = j then ![1, 0, 0] else if a = k then ![0, 1, 0] else if a = l then ![0, 0, 1] else 0
  have hxi : x i = 0 := by simp [x, hij, hik, hil]
  have hxj : x j = ![1, 0, 0] := by simp [x]
  have hxk : x k = ![0, 1, 0] := by simp [x, hjk.symm]
  have hxl : x l = ![0, 0, 1] := by simp [x, hjl.symm, hkl.symm]
  have h1 := eval_det4Poly x i j k l
  rw [h0, map_zero, hxi, hxj, hxk, hxl] at h1
  simp [det4] at h1

/-- Rearranging the coordinates of a configuration is a homeomorphism. -/
def coordsHomeomorph : (ι → Fin 3 → ℝ) ≃ₜ (ι × Fin 3 → ℝ) where
  toFun := coords
  invFun y a c := y (a, c)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun p => (continuous_apply p.2).comp (continuous_apply p.1)
  continuous_invFun := continuous_pi fun a => continuous_pi fun c => continuous_apply (a, c)

variable [Fintype ι] [DecidableEq ι]

/-- **Configurations avoiding finitely many coplanarities are dense.** For any finite set `Q` of
quadruples of distinct indices, the configurations `x : ι → ℝ³` with `det4 ≠ 0` on every
quadruple of `Q` are dense. -/
theorem dense_det4_ne_zero (Q : Finset (ι × ι × ι × ι))
    (hQ : ∀ t ∈ Q, Distinct4 t.1 t.2.1 t.2.2.1 t.2.2.2) :
    Dense {x : ι → Fin 3 → ℝ | ∀ t ∈ Q, det4 (x t.1) (x t.2.1) (x t.2.2.1) (x t.2.2.2) ≠ 0} := by
  have hd := dense_forall_eval_ne_zero Q (fun t => det4Poly t.1 t.2.1 t.2.2.1 t.2.2.2)
    fun t ht => det4Poly_ne_zero (hQ t ht)
  have := hd.preimage (coordsHomeomorph (ι := ι)).isOpenMap
  convert this using 1
  ext x
  simp [coordsHomeomorph, eval_det4Poly]

omit [DecidableEq ι] in
/-- Configurations avoiding finitely many coplanarities form an open set. -/
theorem isOpen_det4_ne_zero (Q : Finset (ι × ι × ι × ι)) :
    IsOpen {x : ι → Fin 3 → ℝ | ∀ t ∈ Q, det4 (x t.1) (x t.2.1) (x t.2.2.1) (x t.2.2.2) ≠ 0} := by
  have := (isOpen_forall_eval_ne_zero Q
    (fun t => det4Poly t.1 t.2.1 t.2.2.1 t.2.2.2)).preimage (coordsHomeomorph (ι := ι)).continuous
  convert this using 1
  ext x
  simp [coordsHomeomorph, eval_det4Poly]

/-- The finite set of all quadruples of distinct indices. -/
noncomputable def distinctQuads : Finset (ι × ι × ι × ι) :=
  Finset.univ.filter fun t => Distinct4 t.1 t.2.1 t.2.2.1 t.2.2.2

theorem mem_distinctQuads {t : ι × ι × ι × ι} :
    t ∈ distinctQuads ↔ Distinct4 t.1 t.2.1 t.2.2.1 t.2.2.2 := by
  classical
  simp [distinctQuads]

/-- A configuration is in **general position** when every four distinct points of it are
affinely independent. -/
def GeneralPosition (x : ι → Fin 3 → ℝ) : Prop :=
  ∀ i j k l, Distinct4 i j k l → det4 (x i) (x j) (x k) (x l) ≠ 0

lemma generalPosition_iff (x : ι → Fin 3 → ℝ) :
    GeneralPosition x ↔
      ∀ t ∈ (distinctQuads : Finset (ι × ι × ι × ι)),
        det4 (x t.1) (x t.2.1) (x t.2.2.1) (x t.2.2.2) ≠ 0 := by
  constructor
  · intro h t ht
    exact h _ _ _ _ (mem_distinctQuads.1 ht)
  · intro h i j k l hd
    exact h (i, j, k, l) (mem_distinctQuads.2 hd)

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

/-- Every configuration has configurations in general position arbitrarily close to it. -/
theorem exists_generalPosition_near (x : ι → Fin 3 → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ y, GeneralPosition y ∧ dist x y < ε := by
  obtain ⟨y, hy, hd⟩ := Metric.mem_closure_iff.1 (dense_generalPosition (ι := ι) x) ε hε
  exact ⟨y, hy, hd⟩

end Configurations

/-! ### Crossing signs are locally constant -/

section LocalConstancy

/-- `det4` of four continuous families of points is continuous. -/
theorem continuous_det4 {X : Type*} [TopologicalSpace X] {a b c d : X → Fin 3 → ℝ}
    (ha : Continuous a) (hb : Continuous b) (hc : Continuous c) (hd : Continuous d) :
    Continuous fun t => det4 (a t) (b t) (c t) (d t) := by
  unfold det4
  fun_prop

/-- `det4` of four families of points continuous at `t₀` is continuous at `t₀`. -/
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

/-- The sign of a function continuous at a point where it is nonzero is locally constant. -/
theorem posB_eventually_eq {X : Type*} [TopologicalSpace X] {f : X → ℝ} {t₀ : X}
    (hf : ContinuousAt f t₀) (h0 : f t₀ ≠ 0) : ∀ᶠ t in 𝓝 t₀, posB (f t) = posB (f t₀) := by
  rcases lt_or_gt_of_ne h0 with h | h
  · filter_upwards [hf.eventually (gt_mem_nhds h)] with t ht
    simp [posB, not_lt.2 ht.le, not_lt.2 h.le]
  · filter_upwards [hf.eventually (lt_mem_nhds h)] with t ht
    simp [posB, ht, h]

/-- **Crossing signs are locally constant along continuous families.** If five families of
points are continuous at `t₀` and the five orientations that `iota` reads are nonzero at `t₀`, then
`iota` is constant near `t₀`. -/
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

/-- Five points of `ℝ³`. -/
abbrev Pt5 : Type :=
  (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ)

/-- **Crossing signs are locally constant** at a point of `(ℝ³)⁵` where the five orientations
that `iota` reads are nonzero. -/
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

/-- **Crossing signs are locally constant**, with an explicit radius: moving each of the five
points by less than `ε` does not change `iota`. -/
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

/-- **Crossing signs are constant along a preconnected family**, e.g. a path: if five families of
points are continuous and the five orientations that `iota` reads stay nonzero on a preconnected
set `S` of parameters, then `iota` takes the same value at any two parameters in `S`. -/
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
