import QOU.Nuclear.ChiralHolonomyChargeSymmetry
import QOU.Nuclear.NineStrandConditionalDischarge

/-!
# What forces `χpp = χnn`, and what does not

Bean `qou-af5p`. `StrongChargeSymmetryK3` asks that the `pp` and `nn` conductances of the
three-nucleon triangle agree. Read them as the entries of one operator `X` on the pair space `V ⊗ V` at
its two extreme weights. Everything is over a commutative ring; no measured value appears.

* `pp_eq_nn_of_lowering`: if `X` commutes with a lowering operator whose square sends `pp` to `c` times
  `nn` and does nothing else, `c` regular, then the two entries agree. This is the missing premise.
* `exists_braided_not_symmetric`: commuting with the braiding `Ř` and with the charge is not enough.
  For all `a`, `b` some `X` does both and has entries `a` and `b`.
* `charge_weighted_iff`: if the readout carries the charge weight `K ⊗ K` of the quantum trace, two
  equal entries `λ` become `q²λ` and `q⁻²λ`, and these agree only if `(q⁴ − 1)·λ = 0`. So the plain trace
  gives the premise and the quantum trace refutes it.
* `det_eq_iff`: the determinants of the two triangles agree exactly when `2χnp·(χpp − χnn) = 0`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ChargeSymmetryIndependence

open Matrix QOU.Nuclear.ChiralHolonomyChargeSymmetry QOU.Nuclear.NineStrandConditionalDischarge

variable {R : Type*} [CommRing R]

/-- The matrix with the single entry `c` from `pp = (0,0)` to `nn = (1,1)`. -/
def ppToNn (c : R) : Matrix V2 V2 R := fun x y => if x = (1, 1) ∧ y = (0, 0) then c else 0

/-- Lowering on two strands, `F ⊗ 1 + K⁻¹ ⊗ F`. -/
def lower2 (q qi : R) : Matrix V2 V2 R := fun x y =>
  (if x.1 = 1 ∧ y.1 = 0 ∧ x.2 = y.2 then 1 else 0) +
    (if x.1 = y.1 ∧ x.2 = 1 ∧ y.2 = 0 then (if x.1 = 0 then qi else q) else 0)

/-- The square of lowering sends `pp` to `(q + q⁻¹)·nn` and kills the other states. -/
theorem lower2_sq (q qi : R) : lower2 q qi * lower2 q qi = ppToNn (q + qi) := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [lower2, ppToNn, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two, add_comm]

/-- **Commuting with lowering forces charge symmetry.** -/
theorem pp_eq_nn_of_lowering {X L : Matrix V2 V2 R} {c : R} (hc : IsRegular c)
    (hL : L * L = ppToNn c) (h : X * L = L * X) : X (0, 0) (0, 0) = X (1, 1) (1, 1) := by
  have h2 : X * ppToNn c = ppToNn c * X := by
    rw [← hL, ← Matrix.mul_assoc, h, Matrix.mul_assoc, h, Matrix.mul_assoc]
  have h3 := congrFun (congrFun h2 (1, 1)) (0, 0)
  simp [ppToNn, Matrix.mul_apply] at h3
  exact (hc.left (by simpa [mul_comm] using h3)).symm

/-- The premise of the triangle from a pair operator that commutes with lowering. -/
theorem strongChargeSymmetryK3_of_lowering {X : Matrix V2 V2 R} {q qi : R}
    (hc : IsRegular (q + qi)) (h : X * lower2 q qi = lower2 q qi * X) :
    StrongChargeSymmetryK3 (X (1, 1) (1, 1)) (X (0, 0) (0, 0)) :=
  ⟨pp_eq_nn_of_lowering hc (lower2_sq q qi) h⟩

/-- The entry of a charge-diagonal operator at a state: `a` on `pp`, `m` on the two mixed states, `b` on
`nn`. -/
def chargeWeight (a m b : R) (x : V2) : R :=
  if x = (0, 0) then a else if x = (1, 1) then b else m

/-- Diagonal operator with entry `a` on `pp`, `m` on the two mixed states and `b` on `nn`. -/
def chargeDiag (a m b : R) : Matrix V2 V2 R := Matrix.diagonal (chargeWeight a m b)

/-- Every such operator commutes with the braiding. -/
theorem chargeDiag_comm_rCheck (a m b q qi : R) :
    chargeDiag a m b * rCheck q qi = rCheck q qi * chargeDiag a m b := by
  ext x y
  rw [chargeDiag, Matrix.diagonal_mul, Matrix.mul_diagonal, mul_comm]
  by_cases h : chargeWeight a m b x = chargeWeight a m b y
  · rw [h]
  · have h0 : rCheck q qi x y = 0 := by
      obtain ⟨i, j⟩ := x
      obtain ⟨k, l⟩ := y
      fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
        first
        | exact absurd rfl h
        | simp [rCheck]
    rw [h0, zero_mul, zero_mul]

