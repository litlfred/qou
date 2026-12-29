import BraidKnotOctonion.QuantumSl2CovariantLaplacianEnd
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `V^{⊗n}` over a commutative ring: every adjacent `Ř` intertwines `Δ⁽ⁿ⁾`

The two-dimensional `U_q(sl₂)` module `V = V R 1` at `q = s²`, `qi = si²` with `s · si = 1`,
and its tensor powers `TPV R n = (…((R ⊗ V) ⊗ V)…) ⊗ V` with the iterated coproduct (`powRep`).
Everything is `Module.End` over `[CommRing R]`; no field and no coordinates.

* `RepIn.trivial`, and the intertwiner algebra: `RepIn.IsEndo` is closed under `1`, `*`, `+`,
  `-`, scalars, list products, inverses of units (`IsEndo.inverse`), algebra maps, and
  `S ⊗ 1`, `1 ⊗ T` (`IsEndo.tmul_one`, `IsEndo.one_tmul`).
* `powRep_E_cj` … `powRep_Km_cj`: coassociativity, `(Δ ⊗ 1)Δ = (1 ⊗ Δ)Δ` after re-association.
* `rCheckAt m k`: `Ř` on tensor factors `m+1, m+2` of `V^{⊗(m+2+k)}`.
* `isEndo_rCheckAt`: **`q`-Schur–Weyl, intertwining half**: every `rCheckAt` commutes with
  `Δ⁽ⁿ⁾(E)`, `Δ⁽ⁿ⁾(F)`, `Δ⁽ⁿ⁾(K^{±1})`, when `s² − si²` is a unit; `isUnit_rCheckAt` and
  `isEndo_rCheckAt_inv` for the inverse generators.

-- Ref: [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Ch. VII and VIII (the braiding
   intertwines the coproduct).
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R]

namespace RepIn

variable {q qi : R} {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]

/-- The trivial representation `E = F = 0`, `K^{±1} = 1`. -/
def trivial (q qi : R) (A : Type*) [Ring A] [Algebra R A] : RepIn q qi A where
  E := 0
  F := 0
  Kp := 1
  Km := 1
  Kp_Km := one_mul 1
  Km_Kp := one_mul 1
  KE := by simp
  KF := by simp
  EF := by simp

theorem isEndo_one (ρ : RepIn q qi A) : ρ.IsEndo 1 :=
  ⟨Commute.one_left _, Commute.one_left _, Commute.one_left _, Commute.one_left _⟩

theorem IsEndo.mul {ρ : RepIn q qi A} {S T : A} (hS : ρ.IsEndo S) (hT : ρ.IsEndo T) :
    ρ.IsEndo (S * T) :=
  ⟨hS.1.mul_left hT.1, hS.2.1.mul_left hT.2.1, hS.2.2.1.mul_left hT.2.2.1,
    hS.2.2.2.mul_left hT.2.2.2⟩

theorem IsEndo.add {ρ : RepIn q qi A} {S T : A} (hS : ρ.IsEndo S) (hT : ρ.IsEndo T) :
    ρ.IsEndo (S + T) :=
  ⟨hS.1.add_left hT.1, hS.2.1.add_left hT.2.1, hS.2.2.1.add_left hT.2.2.1,
    hS.2.2.2.add_left hT.2.2.2⟩

theorem IsEndo.smul {ρ : RepIn q qi A} (c : R) {T : A} (hT : ρ.IsEndo T) : ρ.IsEndo (c • T) :=
  ⟨hT.1.smul_left c, hT.2.1.smul_left c, hT.2.2.1.smul_left c, hT.2.2.2.smul_left c⟩

theorem IsEndo.sub {ρ : RepIn q qi A} {S T : A} (hS : ρ.IsEndo S) (hT : ρ.IsEndo T) :
    ρ.IsEndo (S - T) :=
  ⟨hS.1.sub_left hT.1, hS.2.1.sub_left hT.2.1, hS.2.2.1.sub_left hT.2.2.1,
    hS.2.2.2.sub_left hT.2.2.2⟩

/-- The inverse of an invertible intertwiner is an intertwiner. -/
theorem IsEndo.inverse {ρ : RepIn q qi A} {T : A} (hu : IsUnit T) (hT : ρ.IsEndo T) :
    ρ.IsEndo (Ring.inverse T) := by
  obtain ⟨u, rfl⟩ := hu
  rw [Ring.inverse_unit]
  exact ⟨hT.1.units_inv_left, hT.2.1.units_inv_left, hT.2.2.1.units_inv_left,
    hT.2.2.2.units_inv_left⟩

