import BraidKnotOctonion.QuantumSl2YangBaxterRing

/-!
# The `U_q(sl₂)` R-matrix on every pair of weight modules: hexagons and Yang–Baxter

`QuantumSl2HexagonEnd` proves the hexagons and the Yang–Baxter equation on `V ⊗ V ⊗ V` for one
irreducible `V = V_{m+1}`. Here they are proved for any three modules with finitely many integral
weights, so for any three finite-dimensional type-1 modules, and with no basis.

A weight representation (`WtRep`) in an `R`-algebra `A` is representation data `E, F, K, K⁻¹`
(`RepIn`, `q = s²`) with orthogonal idempotents `P a`, `a ∈ ℤ`, finitely many nonzero, of sum `1`,
such that `K P_a = s^{2a} P_a`, `E P_a = P_{a+2} E`, `F P_a = P_{a−2} F`. A module is the case
`A = Module.End R M`. For weight representations `ρ` in `A` and `σ` in `B`,

    R_{ρσ} = Θ · Σ_{n ≤ M} c_n Eⁿ ⊗ Fⁿ ∈ A ⊗ B,    Θ = Σ_{a,b} s^{ab} P_a ⊗ Q_b,

with `M` any bound on the nilpotency of `E` and `F` (`rmat`, `rmat_eq_of_le`). Over a commutative
ring, with `s` a unit, `s² − s⁻²` and `[2M]!` units:

* `rmat_E`, `rmat_F`, `rmat_Kp`: `R Δ(x) = Δ^op(x) R` for the generators;
* `hexagon_left`, `hexagon_right`: `R_{ρ⊗σ,τ} = R₁₃ R₂₃` and `R_{ρ,σ⊗τ} = R₁₃ R₁₂`, where `ρ ⊗ σ`
  is the coproduct with weights added (`WtRep.tensor`);
* `yang_baxter`: `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂` in `(A ⊗ B) ⊗ C`;
* `isUnit_rmat`.

So the family `(R_{ρσ})` is the action of the universal R-matrix on pairs of modules: it is
quasitriangular for the coproduct [kassel1995, Th. VIII.2.4 and XVII.4]. The element itself lies in
a completion of `U_q ⊗ U_q`, built in `QuantumSl2UniversalR`; every finite-weight module sees only
the truncated sum above.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII–VIII, XVII
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct
open Algebra.TensorProduct (tmul_mul_tmul tmul_pow)

variable {R : Type*} [CommRing R] {s si : R} {hsi : s * si = 1}

/-- A weight representation of `U_q(sl₂)`, `q = s²`, in an algebra `A`. -/
structure WtRep (hsi : s * si = 1) (A : Type*) [Ring A] [Algebra R A]
    extends RepIn (s ^ 2) (si ^ 2) A where
  /-- A finite set containing the weights. -/
  S : Finset ℤ
  /-- The projection to weight `a`. -/
  P : ℤ → A
  P_mul : ∀ a b, P a * P b = if a = b then P a else 0
  P_sum : ∑ a ∈ S, P a = 1
  Kp_P : ∀ a, Kp * P a = zpowOf s si hsi (2 * a) • P a
  E_P : ∀ a, E * P a = P (a + 2) * E
  F_P : ∀ a, F * P a = P (a - 2) * F

section Basic

local notation "z" => zpowOf s si hsi

lemma zpowOf_mul (a b : ℤ) : z a * z b = z (a + b) := (zpowOf_add s si hsi a b).symm

lemma zpowOf_zero : z 0 = 1 := by simp [zpowOf]

namespace WtRep

variable {A : Type*} [Ring A] [Algebra R A] (ρ : WtRep hsi A)

lemma P_self (a : ℤ) : ρ.P a * ρ.P a = ρ.P a := by rw [ρ.P_mul, if_pos rfl]

/-- Off `S` the projections vanish. -/
lemma P_eq_zero {a : ℤ} (ha : a ∉ ρ.S) : ρ.P a = 0 := by
  rw [← mul_one (ρ.P a), ← ρ.P_sum, Finset.mul_sum]
  refine Finset.sum_eq_zero fun b hb => ?_
  rw [ρ.P_mul, if_neg (by rintro rfl; exact ha hb)]

