import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Topology.Covering
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The `d`-fold power map of the circle is a covering map

For `d > 0`, the map `powMap d : S¹ → S¹`, `u ↦ u ^ d`, is a covering map whose
fibres have exactly `d` points:

* `powMap_isEvenlyCovered` — every `x ∈ S¹` is evenly covered with fibre `Fin d`;
* `powMap_isCoveringMap` — `powMap d` is a covering map;
* `powMap_fiber_card` — `Nat.card (powMap d ⁻¹' {x}) = d`.

The trivialisation over `U = S¹ ∖ {−x}` is explicit: with `c = x ^ (1/d)` and the
principal root `r(v) = v ^ (1/d)` (continuous on the slit plane, which contains
`u / x` for `u ∈ U`), the sheets are `w · c · r(u / x)` for `w` a `d`-th root of
unity, and the sheet of `y` is `y / (c · r(y ^ d / x))`.

We also prove that a covering map stays a covering map after taking a product with
the identity of any space (`isCoveringMap_prodMap_id`), with the same fibre
cardinality (`prodMap_id_fiber_card`).

Archimedean by construction (complex powers), so it sits under `QOU/Transcendental/`.
-/

namespace QOU.Transcendental.Topology.CirclePowCovering

open Complex Topology

/-! ## Products with the identity -/

section Prod

variable {E X Y : Type*} [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace Y]
  {f : E → X}