/-- Products of intertwiners are intertwiners. -/
theorem IsEndo.list_prod {ρ : RepIn q qi A} (l : List A) (hl : ∀ T ∈ l, ρ.IsEndo T) :
    ρ.IsEndo l.prod := by
  induction l with
  | nil => exact isEndo_one ρ
  | cons T l ih =>
    rw [List.prod_cons]
    exact (hl T (List.mem_cons_self ..)).mul (ih fun S hS => hl S (List.mem_cons_of_mem _ hS))

theorem IsEndo.map {A' : Type*} [Ring A'] [Algebra R A'] (f : A →ₐ[R] A') {ρ : RepIn q qi A}
    {T : A} (hT : ρ.IsEndo T) : (ρ.map f).IsEndo (f T) :=
  ⟨hT.1.map f, hT.2.1.map f, hT.2.2.1.map f, hT.2.2.2.map f⟩

theorem commute_tmul_one {S a : A} (h : Commute S a) (b : B) :
    Commute (S ⊗ₜ[R] (1 : B)) (a ⊗ₜ[R] b) := by
  show (S ⊗ₜ[R] (1 : B)) * (a ⊗ₜ[R] b) = (a ⊗ₜ[R] b) * (S ⊗ₜ[R] (1 : B))
  rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, h.eq, one_mul,
    mul_one]

theorem commute_one_tmul {T b : B} (h : Commute T b) (a : A) :
    Commute ((1 : A) ⊗ₜ[R] T) (a ⊗ₜ[R] b) := by
  show ((1 : A) ⊗ₜ[R] T) * (a ⊗ₜ[R] b) = (a ⊗ₜ[R] b) * ((1 : A) ⊗ₜ[R] T)
  rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, h.eq, one_mul,
    mul_one]

/-- `S ⊗ 1` intertwines `ρ ⊗ σ` when `S` intertwines `ρ`. -/
theorem IsEndo.tmul_one (hqi : q * qi = 1) {ρ : RepIn q qi A} (σ : RepIn q qi B) {S : A}
    (hS : ρ.IsEndo S) : (ρ.tensor hqi σ).IsEndo (S ⊗ₜ[R] (1 : B)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (commute_tmul_one hS.1 _).add_right (commute_tmul_one (Commute.one_right S) _)
  · exact (commute_tmul_one hS.2.1 _).add_right (commute_tmul_one hS.2.2.2 _)
  · exact commute_tmul_one hS.2.2.1 _
  · exact commute_tmul_one hS.2.2.2 _

/-- `1 ⊗ T` intertwines `ρ ⊗ σ` when `T` intertwines `σ`. -/
theorem IsEndo.one_tmul (hqi : q * qi = 1) (ρ : RepIn q qi A) {σ : RepIn q qi B} {T : B}
    (hT : σ.IsEndo T) : (ρ.tensor hqi σ).IsEndo ((1 : A) ⊗ₜ[R] T) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (commute_one_tmul hT.2.2.1 _).add_right (commute_one_tmul hT.1 _)
  · exact (commute_one_tmul (Commute.one_right T) _).add_right (commute_one_tmul hT.2.1 _)
  · exact commute_one_tmul hT.2.2.1 _
  · exact commute_one_tmul hT.2.2.2 _

end RepIn

/-! ### Tensor powers -/

section TensorPower

variable (R) in
/-- `V^{⊗n}` for the two-dimensional `V = V R 1`, left-nested:
`TPV 0 = R`, `TPV (n+1) = TPV n ⊗ V`. -/
noncomputable def TPV : ℕ → ModuleCat.{u} R
  | 0 => ModuleCat.of R R
  | n + 1 => ModuleCat.of R (TPV n ⊗[R] V R 1)

/-- The endomorphisms of the factors acting on `TPV n ⊗ V`. -/
noncomputable abbrev embP (n : ℕ) :
    Module.End R (TPV R n) ⊗[R] Module.End R (V R 1) →ₐ[R] Module.End R (TPV R (n + 1)) :=
  Module.endTensorEndAlgHom

variable {s si : R} (hsi : s * si = 1)

omit hsi in
theorem hqi2 (hsi : s * si = 1) : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]

/-- **`V^{⊗n}` with the iterated coproduct `Δ⁽ⁿ⁾`**, `(…((𝟙 ⊗ V) ⊗ V)…) ⊗ V`, at `q = s²`. -/
noncomputable def powRep : (n : ℕ) → RepIn (s ^ 2) (si ^ 2) (Module.End R (TPV R n))
  | 0 => RepIn.trivial _ _ _
  | n + 1 => ((powRep n).tensor (hqi2 hsi) (irrepEnd (hqi2 hsi) 1)).map (embP n)

theorem powRep_succ (n : ℕ) : powRep hsi (n + 1)
    = ((powRep hsi n).tensor (hqi2 hsi) (irrepEnd (hqi2 hsi) 1)).map (embP n) := rfl