/-- Elements agreeing on every weight projection are equal. -/
lemma ext_P {X Y : A} (h : ∀ a, X * ρ.P a = Y * ρ.P a) : X = Y := by
  rw [← mul_one X, ← mul_one Y, ← ρ.P_sum, Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun a _ => h a

lemma Km_P (a : ℤ) : ρ.Km * ρ.P a = z (-(2 * a)) • ρ.P a := by
  have h : ρ.Km * (ρ.Kp * ρ.P a) = ρ.P a := by rw [← mul_assoc, ρ.Km_Kp, one_mul]
  rw [ρ.Kp_P, mul_smul_comm] at h
  rw [← h, smul_smul, zpowOf_mul, neg_add_cancel, zpowOf_zero, one_smul, h]

lemma E_pow_P (n : ℕ) (a : ℤ) : ρ.E ^ n * ρ.P a = ρ.P (a + 2 * n) * ρ.E ^ n := by
  induction n generalizing a with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_assoc, ρ.E_P, ← mul_assoc, ih, mul_assoc]
    congr 2; push_cast; ring

lemma F_pow_P (n : ℕ) (a : ℤ) : ρ.F ^ n * ρ.P a = ρ.P (a - 2 * n) * ρ.F ^ n := by
  induction n generalizing a with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_assoc, ρ.F_P, ← mul_assoc, ih, mul_assoc]
    congr 2; push_cast; ring

/-- `E^{M+1} = F^{M+1} = 0`. -/
def Nil (M : ℕ) : Prop := ρ.E ^ (M + 1) = 0 ∧ ρ.F ^ (M + 1) = 0

variable {ρ} in
lemma Nil.mono {M N : ℕ} (h : ρ.Nil M) (hMN : M ≤ N) : ρ.Nil N :=
  ⟨pow_eq_zero_of_le (by omega) h.1, pow_eq_zero_of_le (by omega) h.2⟩

/-- **Finitely many weights make `E` and `F` nilpotent.** -/
theorem exists_nil : ∃ M, ρ.Nil M := by
  obtain ⟨B, hB⟩ : ∃ B : ℕ, ∀ a ∈ ρ.S, a.natAbs ≤ B :=
    ⟨ρ.S.sup Int.natAbs, fun a ha => Finset.le_sup (f := Int.natAbs) ha⟩
  refine ⟨B, ρ.ext_P fun a => ?_, ρ.ext_P fun a => ?_⟩
  · rw [zero_mul]
    by_cases ha : a ∈ ρ.S
    · rw [E_pow_P, ρ.P_eq_zero, zero_mul]
      intro h
      have h1 := hB _ h; have h2 := hB _ ha; push_cast at h1; omega
    · rw [ρ.P_eq_zero ha, mul_zero]
  · rw [zero_mul]
    by_cases ha : a ∈ ρ.S
    · rw [F_pow_P, ρ.P_eq_zero, zero_mul]
      intro h
      have h1 := hB _ h; have h2 := hB _ ha; push_cast at h1; omega
    · rw [ρ.P_eq_zero ha, mul_zero]

end WtRep

end Basic

/-! ### The Cartan factor -/

section Theta

