import BraidKnotOctonion.MarkovTraceInstance
import HeckeTemperleyLieb.OcneanuWeight

/-!
# The knot factor in spectral form

Backs `prop:knot-factor-spectral-form`.

* **Spectral identity** (any commutative ring `R`, any `R`-algebra `A`): let `e_λ` be
  elements with `Σ e_λ = 1` and `χ_λ` linear functionals with `χ_μ(e_λ x) = δ_{μλ} χ_λ(x)` (the defining
  property of the central idempotents and irreducible characters of a split semisimple
  algebra), `d_λ = χ_λ(1)` a unit, `τ = Σ y_λ χ_λ` with `τ(1) = 1`, and
  `π(x) = Σ (χ_λ(x)/d_λ) e_λ` (`1/d_λ` written `Ring.inverse d_λ`).  Then
  `τ(π β · β*) = τ(π β · π β*) = Σ w_λ χ_λ(β)χ_λ(β*)/d_λ²`
  with `w_λ = τ(e_λ) = y_λ d_λ`, `Σ w_λ = 1`, and the value at `β = β* = 1` is `1`.
* **Two-row survival** (Hecke algebra `H_n(q)`, `q ≠ 0` not a root of unity): EVERY Markov
  trace at `z = q³/(q²+1)` is `Σ_ν y_ν tr ρ_ν` with Ocneanu weights `y_ν`
  (`eq_wtrace_of_markov`), and `y_ν = 0` for every `ν` with three or more rows; so the trace
  is a sum over two-row shapes only.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/knot-factor-spectral-derivation.md
-/

namespace QOU.MassTheory.Backing.KnotFactorSpectralDerivation

open scoped BigOperators

section Spectral

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]
  (e : ι → A) (χ : ι → A →ₗ[R] R) (y : ι → R)

/-- The Markov-type trace `τ = Σ_λ y_λ χ_λ`. -/
def tau (x : A) : R := ∑ l, y l * χ l x

/-- The projection onto the centre, `π(x) = Σ_λ (χ_λ(x)/d_λ) e_λ`, with `d_λ⁻¹` written
`Ring.inverse d_λ`. -/
noncomputable def proj (x : A) : A := ∑ l, (χ l x * Ring.inverse (χ l 1)) • e l

variable {e χ y}