/-- The re-association `(M ⊗ V) ⊗ V ≃ M ⊗ (V ⊗ V)`. -/
noncomputable abbrev assocP (m : ℕ) : TPV R (m + 2) ≃ₗ[R] TPV R m ⊗[R] (V R 1 ⊗[R] V R 1) :=
  TensorProduct.assoc R (TPV R m) (V R 1) (V R 1)

/-- **`Ř` on tensor factors `m+1, m+2` of `V^{⊗(m+2+k)}`** (1-indexed): `1 ⊗ Ř` on
`V^{⊗m} ⊗ (V ⊗ V)` re-associated, then `⊗ 1` on each of the `k` trailing factors. -/
noncomputable def rCheckAt (m : ℕ) : (k : ℕ) → Module.End R (TPV R (m + 2 + k))
  | 0 => (assocP m).symm.toLinearMap ∘ₗ
      LinearMap.lTensor (TPV R m) (rCheck s si hsi 1) ∘ₗ (assocP m).toLinearMap
  | k + 1 => embP (m + 2 + k) (rCheckAt m k ⊗ₜ[R] 1)

/-- `M ⊗ (V ⊗ V)`, with `Δ ⊗ Δ` on the second factor. -/
noncomputable abbrev embR (m : ℕ) :
    Module.End R (TPV R m) ⊗[R] Module.End R (V R 1 ⊗[R] V R 1)
      →ₐ[R] Module.End R (TPV R m ⊗[R] (V R 1 ⊗[R] V R 1)) :=
  Module.endTensorEndAlgHom

/-- The coproduct `(1 ⊗ Δ) Δ⁽ᵐ⁺¹⁾` on `V^{⊗m} ⊗ (V ⊗ V)`. -/
noncomputable abbrev powRepR (m : ℕ) :
    RepIn (s ^ 2) (si ^ 2) (Module.End R (TPV R m ⊗[R] (V R 1 ⊗[R] V R 1))) :=
  ((powRep hsi m).tensor (hqi2 hsi) (QOU.QuantumGroup.CovariantQLaplacian.ρVV hsi 1)).map
    (embR m)

/-- Conjugation by the re-association. -/
noncomputable abbrev conjP (m : ℕ) :
    Module.End R (TPV R (m + 2)) ≃ₐ[R] Module.End R (TPV R m ⊗[R] (V R 1 ⊗[R] V R 1)) :=
  LinearEquiv.conjAlgEquiv R (assocP m)

/-- Pull back along the re-association. -/
noncomputable def cj (m : ℕ) (f : Module.End R (TPV R m ⊗[R] (V R 1 ⊗[R] V R 1))) :
    Module.End R (TPV R (m + 2)) :=
  (assocP m).symm.toLinearMap ∘ₗ f ∘ₗ (assocP m).toLinearMap

theorem cj_eq (m : ℕ) (f : Module.End R (TPV R m ⊗[R] (V R 1 ⊗[R] V R 1))) :
    cj m f = (conjP m).symm f := rfl

theorem commute_cj (m : ℕ) {f g : Module.End R (TPV R m ⊗[R] (V R 1 ⊗[R] V R 1))}
    (h : Commute f g) : Commute (cj m f) (cj m g) := by
  rw [cj_eq, cj_eq]; exact h.map _

/-- **Coassociativity**, generator by generator: re-associating `(Δ ⊗ 1) Δ` gives `(1 ⊗ Δ) Δ`. -/
theorem powRep_E_cj (m : ℕ) : (powRep hsi (m + 2)).E = cj m (powRepR hsi m).E := by
  refine TensorProduct.ext_threefold (R := R) (M := TPV R m) (N := V R 1) (P := V R 1) ?_
  intro x y z
  simp [cj, powRep_succ, RepIn.map, RepIn.tensor, TensorProduct.tmul_add, TensorProduct.add_tmul,
    embP, embR, emb, Module.endTensorEndAlgHom_apply, QOU.QuantumGroup.CovariantQLaplacian.ρV]
  rw [add_assoc]
  exact congrArg₂ _ rfl (congrArg₂ _ rfl rfl)

theorem powRep_F_cj (m : ℕ) : (powRep hsi (m + 2)).F = cj m (powRepR hsi m).F := by
  refine TensorProduct.ext_threefold (R := R) (M := TPV R m) (N := V R 1) (P := V R 1) ?_
  intro x y z
  simp [cj, powRep_succ, RepIn.map, RepIn.tensor, TensorProduct.tmul_add, TensorProduct.add_tmul,
    embP, embR, emb, Module.endTensorEndAlgHom_apply, QOU.QuantumGroup.CovariantQLaplacian.ρV]
  rw [add_assoc]
  exact congrArg₂ _ rfl (congrArg₂ _ rfl rfl)