variable {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
  (ρ : WtRep hsi A) (σ : WtRep hsi B)

local notation "z" => zpowOf s si hsi

/-- `Θ = Σ_{a,b} s^{ab} P_a ⊗ Q_b`. -/
noncomputable def theta : A ⊗[R] B :=
  ∑ a ∈ ρ.S, ∑ b ∈ σ.S, z (a * b) • (ρ.P a ⊗ₜ[R] σ.P b)

/-- `Θ⁻¹ = Σ_{a,b} s^{−ab} P_a ⊗ Q_b`. -/
noncomputable def thetaInv : A ⊗[R] B :=
  ∑ a ∈ ρ.S, ∑ b ∈ σ.S, z (-(a * b)) • (ρ.P a ⊗ₜ[R] σ.P b)

lemma diag_P (f : ℤ → ℤ → R) (a b : ℤ) :
    (∑ a ∈ ρ.S, ∑ b ∈ σ.S, f a b • (ρ.P a ⊗ₜ[R] σ.P b)) * (ρ.P a ⊗ₜ σ.P b) =
      f a b • (ρ.P a ⊗ₜ σ.P b) := by
  have h0 : ∀ a' b', (f a' b' • (ρ.P a' ⊗ₜ[R] σ.P b')) * (ρ.P a ⊗ₜ σ.P b) =
      if a' = a ∧ b' = b then f a b • (ρ.P a ⊗ₜ[R] σ.P b) else 0 := by
    intro a' b'
    rw [smul_mul_assoc, tmul_mul_tmul, ρ.P_mul, σ.P_mul]
    by_cases h1 : a' = a
    · by_cases h2 : b' = b
      · subst h1; subst h2; simp
      · simp [h2]
    · simp [h1]
  simp only [Finset.sum_mul, h0]
  by_cases ha : a ∈ ρ.S
  · by_cases hb : b ∈ σ.S
    · rw [Finset.sum_eq_single_of_mem a ha fun a' _ h => Finset.sum_eq_zero fun b' _ => by
          rw [if_neg (fun h' => h h'.1)],
        Finset.sum_eq_single_of_mem b hb fun b' _ h => by rw [if_neg (fun h' => h h'.2)],
        if_pos ⟨rfl, rfl⟩]
    · rw [σ.P_eq_zero hb]; simp
  · rw [ρ.P_eq_zero ha]; simp

lemma theta_P (a b : ℤ) :
    theta ρ σ * (ρ.P a ⊗ₜ σ.P b) = z (a * b) • (ρ.P a ⊗ₜ σ.P b) :=
  diag_P ρ σ (fun a b => z (a * b)) a b

lemma thetaInv_P (a b : ℤ) :
    thetaInv ρ σ * (ρ.P a ⊗ₜ σ.P b) = z (-(a * b)) • (ρ.P a ⊗ₜ σ.P b) :=
  diag_P ρ σ (fun a b => z (-(a * b))) a b

/-- Elements of `A ⊗ B` agreeing on every `P_a ⊗ Q_b` are equal. -/
lemma ext_PP {X Y : A ⊗[R] B} (h : ∀ a b, X * (ρ.P a ⊗ₜ σ.P b) = Y * (ρ.P a ⊗ₜ σ.P b)) :
    X = Y := by
  have h1 : (1 : A ⊗[R] B) = ∑ a ∈ ρ.S, ∑ b ∈ σ.S, ρ.P a ⊗ₜ[R] σ.P b := by
    simp only [← TensorProduct.tmul_sum, ← TensorProduct.sum_tmul, ρ.P_sum, σ.P_sum]; rfl
  rw [← mul_one X, ← mul_one Y, h1]
  simp only [Finset.mul_sum, h]

theorem isUnit_theta : IsUnit (theta ρ σ) :=
  ⟨⟨theta ρ σ, thetaInv ρ σ, ext_PP ρ σ fun a b => by
      rw [mul_assoc, thetaInv_P, mul_smul_comm, theta_P, smul_smul, zpowOf_mul, neg_add_cancel, zpowOf_zero,
        one_smul, one_mul],
    ext_PP ρ σ fun a b => by
      rw [mul_assoc, theta_P, mul_smul_comm, thetaInv_P, smul_smul, zpowOf_mul, add_neg_cancel, zpowOf_zero,
        one_smul, one_mul]⟩, rfl⟩

/-- `Θ` past an element that shifts the weights by `(i, j)`. -/
lemma theta_shift {x : A} {y : B} {i j : ℤ} (hx : ∀ a, x * ρ.P a = ρ.P (a + i) * x)
    (hy : ∀ b, y * σ.P b = σ.P (b + j) * y) (a b : ℤ) :
    theta ρ σ * (x ⊗ₜ y) * (ρ.P a ⊗ₜ σ.P b) =
      z ((a + i) * (b + j)) • ((x * ρ.P a) ⊗ₜ (y * σ.P b)) := by
  rw [mul_assoc, tmul_mul_tmul, hx, hy, ← tmul_mul_tmul, ← mul_assoc, theta_P, smul_mul_assoc]

lemma mul_theta (X : A ⊗[R] B) (a b : ℤ) :
    X * theta ρ σ * (ρ.P a ⊗ₜ σ.P b) = z (a * b) • (X * (ρ.P a ⊗ₜ σ.P b)) := by
  rw [mul_assoc, theta_P, mul_smul_comm]

lemma one_shift (a : ℤ) : (1 : A) * ρ.P a = ρ.P (a + 0) * 1 := by rw [add_zero, one_mul, mul_one]

lemma Kp_shift (a : ℤ) : ρ.Kp * ρ.P a = ρ.P (a + 0) * ρ.Kp := by
  rw [add_zero]
  have h : ρ.Kp = ∑ b ∈ ρ.S, z (2 * b) • ρ.P b := by
    rw [← mul_one ρ.Kp, ← ρ.P_sum, Finset.mul_sum]
    exact Finset.sum_congr rfl fun b _ => ρ.Kp_P b
  rw [h, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [smul_mul_assoc, mul_smul_comm, ρ.P_mul, ρ.P_mul]
  by_cases h : b = a
  · subst h; rfl
  · rw [if_neg h, if_neg (Ne.symm h)]

lemma Km_shift (a : ℤ) : ρ.Km * ρ.P a = ρ.P (a + 0) * ρ.Km := by
  rw [add_zero]
  have h := Kp_shift ρ a
  rw [add_zero] at h
  calc ρ.Km * ρ.P a = ρ.Km * (ρ.P a * ρ.Kp) * ρ.Km := by
        rw [mul_assoc, mul_assoc, ρ.Kp_Km, mul_one]
    _ = ρ.P a * ρ.Km := by rw [← h, ← mul_assoc, ρ.Km_Kp, one_mul]

lemma F_shift (a : ℤ) : ρ.F * ρ.P a = ρ.P (a + -2) * ρ.F := ρ.F_P a

theorem theta_E_one : theta ρ σ * (ρ.E ⊗ₜ 1) = (ρ.E ⊗ₜ σ.Kp) * theta ρ σ :=
  ext_PP ρ σ fun a b => by
    rw [theta_shift ρ σ ρ.E_P (one_shift σ), mul_theta, tmul_mul_tmul, σ.Kp_P, TensorProduct.tmul_smul,
      smul_smul, zpowOf_mul, one_mul]
    congr 2; ring

theorem theta_one_E : theta ρ σ * (1 ⊗ₜ σ.E) = (ρ.Kp ⊗ₜ σ.E) * theta ρ σ :=
  ext_PP ρ σ fun a b => by
    rw [theta_shift ρ σ (one_shift ρ) σ.E_P, mul_theta, tmul_mul_tmul, ρ.Kp_P,
      ← TensorProduct.smul_tmul', smul_smul, zpowOf_mul, one_mul]
    congr 2; ring

theorem theta_E_Km : theta ρ σ * (ρ.E ⊗ₜ σ.Km) = (ρ.E ⊗ₜ 1) * theta ρ σ :=
  ext_PP ρ σ fun a b => by
    rw [theta_shift ρ σ ρ.E_P (Km_shift σ), mul_theta, tmul_mul_tmul, σ.Km_P, TensorProduct.tmul_smul,
      smul_smul, zpowOf_mul, one_mul]
    congr 2; ring

theorem theta_F_one : theta ρ σ * (ρ.F ⊗ₜ 1) = (ρ.F ⊗ₜ σ.Km) * theta ρ σ :=
  ext_PP ρ σ fun a b => by
    rw [theta_shift ρ σ (F_shift ρ) (one_shift σ), mul_theta, tmul_mul_tmul, σ.Km_P,
      TensorProduct.tmul_smul, smul_smul, zpowOf_mul, one_mul]
    congr 2; ring

theorem theta_Kp_F : theta ρ σ * (ρ.Kp ⊗ₜ σ.F) = (1 ⊗ₜ σ.F) * theta ρ σ :=
  ext_PP ρ σ fun a b => by
    rw [theta_shift ρ σ (Kp_shift ρ) (F_shift σ), mul_theta, tmul_mul_tmul, ρ.Kp_P,
      ← TensorProduct.smul_tmul', smul_smul, zpowOf_mul, one_mul]
    congr 2; ring

theorem theta_Kp_Kp : theta ρ σ * (ρ.Kp ⊗ₜ σ.Kp) = (ρ.Kp ⊗ₜ σ.Kp) * theta ρ σ :=
  ext_PP ρ σ fun a b => by
    rw [theta_shift ρ σ (Kp_shift ρ) (Kp_shift σ), mul_theta, tmul_mul_tmul, add_zero, add_zero]

end Theta

/-! ### The R-matrix of a pair -/

section RMat

variable {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
  (ρ : WtRep hsi A) (σ : WtRep hsi B)

/-- **The R-matrix `R_{ρσ} = Θ Σ_{n ≤ M} c_n Eⁿ ⊗ Fⁿ`.** -/
noncomputable def rmat (M : ℕ) : A ⊗[R] B := theta ρ σ * rSum s si ρ.E σ.F M

/-- The truncation order does not matter once `E` or `F` is nilpotent below it. -/
theorem rmat_eq_of_le {M N : ℕ} (hMN : M ≤ N) (h : ρ.E ^ (M + 1) = 0 ∨ σ.F ^ (M + 1) = 0) :
    rmat ρ σ N = rmat ρ σ M := by
  unfold rmat rSum
  congr 1
  refine (Finset.sum_subset (Finset.range_mono (by omega)) fun n _ hn => ?_).symm
  have hn' : M + 1 ≤ n := by simpa using hn
  rcases h with h | h
  · rw [pow_eq_zero_of_le hn' h, TensorProduct.zero_tmul, smul_zero]
  · rw [pow_eq_zero_of_le hn' h, TensorProduct.tmul_zero, smul_zero]

theorem isUnit_rmat {M : ℕ} (hE : ρ.E ^ (M + 1) = 0) : IsUnit (rmat ρ σ M) :=
  (isUnit_theta ρ σ).mul (RepIn.isUnit_rSum s si _ _ _ hE)

/-- **`R Δ(E) = Δ^op(E) R`.** -/
theorem rmat_E (hu : IsUnit (s ^ 2 - si ^ 2)) {M : ℕ} (hE : ρ.E ^ (M + 1) = 0)
    (hint : ∀ k < M, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rmat ρ σ M * (ρ.E ⊗ₜ σ.Kp + 1 ⊗ₜ σ.E) = (ρ.Kp ⊗ₜ σ.E + ρ.E ⊗ₜ 1) * rmat ρ σ M := by
  rw [rmat, mul_assoc, RepIn.rSum_E hsi hu ρ.toRepIn σ.toRepIn M hE hint, ← mul_assoc, mul_add,
    theta_one_E, theta_E_Km, ← add_mul, mul_assoc]

/-- **`R Δ(F) = Δ^op(F) R`.** -/
theorem rmat_F (hu : IsUnit (s ^ 2 - si ^ 2)) {M : ℕ} (hF : σ.F ^ (M + 1) = 0)
    (hint : ∀ k < M, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    rmat ρ σ M * (ρ.F ⊗ₜ 1 + ρ.Km ⊗ₜ σ.F) = (1 ⊗ₜ σ.F + ρ.F ⊗ₜ σ.Km) * rmat ρ σ M := by
  rw [rmat, mul_assoc, add_comm (ρ.F ⊗ₜ[R] (1 : B)),
    RepIn.rSum_F hsi hu ρ.toRepIn σ.toRepIn M hF hint, ← mul_assoc, mul_add,
    theta_F_one, theta_Kp_F, ← add_mul, mul_assoc, add_comm (ρ.F ⊗ₜ[R] σ.Km)]

/-- **`R` commutes with `Δ(K) = K ⊗ K`.** -/
theorem rmat_Kp (M : ℕ) :
    rmat ρ σ M * (ρ.Kp ⊗ₜ σ.Kp) = (ρ.Kp ⊗ₜ σ.Kp) * rmat ρ σ M := by
  rw [rmat, mul_assoc, RepIn.rSum_Kp hsi ρ.toRepIn σ.toRepIn M, ← mul_assoc, theta_Kp_Kp, mul_assoc]

end RMat

/-! ### Three representations -/

section Three

variable {A B C : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] [Ring C] [Algebra R C]

local notation "z" => zpowOf s si hsi

/-- `X ↦ X ⊗ 1`, legs 1 and 2. -/
noncomputable def l12 : A ⊗[R] B →ₐ[R] (A ⊗[R] B) ⊗[R] C := Algebra.TensorProduct.includeLeft

/-- `a ⊗ c ↦ (a ⊗ 1) ⊗ c`, legs 1 and 3. -/
noncomputable def l13 : A ⊗[R] C →ₐ[R] (A ⊗[R] B) ⊗[R] C :=
  Algebra.TensorProduct.map Algebra.TensorProduct.includeLeft (AlgHom.id R C)

/-- `b ⊗ c ↦ (1 ⊗ b) ⊗ c`, legs 2 and 3. -/
noncomputable def l23 : B ⊗[R] C →ₐ[R] (A ⊗[R] B) ⊗[R] C :=
  Algebra.TensorProduct.map Algebra.TensorProduct.includeRight (AlgHom.id R C)

lemma l12_tmul (a : A) (b : B) : l12 (C := C) (a ⊗ₜ[R] b) = (a ⊗ₜ[R] b) ⊗ₜ[R] 1 := rfl
lemma l13_tmul (a : A) (c : C) : l13 (B := B) (a ⊗ₜ[R] c) = (a ⊗ₜ[R] 1) ⊗ₜ[R] c := rfl
lemma l23_tmul (b : B) (c : C) : l23 (A := A) (b ⊗ₜ[R] c) = (1 ⊗ₜ[R] b) ⊗ₜ[R] c := rfl

variable (ρ : WtRep hsi A) (σ : WtRep hsi B) (τ : WtRep hsi C)

lemma ext_PPP {X Y : (A ⊗[R] B) ⊗[R] C}
    (h : ∀ a b c, X * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) = Y * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c)) :
    X = Y := by
  have h1 : (1 : (A ⊗[R] B) ⊗[R] C) =
      ∑ a ∈ ρ.S, ∑ b ∈ σ.S, ∑ c ∈ τ.S, (ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c := by
    simp only [← TensorProduct.tmul_sum, ← TensorProduct.sum_tmul, ρ.P_sum, σ.P_sum, τ.P_sum]; rfl
  rw [← mul_one X, ← mul_one Y, h1]
  simp only [Finset.mul_sum, h]

lemma l12_theta (a b c : ℤ) :
    l12 (theta ρ σ) * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) =
      z (a * b) • ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) := by
  have h : ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) = l12 (ρ.P a ⊗ₜ[R] σ.P b) * (1 ⊗ₜ[R] τ.P c) := by
    rw [l12_tmul, tmul_mul_tmul, one_mul, mul_one]
  rw [h, ← mul_assoc, ← map_mul, theta_P, map_smul, smul_mul_assoc]

lemma l13_theta (a b c : ℤ) :
    l13 (theta ρ τ) * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) =
      z (a * c) • ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) := by
  have h : ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) = l13 (ρ.P a ⊗ₜ[R] τ.P c) * ((1 ⊗ₜ[R] σ.P b) ⊗ₜ[R] 1) := by
    rw [l13_tmul, tmul_mul_tmul, tmul_mul_tmul, one_mul, mul_one, mul_one]
  rw [h, ← mul_assoc, ← map_mul, theta_P, map_smul, smul_mul_assoc]

lemma l23_theta (a b c : ℤ) :
    l23 (theta σ τ) * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) =
      z (b * c) • ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) := by
  have h : ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) = l23 (σ.P b ⊗ₜ[R] τ.P c) * ((ρ.P a ⊗ₜ[R] 1) ⊗ₜ[R] 1) := by
    rw [l23_tmul, tmul_mul_tmul, tmul_mul_tmul, one_mul, mul_one, mul_one]
  rw [h, ← mul_assoc, ← map_mul, theta_P, map_smul, smul_mul_assoc]

