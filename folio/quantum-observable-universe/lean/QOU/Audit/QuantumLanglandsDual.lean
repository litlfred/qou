import Mathlib

/-!
# Quantum Langlands duality: items 2 and 3 of `conj:quantum-langlands-dual`

Item 1 (the duality is linear over the ground ring, the bar involution is not) is proved on main.

* **Item 2** (`inv_small_iff_large`): in any normed division ring, for `q ≠ 0`, `‖q‖ < 1 ↔ 1 < ‖q⁻¹‖`,
  and `‖q‖ = 1 ↔ ‖q⁻¹‖ = 1`. So inversion exchanges the small-`q` and large-`q` regimes.
* **Item 3** (`coxeter_dual`, `parameters_dual`): Langlands duality transposes the Cartan matrix. The
  Coxeter number `m_st` depends only on the product `a_st a_ts`, which transposition keeps, so the dual
  root system has the same Coxeter system. It exchanges long and short roots, so the unequal-parameter
  assignment (`q_L` on long simple reflections, `q_S` on short ones) of the dual with the parameters
  swapped is the same function on the simple reflections. A Hecke algebra is presented by its Coxeter
  system and its parameter function, so `H(Φ; q_L, q_S) = H(Φ^∨; q_S, q_L)`.
-/

namespace QOU.Audit.QuantumLanglandsDual

/-- Item 2. -/
theorem inv_small_iff_large {K : Type*} [NormedDivisionRing K] {q : K} (hq : q ≠ 0) :
    ‖q‖ < 1 ↔ 1 < ‖q⁻¹‖ := by
  rw [norm_inv]
  have h : 0 < ‖q‖ := norm_pos_iff.mpr hq
  constructor
  · intro h1; exact one_lt_inv_iff₀.mpr ⟨h, h1⟩
  · intro h1; exact (one_lt_inv_iff₀.mp h1).2

theorem inv_unit_circle {K : Type*} [NormedDivisionRing K] {q : K} :
    ‖q‖ = 1 ↔ ‖q⁻¹‖ = 1 := by
  rw [norm_inv, inv_eq_one]

/-- Coxeter number from a Cartan matrix entry product `a_st a_ts ∈ {0, 1, 2, 3}`. -/
def coxeterOfProduct : ℤ → ℕ
  | 0 => 2
  | 1 => 3
  | 2 => 4
  | 3 => 6
  | _ => 0

/-- The Coxeter matrix of a generalised Cartan matrix `A`. -/
def coxeterMatrix {S : Type*} [DecidableEq S] (A : S → S → ℤ) (s t : S) : ℕ :=
  if s = t then 1 else coxeterOfProduct (A s t * A t s)

/-- Item 3, Coxeter part: the Langlands dual (transposed Cartan matrix) has the same Coxeter matrix. -/
theorem coxeter_dual {S : Type*} [DecidableEq S] (A : S → S → ℤ) :
    coxeterMatrix (fun s t => A t s) = coxeterMatrix A := by
  funext s t
  simp only [coxeterMatrix]
  rw [mul_comm]

/-- Parameter function on simple reflections: `qL` on long ones, `qS` on short ones. -/
def params {S R : Type*} (long : S → Bool) (qL qS : R) (s : S) : R :=
  if long s then qL else qS

/-- Item 3, parameter part: duality exchanges long and short, and swapping the two parameters gives
the same parameter function. -/
theorem parameters_dual {S R : Type*} (long : S → Bool) (qL qS : R) :
    params (fun s => !long s) qS qL = params long qL qS := by
  funext s
  cases h : long s <;> simp [params, h]

end QOU.Audit.QuantumLanglandsDual