theorem powRep_Kp_cj (m : ℕ) : (powRep hsi (m + 2)).Kp = cj m (powRepR hsi m).Kp := by
  refine TensorProduct.ext_threefold (R := R) (M := TPV R m) (N := V R 1) (P := V R 1) ?_
  intro x y z
  simp [cj, powRep_succ, RepIn.map, RepIn.tensor, TensorProduct.tmul_add, TensorProduct.add_tmul,
    embP, embR, emb, Module.endTensorEndAlgHom_apply, QOU.QuantumGroup.CovariantQLaplacian.ρV]
  rfl

theorem powRep_Km_cj (m : ℕ) : (powRep hsi (m + 2)).Km = cj m (powRepR hsi m).Km := by
  refine TensorProduct.ext_threefold (R := R) (M := TPV R m) (N := V R 1) (P := V R 1) ?_
  intro x y z
  simp [cj, powRep_succ, RepIn.map, RepIn.tensor, TensorProduct.tmul_add, TensorProduct.add_tmul,
    embP, embR, emb, Module.endTensorEndAlgHom_apply, QOU.QuantumGroup.CovariantQLaplacian.ρV]
  rfl

theorem rCheckAt_zero (m : ℕ) :
    rCheckAt hsi m 0 = cj m (embR m (1 ⊗ₜ[R] rCheck s si hsi 1)) := rfl

theorem rCheckAt_succ (m k : ℕ) :
    rCheckAt hsi m (k + 1) = embP (m + 2 + k) (rCheckAt hsi m k ⊗ₜ[R] 1) := rfl

/-- **`q`-Schur–Weyl, intertwining half, all `n`, over a commutative ring.** Every adjacent `Ř`
on `V^{⊗n}` commutes with `Δ⁽ⁿ⁾(E)`, `Δ⁽ⁿ⁾(F)`, `Δ⁽ⁿ⁾(K^{±1})`. -/
theorem isEndo_rCheckAt (hu : IsUnit (s ^ 2 - si ^ 2)) (m k : ℕ) :
    (powRep hsi (m + 2 + k)).IsEndo (rCheckAt hsi m k) := by
  induction k with
  | zero =>
    have hint : ∀ k < rOrder 1 1, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1)) := by
      intro k hk
      have hk0 : k = 0 := by simp only [rOrder] at hk; omega
      subst hk0
      simp [qfactOf]
    have hR := QOU.QuantumGroup.CovariantQLaplacian.rCheck_isEndo hsi 1 hu hint
    have h := (RepIn.IsEndo.one_tmul (hqi2 hsi) (powRep hsi m) hR).map (embR m)
    rw [rCheckAt_zero]
    exact ⟨by rw [powRep_E_cj]; exact commute_cj m h.1,
      by rw [powRep_F_cj]; exact commute_cj m h.2.1,
      by rw [powRep_Kp_cj]; exact commute_cj m h.2.2.1,
      by rw [powRep_Km_cj]; exact commute_cj m h.2.2.2⟩
  | succ k ih =>
    rw [rCheckAt_succ]
    exact (RepIn.IsEndo.tmul_one (hqi2 hsi) (irrepEnd (hqi2 hsi) 1) ih).map (embP (m + 2 + k))

/-- `Ř` at every adjacent pair is invertible. -/
theorem isUnit_rCheckAt (m k : ℕ) : IsUnit (rCheckAt hsi m k) := by
  induction k with
  | zero =>
    rw [rCheckAt_zero, cj_eq]
    have h1 := (isUnit_rCheck s si hsi 1).map
      (Algebra.TensorProduct.includeRight (R := R) (A := Module.End R (TPV R m))).toMonoidHom
    have h2 := h1.map (embR (R := R) m).toMonoidHom
    exact h2.map (conjP m).symm.toAlgHom.toMonoidHom
  | succ k ih =>
    rw [rCheckAt_succ]
    have h1 := ih.map (Algebra.TensorProduct.includeLeft (R := R) (S := R)
      (B := Module.End R (V R 1))).toMonoidHom
    exact h1.map (embP (R := R) (m + 2 + k)).toMonoidHom

/-- The inverse braid generator `Ř⁻¹` at every adjacent pair intertwines too. -/
theorem isEndo_rCheckAt_inv (hu : IsUnit (s ^ 2 - si ^ 2)) (m k : ℕ) :
    (powRep hsi (m + 2 + k)).IsEndo (Ring.inverse (rCheckAt hsi m k)) :=
  (isEndo_rCheckAt hsi hu m k).inverse (isUnit_rCheckAt hsi m k)

end TensorPower

end QOU.Mass.QuantumSl2.Alg
