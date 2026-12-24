import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# QOU.AlgebraicSubstrate.quantum_gap_collapse

Collapse of the quantum gap under the classical limit functor L.
Item 1, Planck constant → 0; item 2, the Jackson q-derivative of a
polynomial → its ordinary derivative; item 4, Reeb period → +∞
(`quantum_gap_collapse`). Item 3, braiding trivialization: a monoidal
functor into a symmetric category that sends each braiding to the
symmetric swap (clause 3 of `ClassicalLimitFunctor`) kills the double
braiding (`braiding_monodromy_collapse`).

LaTeX label: `thm:quantum-gap-collapse`

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

set_option autoImplicit false


open Filter Topology

namespace QOU.AlgebraicSubstrate

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
    See `QOU.Archimedean.GroundRing` for the compiled definition. The
    algebraic indeterminate lives here; the analytic degenerations
    below are stated after the archimedean specialisation `ι : R_q → ℝ`,
    `q ↦ q₀`, since `nhdsWithin`/`atTop`/ordering require an ordered
    topological field (§7c: archimedean constructs ⇒ `ℝ`). -/
abbrev R_q := LaurentPolynomial ℤ
def q_param : R_q := LaurentPolynomial.T 1
def q_inv_param : R_q := LaurentPolynomial.T (-1)

/-- The Planck constant as a plain real function: ℏ(q) = 1 - q⁻¹.
    Archimedean specialisation of the formal `1 - q⁻¹` to real `q`. -/
noncomputable def planck (q : ℝ) : ℝ := 1 - q⁻¹

/-- The Reeb period as a plain real function: Ω(q) = (1 - q⁻¹)⁻¹. -/
noncomputable def reebPeriod (q : ℝ) : ℝ := (planck q)⁻¹

/-- ℏ(1) = 0. -/
@[simp] theorem planck_one : planck 1 = 0 := by
  simp [planck, inv_one]

/-- For q > 1, ℏ(q) > 0. -/
theorem planck_pos {q : ℝ} (hq : 1 < q) : 0 < planck q := by
  simp only [planck]
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

/-- For q > 1, ℏ(q) ≠ 0. -/
theorem planck_ne_zero {q : ℝ} (hq : 1 < q) : planck q ≠ 0 :=
  ne_of_gt (planck_pos hq)

/-- **Quantum gap collapse (part 1)**: ℏ_q → 0 as q → 1⁺.

    Since ℏ(q) = 1 - q⁻¹ is continuous and ℏ(1) = 0, this follows
    from continuity of subtraction and inversion at q = 1 ≠ 0. -/
-- Ref: [leitner2026] Chapter 8, Section 5
theorem planck_tendsto_zero :
    Tendsto planck (nhdsWithin 1 (Set.Ioi 1)) (nhds 0) := by
  rw [← planck_one]
  exact (Tendsto.const_sub _
    (continuousAt_inv₀ (by norm_num : (1:ℝ) ≠ 0))).mono_left nhdsWithin_le_nhds

/-- **Quantum gap collapse (part 2)**: |Ω_q| → ∞ as q → 1⁺.

    Since Ω(q) = ℏ(q)⁻¹ and ℏ(q) → 0⁺ from the right,
    the Reeb period diverges. -/
-- Ref: [leitner2026] Chapter 8, Section 5
theorem reeb_period_tendsto_atTop :
    Tendsto (fun q => |reebPeriod q|)
      (nhdsWithin 1 (Set.Ioi 1)) atTop := by
  -- planck q → 0⁺ as q → 1⁺ (planck_tendsto_zero), and planck q > 0
  -- for q > 1 (planck_pos). The inverse of a positive function tending
  -- to 0⁺ tends to +∞; the absolute value then also tends to +∞.
  -- Ref: [leitner2026] Chapter 8, Section 5
  have hgt : Tendsto planck (nhdsWithin 1 (Set.Ioi 1)) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      planck_tendsto_zero
    filter_upwards [self_mem_nhdsWithin] with q hq
    exact planck_pos hq
  have h : Tendsto reebPeriod (nhdsWithin 1 (Set.Ioi 1)) atTop :=
    hgt.inv_tendsto_nhdsGT_zero
  exact tendsto_abs_atTop_atTop.comp h

/-- **Reeb period divergence**: Ω_q → +∞ as q → 1⁺ (without absolute value). -/
theorem reebPeriod_tendsto_atTop :
    Tendsto reebPeriod (nhdsWithin 1 (Set.Ioi 1)) atTop := by
  have hgt : Tendsto planck (nhdsWithin 1 (Set.Ioi 1)) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      planck_tendsto_zero
    filter_upwards [self_mem_nhdsWithin] with q hq
    exact planck_pos hq
  exact hgt.inv_tendsto_nhdsGT_zero

/-- The **Jackson q-derivative** of `f : ℝ → ℝ` at `z`:
    `D_q f(z) = (f(qz) − f(z)) / ((q − 1) z)`. -/
noncomputable def jacksonDeriv (q : ℝ) (f : ℝ → ℝ) (z : ℝ) : ℝ :=
  (f (q * z) - f z) / ((q - 1) * z)

/-- **Differential smoothing**: at `z ≠ 0`, the Jackson q-derivative of a
    function differentiable at `z` tends to its derivative as `q → 1`
    (`q ≠ 1`). `D_q f(z)` is the difference quotient of `f` between `z`
    and `qz`, and `qz → z` through points `≠ z`. -/
