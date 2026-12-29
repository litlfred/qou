import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The `d`-fold power map of the circle is a covering map

For `d > 0`, the map `powMap d : S¹ → S¹`, `u ↦ u ^ d`, is a covering map whose
fibres have exactly `d` points. The chain, one archimedean statement per module:

* `powMap_isEvenlyCovered` (this file) — every `x ∈ S¹` is evenly covered with fibre `Fin d`;
* `powMap_isCoveringMap` (`CirclePowCovering/IsCoveringMap`) — `powMap d` is a covering map;
* `powMap_fiber_card` (`CirclePowCovering/FiberCard`) — `Nat.card (powMap d ⁻¹' {x}) = d`.

The trivialisation over `U = S¹ ∖ {−x}` is explicit (`triv`): with `c = x ^ (1/d)` and
the principal root `r(v) = v ^ (1/d)` (continuous on the slit plane, which contains
`u / x` for `u ∈ U`), the sheets are `w · c · r(u / x)` for `w` a `d`-th root of
unity, and the sheet of `y` is `y / (c · r(y ^ d / x))`.

Archimedean by construction (complex powers), so it sits under `QOU/Transcendental/`.

Archimedean step: T3 powMap_isEvenlyCovered
-/

namespace QOU.Transcendental.Topology.CirclePowCovering

open Complex Topology

/-- The unit circle `S¹ ⊂ ℂ`. -/
abbrev S1 : Set ℂ := Metric.sphere 0 1

/-- The `d`-th power map `S¹ → S¹`. -/
def powMap (d : ℕ) : S1 → S1 := fun u =>
  ⟨(u : ℂ) ^ d, by
    have h : ‖(u : ℂ)‖ = 1 := mem_sphere_zero_iff_norm.mp u.2
    simp [norm_pow, h]⟩

/-- The principal `d`-th root. -/
noncomputable def root (d : ℕ) (v : ℂ) : ℂ := v ^ ((d : ℂ)⁻¹)