/-- An element `T` diagonal on weights, past `(x ⊗ y) ⊗ w` shifting the weights by `(i, j, k)`. -/
lemma diag_shift {T : (A ⊗[R] B) ⊗[R] C} {f : ℤ → ℤ → ℤ → ℤ}
    (hT : ∀ a b c, T * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) = z (f a b c) • ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c))
    {x : A} {y : B} {w : C} {i j k : ℤ} (hx : ∀ a, x * ρ.P a = ρ.P (a + i) * x)
    (hy : ∀ b, y * σ.P b = σ.P (b + j) * y) (hw : ∀ c, w * τ.P c = τ.P (c + k) * w) (a b c : ℤ) :
    T * ((x ⊗ₜ[R] y) ⊗ₜ[R] w) * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) =
      z (f (a + i) (b + j) (c + k)) • (((x * ρ.P a) ⊗ₜ[R] (y * σ.P b)) ⊗ₜ[R] (w * τ.P c)) := by
  rw [mul_assoc, tmul_mul_tmul, tmul_mul_tmul, hx, hy, hw, ← tmul_mul_tmul, ← tmul_mul_tmul,
    ← mul_assoc, hT, smul_mul_assoc]

/-- `Θ₂₃ (E ⊗ K ⊗ F) = (E ⊗ 1 ⊗ F) Θ₂₃`. -/
lemma theta23_EKF : l23 (theta σ τ) * ((ρ.E ⊗ₜ[R] σ.Kp) ⊗ₜ[R] τ.F) =
    ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) * l23 (theta σ τ) :=
  ext_PPP ρ σ τ fun a b c => by
    rw [diag_shift ρ σ τ (l23_theta ρ σ τ) ρ.E_P (Kp_shift σ) (F_shift τ), mul_assoc, l23_theta,
      mul_smul_comm, tmul_mul_tmul, tmul_mul_tmul, σ.Kp_P, TensorProduct.tmul_smul,
      ← TensorProduct.smul_tmul', smul_smul, zpowOf_mul, one_mul]
    congr 2; ring

/-- `Θ₁₃ (K ⊗ E ⊗ F) = (1 ⊗ E ⊗ F) Θ₁₃`. -/
lemma theta13_KEF : l13 (theta ρ τ) * ((ρ.Kp ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) =
    (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) * l13 (theta ρ τ) :=
  ext_PPP ρ σ τ fun a b c => by
    rw [diag_shift ρ σ τ (l13_theta ρ σ τ) (Kp_shift ρ) σ.E_P (F_shift τ), mul_assoc, l13_theta,
      mul_smul_comm, tmul_mul_tmul, tmul_mul_tmul, ρ.Kp_P, ← TensorProduct.smul_tmul',
      ← TensorProduct.smul_tmul', smul_smul, zpowOf_mul, one_mul]
    congr 2; ring

lemma diag_comm {T U : (A ⊗[R] B) ⊗[R] C} {f g : ℤ → ℤ → ℤ → ℤ}
    (hT : ∀ a b c, T * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) = z (f a b c) • ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c))
    (hU : ∀ a b c, U * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) = z (g a b c) • ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c)) :
    Commute T U :=
  ext_PPP ρ σ τ fun a b c => by
    rw [mul_assoc, hU, mul_smul_comm, hT, mul_assoc, hT, mul_smul_comm, hU, smul_smul, smul_smul,
      mul_comm]