theorem jacksonDeriv_tendsto {f : ℝ → ℝ} {f' z : ℝ} (hz : z ≠ 0)
    (hf : HasDerivAt f f' z) :
    Tendsto (fun q => jacksonDeriv q f z) (𝓝[≠] 1) (𝓝 f') := by
  have hs := hasDerivAt_iff_tendsto_slope.mp hf
  have hmap : Tendsto (fun q : ℝ => q * z) (𝓝[≠] 1) (𝓝[≠] z) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun q : ℝ => q * z) (𝓝 1) (𝓝 (1 * z)) :=
        (continuous_id.mul continuous_const).tendsto 1
      rw [one_mul] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with q hq
      intro h
      apply hq
      have : (q - 1) * z = 0 := by
        simp only [Set.mem_singleton_iff] at h; linarith [h]
      rcases mul_eq_zero.mp this with h1 | h1
      · simpa [sub_eq_zero] using h1
      · exact absurd h1 hz
  refine (hs.comp hmap).congr (fun q => ?_)
  simp only [Function.comp, slope_def_field, jacksonDeriv]
  congr 1
  ring

/-- Jackson derivative of a monomial: `D_q z^n = [n]_q z^(n-1)` with
    `[n]_q = 1 + q + ⋯ + q^(n-1)`. -/
theorem jacksonDeriv_pow {q z : ℝ} (hq : q ≠ 1) (hz : z ≠ 0) (n : ℕ) :
    jacksonDeriv q (fun x => x ^ n) z =
      (∑ k ∈ Finset.range n, q ^ k) * z ^ (n - 1) := by
  have hq' : q - 1 ≠ 0 := sub_ne_zero.mpr hq
  unfold jacksonDeriv
  rw [div_eq_iff (mul_ne_zero hq' hz)]
  rcases n with _ | m
  · simp
  · have g := geom_sum_mul q (m + 1)
    simp only [Nat.add_sub_cancel]
    rw [mul_pow]
    calc q ^ (m + 1) * z ^ (m + 1) - z ^ (m + 1)
          = (q ^ (m + 1) - 1) * z ^ (m + 1) := by ring
      _ = _ := by rw [← g, pow_succ]; ring

/-- `[n]_q = 1 + q + ⋯ + q^(n-1) → n` as `q → 1`. -/
theorem qNat_tendsto (n : ℕ) :
    Tendsto (fun q : ℝ => ∑ k ∈ Finset.range n, q ^ k) (𝓝 1) (𝓝 (n : ℝ)) := by
  have hc : Continuous (fun q : ℝ => ∑ k ∈ Finset.range n, q ^ k) := by
    fun_prop
  simpa using hc.tendsto 1

/-- **Differential smoothing on polynomials**: `D_q p(z) → p'(z)` as
    `q → 1`, at every `z ≠ 0`. -/
theorem jacksonDeriv_polynomial_tendsto (p : Polynomial ℝ) {z : ℝ}
    (hz : z ≠ 0) :
    Tendsto (fun q => jacksonDeriv q (fun x => p.eval x) z) (𝓝[≠] 1)
      (𝓝 (p.derivative.eval z)) :=
  jacksonDeriv_tendsto hz (p.hasDerivAt z)

/-- **Quantum gap collapse (combined)**: under the classical limit
    q → 1, (1) the Planck constant tends to 0, (2) the Jackson
    q-derivative of every real polynomial tends to its ordinary
    derivative at each `z ≠ 0`, and (4) the Reeb period tends to +∞.
    Item 3 (braiding trivialization) is `braiding_monodromy_collapse`. -/
theorem quantum_gap_collapse :
    Tendsto planck (nhdsWithin 1 (Set.Ioi 1)) (nhds 0)
    ∧ (∀ (p : Polynomial ℝ) (z : ℝ), z ≠ 0 →
        Tendsto (fun q => jacksonDeriv q (fun x => p.eval x) z) (𝓝[≠] 1)
          (𝓝 (p.derivative.eval z)))
    ∧ Tendsto reebPeriod (nhdsWithin 1 (Set.Ioi 1)) atTop :=
  ⟨planck_tendsto_zero, fun p _ hz => jacksonDeriv_polynomial_tendsto p hz,
    reebPeriod_tendsto_atTop⟩

end

section Braiding

open CategoryTheory MonoidalCategory BraidedCategory

universe u v

/-- **Braiding trivialization (item 3)**: let `F : C_q ⥤ C_1` be a monoidal
    functor into a symmetric monoidal category that sends each braiding
    `σ_{X,Y}` to the symmetric swap `τ_{FX,FY}` (up to the monoidal
    structure isomorphisms `μ`), which is clause 3 (`braiding_trivializes`)
    of `ClassicalLimitFunctor`. Then `F` sends the double braiding
    (monodromy) `σ_{Y,X} ∘ σ_{X,Y}` to the identity: the braid-group
    information of `C_q` collapses to the symmetric-group information of
    `C_1`. -/
theorem braiding_monodromy_collapse
    {Cq : Type u} [Category.{v} Cq] [MonoidalCategory Cq] [BraidedCategory Cq]
    {C1 : Type u} [Category.{v} C1] [MonoidalCategory C1] [SymmetricCategory C1]
    (F : Cq ⥤ C1) [F.Monoidal]
    (hβ : ∀ (X Y : Cq), F.map (β_ X Y).hom =
        (Functor.Monoidal.μIso F X Y).inv ≫ (β_ (F.obj X) (F.obj Y)).hom ≫
          (Functor.Monoidal.μIso F Y X).hom)
    (X Y : Cq) :
    F.map ((β_ X Y).hom ≫ (β_ Y X).hom) = 𝟙 _ := by
  rw [F.map_comp, hβ X Y, hβ Y X]
  simp only [Category.assoc, Iso.hom_inv_id_assoc,
    SymmetricCategory.symmetry_assoc, Iso.inv_hom_id]

end Braiding

end QOU.AlgebraicSubstrate
