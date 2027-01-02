import HeckeTemperleyLieb.HeckeH3AlgebraInstance
import MathlibContrib.QuantumAlgebra.SchurWeyl.HeckeAlgebra
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# The diagram fold does not separate matter from antimatter

On the Hecke algebra `H_3(q)` with generators `a = σ₀`, `b = σ₁` and `σ² = h σ + 1`, `h = q − q⁻¹`, let `θ` be the algebra
map that exchanges `a` and `b`.

* `fold_electron`, `fold_positron`: `θ` fixes the word `a b a` of the electron and the positron, and its inverse
  `a⁻¹ b⁻¹ a⁻¹`, the word of the mirror picture of the positron.
* `fold_proton`: `θ` sends the proton word `p = (a b⁻¹)³` to its inverse `(b a⁻¹)³`.
* `proton_sub_inverse`: `p − p⁻¹ = h² (h² + 2) (a b − b a − h (a − b))`.
* `proton_eq_protonInv_iff`: over every commutative ring, `θ p = p` exactly when `h² (h² + 2) = 0`.

So the elements fixed by `θ` contain the words of the positron and not the word of the proton. The last statement
reads one coordinate of the difference in the normal-form basis.
-/

namespace QOU.BraidsAndKnots.FoldMatter

open QOU.SchurWeyl QOU.Machinery.H3

variable {R : Type*} [CommRing R]

section Abstract

variable {A : Type*} [Ring A] [Algebra R A] {h : R} {a b : A}

/-- `(a b⁻¹)³ − (b a⁻¹)³`, with `σ⁻¹ = σ − h`. -/
theorem proton_sub_inverse (ha : a * a = h • a + 1) (hb : b * b = h • b + 1) (hab : a * b * a = b * a * b) :
    (a * (b - h • 1)) * (a * (b - h • 1)) * (a * (b - h • 1)) - (b * (a - h • 1)) * (b * (a - h • 1)) * (b * (a - h • 1))
      = (h ^ 2 * (h ^ 2 + 2)) • (a * b - b * a - h • (a - b)) := by
  have r1 : ∀ x : A, a * (a * x) = h • (a * x) + x := fun x => by rw [← mul_assoc, ha, add_mul, smul_mul_assoc, one_mul]
  have r2 : ∀ x : A, b * (b * x) = h • (b * x) + x := fun x => by rw [← mul_assoc, hb, add_mul, smul_mul_assoc, one_mul]
  have r3 : b * (a * b) = a * (b * a) := by rw [← mul_assoc, ← mul_assoc, hab]
  have r4 : ∀ x : A, b * (a * (b * x)) = a * (b * (a * x)) := fun x => by
    simp only [← mul_assoc]; rw [hab]
  simp only [mul_sub, sub_mul, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, mul_assoc, ha, hb, r1, r2, r3, r4,
    smul_add, smul_sub, smul_smul]
  module

end Abstract

variable {q qi : R}

/-- The electron word `σ₀ σ₁ σ₀`. -/
def electron (R : Type*) [CommRing R] (q qi : R) : Hecke R q qi 2 := Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0

/-- The word `σ₀⁻¹ σ₁⁻¹ σ₀⁻¹` of the mirror picture of the positron. -/
def positron (R : Type*) [CommRing R] (q qi : R) : Hecke R q qi 2 := Hecke.σInv R q qi 2 0 * Hecke.σInv R q qi 2 1 * Hecke.σInv R q qi 2 0

/-- The proton word `(σ₀ σ₁⁻¹)³`. -/
def proton (R : Type*) [CommRing R] (q qi : R) : Hecke R q qi 2 :=
  (Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1) * (Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1) * (Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1)

/-- The inverse word `(σ₁ σ₀⁻¹)³` of the proton word. -/
def protonInv (R : Type*) [CommRing R] (q qi : R) : Hecke R q qi 2 :=
  (Hecke.σ R q qi 2 1 * Hecke.σInv R q qi 2 0) * (Hecke.σ R q qi 2 1 * Hecke.σInv R q qi 2 0) * (Hecke.σ R q qi 2 1 * Hecke.σInv R q qi 2 0)

/-- Cancel an inverse pair in the middle of a word. -/
theorem mid {A : Type*} [Monoid A] {x y u v : A} (h1 : u * v = 1) (h2 : x * y = 1) : (x * u) * (v * y) = 1 := by
  rw [mul_assoc, ← mul_assoc u, h1, one_mul, h2]