theorem tau_smul_e_mul (hχe : ∀ m l x, χ m (e l * x) = if m = l then χ l x else 0)
    (c : ι → R) (x : A) :
    tau χ y ((∑ l, c l • e l) * x) = ∑ l, y l * c l * χ l x := by
  unfold tau
  simp only [Finset.sum_mul, smul_mul_assoc, map_sum, map_smul, hχe, smul_eq_mul, mul_ite,
    mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  refine Finset.sum_congr rfl fun l _ => ?_
  ring

theorem chi_proj (hχe : ∀ m l x, χ m (e l * x) = if m = l then χ l x else 0)
    (hd : ∀ l, IsUnit (χ l 1)) (m : ι) (x : A) : χ m (proj e χ x) = χ m x := by
  unfold proj
  have : ∀ l, χ m (e l) = if m = l then χ l 1 else 0 := fun l => by
    simpa using hχe m l 1
  simp only [map_sum, map_smul, this, smul_eq_mul, mul_ite, mul_zero, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]
  linear_combination (χ m x) * Ring.inverse_mul_cancel _ (hd m)

/-- **The spectral form of the knot factor**, over any commutative ring `R` with every
`d_λ = χ_λ(1)` a unit; quotients are written with `Ring.inverse`. -/
theorem knot_factor_spectral_form
    (hχe : ∀ m l x, χ m (e l * x) = if m = l then χ l x else 0)
    (hsum : ∑ l, e l = 1) (hd : ∀ l, IsUnit (χ l 1)) (hτ : tau χ y 1 = 1) (b b' : A) :
    tau χ y (proj e χ b * b') * Ring.inverse (tau χ y 1) = tau χ y (proj e χ b * proj e χ b')
    ∧ tau χ y (proj e χ b * proj e χ b')
        = ∑ l, tau χ y (e l) * (χ l b * χ l b') * Ring.inverse (χ l 1) ^ 2
    ∧ (∀ l, tau χ y (e l) = y l * χ l 1)
    ∧ ∑ l, tau χ y (e l) = 1
    ∧ tau χ y (proj e χ 1 * 1) * Ring.inverse (tau χ y 1) = 1 := by
  have he : ∀ l, tau χ y (e l) = y l * χ l 1 := fun l => by
    unfold tau
    simp only [show ∀ m, χ m (e l) = χ m (e l * 1) from fun m => by rw [mul_one], hχe,
      mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have key : ∀ x, tau χ y (proj e χ b * x)
      = ∑ l, y l * (χ l b * Ring.inverse (χ l 1)) * χ l x :=
    fun x => tau_smul_e_mul hχe _ x
  have hsumw : ∑ l, tau χ y (e l) = 1 := by
    rw [← hτ, ← hsum]; unfold tau; rw [Finset.sum_comm]; simp [map_sum, Finset.mul_sum]
  refine ⟨?_, ?_, he, hsumw, ?_⟩
  · rw [hτ, Ring.inverse_one, mul_one, key, key]
    simp only [chi_proj hχe hd]
  · rw [key]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [chi_proj hχe hd, he]
    linear_combination (-(y l * χ l b * χ l b' * Ring.inverse (χ l 1)))
      * Ring.mul_inverse_cancel _ (hd l)
  · rw [hτ, Ring.inverse_one, mul_one, ← hsumw]
    have := tau_smul_e_mul (y := y) hχe (fun l => χ l 1 * Ring.inverse (χ l 1)) (1 : A)
    rw [proj, this]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [he]
    linear_combination (y l * χ l 1) * Ring.mul_inverse_cancel _ (hd l)

end Spectral

section TwoRow

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep

/- Two-row survival goes through the split decomposition `eq_wtraceOf_of_markov` of a Markov
trace into seminormal block traces. The seminormal matrices have entries `1/[c]_q`; over a
commutative ring these are the unit hypotheses `GenericUnits q` (each `1 - q^m`, `m ≠ 0`, a
unit), with `qi` the inverse of `q`. Over a field, at `qi = q⁻¹`, the hypotheses are exactly
`q ≠ 0`, `NotRootOfUnity q`, `q² + 1 ≠ 0` and `(q²)^i ≠ 1`, and `seminormalRepOf q q⁻¹` is
`seminormalRep` by definition. -/
variable {K : Type*} [CommRing K]

/-- **Two-row survival.**  Every Markov trace on the Hecke tower at `z = q³/(q²+1)` is a
weighted sum of block traces over the shapes with at most two rows. -/
theorem markov_trace_two_row (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q)
    (hq21 : IsUnit (q ^ 2 + 1)) (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i))
    (T : HeckeCoset.MarkovTraceFamily K q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1))) (n : ℕ)
    (x : Hecke K q qi n) :
    T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
      if ν.1.rowLen 2 = 0 then
        ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ν.1
          * (seminormalRepOf q qi hqi hq2 n ν.2 x).trace
      else 0 := by
  rw [eq_wtraceOf_of_markov q qi hqi hq2 hq21 hgen T n x, wtraceOf_apply]
  refine Finset.sum_congr rfl fun ν _ => ?_
  split_ifs with h
  · rfl
  · rw [ocneanuWeight_conventionD_eq_zero_of_three_rows_ring q hq21 ν.1 (Nat.pos_of_ne_zero h),
      zero_mul]

/-- **Proposition (`prop:knot-factor-spectral-form`), bundled**: the spectral identity in
every algebra over a commutative ring with the central-idempotent/character structure (unit
dimensions), and, over every commutative ring `K` with `q` invertible and the seminormal
denominators units, the two-row survival of the Markov trace at `z = q³/(q²+1)` on the Hecke
tower over `K`. -/
theorem knot_factor_spectral_derivation :
    (∀ {R A ι : Type} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]
      (e : ι → A) (χ : ι → A →ₗ[R] R) (y : ι → R),
      (∀ m l x, χ m (e l * x) = if m = l then χ l x else 0) → ∑ l, e l = 1 →
      (∀ l, IsUnit (χ l 1)) → tau χ y 1 = 1 → ∀ b b' : A,
      tau χ y (proj e χ b * b') * Ring.inverse (tau χ y 1) = tau χ y (proj e χ b * proj e χ b')
      ∧ tau χ y (proj e χ b * proj e χ b')
          = ∑ l, tau χ y (e l) * (χ l b * χ l b') * Ring.inverse (χ l 1) ^ 2
      ∧ (∀ l, tau χ y (e l) = y l * χ l 1)
      ∧ ∑ l, tau χ y (e l) = 1
      ∧ tau χ y (proj e χ 1 * 1) * Ring.inverse (tau χ y 1) = 1)
    ∧ (∀ (q qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q),
      IsUnit (q ^ 2 + 1) → (∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i)) →
      ∀ (T : HeckeCoset.MarkovTraceFamily K q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1))) (n : ℕ)
        (x : QOU.SchurWeyl.Hecke K q qi n),
      T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        if ν.1.rowLen 2 = 0 then
          ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ν.1
            * (QOU.SchurWeyl.SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace
        else 0) :=
  ⟨fun _ _ _ hχe hsum hd hτ b b' => knot_factor_spectral_form hχe hsum hd hτ b b',
    fun q qi hqi hq2 hq21 hgen T n x => markov_trace_two_row q qi hqi hq2 hq21 hgen T n x⟩

end TwoRow

end QOU.MassTheory.Backing.KnotFactorSpectralDerivation
