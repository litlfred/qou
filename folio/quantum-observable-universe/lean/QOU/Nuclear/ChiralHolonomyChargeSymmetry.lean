import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# `QOU.Nuclear.ChiralHolonomyChargeSymmetry` — handed braid holonomy is charge symmetric

Owner hypothesis (2026-12-03, thread "Test chirality and torsion in nuclear energies"): a handed
(mirror-odd) holonomy of the braid connection around cycles of the nuclear graph might carry an
energy that separates `pp`, `nn` and `np`. Probe: `computations/probes/chiral_holonomy/`
(preregistered, 7/7). This file proves the charge-symmetry half.

## What is proved

1. `trace_weight_symm` (general, any size, any commutative ring). Let `J` be an involution, `D`
   invertible with inverse `D'`, and `P`, `Q` two projectors with `J P J = Q` and `D Q = Q D`. If a
   matrix `w` is *reflected*, `J w J = D w D'`, then `tr (P w) = tr (Q w)`.
2. `Reflected` is closed under products and two-sided inverses (`reflected_one`,
   `reflected_mul`, `reflected_of_inverse`, `reflected_list_prod`), so it holds for every braid
   word once it holds for the generators.
3. The Jimbo braiding `rCheck q qi` on `V ⊗ V`, `V = R²`, with `q * qi = 1`:
   `rCheck_hecke` (`Ř² = (q − qi) Ř + 1`), `rCheck_mul_rCheckInv` (`Ř⁻¹ = Ř − (q − qi)`),
   `rCheck_flipConj` (conjugation by the isospin flip of both strands combined with the strand
   swap fixes `Ř`), and `rCheck_mirror` (`Ř(qi, q) = S Ř(q, qi)⁻¹ S`, `S` the strand swap: the
   mirror `q ↦ q⁻¹` is the crossing inverse up to relabelling).
4. Three strands, the ³H/³He triangle: with `J` = reverse strands and flip isospin, and
   `D = Δ = σ₁σ₂σ₁` (the half twist), both generators are reflected (`sigma1_reflected`,
   `sigma2_reflected`), `Δ` commutes with every isospin-weight projector and `J` sends weight `μ`
   to `−μ`. Hence `charge_symmetry_three_strands`: for **every** word in `σ₁^{±1}, σ₂^{±1}`,
   the trace on the `T_z = μ` weight space equals the trace on `T_z = −μ`.

## Scope

* For general `n` the same proof needs `J σ_i J = σ_{n−i}` (a local identity, item 3, lifted
  strand by strand) and `Δ σ_i Δ⁻¹ = σ_{n−i}` in `B_n` (Garside; [kassel2008] §1.3). Item 1
  is stated for all sizes; the concrete instance proved here is `n = 3`. The result is the
  standard Jimbo–Schur–Weyl fact `V^{⊗n}_μ ≅ V^{⊗n}_{−μ}` as `H_n(q)`-modules [jimbo1986].
* This is about traces of braid-group (Hecke) elements on weight spaces. It does not exclude
  charge-symmetry breaking from the Cartan (quantum-trace) weight `K^{⊗n}`, which is not in the
  image of `B_n`; the probe shows that factor is `q^{4μ}` for every word.
* No energy, no `ℝ`, no numerical `q`. Base ring generic (§7c).

Refs: [jimbo1986] A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation;
[kassel2008] Braid Groups, §1.3 (Garside element).
-/

namespace QOU.Nuclear.ChiralHolonomyChargeSymmetry

open Matrix

section Abstract

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

