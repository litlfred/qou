import BraidKnotOctonion.MarkovTraceInstance
import HeckeTemperleyLieb.OcneanuWeight

/-!
# The knot factor in spectral form

Backs `prop:knot-factor-spectral-form`.

* **Spectral identity** (any field `K`, any `K`-algebra `A`): let `e_λ` be elements with
  `Σ e_λ = 1` and `χ_λ` linear functionals with `χ_μ(e_λ x) = δ_{μλ} χ_λ(x)` (the defining
  property of the central idempotents and irreducible characters of a split semisimple
  algebra), `d_λ = χ_λ(1) ≠ 0`, `τ = Σ y_λ χ_λ` with `τ(1) = 1`, and
  `π(x) = Σ (χ_λ(x)/d_λ) e_λ`.  Then `τ(π β · β*) = τ(π β · π β*) = Σ w_λ χ_λ(β)χ_λ(β*)/d_λ²`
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

variable {K A ι : Type*} [Field K] [Ring A] [Algebra K A] [Fintype ι] [DecidableEq ι]
  (e : ι → A) (χ : ι → A →ₗ[K] K) (y : ι → K)

/-- The Markov-type trace `τ = Σ_λ y_λ χ_λ`. -/
def tau (x : A) : K := ∑ l, y l * χ l x

/-- The projection onto the centre, `π(x) = Σ_λ (χ_λ(x)/d_λ) e_λ`. -/
def proj (x : A) : A := ∑ l, (χ l x / χ l 1) • e l

variable {e χ y}

theorem tau_smul_e_mul (hχe : ∀ m l x, χ m (e l * x) = if m = l then χ l x else 0)
    (c : ι → K) (x : A) :
    tau χ y ((∑ l, c l • e l) * x) = ∑ l, y l * c l * χ l x := by
  unfold tau
  simp only [Finset.sum_mul, smul_mul_assoc, map_sum, map_smul, hχe, smul_eq_mul, mul_ite,
    mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  refine Finset.sum_congr rfl fun l _ => ?_
  ring

theorem chi_proj (hχe : ∀ m l x, χ m (e l * x) = if m = l then χ l x else 0)
    (hd : ∀ l, χ l 1 ≠ 0) (m : ι) (x : A) : χ m (proj e χ x) = χ m x := by
  unfold proj
  have : ∀ l, χ m (e l) = if m = l then χ l 1 else 0 := fun l => by
    simpa using hχe m l 1
  simp only [map_sum, map_smul, this, smul_eq_mul, mul_ite, mul_zero, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]
  exact div_mul_cancel₀ _ (hd m)

/-- **The spectral form of the knot factor.** -/
theorem knot_factor_spectral_form
    (hχe : ∀ m l x, χ m (e l * x) = if m = l then χ l x else 0)
    (hsum : ∑ l, e l = 1) (hd : ∀ l, χ l 1 ≠ 0) (hτ : tau χ y 1 = 1) (b b' : A) :
    tau χ y (proj e χ b * b') / tau χ y 1 = tau χ y (proj e χ b * proj e χ b')
    ∧ tau χ y (proj e χ b * proj e χ b')
        = ∑ l, tau χ y (e l) * (χ l b * χ l b') / (χ l 1) ^ 2
    ∧ (∀ l, tau χ y (e l) = y l * χ l 1)
    ∧ ∑ l, tau χ y (e l) = 1
    ∧ tau χ y (proj e χ 1 * 1) / tau χ y 1 = 1 := by
  have he : ∀ l, tau χ y (e l) = y l * χ l 1 := fun l => by
    unfold tau
    simp only [show ∀ m, χ m (e l) = χ m (e l * 1) from fun m => by rw [mul_one], hχe,
      mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have key : ∀ x, tau χ y (proj e χ b * x) = ∑ l, y l * (χ l b / χ l 1) * χ l x :=
    fun x => tau_smul_e_mul hχe _ x
  have hsumw : ∑ l, tau χ y (e l) = 1 := by
    rw [← hτ, ← hsum]; unfold tau; rw [Finset.sum_comm]; simp [map_sum, Finset.mul_sum]
  refine ⟨?_, ?_, he, hsumw, ?_⟩
  · rw [hτ, div_one, key, key]
    simp only [chi_proj hχe hd]
  · rw [key]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [chi_proj hχe hd, he]
    field_simp [hd l]
  · rw [hτ, div_one, ← hsumw]
    have := tau_smul_e_mul (y := y) hχe (fun l => χ l 1 / χ l 1) (1 : A)
    rw [proj, this]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [he]; field_simp [hd l]

end Spectral

section TwoRow

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep

variable {K : Type*} [Field K]

/-- **Two-row survival.**  Every Markov trace on the Hecke tower at `z = q³/(q²+1)` is a
weighted sum of block traces over the shapes with at most two rows. -/
theorem markov_trace_two_row (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (hq21 : q ^ 2 + 1 ≠ 0) (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1)
    (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) (n : ℕ)
    (x : Hecke K q q⁻¹ n) :
    T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
      if ν.1.rowLen 2 = 0 then
        ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1 * (seminormalRep q hq0 hq2 n ν.2 x).trace
      else 0 := by
  rw [eq_wtrace_of_markov q hq0 hq2 hq21 hgen T n x, wtrace_apply]
  refine Finset.sum_congr rfl fun ν _ => ?_
  split_ifs with h
  · rfl
  · rw [ocneanuWeight_conventionD_eq_zero_of_three_rows q hq21 ν.1 (Nat.pos_of_ne_zero h),
      zero_mul]

end TwoRow

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep in
/-- **Proposition (`prop:knot-factor-spectral-form`), bundled**: the spectral identity in
every algebra with the central-idempotent/character structure, and the two-row survival of the
Markov trace at `z = q³/(q²+1)` on the Hecke tower. -/
theorem knot_factor_spectral_derivation :
    (∀ {K A ι : Type} [Field K] [Ring A] [Algebra K A] [Fintype ι] [DecidableEq ι]
      (e : ι → A) (χ : ι → A →ₗ[K] K) (y : ι → K),
      (∀ m l x, χ m (e l * x) = if m = l then χ l x else 0) → ∑ l, e l = 1 →
      (∀ l, χ l 1 ≠ 0) → tau χ y 1 = 1 → ∀ b b' : A,
      tau χ y (proj e χ b * b') / tau χ y 1 = tau χ y (proj e χ b * proj e χ b')
      ∧ tau χ y (proj e χ b * proj e χ b')
          = ∑ l, tau χ y (e l) * (χ l b * χ l b') / (χ l 1) ^ 2
      ∧ (∀ l, tau χ y (e l) = y l * χ l 1)
      ∧ ∑ l, tau χ y (e l) = 1
      ∧ tau χ y (proj e χ 1 * 1) / tau χ y 1 = 1)
    ∧ (∀ {K : Type} [Field K] (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q),
      q ^ 2 + 1 ≠ 0 → (∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1) →
      ∀ (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) (n : ℕ)
        (x : QOU.SchurWeyl.Hecke K q q⁻¹ n),
      T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        if ν.1.rowLen 2 = 0 then
          ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1
            * (QOU.SchurWeyl.SeminormalRep.seminormalRep q hq0 hq2 n ν.2 x).trace
        else 0) :=
  ⟨fun _ _ _ hχe hsum hd hτ b b' => knot_factor_spectral_form hχe hsum hd hτ b b',
    fun q hq0 hq2 hq21 hgen T n x => markov_trace_two_row q hq0 hq2 hq21 hgen T n x⟩

end QOU.MassTheory.Backing.KnotFactorSpectralDerivation