theorem electron_mul_positron (hq : q * qi = 1) : electron R q qi * positron R q qi = 1 := by
  have h := mid (mid (Hecke.σ_mul_σInv R q qi 2 hq 0) (Hecke.σ_mul_σInv R q qi 2 hq 1)) (Hecke.σ_mul_σInv R q qi 2 hq 0)
  simpa only [electron, positron, mul_assoc] using h

theorem positron_mul_electron (hq : q * qi = 1) : positron R q qi * electron R q qi = 1 := by
  have h := mid (mid (Hecke.σInv_mul_σ R q qi 2 hq 0) (Hecke.σInv_mul_σ R q qi 2 hq 1)) (Hecke.σInv_mul_σ R q qi 2 hq 0)
  simpa only [electron, positron, mul_assoc] using h

theorem proton_mul_protonInv (hq : q * qi = 1) : proton R q qi * protonInv R q qi = 1 := by
  have h := mid (Hecke.σInv_mul_σ R q qi 2 hq 1) (Hecke.σ_mul_σInv R q qi 2 hq 0)
  have h' := mid (mid h h) h
  simpa only [proton, protonInv, mul_assoc] using h'

section Fold

variable {θ : Hecke R q qi 2 →ₐ[R] Hecke R q qi 2}

theorem fold_σInv (h : ∀ i, θ (Hecke.σ R q qi 2 i) = Hecke.σ R q qi 2 i.rev) (i : Fin 2) :
    θ (Hecke.σInv R q qi 2 i) = Hecke.σInv R q qi 2 i.rev := by
  rw [Hecke.σInv, map_sub, map_smul, map_one, h, Hecke.σInv]

theorem fold_electron (h : ∀ i, θ (Hecke.σ R q qi 2 i) = Hecke.σ R q qi 2 i.rev) : θ (electron R q qi) = electron R q qi := by
  simp only [electron, map_mul, h]
  exact (Hecke.σ_braid R q qi 2 0 (by decide)).symm

theorem fold_positron (hq : q * qi = 1) (h : ∀ i, θ (Hecke.σ R q qi 2 i) = Hecke.σ R q qi 2 i.rev) :
    θ (positron R q qi) = positron R q qi := by
  have h1 := electron_mul_positron (R := R) hq
  have h2 := congrArg θ h1
  rw [map_mul, map_one, fold_electron h] at h2
  exact (left_inv_eq_right_inv (positron_mul_electron hq) h2).symm

/-- The fold sends the proton word to its inverse. -/
theorem fold_proton (h : ∀ i, θ (Hecke.σ R q qi 2 i) = Hecke.σ R q qi 2 i.rev) : θ (proton R q qi) = protonInv R q qi := by
  simp only [proton, map_mul, h, fold_σInv h]
  rfl

end Fold

/-- The map of `H_3(q)` to its normal-form algebra, with coordinates on `1, σ₀, σ₁, σ₁σ₀, σ₀σ₁, σ₀σ₁σ₀`. -/
def nf (R : Type*) [CommRing R] (q qi : R) (hq : q * qi = 1) : Hecke R q qi 2 →ₐ[R] H3A R (q - qi) :=
  Hecke.lift R q qi 2 ![⟨![0, 1, 0, 0, 0, 0]⟩, ⟨![0, 0, 1, 0, 0, 0]⟩]
    (fun i => by
      rw [hq, one_smul]
      fin_cases i <;> ext j <;> fin_cases j <;> simp [mulNF, mulσ₀, mulσ₁, unitNF])
    (fun i hi => by
      obtain rfl : i = 0 := by ext; simp; omega
      change (⟨![0, 1, 0, 0, 0, 0]⟩ * ⟨![0, 0, 1, 0, 0, 0]⟩ * ⟨![0, 1, 0, 0, 0, 0]⟩ : H3A R (q - qi)) = ⟨![0, 0, 1, 0, 0, 0]⟩ * ⟨![0, 1, 0, 0, 0, 0]⟩ * ⟨![0, 0, 1, 0, 0, 0]⟩
      ext j; fin_cases j <;> simp [mulNF, mulσ₀, mulσ₁])
    (fun i j h => by omega)