/-- If `x` is evenly covered by `f` with fibre `I`, then `(x, y)` is evenly covered by
`Prod.map f id` with fibre `I`. -/
theorem isEvenlyCovered_prodMap_id {I : Type*} [TopologicalSpace I] {x : X}
    (h : IsEvenlyCovered f x I) (y : Y) :
    IsEvenlyCovered (Prod.map f (id : Y → Y)) (x, y) I := by
  obtain ⟨hI, U, hxU, hU, hfU, H, hH⟩ := h
  refine ⟨hI, U ×ˢ Set.univ, ⟨hxU, trivial⟩, hU.prod isOpen_univ, ?_, ?_⟩
  · exact (hfU.prod isOpen_univ : IsOpen ((f ⁻¹' U) ×ˢ (Set.univ : Set Y)))
  · refine ⟨
      { toFun := fun p =>
          (⟨((H ⟨p.1.1, p.2.1⟩).1.1, p.1.2), ⟨(H ⟨p.1.1, p.2.1⟩).1.2, trivial⟩⟩,
            (H ⟨p.1.1, p.2.1⟩).2)
        invFun := fun q =>
          ⟨((H.symm (⟨q.1.1.1, q.1.2.1⟩, q.2)).1, q.1.1.2),
            ⟨(H.symm (⟨q.1.1.1, q.1.2.1⟩, q.2)).2, trivial⟩⟩
        left_inv := fun p => by
          apply Subtype.ext
          simp only [Subtype.coe_eta, Prod.mk.eta, Homeomorph.symm_apply_apply]
        right_inv := fun q => by
          simp only [Subtype.coe_eta, Prod.mk.eta, Homeomorph.apply_symm_apply]
        continuous_toFun := by
          have hc : Continuous fun p : ↥(Prod.map f (id : Y → Y) ⁻¹' U ×ˢ Set.univ) =>
              H ⟨p.1.1, p.2.1⟩ :=
            H.continuous.comp (by fun_prop)
          refine Continuous.prodMk (Continuous.subtype_mk ?_ _) (continuous_snd.comp hc)
          exact Continuous.prodMk (continuous_subtype_val.comp (continuous_fst.comp hc))
            (by fun_prop)
        continuous_invFun := by
          have hc : Continuous fun q : ↥(U ×ˢ (Set.univ : Set Y)) × I =>
              H.symm (⟨q.1.1.1, q.1.2.1⟩, q.2) :=
            H.symm.continuous.comp (by fun_prop)
          exact Continuous.subtype_mk
            (Continuous.prodMk (continuous_subtype_val.comp hc) (by fun_prop)) _ }, ?_⟩
    intro p
    exact Prod.ext (hH _) rfl

/-- A covering map times the identity of any space is a covering map. -/
theorem isCoveringMap_prodMap_id (hf : IsCoveringMap f) :
    IsCoveringMap (Prod.map f (id : Y → Y)) := fun p =>
  (isEvenlyCovered_prodMap_id (hf p.1) p.2).to_isEvenlyCovered_preimage

/-- The fibre of `Prod.map f id` over `(x, y)` is in bijection with the fibre of `f`
over `x`. -/
def prodMapIdFiberEquiv (x : X) (y : Y) :
    ↥(Prod.map f (id : Y → Y) ⁻¹' {(x, y)}) ≃ ↥(f ⁻¹' {x}) where
  toFun p := ⟨p.1.1, congrArg Prod.fst p.2⟩
  invFun e := ⟨(e.1, y), by
    have h := e.2
    simp only [Set.mem_preimage, Set.mem_singleton_iff] at h
    simp [h]⟩
  left_inv p := by
    apply Subtype.ext
    exact Prod.ext rfl (congrArg Prod.snd p.2).symm
  right_inv e := rfl

omit [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace Y] in
/-- The fibre of `Prod.map f id` over `(x, y)` has the cardinality of the fibre of `f`
over `x`. -/
theorem prodMap_id_fiber_card (x : X) (y : Y) :
    Nat.card ↥(Prod.map f (id : Y → Y) ⁻¹' {(x, y)}) = Nat.card ↥(f ⁻¹' {x}) :=
  Nat.card_congr (prodMapIdFiberEquiv x y)

end Prod

/-! ## The power map of the circle -/

/-- The unit circle `S¹ ⊂ ℂ`. -/
abbrev S1 : Set ℂ := Metric.sphere 0 1

theorem mem_S1_iff {z : ℂ} : z ∈ S1 ↔ ‖z‖ = 1 := by simp

/-- The `d`-th power map `S¹ → S¹`. -/
def powMap (d : ℕ) : S1 → S1 := fun u =>
  ⟨(u : ℂ) ^ d, by
    have h : ‖(u : ℂ)‖ = 1 := mem_S1_iff.mp u.2
    simp [norm_pow, h]⟩

@[simp] theorem powMap_coe (d : ℕ) (u : S1) : (powMap d u : ℂ) = (u : ℂ) ^ d := rfl

theorem continuous_powMap (d : ℕ) : Continuous (powMap d) :=
  Continuous.subtype_mk (continuous_subtype_val.pow d) _

/-- If `‖y ^ d‖ = 1` with `d ≠ 0` then `‖y‖ = 1`. -/
theorem norm_eq_one_of_pow {d : ℕ} (hd : d ≠ 0) {y : ℂ} (h : ‖y ^ d‖ = 1) : ‖y‖ = 1 := by
  rw [norm_pow] at h
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hd).mp h

/-- A point of the unit circle other than `-1` lies in the slit plane. -/
theorem mem_slitPlane_of_S1 {v : ℂ} (hv : ‖v‖ = 1) (hne : v ≠ -1) : v ∈ slitPlane := by
  rw [mem_slitPlane_iff]
  by_contra hcon
  push_neg at hcon
  obtain ⟨hre, him⟩ := hcon
  have hsq : v.re * v.re + v.im * v.im = 1 := by
    rw [← Complex.normSq_apply, Complex.normSq_eq_norm_sq, hv, one_pow]
  rw [him, mul_zero, add_zero] at hsq
  have : v.re = -1 := by nlinarith
  exact hne (Complex.ext (by simp [this]) (by simp [him]))

/-- The principal `d`-th root. -/
noncomputable def root (d : ℕ) (v : ℂ) : ℂ := v ^ ((d : ℂ)⁻¹)

theorem root_pow {d : ℕ} (hd : d ≠ 0) (v : ℂ) : root d v ^ d = v := cpow_nat_inv_pow v hd

theorem root_ne_zero {d : ℕ} (hd : d ≠ 0) {v : ℂ} (hv : v ≠ 0) : root d v ≠ 0 := by
  intro h
  apply hv
  rw [← root_pow hd v, h, zero_pow hd]

/-- The `d`-th roots of unity in `ℂ`, as a subspace. -/
abbrev Roots (d : ℕ) : Type := {w : ℂ // w ^ d = 1}

/-- The roots of unity are in bijection with `Fin d`. -/
noncomputable def rootsEquivFin (d : ℕ) (hd : 0 < d) : Roots d ≃ Fin d :=
  haveI : NeZero d := ⟨hd.ne'⟩
  ((Equiv.subtypeEquivRight fun _ => (Polynomial.mem_nthRoots hd).symm).trans
    (rootsOfUnityEquivNthRoots ℂ d).symm).trans
    (Fintype.equivFinOfCardEq (Complex.card_rootsOfUnity d))

instance (d : ℕ) [NeZero d] : Finite (Roots d) :=
  Finite.of_equiv _ (rootsEquivFin d (Nat.pos_of_neZero d)).symm

section Cover

variable {d : ℕ} (hd : 0 < d) (x : S1)

/-- The evenly covered neighbourhood `S¹ ∖ {−x}`. -/
def nbhd : Set S1 := {u | (u : ℂ) ≠ -(x : ℂ)}

theorem isOpen_nbhd : IsOpen (nbhd x) :=
  isOpen_ne_fun continuous_subtype_val continuous_const

theorem mem_nbhd_self : x ∈ nbhd x := by
  intro h
  have hx : (x : ℂ) ≠ 0 := by
    intro h0; have := mem_S1_iff.mp x.2; rw [h0, norm_zero] at this; exact zero_ne_one this
  apply hx
  have : (2 : ℂ) * x = 0 := by rw [two_mul]; nth_rewrite 1 [h]; ring
  simpa using this

theorem x_ne_zero : (x : ℂ) ≠ 0 := by
  intro h0; have := mem_S1_iff.mp x.2; rw [h0, norm_zero] at this; exact zero_ne_one this

/-- For `u ∈ S¹ ∖ {−x}`, the ratio `u / x` lies in the slit plane. -/
theorem div_mem_slitPlane {u : ℂ} (hu : ‖u‖ = 1) (hux : u ≠ -(x : ℂ)) :
    u / (x : ℂ) ∈ slitPlane := by
  have hx1 : ‖(x : ℂ)‖ = 1 := mem_S1_iff.mp x.2
  have hx0 : (x : ℂ) ≠ 0 := by
    intro h0; rw [h0, norm_zero] at hx1; exact zero_ne_one hx1
  apply mem_slitPlane_of_S1
  · rw [norm_div, hu, hx1, div_one]
  · intro h
    apply hux
    rw [div_eq_iff hx0] at h
    rw [h]; ring

/-- The fixed `d`-th root of `x`. -/
noncomputable def c (d : ℕ) (x : S1) : ℂ := root d x

/-- Local section of the sheet with label `w`. -/
noncomputable def sheet (d : ℕ) (x : S1) (u : ℂ) (w : ℂ) : ℂ := w * c d x * root d (u / x)

include hd in
theorem sheet_pow {u w : ℂ} (hw : w ^ d = 1) : sheet d x u w ^ d = u := by
  have hd' : d ≠ 0 := hd.ne'
  simp only [sheet, c, mul_pow, hw, root_pow hd', one_mul]
  field_simp [x_ne_zero x]

/-- The sheet label of a point. -/
noncomputable def label (d : ℕ) (x : S1) (y : ℂ) : ℂ := y / (c d x * root d (y ^ d / x))

include hd in
theorem c_ne_zero : c d x ≠ 0 := root_ne_zero hd.ne' (x_ne_zero x)

include hd in
theorem label_pow {y : ℂ} (hy : y ≠ 0) : label d x y ^ d = 1 := by
  have hd' : d ≠ 0 := hd.ne'
  have hx := x_ne_zero x
  have hyd : y ^ d ≠ 0 := pow_ne_zero _ hy
  simp only [label, c, div_pow, mul_pow, root_pow hd']
  field_simp

include hd in
theorem sheet_label {y : ℂ} (hy : y ≠ 0) : sheet d x (y ^ d) (label d x y) = y := by
  have hx := x_ne_zero x
  have hr : root d (y ^ d / x) ≠ 0 :=
    root_ne_zero hd.ne' (div_ne_zero (pow_ne_zero _ hy) hx)
  have hc := c_ne_zero hd x
  simp only [sheet, label]
  field_simp

include hd in
theorem label_sheet {u w : ℂ} (hw : w ^ d = 1) (hu : u ≠ 0) :
    label d x (sheet d x u w) = w := by
  have hx := x_ne_zero x
  have hr : root d (u / x) ≠ 0 := root_ne_zero hd.ne' (div_ne_zero hu hx)
  have hc := c_ne_zero hd x
  rw [label, sheet_pow hd x hw]
  simp only [sheet]
  field_simp

theorem ne_zero_of_S1 (u : S1) : (u : ℂ) ≠ 0 := by
  intro h0; have := mem_S1_iff.mp u.2; rw [h0, norm_zero] at this; exact zero_ne_one this

/-- The trivialisation `powMap⁻¹(S¹ ∖ {−x}) ≃ₜ (S¹ ∖ {−x}) × μ_d`. -/
noncomputable def triv : ↥(powMap d ⁻¹' nbhd x) ≃ₜ ↥(nbhd x) × Roots d where
  toFun p := (⟨powMap d p.1, p.2⟩, ⟨label d x p.1.1, label_pow hd x (ne_zero_of_S1 p.1)⟩)
  invFun q := ⟨⟨sheet d x q.1.1.1 q.2.1, by
      rw [mem_S1_iff]
      apply norm_eq_one_of_pow hd.ne'
      rw [sheet_pow hd x q.2.2]
      exact mem_S1_iff.mp q.1.1.2⟩, by
      change sheet d x q.1.1.1 q.2.1 ^ d ≠ -(x : ℂ)
      rw [sheet_pow hd x q.2.2]
      exact q.1.2⟩
  left_inv p := by
    apply Subtype.ext; apply Subtype.ext
    exact sheet_label hd x (ne_zero_of_S1 p.1)
  right_inv q := by
    refine Prod.ext (Subtype.ext (Subtype.ext ?_)) (Subtype.ext ?_)
    · exact sheet_pow hd x q.2.2
    · exact label_sheet hd x q.2.2 (ne_zero_of_S1 q.1.1)
  continuous_toFun := by
    refine Continuous.prodMk ?_ ?_
    · exact Continuous.subtype_mk ((continuous_powMap d).comp continuous_subtype_val) _
    · refine Continuous.subtype_mk ?_ _
      have hcont : Continuous fun p : ↥(powMap d ⁻¹' nbhd x) => root d ((p.1.1) ^ d / x) := by
        rw [continuous_iff_continuousAt]
        intro p
        refine ContinuousAt.comp (g := fun v : ℂ => v ^ ((d : ℂ)⁻¹)) ?_ ?_
        · apply continuousAt_cpow_const
          apply div_mem_slitPlane x
          · rw [norm_pow, mem_S1_iff.mp p.1.2, one_pow]
          · exact p.2
        · fun_prop
      refine Continuous.div (by fun_prop) (continuous_const.mul hcont) ?_
      intro p
      exact mul_ne_zero (c_ne_zero hd x)
        (root_ne_zero hd.ne' (div_ne_zero (pow_ne_zero _ (ne_zero_of_S1 p.1))
          (x_ne_zero x)))
  continuous_invFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    have hcont : Continuous fun q : ↥(nbhd x) × Roots d => root d (q.1.1.1 / x) := by
      rw [continuous_iff_continuousAt]
      intro q
      refine ContinuousAt.comp (g := fun v : ℂ => v ^ ((d : ℂ)⁻¹)) ?_ ?_
      · exact continuousAt_cpow_const (div_mem_slitPlane x (mem_S1_iff.mp q.1.1.2) q.1.2)
      · fun_prop
    simp only [sheet]
    fun_prop

/-- Every point of `S¹` is evenly covered by `powMap d` with fibre `Fin d`. -/
theorem powMap_isEvenlyCovered (d : ℕ) (hd : 0 < d) (x : S1) :
    IsEvenlyCovered (powMap d) x (Fin d) := by
  haveI : NeZero d := ⟨hd.ne'⟩
  have h : IsEvenlyCovered (powMap d) x (Roots d) :=
    ⟨inferInstance, nbhd x, mem_nbhd_self x, isOpen_nbhd x,
      (isOpen_nbhd x).preimage (continuous_powMap d), triv hd x, fun _ => rfl⟩
  exact h.of_fiber_homeomorph
    { toEquiv := rootsEquivFin d hd
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }

/-- The `d`-th power map of the circle is a covering map. -/
theorem powMap_isCoveringMap (d : ℕ) (hd : 0 < d) : IsCoveringMap (powMap d) := fun x =>
  (powMap_isEvenlyCovered d hd x).to_isEvenlyCovered_preimage

/-- Each fibre of `powMap d` has exactly `d` points. -/
theorem powMap_fiber_card (d : ℕ) (hd : 0 < d) (x : S1) :
    Nat.card ↥(powMap d ⁻¹' {x}) = d := by
  rw [← Nat.card_congr (powMap_isEvenlyCovered d hd x).fiberHomeomorph.toEquiv,
    Nat.card_eq_fintype_card, Fintype.card_fin]

end Cover

end QOU.Transcendental.Topology.CirclePowCovering
