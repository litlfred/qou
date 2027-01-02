import BraidKnotOctonion.QuantumMatrixColumnAction
import BraidKnotOctonion.QuantumVandermonde
import Mathlib.LinearAlgebra.BilinearForm.Properties

/-!
# A contravariant form on two quantum symmetric algebras

`P ⊗ P` is the space of quantum matrices with two rows and `n + 1` columns, with the action of the
quantum `gl_{n+1}` by `Δ(E_p)`, `Δ(F_p)`, `q^{±D_l}` and a function `χ` of `D_l` (`pairGen`).

* `pairForm`: the symmetric form in which the monomials `x^a ⊗ x^b` are orthogonal, and `x^a` has
  the norm `∏_l [a_l]! q^{a_l (a_l - 1) / 2}`.
* `pairForm_E`, `pairForm_F`: the adjoint of `Δ(E_p)` is `q⁻¹ Δ(F_p) K_p`, and the adjoint of
  `Δ(F_p)` is `q K_p⁻¹ Δ(E_p)`.

-- Ref: [toledano-laredo2000] §6
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {q qi : R} {n : ℕ}

/-! ### The generators -/

/-- `q^{D_l}` on `P ⊗ P`. -/
noncomputable def colActD (q : R) (n l : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  opT _ _ (monOp id (fun a => q ^ ev l a) ⊗ₜ[R] monOp id fun b => q ^ ev l b)

lemma colActD_rowMon (l : ℕ) (a b : Fin (n + 1) → ℕ) :
    colActD q n l (rowMon R a b) = q ^ (ev l a + ev l b) • rowMon R a b := by
  rw [colActD, opT_rowMon, ← pow_add]; rfl

/-- The operator that multiplies a vector whose exponents with index `l` add up to `m` by `χ m`. For
`χ m = m` it is the element `D_l` of the Cartan part, and for `χ m = q ^ m` it is `q^{D_l}`. -/
noncomputable def colActH (χ : ℕ → R) (n l : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  (rowBasis R n).constr R fun p => χ (ev l p.1 + ev l p.2) • rowMon R p.1 p.2

lemma colActH_rowMon (χ : ℕ → R) (l : ℕ) (a b : Fin (n + 1) → ℕ) :
    colActH χ n l (rowMon R a b) = χ (ev l a + ev l b) • rowMon R a b := by
  rw [colActH, ← rowBasis_apply, Module.Basis.constr_basis, rowBasis_apply]

/-- The names of the generators of the quantum `gl_{n+1}`. -/
inductive PairGen (n : ℕ)
  | E (p : Fin n)
  | F (p : Fin n)
  | D (l : Fin (n + 1))
  | Di (l : Fin (n + 1))
  | H (l : Fin (n + 1))

/-- The action of the generators on `P ⊗ P`. -/
noncomputable def pairGen (q qi : R) (χ : ℕ → R) (n : ℕ) :
    PairGen n → Module.End R (Fock R n ⊗[R] Fock R n)
  | .E p => colActE q qi n p
  | .F p => colActF q qi n p
  | .D l => colActD q n l
  | .Di l => colActD qi n l
  | .H l => colActH χ n l

/-! ### The form -/

/-- `∏_{r < m} [r + 1] q^r = [m]! q^{m (m - 1) / 2}`. -/
def nrm₁ (q qi : R) (m : ℕ) : R := ∏ r ∈ range m, qintOf q qi (r + 1) * q ^ r

/-- The norm of `x^a`. -/
def nrm (q qi : R) (a : Fin (n + 1) → ℕ) : R := ∏ l, nrm₁ q qi (a l)

theorem nrm_up {i : ℕ} (hi : i < n + 1) (a : Fin (n + 1) → ℕ) :
    nrm q qi (up i a) = nrm q qi a * (qintOf q qi (ev i a + 1) * q ^ ev i a) := by
  rw [nrm, nrm, ← mul_prod_erase univ _ (mem_univ ⟨i, hi⟩),
    ← mul_prod_erase univ (fun l => nrm₁ q qi (a l)) (mem_univ ⟨i, hi⟩), ev_eq a hi]
  have h : ∀ l ∈ univ.erase (⟨i, hi⟩ : Fin (n + 1)), nrm₁ q qi (up i a l) = nrm₁ q qi (a l) :=
    fun l hl => by
      rw [up, if_neg fun h => (mem_erase.1 hl).1 (Fin.ext h)]
  rw [prod_congr rfl h, up, if_pos rfl, nrm₁, prod_range_succ, ← nrm₁]
  ring

/-- **The form** in which the monomials are orthogonal. -/
noncomputable def pairForm (q qi : R) (n : ℕ) : LinearMap.BilinForm R (Fock R n ⊗[R] Fock R n) :=
  (rowBasis R n).constr R fun p => (nrm q qi p.1 * nrm q qi p.2) • (rowBasis R n).coord p

theorem pairForm_left (a b : Fin (n + 1) → ℕ) (y : Fock R n ⊗[R] Fock R n) :
    pairForm q qi n (rowMon R a b) y = nrm q qi a * nrm q qi b * (rowBasis R n).repr y (a, b) := by
  rw [← rowBasis_apply, pairForm, Module.Basis.constr_basis]; rfl

theorem repr_rowMon (a b c d : Fin (n + 1) → ℕ) :
    (rowBasis R n).repr (rowMon R a b) (c, d) =
      (if a = c then (1 : R) else 0) * if b = d then 1 else 0 := by
  rw [← rowBasis_apply, Module.Basis.repr_self]
  by_cases h1 : a = c
  · by_cases h2 : b = d
    · rw [h1, h2, Finsupp.single_eq_same, if_pos rfl, if_pos rfl, one_mul]
    · rw [Finsupp.single_eq_of_ne fun e => h2 (Prod.ext_iff.1 e).2.symm, if_neg h2, mul_zero]
  · rw [Finsupp.single_eq_of_ne fun e => h1 (Prod.ext_iff.1 e).1.symm, if_neg h1, zero_mul]

theorem pairForm_rowMon (a b c d : Fin (n + 1) → ℕ) :
    pairForm q qi n (rowMon R a b) (rowMon R c d) =
      (if a = c then nrm q qi a else 0) * if b = d then nrm q qi b else 0 := by
  rw [pairForm_left, repr_rowMon]
  by_cases h1 : a = c <;> by_cases h2 : b = d <;> simp [h1, h2, eq_comm]

theorem bilin_ext {f g : LinearMap.BilinForm R (Fock R n ⊗[R] Fock R n)}
    (h : ∀ a b c d, f (rowMon R a b) (rowMon R c d) = g (rowMon R a b) (rowMon R c d)) : f = g :=
  ext_rowMon fun a b => ext_rowMon fun c d => h a b c d

theorem pairForm_symm : (pairForm q qi n).IsSymm := by
  have h : pairForm q qi n = (pairForm q qi n).flip := bilin_ext fun a b c d => by
    change _ = pairForm q qi n (rowMon R c d) (rowMon R a b)
    rw [pairForm_rowMon, pairForm_rowMon]
    by_cases h1 : a = c <;> by_cases h2 : b = d <;> simp [h1, h2, eq_comm]
  exact ⟨fun x y => LinearMap.congr_fun₂ h x y⟩

theorem nrm_ite (a c : Fin (n + 1) → ℕ) :
    (if a = c then nrm q qi a else 0) = if a = c then nrm q qi c else 0 := by
  split_ifs with h
  · rw [h]
  · rfl

/-! ### The adjoints of the generators -/

/-- On one row: `[a_{p+1}] ⟨x^{a + ε_p - ε_{p+1}}, x^c⟩ = q⁻¹ q^{c_p - c_{p+1}} [c_p] ⟨x^a, x^{c -
ε_p + ε_{p+1}}⟩`. -/
theorem row_adjoint (hq : q * qi = 1) {p : ℕ} (hp : p + 1 < n + 1) (a c : Fin (n + 1) → ℕ) :
    qintOf q qi (ev (p + 1) a) * (if up p (dn (p + 1) a) = c then nrm q qi c else 0) =
      qi * (q ^ ev p c * qi ^ ev (p + 1) c) * qintOf q qi (ev p c) *
        if a = up (p + 1) (dn p c) then nrm q qi a else 0 := by
  have hp0 : p < n + 1 := by omega
  have hpow : ∀ m, q ^ m * qi ^ m = 1 := fun m => by rw [← mul_pow, hq, one_pow]
  by_cases h0 : ev (p + 1) a = 0
  · rw [h0, qintOf_zero, zero_mul]
    by_cases h1 : a = up (p + 1) (dn p c)
    · rw [h1, ev_up _ hp, if_pos rfl] at h0; omega
    · rw [if_neg h1, mul_zero]
  by_cases h1 : ev p c = 0
  · rw [h1, qintOf_zero, mul_zero, zero_mul]
    by_cases h2 : up p (dn (p + 1) a) = c
    · rw [← h2, ev_up _ hp0, if_pos rfl] at h1; omega
    · rw [if_neg h2, mul_zero]
  have hiff : up p (dn (p + 1) a) = c ↔ a = up (p + 1) (dn p c) := by
    constructor
    · rintro rfl; rw [dn_up_self, up_dn_self _ hp h0]
    · rintro rfl; rw [dn_up_self, up_dn_self _ hp0 h1]
  by_cases h2 : up p (dn (p + 1) a) = c
  · rw [if_pos h2, if_pos (hiff.1 h2)]
    obtain ⟨x, rfl⟩ : ∃ x, a = up (p + 1) x := ⟨_, (up_dn_self _ hp h0).symm⟩
    rw [dn_up_self] at h2
    subst h2
    rw [nrm_up hp0, nrm_up hp, ev_up _ hp, ev_up _ hp0, ev_up _ hp0, if_pos rfl, if_pos rfl,
      if_neg (by omega), add_zero, pow_succ]
    linear_combination (-(nrm q qi x * qintOf q qi (ev (p + 1) x + 1) * q ^ ev p x *
      qintOf q qi (ev p x + 1))) * (hq + q * qi * hpow (ev (p + 1) x))
  · rw [if_neg h2, if_neg fun h => h2 (hiff.2 h), mul_zero, mul_zero]

/-- The adjoint of `Δ(E_p)` is `q⁻¹ Δ(F_p) K_p`. -/
theorem pairForm_E (hq : q * qi = 1) {p : ℕ} (hp : p + 1 < n + 1) (x y : Fock R n ⊗[R] Fock R n) :
    pairForm q qi n (colActE q qi n p x) y =
      pairForm q qi n x ((qi • (colActF q qi n p * colActD q n p * colActD qi n (p + 1))) y) := by
  have hpow : ∀ m, q ^ m * qi ^ m = 1 := fun m => by rw [← mul_pow, hq, one_pow]
  have h : (pairForm q qi n).comp (colActE q qi n p) LinearMap.id = (pairForm q qi n).comp
      LinearMap.id (qi • (colActF q qi n p * colActD q n p * colActD qi n (p + 1))) :=
    bilin_ext fun a b c d => by
      simp only [LinearMap.BilinForm.comp_apply, LinearMap.id_apply, LinearMap.smul_apply,
        Module.End.mul_apply, colActE_rowMon, colActD_rowMon, map_smul, colActF_rowMon, map_add,
        LinearMap.add_apply, smul_eq_mul, pairForm_rowMon]
      have h1 := row_adjoint hq hp a c
      have h2 := row_adjoint hq hp b d
      rw [nrm_ite (up p _) c, nrm_ite (up p _) d]
      have h3 : q ^ ev p b * qi ^ ev (p + 1) b * (if b = d then nrm q qi b else 0) =
          q ^ ev p d * qi ^ ev (p + 1) d * if b = d then nrm q qi b else 0 := by
        split_ifs with h
        · rw [h]
        · rw [mul_zero, mul_zero]
      rw [pow_add, pow_add]
      linear_combination qintOf q qi (ev (p + 1) a) *
          (if up p (dn (p + 1) a) = c then nrm q qi c else 0) * h3 +
        q ^ ev p d * qi ^ ev (p + 1) d * (if b = d then nrm q qi b else 0) * h1 +
        (if a = c then nrm q qi a else 0) * h2 -
        qi * (q ^ ev p d * qi ^ ev (p + 1) d) * qintOf q qi (ev p d) *
          (if a = c then nrm q qi a else 0) *
          (if b = up (p + 1) (dn p d) then nrm q qi b else 0) *
          (hpow (ev p c) + q ^ ev p c * qi ^ ev p c * hpow (ev (p + 1) c))
  exact LinearMap.congr_fun₂ h x y

theorem pairForm_D (u : R) (l : ℕ) (x y : Fock R n ⊗[R] Fock R n) :
    pairForm q qi n (colActD u n l x) y = pairForm q qi n x (colActD u n l y) := by
  have h : (pairForm q qi n).comp (colActD u n l) LinearMap.id =
      (pairForm q qi n).comp LinearMap.id (colActD u n l) := bilin_ext fun a b c d => by
    simp only [LinearMap.BilinForm.comp_apply, LinearMap.id_apply, colActD_rowMon, map_smul,
      LinearMap.smul_apply, smul_eq_mul, pairForm_rowMon]
    by_cases h1 : a = c
    · by_cases h2 : b = d
      · rw [h1, h2]
      · simp [h2]
    · simp [h1]
  exact LinearMap.congr_fun₂ h x y

theorem pairForm_H (χ : ℕ → R) (l : ℕ) (x y : Fock R n ⊗[R] Fock R n) :
    pairForm q qi n (colActH χ n l x) y = pairForm q qi n x (colActH χ n l y) := by
  have h : (pairForm q qi n).comp (colActH χ n l) LinearMap.id =
      (pairForm q qi n).comp LinearMap.id (colActH χ n l) := bilin_ext fun a b c d => by
    simp only [LinearMap.BilinForm.comp_apply, LinearMap.id_apply, colActH_rowMon, map_smul,
      LinearMap.smul_apply, smul_eq_mul, pairForm_rowMon]
    by_cases h1 : a = c
    · by_cases h2 : b = d
      · rw [h1, h2]
      · simp [h2]
    · simp [h1]
  exact LinearMap.congr_fun₂ h x y

/-- The adjoint of `Δ(F_p)` is `q K_p⁻¹ Δ(E_p)`. -/
theorem pairForm_F (hq : q * qi = 1) {p : ℕ} (hp : p + 1 < n + 1) (x y : Fock R n ⊗[R] Fock R n) :
    pairForm q qi n (colActF q qi n p x) y =
      pairForm q qi n x ((q • (colActD qi n p * colActD q n (p + 1) * colActE q qi n p)) y) := by
  have hpow : ∀ m, q ^ m * qi ^ m = 1 := fun m => by rw [← mul_pow, hq, one_pow]
  have h1 : colActD q n p * colActD qi n (p + 1) * (colActD q n (p + 1) * colActD qi n p) = 1 :=
    ext_rowMon fun a b => by
      simp only [Module.End.mul_apply, colActD_rowMon, map_smul, smul_smul, Module.End.one_apply]
      rw [show qi ^ (ev p a + ev p b) * q ^ (ev (p + 1) a + ev (p + 1) b) *
          (qi ^ (ev (p + 1) a + ev (p + 1) b) * q ^ (ev p a + ev p b)) = 1 by
        linear_combination hpow (ev p a + ev p b) +
          q ^ (ev p a + ev p b) * qi ^ (ev p a + ev p b) * hpow (ev (p + 1) a + ev (p + 1) b),
        one_smul]
  set x' := (colActD q n (p + 1) * colActD qi n p) x with hx'
  have h2 : x = (colActD q n p * colActD qi n (p + 1)) x' := by
    rw [hx', ← Module.End.mul_apply, h1, Module.End.one_apply]
  have h3 := pairForm_E hq hp y x'
  rw [pairForm_symm.eq, LinearMap.smul_apply, map_smul, mul_assoc, Module.End.mul_apply, ← h2,
    smul_eq_mul] at h3
  rw [pairForm_symm.eq, LinearMap.smul_apply, map_smul, Module.End.mul_apply, Module.End.mul_apply,
    ← pairForm_D, ← pairForm_D, smul_eq_mul, ← Module.End.mul_apply, ← hx', h3]
  linear_combination (-(pairForm q qi n y (colActF q qi n p x))) * hq

end QOU.Mass.QuantumSl2.Alg