/-- The `d`-th roots of unity in `ℂ`, as a subspace. -/
abbrev Roots (d : ℕ) : Type := {w : ℂ // w ^ d = 1}

/-- The roots of unity are in bijection with `Fin d`. -/
noncomputable def rootsEquivFin (d : ℕ) (hd : 0 < d) : Roots d ≃ Fin d :=
  haveI : NeZero d := ⟨hd.ne'⟩
  ((Equiv.subtypeEquivRight fun _ => (Polynomial.mem_nthRoots hd).symm).trans
    (rootsOfUnityEquivNthRoots ℂ d).symm).trans
    (Finite.equivFinOfCardEq (Complex.card_rootsOfUnity d))

instance (d : ℕ) [NeZero d] : Finite (Roots d) :=
  Finite.of_equiv _ (rootsEquivFin d (Nat.pos_of_neZero d)).symm

/-- The evenly covered neighbourhood `S¹ ∖ {−x}`. -/
def nbhd (x : S1) : Set S1 := {u | (u : ℂ) ≠ -(x : ℂ)}

/-- The fixed `d`-th root of `x`. -/
noncomputable def c (d : ℕ) (x : S1) : ℂ := root d x

/-- Local section of the sheet with label `w`. -/
noncomputable def sheet (d : ℕ) (x : S1) (u : ℂ) (w : ℂ) : ℂ := w * c d x * root d (u / x)

/-- The sheet label of a point. -/
noncomputable def label (d : ℕ) (x : S1) (y : ℂ) : ℂ := y / (c d x * root d (y ^ d / x))

/-- The trivialisation `powMap⁻¹(S¹ ∖ {−x}) ≃ₜ (S¹ ∖ {−x}) × μ_d`. The sheet and
label identities it needs are proved in place. -/
noncomputable def triv {d : ℕ} (hd : 0 < d) (x : S1) :
    ↥(powMap d ⁻¹' nbhd x) ≃ₜ ↥(nbhd x) × Roots d := by
  have hd' : d ≠ 0 := hd.ne'
  have nS1 : ∀ u : S1, ‖(u : ℂ)‖ = 1 := fun u => mem_sphere_zero_iff_norm.mp u.2
  have ne0 : ∀ u : S1, (u : ℂ) ≠ 0 := fun u h0 => by
    have := nS1 u; rw [h0, norm_zero] at this; exact zero_ne_one this
  have rpow : ∀ v : ℂ, root d v ^ d = v := fun v => cpow_nat_inv_pow v hd'
  have rne : ∀ {v : ℂ}, v ≠ 0 → root d v ≠ 0 := fun {v} hv h =>
    hv (by rw [← rpow v, h, zero_pow hd'])
  have hx := ne0 x
  have hx1 := nS1 x
  have hc : c d x ≠ 0 := rne hx
  have slit : ∀ {u : ℂ}, ‖u‖ = 1 → u ≠ -(x : ℂ) → u / (x : ℂ) ∈ slitPlane := by
    intro u hu hux
    have hv : ‖u / (x : ℂ)‖ = 1 := by rw [norm_div, hu, hx1, div_one]
    rw [mem_slitPlane_iff]
    by_contra hcon
    push_neg at hcon
    obtain ⟨hre, him⟩ := hcon
    have hsq : (u / x).re * (u / x).re + (u / x).im * (u / x).im = 1 := by
      rw [← Complex.normSq_apply, Complex.normSq_eq_norm_sq, hv, one_pow]
    rw [him, mul_zero, add_zero] at hsq
    have hre' : (u / x).re = -1 := by nlinarith
    have h : u / (x : ℂ) = -1 := Complex.ext (by simp [hre']) (by simp [him])
    apply hux
    rw [div_eq_iff hx] at h
    rw [h]; ring
  have spow : ∀ {u w : ℂ}, w ^ d = 1 → sheet d x u w ^ d = u := by
    intro u w hw
    simp only [sheet, c, mul_pow, hw, rpow, one_mul]
    field_simp
  have lpow : ∀ {y : ℂ}, y ≠ 0 → label d x y ^ d = 1 := by
    intro y hy
    have hyd : y ^ d ≠ 0 := pow_ne_zero _ hy
    simp only [label, c, div_pow, mul_pow, rpow]
    field_simp
  have sl : ∀ {y : ℂ}, y ≠ 0 → sheet d x (y ^ d) (label d x y) = y := by
    intro y hy
    have hr : root d (y ^ d / x) ≠ 0 := rne (div_ne_zero (pow_ne_zero _ hy) hx)
    simp only [sheet, label]
    field_simp
  have ls : ∀ {u w : ℂ}, w ^ d = 1 → u ≠ 0 → label d x (sheet d x u w) = w := by
    intro u w hw hu
    have hr : root d (u / x) ≠ 0 := rne (div_ne_zero hu hx)
    rw [label, spow hw]
    simp only [sheet]
    field_simp
  have cpowMap : Continuous (powMap d) := Continuous.subtype_mk (continuous_subtype_val.pow d) _
  exact
    { toFun := fun p => (⟨powMap d p.1, p.2⟩, ⟨label d x p.1.1, lpow (ne0 p.1)⟩)
      invFun := fun q => ⟨⟨sheet d x q.1.1.1 q.2.1, by
          have h : ‖sheet d x q.1.1.1 q.2.1 ^ d‖ = 1 := by rw [spow q.2.2]; exact nS1 q.1.1
          rw [norm_pow] at h
          simpa using (pow_eq_one_iff_of_nonneg (norm_nonneg _) hd').mp h⟩, by
          change sheet d x q.1.1.1 q.2.1 ^ d ≠ -(x : ℂ)
          rw [spow q.2.2]
          exact q.1.2⟩
      left_inv := fun p => by
        apply Subtype.ext; apply Subtype.ext
        exact sl (ne0 p.1)
      right_inv := fun q => by
        refine Prod.ext (Subtype.ext (Subtype.ext ?_)) (Subtype.ext ?_)
        · exact spow q.2.2
        · exact ls q.2.2 (ne0 q.1.1)
      continuous_toFun := by
        refine Continuous.prodMk ?_ ?_
        · exact Continuous.subtype_mk (cpowMap.comp continuous_subtype_val) _
        · refine Continuous.subtype_mk ?_ _
          have hcont : Continuous fun p : ↥(powMap d ⁻¹' nbhd x) =>
              root d ((p.1.1) ^ d / x) := by
            rw [continuous_iff_continuousAt]
            intro p
            refine ContinuousAt.comp (g := fun v : ℂ => v ^ ((d : ℂ)⁻¹)) ?_ ?_
            · apply continuousAt_cpow_const
              apply slit
              · rw [norm_pow, nS1 p.1, one_pow]
              · exact p.2
            · fun_prop
          refine Continuous.div (by fun_prop) (continuous_const.mul hcont) ?_
          intro p
          exact mul_ne_zero hc (rne (div_ne_zero (pow_ne_zero _ (ne0 p.1)) hx))
      continuous_invFun := by
        refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
        have hcont : Continuous fun q : ↥(nbhd x) × Roots d => root d (q.1.1.1 / x) := by
          rw [continuous_iff_continuousAt]
          intro q
          refine ContinuousAt.comp (g := fun v : ℂ => v ^ ((d : ℂ)⁻¹)) ?_ ?_
          · exact continuousAt_cpow_const (slit (nS1 q.1.1) q.1.2)
          · fun_prop
        simp only [sheet]
        fun_prop }

/-- Every point of `S¹` is evenly covered by `powMap d` with fibre `Fin d`. -/
theorem powMap_isEvenlyCovered (d : ℕ) (hd : 0 < d) (x : S1) :
    IsEvenlyCovered (powMap d) x (Fin d) := by
  haveI : NeZero d := ⟨hd.ne'⟩
  have hopen : IsOpen (nbhd x) := isOpen_ne_fun continuous_subtype_val continuous_const
  have hself : x ∈ nbhd x := by
    intro h
    have hx1 : ‖(x : ℂ)‖ = 1 := mem_sphere_zero_iff_norm.mp x.2
    have h2 : (2 : ℂ) * x = 0 := by rw [two_mul]; nth_rewrite 1 [h]; ring
    have : (x : ℂ) = 0 := by simpa using h2
    rw [this, norm_zero] at hx1; exact zero_ne_one hx1
  have h : IsEvenlyCovered (powMap d) x (Roots d) :=
    ⟨inferInstance, nbhd x, hself, hopen,
      hopen.preimage (Continuous.subtype_mk (continuous_subtype_val.pow d) _),
      triv hd x, fun _ => rfl⟩
  exact h.of_fiber_homeomorph
    { toEquiv := rootsEquivFin d hd
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }

end QOU.Transcendental.Topology.CirclePowCovering
