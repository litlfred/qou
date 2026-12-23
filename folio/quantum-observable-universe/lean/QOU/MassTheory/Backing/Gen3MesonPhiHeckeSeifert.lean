import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel

/-!
# The third-generation meson ratio (`prop:gen3-meson-phi-hecke-seifert`)

Over a commutative ring `R` with `q * qi = 1` and `h = q - qi` (ring first, §7c: an
integral domain where a zero-product step is used, and no rational constant inverted):

* **Hecke factor.** Let `M₁, M₂` be `2 × 2` matrices realising the Hecke
  quadratic relation `Mᵢ² = h Mᵢ + 1` and the braid relation
  `M₁M₂M₁ = M₂M₁M₂`, not both scalar (as on the two-dimensional irreducible
  representation `(2,1)` of `H₃(q)`). Then `M₁` is not scalar, its trace is
  `h` and its determinant `-1`, and `tr (M₁ⁿ) = qⁿ + (-qi)ⁿ`; in particular
  `χ^{(2,1)}(σ₁⁷) = q⁷ - q⁻⁷` (`chi21_sigma1_pow_seven`).
* **Seifert factor.** `e(n) = 1 - 1/2 - 1/n` is recorded denominator-free as the element
  `e` with `2n · e = n - 2` (`IsSeifertEuler n e`); then `e(7)/e(3) = 15/7` in the cleared
  form `7 · e(7) = 15 · e(3)` (`2 ≠ 0` in a domain).
* **Assembly** (`gen3_meson_phi_ratio`): the model ratio
  `χ^{(2,1)}(σ₁⁷) · (e(7)/e(3))² = (225/49)(q⁷ - q⁻⁷)`, cleared:
  `49 · χ^{(2,1)}(σ₁⁷) · e(7)² = 225 · (q⁷ - q⁻⁷) · e(3)²`.