/-- `w` is reflected by `(J, D, D')` when conjugation by the involution `J` agrees with
conjugation by `D` (inverse `D'`). -/
def Reflected (J D D' w : Matrix ι ι R) : Prop := J * w * J = D * w * D'

theorem reflected_one {J D D' : Matrix ι ι R} (hJ : J * J = 1) (hD : D * D' = 1) :
    Reflected J D D' 1 := by
  simp [Reflected, hJ, hD]

theorem reflected_mul {J D D' a b : Matrix ι ι R} (hJ : J * J = 1) (hD : D' * D = 1)
    (ha : Reflected J D D' a) (hb : Reflected J D D' b) : Reflected J D D' (a * b) := by
  unfold Reflected at *
  calc J * (a * b) * J = (J * a * J) * (J * b * J) := by
          simp only [Matrix.mul_assoc, ← Matrix.mul_assoc J J, hJ, Matrix.one_mul]
    _ = (D * a * D') * (D * b * D') := by rw [ha, hb]
    _ = D * (a * b) * D' := by
          simp only [Matrix.mul_assoc, ← Matrix.mul_assoc D' D, hD, Matrix.one_mul]

/-- A two-sided inverse of a reflected matrix is reflected. -/
theorem reflected_of_inverse {J D D' w v : Matrix ι ι R} (hJ : J * J = 1) (hD : D * D' = 1)
    (hD2 : D' * D = 1) (hwv : w * v = 1) (hvw : v * w = 1) (hw : Reflected J D D' w) :
    Reflected J D D' v := by
  unfold Reflected at *
  have h1 : (J * w * J) * (J * v * J) = 1 := by
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc J J, hJ, Matrix.one_mul]
    rw [← Matrix.mul_assoc w v J, hwv, Matrix.one_mul, hJ]
  have h2 : (D * v * D') * (D * w * D') = 1 := by
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc D' D, hD2, Matrix.one_mul]
    rw [← Matrix.mul_assoc v w D', hvw, Matrix.one_mul, hD]
  calc J * v * J = ((D * v * D') * (D * w * D')) * (J * v * J) := by rw [h2, Matrix.one_mul]
    _ = (D * v * D') * ((J * w * J) * (J * v * J)) := by rw [hw]; simp only [Matrix.mul_assoc]
    _ = D * v * D' := by rw [h1, Matrix.mul_one]

theorem reflected_list_prod {J D D' : Matrix ι ι R} (hJ : J * J = 1) (hD : D * D' = 1)
    (hD2 : D' * D = 1) (l : List (Matrix ι ι R)) (hl : ∀ g ∈ l, Reflected J D D' g) :
    Reflected J D D' l.prod := by
  induction l with
  | nil => simpa using reflected_one hJ hD
  | cons g t ih =>
    rw [List.prod_cons]
    exact reflected_mul hJ hD2 (hl g (by simp)) (ih fun x hx => hl x (by simp [hx]))

/-- **Charge symmetry of a reflected holonomy.** -/
theorem trace_weight_symm {J D D' P Q w : Matrix ι ι R} (hJ : J * J = 1)
    (hD2 : D' * D = 1) (hPQ : J * P * J = Q) (hQD : D * Q = Q * D)
    (hw : Reflected J D D' w) : trace (P * w) = trace (Q * w) := by
  have hP : P = J * Q * J := by
    rw [← hPQ]; simp only [Matrix.mul_assoc, ← Matrix.mul_assoc J J, hJ, Matrix.one_mul,
      Matrix.mul_one]
  have hDQ : D' * Q * D = Q := by
    rw [Matrix.mul_assoc, ← hQD, ← Matrix.mul_assoc, hD2, Matrix.one_mul]
  calc trace (P * w) = trace (Q * (J * w * J)) := by
        rw [hP, Matrix.mul_assoc, Matrix.mul_assoc, Matrix.trace_mul_comm J]
        simp only [Matrix.mul_assoc]
    _ = trace (Q * (D * w * D')) := by rw [hw]
    _ = trace ((D' * Q * D) * w) := by
        rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, Matrix.trace_mul_comm]
        simp only [Matrix.mul_assoc]
    _ = trace (Q * w) := by rw [hDQ]

end Abstract

/-! ## The Jimbo braiding on two strands -/

section Jimbo

variable {R : Type*} [CommRing R]

/-- Basis of `V = R²`: `0 = e` (`T_z = +½`), `1 = f` (`T_z = −½`). -/
abbrev V2 := Fin 2 × Fin 2

/-- The Jimbo braiding `Ř` on `V ⊗ V`, eigenvalues `q` and `−qi`. -/
def rCheck (q qi : R) : Matrix V2 V2 R := fun x y =>
  if x = y ∧ x.1 = x.2 then q
  else if x = (0, 1) ∧ y = (1, 0) then 1
  else if x = (1, 0) ∧ y = (0, 1) then 1
  else if x = (1, 0) ∧ y = (1, 0) then q - qi
  else 0

/-- `Ř⁻¹ = Ř − (q − qi)`. -/
def rCheckInv (q qi : R) : Matrix V2 V2 R := rCheck q qi - (q - qi) • 1

/-- Strand swap `S`. -/
def swap2 : Matrix V2 V2 R := fun x y => if y = (x.2, x.1) then 1 else 0

/-- Strand swap composed with the isospin flip of both strands: fixes `ef`, `fe`, swaps
`ee ↔ ff`. -/
def flipSwap2 : Matrix V2 V2 R := fun x y => if y = (1 - x.2, 1 - x.1) then 1 else 0

theorem rCheck_mul_rCheckInv (q qi : R) (h : q * qi = 1) :
    rCheck q qi * rCheckInv q qi = 1 := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [rCheck, rCheckInv, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Matrix.one_apply, Matrix.sub_apply] <;> first | ring1 | linear_combination h | linear_combination -h

theorem rCheckInv_mul_rCheck (q qi : R) (h : q * qi = 1) :
    rCheckInv q qi * rCheck q qi = 1 := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [rCheck, rCheckInv, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Matrix.one_apply, Matrix.sub_apply] <;> first | ring1 | linear_combination h | linear_combination -h

theorem rCheck_hecke (q qi : R) (h : q * qi = 1) :
    rCheck q qi * rCheck q qi = (q - qi) • rCheck q qi + 1 := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [rCheck, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Matrix.one_apply] <;> first | ring1 | linear_combination h | linear_combination -h

/-- The isospin flip with strand swap fixes `Ř`: the local charge-symmetry identity. -/
theorem rCheck_flipConj (q qi : R) :
    flipSwap2 * rCheck q qi * flipSwap2 = rCheck q qi := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [rCheck, flipSwap2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two]

set_option maxHeartbeats 8000000 in
/-- Mirror: `Ř(qi, q) = S · Ř(q, qi)⁻¹ · S`. The substitution `q ↦ q⁻¹` is the crossing
inverse, up to the relabelling of the two strands. -/
theorem rCheck_mirror (q qi : R) :
    rCheck qi q = swap2 * rCheckInv q qi * swap2 := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [rCheck, rCheckInv, swap2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Matrix.one_apply, Matrix.sub_apply]

end Jimbo

/-! ## Three strands: the ³H/³He triangle -/

section ThreeStrands

variable {R : Type*} [CommRing R]

/-- Basis of `V^{⊗3}`. -/
abbrev V3 := Fin 2 × Fin 2 × Fin 2

/-- `σ₁ = Ř ⊗ 1`. -/
def sigma1 (q qi : R) : Matrix V3 V3 R := fun x y =>
  rCheck q qi (x.1, x.2.1) (y.1, y.2.1) * (if x.2.2 = y.2.2 then 1 else 0)

/-- `σ₂ = 1 ⊗ Ř`. -/
def sigma2 (q qi : R) : Matrix V3 V3 R := fun x y =>
  (if x.1 = y.1 then 1 else 0) * rCheck q qi (x.2.1, x.2.2) (y.2.1, y.2.2)

/-- `σ₁⁻¹ = σ₁ − (q − qi)`, `σ₂⁻¹ = σ₂ − (q − qi)`. -/
def sigma1Inv (q qi : R) : Matrix V3 V3 R := sigma1 q qi - (q - qi) • 1
def sigma2Inv (q qi : R) : Matrix V3 V3 R := sigma2 q qi - (q - qi) • 1

/-- Reverse the three strands and flip every isospin. -/
def flipRev3 : Matrix V3 V3 R := fun x y =>
  if y = (1 - x.2.2, 1 - x.2.1, 1 - x.1) then 1 else 0

/-- Twice the isospin weight `2 T_z` of a basis vector. -/
def wt3 (x : V3) : ℤ :=
  (if x.1 = 0 then 1 else -1) + (if x.2.1 = 0 then 1 else -1) + (if x.2.2 = 0 then 1 else -1)

/-- Projector onto the weight space `2 T_z = m`. -/
def wtProj (m : ℤ) : Matrix V3 V3 R := fun x y => if x = y ∧ wt3 x = m then 1 else 0

/-- Half twist `Δ = σ₁ σ₂ σ₁` and its inverse. -/
def delta (q qi : R) : Matrix V3 V3 R := sigma1 q qi * sigma2 q qi * sigma1 q qi
def deltaInv (q qi : R) : Matrix V3 V3 R := sigma1Inv q qi * sigma2Inv q qi * sigma1Inv q qi

local macro "v3_ext" : tactic =>
  `(tactic| (apply Matrix.ext; rintro ⟨a, b, c⟩ ⟨d, e, f⟩
    <;> fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> fin_cases e
    <;> fin_cases f))

set_option maxHeartbeats 8000000 in
theorem flipRev3_sq : (flipRev3 : Matrix V3 V3 R) * flipRev3 = 1 := by
  v3_ext <;> simp [flipRev3, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
    Matrix.one_apply]

set_option maxHeartbeats 8000000 in
theorem sigma1_mul_inv (q qi : R) (h : q * qi = 1) : sigma1 q qi * sigma1Inv q qi = 1 := by
  v3_ext <;> simp [sigma1, sigma1Inv, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two, Matrix.one_apply, Matrix.sub_apply] <;> first | ring1 | linear_combination h | linear_combination -h

set_option maxHeartbeats 8000000 in
theorem sigma1Inv_mul (q qi : R) (h : q * qi = 1) : sigma1Inv q qi * sigma1 q qi = 1 := by
  v3_ext <;> simp [sigma1, sigma1Inv, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two, Matrix.one_apply, Matrix.sub_apply] <;> first | ring1 | linear_combination h | linear_combination -h

set_option maxHeartbeats 8000000 in
theorem sigma2_mul_inv (q qi : R) (h : q * qi = 1) : sigma2 q qi * sigma2Inv q qi = 1 := by
  v3_ext <;> simp [sigma2, sigma2Inv, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two, Matrix.one_apply, Matrix.sub_apply] <;> first | ring1 | linear_combination h | linear_combination -h

set_option maxHeartbeats 8000000 in
theorem sigma2Inv_mul (q qi : R) (h : q * qi = 1) : sigma2Inv q qi * sigma2 q qi = 1 := by
  v3_ext <;> simp [sigma2, sigma2Inv, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two, Matrix.one_apply, Matrix.sub_apply] <;> first | ring1 | linear_combination h | linear_combination -h

theorem delta_mul_inv (q qi : R) (h : q * qi = 1) : delta q qi * deltaInv q qi = 1 := by
  have h1 := sigma1_mul_inv q qi h
  have h2 := sigma2_mul_inv q qi h
  unfold delta deltaInv
  calc sigma1 q qi * sigma2 q qi * sigma1 q qi * (sigma1Inv q qi * sigma2Inv q qi * sigma1Inv q qi)
      = sigma1 q qi * sigma2 q qi * (sigma1 q qi * sigma1Inv q qi) * sigma2Inv q qi
          * sigma1Inv q qi := by simp only [Matrix.mul_assoc]
    _ = 1 := by rw [h1, Matrix.mul_one, Matrix.mul_assoc (sigma1 q qi), h2, Matrix.mul_one, h1]

theorem deltaInv_mul (q qi : R) (h : q * qi = 1) : deltaInv q qi * delta q qi = 1 := by
  have h1 := sigma1Inv_mul q qi h
  have h2 := sigma2Inv_mul q qi h
  unfold delta deltaInv
  calc sigma1Inv q qi * sigma2Inv q qi * sigma1Inv q qi * (sigma1 q qi * sigma2 q qi * sigma1 q qi)
      = sigma1Inv q qi * sigma2Inv q qi * (sigma1Inv q qi * sigma1 q qi) * sigma2 q qi
          * sigma1 q qi := by simp only [Matrix.mul_assoc]
    _ = 1 := by
        rw [h1, Matrix.mul_one, Matrix.mul_assoc (sigma1Inv q qi), h2, Matrix.mul_one, h1]

set_option maxHeartbeats 8000000 in
/-- Braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂` for the Jimbo matrices (Yang–Baxter). -/
theorem braid_relation (q qi : R) (h : q * qi = 1) :
    sigma1 q qi * sigma2 q qi * sigma1 q qi = sigma2 q qi * sigma1 q qi * sigma2 q qi := by
  v3_ext <;> simp [sigma1, sigma2, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two] <;>
    first | ring1 | linear_combination (qi - q) * h | linear_combination (q - qi) * h

set_option maxHeartbeats 8000000 in
/-- `J σ₁ J = σ₂` (reverse strands, flip isospin). -/
theorem flipRev3_sigma1 (q qi : R) : flipRev3 * sigma1 q qi * flipRev3 = sigma2 q qi := by
  v3_ext <;> simp [flipRev3, sigma1, sigma2, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two]

set_option maxHeartbeats 8000000 in
theorem flipRev3_sigma2 (q qi : R) : flipRev3 * sigma2 q qi * flipRev3 = sigma1 q qi := by
  v3_ext <;> simp [flipRev3, sigma1, sigma2, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two]

/-- `Δ σ₁ = σ₂ Δ` and `Δ σ₂ = σ₁ Δ`, from the braid relation. -/
theorem delta_sigma1 (q qi : R) (h : q * qi = 1) : delta q qi * sigma1 q qi = sigma2 q qi * delta q qi := by
  have hb := braid_relation q qi h
  unfold delta
  calc sigma1 q qi * sigma2 q qi * sigma1 q qi * sigma1 q qi
      = sigma2 q qi * sigma1 q qi * sigma2 q qi * sigma1 q qi := by rw [hb]
    _ = sigma2 q qi * (sigma1 q qi * sigma2 q qi * sigma1 q qi) := by simp only [Matrix.mul_assoc]

theorem delta_sigma2 (q qi : R) (h : q * qi = 1) : delta q qi * sigma2 q qi = sigma1 q qi * delta q qi := by
  have hb := braid_relation q qi h
  unfold delta
  calc sigma1 q qi * sigma2 q qi * sigma1 q qi * sigma2 q qi
      = sigma1 q qi * (sigma2 q qi * sigma1 q qi * sigma2 q qi) := by simp only [Matrix.mul_assoc]
    _ = sigma1 q qi * (sigma1 q qi * sigma2 q qi * sigma1 q qi) := by rw [hb]

private theorem reflected_of_conj {J D D' g g' : Matrix V3 V3 R} (hD : D * D' = 1)
    (hJ : J * g * J = g') (hDg : D * g = g' * D) : Reflected J D D' g := by
  unfold Reflected
  rw [hJ, hDg, Matrix.mul_assoc, hD, Matrix.mul_one]

theorem sigma1_reflected (q qi : R) (h : q * qi = 1) :
    Reflected flipRev3 (delta q qi) (deltaInv q qi) (sigma1 q qi) :=
  reflected_of_conj (delta_mul_inv q qi h) (flipRev3_sigma1 q qi) (delta_sigma1 q qi h)

theorem sigma2_reflected (q qi : R) (h : q * qi = 1) :
    Reflected flipRev3 (delta q qi) (deltaInv q qi) (sigma2 q qi) :=
  reflected_of_conj (delta_mul_inv q qi h) (flipRev3_sigma2 q qi) (delta_sigma2 q qi h)

theorem sigma1Inv_reflected (q qi : R) (h : q * qi = 1) :
    Reflected flipRev3 (delta q qi) (deltaInv q qi) (sigma1Inv q qi) :=
  reflected_of_inverse flipRev3_sq (delta_mul_inv q qi h) (deltaInv_mul q qi h)
    (sigma1_mul_inv q qi h) (sigma1Inv_mul q qi h) (sigma1_reflected q qi h)

theorem sigma2Inv_reflected (q qi : R) (h : q * qi = 1) :
    Reflected flipRev3 (delta q qi) (deltaInv q qi) (sigma2Inv q qi) :=
  reflected_of_inverse flipRev3_sq (delta_mul_inv q qi h) (deltaInv_mul q qi h)
    (sigma2_mul_inv q qi h) (sigma2Inv_mul q qi h) (sigma2_reflected q qi h)

set_option maxHeartbeats 8000000 in
/-- `J` sends weight `m` to weight `−m`. -/
theorem flipRev3_wtProj (m : ℤ) :
    (flipRev3 : Matrix V3 V3 R) * wtProj m * flipRev3 = wtProj (-m) := by
  v3_ext <;> simp [flipRev3, wtProj, wt3, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two] <;> (try split_ifs) <;> first | rfl | omega

set_option maxHeartbeats 8000000 in
theorem sigma1_wtProj (q qi : R) (m : ℤ) :
    sigma1 q qi * wtProj m = wtProj m * sigma1 q qi := by
  v3_ext <;> simp [sigma1, wtProj, wt3, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two]

set_option maxHeartbeats 8000000 in
theorem sigma2_wtProj (q qi : R) (m : ℤ) :
    sigma2 q qi * wtProj m = wtProj m * sigma2 q qi := by
  v3_ext <;> simp [sigma2, wtProj, wt3, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
    Fin.sum_univ_two]

theorem delta_wtProj (q qi : R) (m : ℤ) :
    delta q qi * wtProj m = wtProj m * delta q qi := by
  unfold delta
  simp only [Matrix.mul_assoc, sigma1_wtProj]
  rw [← Matrix.mul_assoc (sigma2 q qi), sigma2_wtProj, Matrix.mul_assoc,
    ← Matrix.mul_assoc (sigma1 q qi), sigma1_wtProj, Matrix.mul_assoc]

/-- A braid letter on three strands: generator `i ∈ {1, 2}` with a sign. -/
def letter (q qi : R) : Bool × Bool → Matrix V3 V3 R
  | (false, true) => sigma1 q qi
  | (false, false) => sigma1Inv q qi
  | (true, true) => sigma2 q qi
  | (true, false) => sigma2Inv q qi

/-- **Charge symmetry of every three-strand braid holonomy.** For every word in
`σ₁^{±1}, σ₂^{±1}`, of either handedness, the trace on the `T_z = m/2` weight space equals the
trace on `T_z = −m/2`. So no handed holonomy of the braid connection tells ³H from ³He. -/
theorem charge_symmetry_three_strands (q qi : R) (h : q * qi = 1) (word : List (Bool × Bool))
    (m : ℤ) :
    trace (wtProj m * (word.map (letter q qi)).prod) =
      trace (wtProj (-m) * (word.map (letter q qi)).prod) := by
  have hrefl : Reflected flipRev3 (delta q qi) (deltaInv q qi) (word.map (letter q qi)).prod := by
    apply reflected_list_prod flipRev3_sq (delta_mul_inv q qi h) (deltaInv_mul q qi h)
    intro g hg
    obtain ⟨⟨i, s⟩, -, rfl⟩ := List.mem_map.1 hg
    cases i <;> cases s
    · exact sigma1Inv_reflected q qi h
    · exact sigma1_reflected q qi h
    · exact sigma2Inv_reflected q qi h
    · exact sigma2_reflected q qi h
  exact trace_weight_symm flipRev3_sq (deltaInv_mul q qi h) (flipRev3_wtProj m)
    (delta_wtProj q qi (-m)) hrefl

end ThreeStrands

end QOU.Nuclear.ChiralHolonomyChargeSymmetry