lemma theta13_mul_theta23 (a b c : ℤ) :
    l13 (theta ρ τ) * l23 (theta σ τ) * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) =
      z (a * c + b * c) • ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) := by
  rw [mul_assoc, l23_theta, mul_smul_comm, l13_theta, smul_smul, zpowOf_mul, add_comm]

/-- `Θ₁₃ Θ₂₃` commutes with `(E ⊗ F) ⊗ 1`. -/
lemma theta1323_EF : Commute (l13 (theta ρ τ) * l23 (theta σ τ)) ((ρ.E ⊗ₜ[R] σ.F) ⊗ₜ[R] (1 : C)) :=
  ext_PPP ρ σ τ fun a b c => by
    rw [diag_shift ρ σ τ (theta13_mul_theta23 ρ σ τ) ρ.E_P (F_shift σ) (one_shift τ), mul_assoc _ _ (_ ⊗ₜ[R] _),
      theta13_mul_theta23, mul_smul_comm, tmul_mul_tmul, tmul_mul_tmul]
    congr 2; ring

/-- `Σ_{n ≤ M} c_n xⁿ`. -/
noncomputable def psumW {D : Type*} [Ring D] [Algebra R D] (s si : R) (x : D) (M : ℕ) : D :=
  ∑ n ∈ Finset.range (M + 1), rcoefOf s si n • x ^ n