/-- Such operators commute with each other. -/
theorem chargeDiag_comm (a m b a' m' b' : R) :
    chargeDiag a m b * chargeDiag a' m' b' = chargeDiag a' m' b' * chargeDiag a m b := by
  simp only [chargeDiag, Matrix.diagonal_mul_diagonal, mul_comm]

/-- **Independence.** Commuting with the braiding and with the charge weight `K ⊗ K` leaves the `pp`
and `nn` entries arbitrary. -/
theorem exists_braided_not_symmetric (q qi a b : R) :
    ∃ X : Matrix V2 V2 R, X * rCheck q qi = rCheck q qi * X ∧
      X * chargeDiag (q ^ 2) 1 (qi ^ 2) = chargeDiag (q ^ 2) 1 (qi ^ 2) * X ∧
      X (0, 0) (0, 0) = a ∧ X (1, 1) (1, 1) = b :=
  ⟨chargeDiag a 0 b, chargeDiag_comm_rCheck a 0 b q qi, chargeDiag_comm _ _ _ _ _ _,
    by simp [chargeDiag, chargeWeight], by simp [chargeDiag, chargeWeight]⟩

/-- **The charge weight breaks the symmetry.** For an operator with equal entries `l` at `pp` and `nn`,
the readouts weighted by `K ⊗ K` agree exactly when `(q⁴ − 1)·l = 0`. -/
theorem charge_weighted_iff {q qi l : R} (hq : q * qi = 1) (X : Matrix V2 V2 R)
    (hp : X (0, 0) (0, 0) = l) (hn : X (1, 1) (1, 1) = l) :
    (chargeDiag (q ^ 2) 1 (qi ^ 2) * X) (0, 0) (0, 0) =
        (chargeDiag (q ^ 2) 1 (qi ^ 2) * X) (1, 1) (1, 1) ↔ (q ^ 4 - 1) * l = 0 := by
  have e1 : (chargeDiag (q ^ 2) 1 (qi ^ 2) * X) (0, 0) (0, 0) = q ^ 2 * l := by
    simp [chargeDiag, chargeWeight, Matrix.diagonal_mul, hp]
  have e2 : (chargeDiag (q ^ 2) 1 (qi ^ 2) * X) (1, 1) (1, 1) = qi ^ 2 * l := by
    simp [chargeDiag, chargeWeight, Matrix.diagonal_mul, hn]
  have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  rw [e1, e2]
  constructor
  · intro h
    linear_combination q ^ 2 * h + l * h2
  · intro h
    linear_combination qi ^ 2 * h - (q ^ 2 * l) * h2

/-- For the braiding itself (`l = q`, a unit) the weighted readouts agree only if `q⁴ = 1`. -/
theorem rCheck_charge_weighted_iff {q qi : R} (hq : q * qi = 1) :
    (chargeDiag (q ^ 2) 1 (qi ^ 2) * rCheck q qi) (0, 0) (0, 0) =
        (chargeDiag (q ^ 2) 1 (qi ^ 2) * rCheck q qi) (1, 1) (1, 1) ↔ q ^ 4 = 1 := by
  rw [charge_weighted_iff hq (rCheck q qi) (l := q) (by simp [rCheck]) (by simp [rCheck])]
  constructor
  · intro h
    linear_combination qi * h - (q ^ 4 - 1) * hq
  · intro h
    rw [h]; ring

/-- **On the triangle, the determinants see exactly the difference `χpp − χnn`.** -/
theorem det_eq_iff (χnn χpp χnp : R) :
    (helium3K3Laplacian χpp χnp).det = (tritiumK3Laplacian χnn χnp).det ↔
      2 * χnp * (χpp - χnn) = 0 := by
  have h : ∀ χ : R, (tritiumK3Laplacian χ χnp).det = χnp * (2 * χ + χnp) := fun χ =>
    (mirror_doublet_k3_strong_tellegen_eq χ χ χnp rfl (fun _ _ => (0 : R))).2.1
  have h' : (helium3K3Laplacian χpp χnp).det = χnp * (2 * χpp + χnp) := h χpp
  rw [h', h χnn, ← sub_eq_zero]
  constructor <;> intro hh <;> linear_combination hh

end QOU.Nuclear.ChargeSymmetryIndependence
