import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# prop:hecke-transfer-matrix-identities (`Module.End` ring-first form)

Regular-representation transfer endomorphisms on the two-component normal-form
module `R × R` (ordered basis `(σ, 1)` of `R[σ]/(σ² - hσ - 1)`) over any
commutative ring `R` with unit `q : Rˣ`, `h = q - q⁻¹`, and `[2]_q = q + q⁻¹`:

* `transferEnd h c d : Module.End R (R × R)` acts on `(a, b)` by left
  multiplication by `c σ + d` reduced via `σ² = h σ + 1`:
  `(a, b) ↦ (a (c h + d) + b c, a c + b d)`.
* (1) `Tpp q * Tnn q = 1` and `Tnn q * Tpp q = 1` for `Tpp = transferEnd h 1 0`
  (`T_+`) and `Tnn = transferEnd h 1 (-h)` (`T_-`);
* (2) cleared symmetric square: `Tpn2 q * Tpn2 q = qtwo q ^ 2 • 1` for
  `Tpn2 = transferEnd h 2 (-h)` (`2 T_0`);
* (3) when `2` has an inverse `ι` (`2 * ι = 1`),
  `Tpn q ι * Tpn q ι = (ι ^ 2 * qtwo q ^ 2) • 1` for
  `Tpn = transferEnd h 1 (-(h * ι))` (`T_0`).

LaTeX: `\label{prop:hecke-transfer-matrix-identities}`
-/

namespace QOU.Confinement.RingFirst

variable {R : Type*} [CommRing R]

/-- Hecke amplitude `h = q - q⁻¹` over any commutative ring with unit `q`. -/
def hq (q : Rˣ) : R := (q : R) - ↑q⁻¹

/-- Quantum two-integer `[2]_q = q + q⁻¹` over any commutative ring with unit `q`. -/
def qtwo (q : Rˣ) : R := (q : R) + ↑q⁻¹

/-- Regular-representation endomorphism of `c σ + d` on `(a, b) ∈ R × R`
(representing `a σ + b` modulo `σ² = h σ + 1`). -/
def transferEnd (h c d : R) : Module.End R (R × R) where
  toFun p := (p.1 * (c * h + d) + p.2 * c, p.1 * c + p.2 * d)
  map_add' p₁ p₂ := by ext <;> simp <;> ring
  map_smul' r p := by ext <;> simp <;> ring

@[simp]
theorem transferEnd_apply (h c d : R) (p : R × R) :
    transferEnd h c d p = (p.1 * (c * h + d) + p.2 * c, p.1 * c + p.2 * d) := rfl

/-- Positive crossing endomorphism `T_+ = T(h; 1, 0)`. -/
def Tpp (q : Rˣ) : Module.End R (R × R) := transferEnd (hq q) 1 0

/-- Negative crossing endomorphism `T_- = T(h; 1, -h)`. -/
def Tnn (q : Rˣ) : Module.End R (R × R) := transferEnd (hq q) 1 (-hq q)

/-- Cleared symmetric crossing endomorphism `2 T_0 = T(h; 2, -h)`. -/
def Tpn2 (q : Rˣ) : Module.End R (R × R) := transferEnd (hq q) 2 (-hq q)

/-- Unscaled symmetric crossing endomorphism `T_0 = T(h; 1, -h ι)` for `2 ι = 1`. -/
def Tpn (q : Rˣ) (ι : R) : Module.End R (R × R) := transferEnd (hq q) 1 (-(hq q * ι))

theorem Tpp_mul_Tnn (q : Rˣ) : Tpp q * Tnn q = 1 := by
  ext ⟨a, b⟩ <;> simp [Tpp, Tnn, Module.End.mul_apply, Module.End.one_apply]

theorem Tnn_mul_Tpp (q : Rˣ) : Tnn q * Tpp q = 1 := by
  ext ⟨a, b⟩ <;> simp [Tpp, Tnn, Module.End.mul_apply, Module.End.one_apply]

/-- `h² + 4 = [2]_q²`, using only `q * q⁻¹ = 1`. -/
theorem hq_sq_add_four (q : Rˣ) : hq q ^ 2 + 4 = qtwo q ^ 2 := by
  have hu : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  unfold hq qtwo
  linear_combination (-4) * hu

/-- Cleared symmetric square: `(2 T_0)² = [2]_q² • 1` in `Module.End R (R × R)`. -/
theorem Tpn2_sq (q : Rˣ) : Tpn2 q * Tpn2 q = qtwo q ^ 2 • (1 : Module.End R (R × R)) := by
  have e := hq_sq_add_four q
  ext ⟨a, b⟩
  · simp only [Tpn2, Module.End.mul_apply, transferEnd_apply, LinearMap.smul_apply,
      Module.End.one_apply, Prod.smul_fst, smul_eq_mul]
    linear_combination a * e
  · simp only [Tpn2, Module.End.mul_apply, transferEnd_apply, LinearMap.smul_apply,
      Module.End.one_apply, Prod.smul_snd, smul_eq_mul]
    linear_combination b * e

/-- Unscaled symmetric square when `2 * ι = 1`: `T_0² = (ι² [2]_q²) • 1`. -/
theorem Tpn_sq (q : Rˣ) (ι : R) (hι : 2 * ι = 1) :
    Tpn q ι * Tpn q ι = (ι ^ 2 * qtwo q ^ 2) • (1 : Module.End R (R × R)) := by
  have e := hq_sq_add_four q
  ext ⟨a, b⟩
  · simp only [Tpn, Module.End.mul_apply, transferEnd_apply, LinearMap.smul_apply,
      Module.End.one_apply, Prod.smul_fst, smul_eq_mul]
    linear_combination a * ι ^ 2 * e - (a * hq q ^ 2 + b * hq q + a * (1 + 2 * ι)) * hι
  · simp only [Tpn, Module.End.mul_apply, transferEnd_apply, LinearMap.smul_apply,
      Module.End.one_apply, Prod.smul_snd, smul_eq_mul]
    linear_combination b * ι ^ 2 * e - (a * hq q + b * (1 + 2 * ι)) * hι

/-- **prop:hecke-transfer-matrix-identities** (`renamedFrom: prop:transfer-matrix-identities`),
ring-first `Module.End R (R × R)` bundle. -/
theorem transfer_matrix_identities (q : Rˣ) :
    Tpp q * Tnn q = 1 ∧ Tnn q * Tpp q = 1 ∧
      Tpn2 q * Tpn2 q = qtwo q ^ 2 • (1 : Module.End R (R × R)) ∧
      ∀ ι : R, 2 * ι = 1 →
        Tpn q ι * Tpn q ι = (ι ^ 2 * qtwo q ^ 2) • (1 : Module.End R (R × R)) :=
  ⟨Tpp_mul_Tnn q, Tnn_mul_Tpp q, Tpn2_sq q, fun ι hι => Tpn_sq q ι hι⟩

end QOU.Confinement.RingFirst