lemma psumW_semiconj {D : Type*} [Ring D] [Algebra R D] {a x y : D} (h : a * x = y * a) (M : ℕ) :
    a * psumW s si x M = psumW s si y M * a := by
  rw [psumW, psumW, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, ((show SemiconjBy a x y from h).pow_right n).eq]

lemma rSum_eq_psumW (x : A) (y : B) (M : ℕ) : rSum s si x y M = psumW s si (x ⊗ₜ[R] y) M := by
  simp only [rSum, psumW, tmul_pow]

lemma map_psumW {D D' : Type*} [Ring D] [Algebra R D] [Ring D'] [Algebra R D'] (f : D →ₐ[R] D')
    (x : D) (M : ℕ) : f (psumW s si x M) = psumW s si (f x) M := by
  simp only [psumW, map_sum, map_smul, map_pow]

lemma l12_rmat (M : ℕ) : l12 (C := C) (rmat ρ σ M) =
    l12 (theta ρ σ) * psumW s si ((ρ.E ⊗ₜ[R] σ.F) ⊗ₜ[R] (1 : C)) M := by
  rw [rmat, map_mul, rSum_eq_psumW, map_psumW, l12_tmul]

lemma l13_rmat (M : ℕ) : l13 (B := B) (rmat ρ τ M) =
    l13 (theta ρ τ) * psumW s si ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) M := by
  rw [rmat, map_mul, rSum_eq_psumW, map_psumW, l13_tmul]