/-- **The fold fixes the proton word exactly when `h² (h² + 2) = 0`**, where `h = q − q⁻¹`, over every commutative
ring: the coordinate of `p − p⁻¹` on `σ₀σ₁` is `h² (h² + 2)`. -/
theorem proton_eq_protonInv_iff (hq : q * qi = 1) :
    proton R q qi = protonInv R q qi ↔ (q - qi) ^ 2 * ((q - qi) ^ 2 + 2) = 0 := by
  have e1 : proton R q qi - protonInv R q qi = _ := proton_sub_inverse (h := q - qi)
    (Hecke.σ_quadratic_qou R q qi 2 hq 0) (Hecke.σ_quadratic_qou R q qi 2 hq 1) (Hecke.σ_braid R q qi 2 0 (by decide))
  rw [← sub_eq_zero, e1]
  refine ⟨fun e => ?_, fun e => by rw [e, zero_smul]⟩
  have r0 : nf R q qi hq (Hecke.σ R q qi 2 0) = ⟨![0, 1, 0, 0, 0, 0]⟩ := Hecke.lift_σ ..
  have r1 : nf R q qi hq (Hecke.σ R q qi 2 1) = ⟨![0, 0, 1, 0, 0, 0]⟩ := Hecke.lift_σ ..
  have e2 := congrArg (nf R q qi hq) e
  rw [map_smul, map_zero, map_sub, map_sub, map_mul, map_mul, map_smul, map_sub, r0, r1] at e2
  have sv : ∀ (x y : H3A R (q - qi)) i, (x - y).v i = x.v i - y.v i := fun _ _ _ => rfl
  have e3 := congrArg (fun x => x.v 4) e2
  simp only [H3A.smul_v, Pi.smul_apply, sv, H3A.mul_v, H3A.zero_v] at e3
  simpa [mulNF, mulσ₀, mulσ₁] using e3

/-- The diagram fold of `H_3(q)`: the algebra map with `θ(σ_i) = σ_{2 - i}` in the numbering from `1`. -/
noncomputable def fold (R : Type*) [CommRing R] (q qi : R) : Hecke R q qi 2 →ₐ[R] Hecke R q qi 2 :=
  Hecke.lift R q qi 2 (fun i => Hecke.σ R q qi 2 i.rev) (fun i => Hecke.σ_quadratic R q qi 2 _)
    (fun i hi => by
      obtain rfl : i = 0 := by ext; simp; omega
      exact (Hecke.σ_braid R q qi 2 0 (by decide)).symm)
    (fun i j h => by omega)

theorem fold_σ (i : Fin 2) : fold R q qi (Hecke.σ R q qi 2 i) = Hecke.σ R q qi 2 i.rev := Hecke.lift_σ ..

/-- **The diagram fold fixes the electron and the positron and moves the proton.** For every `q` with inverse `qi`, the
fold fixes the electron word and its inverse, the word of the mirror picture of the positron. It sends the proton word to
its inverse, and the difference is `h² (h² + 2) (σ₀σ₁ − σ₁σ₀ − h (σ₀ − σ₁))` with `h = q − qi`. The proton word is fixed
exactly when `h² (h² + 2) = 0`. -/
theorem fold_matter (hq : q * qi = 1) :
    fold R q qi (electron R q qi) = electron R q qi ∧
    fold R q qi (positron R q qi) = positron R q qi ∧ electron R q qi * positron R q qi = 1 ∧
    fold R q qi (proton R q qi) = protonInv R q qi ∧ proton R q qi * protonInv R q qi = 1 ∧
    proton R q qi - fold R q qi (proton R q qi)
      = ((q - qi) ^ 2 * ((q - qi) ^ 2 + 2)) • (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 - Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0
          - (q - qi) • (Hecke.σ R q qi 2 0 - Hecke.σ R q qi 2 1)) ∧
    (fold R q qi (proton R q qi) = proton R q qi ↔ (q - qi) ^ 2 * ((q - qi) ^ 2 + 2) = 0) := by
  refine ⟨fold_electron fold_σ, fold_positron hq fold_σ, electron_mul_positron hq, fold_proton fold_σ, proton_mul_protonInv hq, ?_, ?_⟩
  · rw [fold_proton fold_σ]
    exact proton_sub_inverse (Hecke.σ_quadratic_qou R q qi 2 hq _) (Hecke.σ_quadratic_qou R q qi 2 hq _)
      (Hecke.σ_braid R q qi 2 0 (by decide))
  · rw [fold_proton fold_σ]
    exact eq_comm.trans (proton_eq_protonInv_iff hq)

end QOU.BraidsAndKnots.FoldMatter