* **Non-vacuity** (`sigma21_*`): the seminormal matrices
  `σ₁ = [[q, qi], [0, -qi]]`, `σ₂ = [[-qi, 0], [q, q]]` satisfy the
  hypotheses over every commutative ring with `q * qi = 1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/gen3-meson-phi-hecke-seifert.md
-/

namespace QOU.MassTheory.Backing.Gen3MesonPhiHeckeSeifert

open Matrix

/-- `tr (Mⁿ) = qⁿ + (-qi)ⁿ` for any `2 × 2` matrix with `M² = h M + 1`,
`tr M = h`, over a commutative ring with `q * qi = 1`, `h = q - qi`. -/
theorem trace_pow_of_quadratic {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1)
    (M : Matrix (Fin 2) (Fin 2) R) (hM : M * M = (q - qi) • M + 1)
    (htr : M.trace = q - qi) :
    ∀ n : ℕ, (M ^ n).trace = q ^ n + (-qi) ^ n := by
  have hrec : ∀ n : ℕ, (M ^ (n + 2)).trace = (q - qi) * (M ^ (n + 1)).trace + (M ^ n).trace := by
    intro n
    have : M ^ (n + 2) = (q - qi) • M ^ (n + 1) + M ^ n := by
      rw [pow_add, pow_two, hM, mul_add, mul_one, mul_smul_comm, ← pow_succ]
    rw [this, trace_add, trace_smul, smul_eq_mul]
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n with
    | 0 => simp; norm_num
    | 1 => simpa [sub_eq_add_neg] using htr
    | m + 2 =>
      rw [hrec, ih (m + 1) (by omega), ih m (by omega)]
      linear_combination (-(q ^ m) - (-qi) ^ m) * hq

/-- In an integral domain, a non-scalar `2 × 2` matrix satisfying `M² = h M + 1` has trace
`h` (and hence, by Cayley–Hamilton, the two eigenvalues `q` and `-q⁻¹`). -/
theorem trace_of_quadratic_nonscalar {k : Type*} [CommRing k] [IsDomain k] (h : k)
    (M : Matrix (Fin 2) (Fin 2) k) (hM : M * M = h • M + 1)
    (hns : ∀ c : k, M ≠ c • (1 : Matrix (Fin 2) (Fin 2) k)) :
    M.trace = h := by
  have e00 := congrFun (congrFun hM 0) 0
  have e01 := congrFun (congrFun hM 0) 1
  have e10 := congrFun (congrFun hM 1) 0
  have e11 := congrFun (congrFun hM 1) 1
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e00 e01 e10 e11
  rw [trace_fin_two]
  by_cases hb : M 0 1 = 0
  · by_cases hc : M 1 0 = 0
    · by_cases hd : M 0 0 = M 1 1
      · exfalso
        apply hns (M 0 0)
        ext i j; fin_cases i <;> fin_cases j <;> simp [hb, hc, hd]
      · have : (M 0 0 - M 1 1) * (M 0 0 + M 1 1 - h) = 0 := by
          rw [hb] at e00; rw [hb] at e11; linear_combination e00 - e11
        rcases mul_eq_zero.mp this with h1 | h1
        · exact absurd (sub_eq_zero.mp h1) hd
        · linear_combination h1
    · have : M 1 0 * (M 0 0 + M 1 1 - h) = 0 := by linear_combination e10
      rcases mul_eq_zero.mp this with h1 | h1
      · exact absurd h1 hc
      · linear_combination h1
  · have : M 0 1 * (M 0 0 + M 1 1 - h) = 0 := by linear_combination e01
    rcases mul_eq_zero.mp this with h1 | h1
    · exact absurd h1 hb
    · linear_combination h1

/-- On a two-dimensional representation of `H₃(q)` in which the two generators
are not both scalar, the first generator is not scalar (braid argument). -/
theorem nonscalar_of_braid {k : Type*} [CommRing k] (h : k)
    (M₁ M₂ : Matrix (Fin 2) (Fin 2) k)
    (hq₁ : M₁ * M₁ = h • M₁ + 1) (hq₂ : M₂ * M₂ = h • M₂ + 1)
    (hbr : M₁ * M₂ * M₁ = M₂ * M₁ * M₂)
    (hnot : ¬ ((∃ c : k, M₁ = c • 1) ∧ ∃ d : k, M₂ = d • 1)) :
    ∀ c : k, M₁ ≠ c • (1 : Matrix (Fin 2) (Fin 2) k) := by
  intro c hc
  apply hnot
  refine ⟨⟨c, hc⟩, ?_⟩
  -- c² = h c + 1, so c (c - h) = 1
  have hcc : c * c = h * c + 1 := by
    have := congrFun (congrFun hq₁ 0) 0
    rw [hc] at this
    simpa [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] using this
  -- braid: c² M₂ = c M₂², i.e. M₂ (c M₂ - c²) = 0, so (c - h) • M₂ = 1 after scaling
  have hb : (c * c) • M₂ = c • (M₂ * M₂) := by
    have := hbr
    rw [hc] at this
    simpa [smul_mul_assoc, mul_smul_comm, smul_smul] using this
  rw [hq₂, smul_add, smul_smul] at hb
  have hcu : c * (c - h) = 1 := by linear_combination hcc
  have key : (c * (c - h)) • M₂ = c • (1 : Matrix (Fin 2) (Fin 2) k) := by
    rw [mul_sub, sub_smul, hb]; abel
  rw [hcu, one_smul] at key
  exact ⟨c, key⟩

/-- **Hecke factor** (`prop:gen3-meson-phi-hecke-seifert`): on any
two-dimensional representation of the Hecke relations of `H₃(q)` with the
generators not both scalar, `χ(σ₁⁷) = q⁷ - qi⁷`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/gen3-meson-phi-hecke-seifert.md
theorem chi21_sigma1_pow_seven {k : Type*} [CommRing k] [IsDomain k] (q qi : k) (hq : q * qi = 1)
    (M₁ M₂ : Matrix (Fin 2) (Fin 2) k)
    (hq₁ : M₁ * M₁ = (q - qi) • M₁ + 1) (hq₂ : M₂ * M₂ = (q - qi) • M₂ + 1)
    (hbr : M₁ * M₂ * M₁ = M₂ * M₁ * M₂)
    (hnot : ¬ ((∃ c : k, M₁ = c • 1) ∧ ∃ d : k, M₂ = d • 1)) :
    (M₁ ^ 7).trace = q ^ 7 - qi ^ 7 := by
  have htr := trace_of_quadratic_nonscalar (q - qi) M₁ hq₁
    (nonscalar_of_braid (q - qi) M₁ M₂ hq₁ hq₂ hbr hnot)
  rw [trace_pow_of_quadratic q qi hq M₁ hq₁ htr 7]
  ring

/-- Euler number of the Seifert fibration of the complement of `T(2,n)`,
`e(n) = 1 - 1/2 - 1/n`, recorded with its denominator `2n` cleared: `e` is the Euler
number of `T(2,n)` when `2n · e = n - 2`. -/
def IsSeifertEuler {k : Type*} [CommRing k] (n : ℕ) (e : k) : Prop :=
  2 * (n : k) * e = (n : k) - 2

/-- **Seifert factor**: `e(7)/e(3) = 15/7`, cleared: `7 · e(7) = 15 · e(3)`. -/
theorem seifert_ratio {k : Type*} [CommRing k] [IsDomain k] (h2 : (2 : k) ≠ 0)
    {e₇ e₃ : k} (he₇ : IsSeifertEuler 7 e₇) (he₃ : IsSeifertEuler 3 e₃) :
    7 * e₇ = 15 * e₃ := by
  unfold IsSeifertEuler at he₇ he₃
  push_cast at he₇ he₃
  refine mul_left_cancel₀ h2 ?_
  linear_combination he₇ - 5 * he₃

/-- **Third-generation meson ratio** (`prop:gen3-meson-phi-hecke-seifert`):
`χ^{(2,1)}(σ₁⁷) · (V_S(T(2,7))/V_S(T(2,3)))² = (225/49)(q⁷ - q⁻⁷)`, cleared:
`49 · χ^{(2,1)}(σ₁⁷) · e(7)² = 225 · (q⁷ - q⁻⁷) · e(3)²`, for every
two-dimensional representation of the Hecke relations of `H₃(q)` with
generators not both scalar, over an integral domain with `2 ≠ 0`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/gen3-meson-phi-hecke-seifert.md
theorem gen3_meson_phi_ratio {k : Type*} [CommRing k] [IsDomain k] (q qi : k) (hq : q * qi = 1)
    (h2 : (2 : k) ≠ 0) {e₇ e₃ : k} (he₇ : IsSeifertEuler 7 e₇) (he₃ : IsSeifertEuler 3 e₃)
    (M₁ M₂ : Matrix (Fin 2) (Fin 2) k)
    (hq₁ : M₁ * M₁ = (q - qi) • M₁ + 1) (hq₂ : M₂ * M₂ = (q - qi) • M₂ + 1)
    (hbr : M₁ * M₂ * M₁ = M₂ * M₁ * M₂)
    (hnot : ¬ ((∃ c : k, M₁ = c • 1) ∧ ∃ d : k, M₂ = d • 1)) :
    49 * ((M₁ ^ 7).trace * e₇ ^ 2) = 225 * (q ^ 7 - qi ^ 7) * e₃ ^ 2 := by
  rw [chi21_sigma1_pow_seven q qi hq M₁ M₂ hq₁ hq₂ hbr hnot]
  have h := seifert_ratio h2 he₇ he₃
  linear_combination (q ^ 7 - qi ^ 7) * (7 * e₇ + 15 * e₃) * h

/-! ## Non-vacuity: the seminormal `(2,1)` matrices -/

/-- `σ₁` on the `(2,1)` representation. -/
def sigma1 {R : Type*} [CommRing R] (q qi : R) : Matrix (Fin 2) (Fin 2) R :=
  !![q, qi; 0, -qi]

/-- `σ₂` on the `(2,1)` representation. -/
def sigma2 {R : Type*} [CommRing R] (q qi : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-qi, 0; q, q]

theorem sigma1_quadratic {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    sigma1 q qi * sigma1 q qi = (q - qi) • sigma1 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | ring1 | linear_combination hq)

theorem sigma2_quadratic {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    sigma2 q qi * sigma2 q qi = (q - qi) • sigma2 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | ring1 | linear_combination hq)

theorem sigma_braid {R : Type*} [CommRing R] (q qi : R) :
    sigma1 q qi * sigma2 q qi * sigma1 q qi = sigma2 q qi * sigma1 q qi * sigma2 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma1, sigma2, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem sigma1_not_scalar {k : Type*} [CommRing k] [Nontrivial k] (q qi : k) (hq : q * qi = 1) :
    ¬ ((∃ c : k, sigma1 q qi = c • 1) ∧ ∃ d : k, sigma2 q qi = d • 1) := by
  rintro ⟨⟨c, hc⟩, _⟩
  have := congrFun (congrFun hc 0) 1
  simp [sigma1] at this
  rw [this, mul_zero] at hq
  exact zero_ne_one hq

/-- **The third-generation meson ratio** (`prop:gen3-meson-phi-hecke-seifert`),
all parts: `χ^{(2,1)}(σ₁⁷) = q⁷ - q⁻⁷`, `V_S(T(2,7))/V_S(T(2,3)) = 15/7`, and
the model ratio is `(225/49)(q⁷ - q⁻⁷)` — the two ratios in their cleared forms
`7 · e(7) = 15 · e(3)` and `49 · χ · e(7)² = 225 · (q⁷ - q⁻⁷) · e(3)²`, over an
integral domain with `2 ≠ 0` (in particular over any field of characteristic `≠ 2, 3, 7`,
where `e(7) = 5/14`, `e(3) = 1/6`). -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/gen3-meson-phi-hecke-seifert.md
theorem gen3_meson_phi_hecke_seifert {k : Type*} [CommRing k] [IsDomain k] (q qi : k)
    (hq : q * qi = 1) (h2 : (2 : k) ≠ 0) {e₇ e₃ : k}
    (he₇ : IsSeifertEuler 7 e₇) (he₃ : IsSeifertEuler 3 e₃)
    (M₁ M₂ : Matrix (Fin 2) (Fin 2) k)
    (hq₁ : M₁ * M₁ = (q - qi) • M₁ + 1) (hq₂ : M₂ * M₂ = (q - qi) • M₂ + 1)
    (hbr : M₁ * M₂ * M₁ = M₂ * M₁ * M₂)
    (hnot : ¬ ((∃ c : k, M₁ = c • 1) ∧ ∃ d : k, M₂ = d • 1)) :
    (M₁ ^ 7).trace = q ^ 7 - qi ^ 7 ∧
      7 * e₇ = 15 * e₃ ∧
      49 * ((M₁ ^ 7).trace * e₇ ^ 2) = 225 * (q ^ 7 - qi ^ 7) * e₃ ^ 2 :=
  ⟨chi21_sigma1_pow_seven q qi hq M₁ M₂ hq₁ hq₂ hbr hnot, seifert_ratio h2 he₇ he₃,
    gen3_meson_phi_ratio q qi hq h2 he₇ he₃ M₁ M₂ hq₁ hq₂ hbr hnot⟩

end QOU.MassTheory.Backing.Gen3MesonPhiHeckeSeifert