lemma l23_rmat (M : ℕ) : l23 (A := A) (rmat σ τ M) =
    l23 (theta σ τ) * psumW s si (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) M := by
  rw [rmat, map_mul, rSum_eq_psumW, map_psumW, l23_tmul]

lemma tmul_pow_eq_zero {x : A ⊗[R] B} {w : C} {M : ℕ} (h : w ^ (M + 1) = 0) :
    (x ⊗ₜ[R] w) ^ (M + 1) = 0 := by
  rw [tmul_pow, h, TensorProduct.tmul_zero]

lemma sq_mul_sq (hsi : s * si = 1) : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]

/-- `R₁₃ R₂₃ = Θ₁₃ Θ₂₃ Σ_{n ≤ 2M} c_n (Δ(E) ⊗ F)ⁿ`. -/
theorem r13_mul_r23 {M : ℕ} (hF : τ.F ^ (M + 1) = 0)
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * M))) :
    l13 (rmat ρ τ M) * l23 (rmat σ τ M) =
      l13 (theta ρ τ) * l23 (theta σ τ) *
        psumW s si ((ρ.E ⊗ₜ[R] σ.Kp) ⊗ₜ[R] τ.F + ((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) (2 * M) := by
  have hY : (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) * ((ρ.E ⊗ₜ[R] σ.Kp) ⊗ₜ[R] τ.F) =
      (si ^ 2) ^ 2 • (((ρ.E ⊗ₜ[R] σ.Kp) ⊗ₜ[R] τ.F) * (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F)) := by
    simp only [tmul_mul_tmul, one_mul, mul_one]
    rw [RepIn.E_Kp (sq_mul_sq hsi) σ.toRepIn, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']
  rw [l13_rmat, l23_rmat]
  calc _ = l13 (theta ρ τ) * (psumW s si ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) M * l23 (theta σ τ)) *
        psumW s si (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) M := by simp only [mul_assoc]
    _ = l13 (theta ρ τ) * l23 (theta σ τ) * (psumW s si ((ρ.E ⊗ₜ[R] σ.Kp) ⊗ₜ[R] τ.F) M *
        psumW s si (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) M) := by
        rw [← psumW_semiconj (theta23_EKF ρ σ τ)]; simp only [mul_assoc]
    _ = _ := congrArg _ (qexp_mul hsi hY M (tmul_pow_eq_zero hF) (tmul_pow_eq_zero hF) hfact)

/-- `R₂₃ R₁₃ = Θ₁₃ Θ₂₃ Σ_{n ≤ 2M} c_n (Δ^op(E) ⊗ F)ⁿ`. -/
theorem r23_mul_r13 {M : ℕ} (hF : τ.F ^ (M + 1) = 0)
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * M))) :
    l23 (rmat σ τ M) * l13 (rmat ρ τ M) =
      l13 (theta ρ τ) * l23 (theta σ τ) *
        psumW s si ((ρ.Kp ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F + (ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) (2 * M) := by
  have hY : ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) * ((ρ.Kp ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) =
      (si ^ 2) ^ 2 • (((ρ.Kp ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) * ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F)) := by
    simp only [tmul_mul_tmul, one_mul, mul_one]
    rw [RepIn.E_Kp (sq_mul_sq hsi) ρ.toRepIn, ← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul']
  rw [l13_rmat, l23_rmat]
  calc _ = l23 (theta σ τ) * (psumW s si (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) M * l13 (theta ρ τ)) *
        psumW s si ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) M := by simp only [mul_assoc]
    _ = l23 (theta σ τ) * l13 (theta ρ τ) * (psumW s si ((ρ.Kp ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) M *
        psumW s si ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) M) := by
        rw [← psumW_semiconj (theta13_KEF ρ σ τ)]; simp only [mul_assoc]
    _ = l13 (theta ρ τ) * l23 (theta σ τ) * (psumW s si ((ρ.Kp ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) M *
        psumW s si ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) M) := by
        rw [(diag_comm ρ σ τ (l13_theta ρ σ τ) (l23_theta ρ σ τ)).eq]
    _ = _ := congrArg _ (qexp_mul hsi hY M (tmul_pow_eq_zero hF) (tmul_pow_eq_zero hF) hfact)

/-- **The Yang–Baxter equation for three weight representations**:
`R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂` in `(A ⊗ B) ⊗ C`. -/
theorem yang_baxter (hu : IsUnit (s ^ 2 - si ^ 2)) {M : ℕ} (hE : ρ.E ^ (M + 1) = 0)
    (hF : τ.F ^ (M + 1) = 0) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * M))) :
    l12 (rmat ρ σ M) * l13 (rmat ρ τ M) * l23 (rmat σ τ M) =
      l23 (rmat σ τ M) * l13 (rmat ρ τ M) * l12 (rmat ρ σ M) := by
  have hint : ∀ k < M, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1)) := fun k hk =>
    isUnit_qfactOf_of_le (by omega) hfact
  have h1 : l12 (rmat ρ σ M) * ((ρ.E ⊗ₜ[R] σ.Kp) ⊗ₜ[R] τ.F + ((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F) =
      ((ρ.Kp ⊗ₜ[R] σ.E) ⊗ₜ[R] τ.F + (ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) * l12 (rmat ρ σ M) := by
    rw [← TensorProduct.add_tmul, ← TensorProduct.add_tmul]
    change (rmat ρ σ M ⊗ₜ[R] (1 : C)) * _ = _ * (rmat ρ σ M ⊗ₜ[R] (1 : C))
    rw [tmul_mul_tmul, tmul_mul_tmul, rmat_E ρ σ hu hE hint, one_mul, mul_one]
  have h2 : Commute (l13 (theta ρ τ) * l23 (theta σ τ)) (l12 (rmat ρ σ M)) := by
    rw [l12_rmat]
    refine Commute.mul_right (diag_comm ρ σ τ (theta13_mul_theta23 ρ σ τ) (l12_theta ρ σ τ)) ?_
    exact psumW_semiconj (theta1323_EF ρ σ τ).eq M
  rw [mul_assoc, r13_mul_r23 ρ σ τ hF hfact, ← mul_assoc, ← h2.eq, mul_assoc, psumW_semiconj h1,
    ← mul_assoc, ← r23_mul_r13 ρ σ τ hF hfact]

end Three

end QOU.Mass.QuantumSl2.Alg
