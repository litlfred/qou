import BraidKnotOctonion.WeightModuleBraiding
import BraidKnotOctonion.BorromeanQuantumTrace
import BraidKnotOctonion.QuantumSl2ClebschGordanEnd
import Mathlib.RingTheory.Polynomial.Chebyshev

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Additive functions on weight modules and the Chebyshev polynomials

Let `F` be a function on finite free weight modules of `U_q(sl₂)` that takes equal values on isomorphic modules and is
additive on direct sums (`AddFun`). By the Clebsch–Gordan rule `V_{d+1} ⊗ V_1 ≅ V_{d+2} ⊕ V_d`, the value `F(V_d)` on the irreducible
module of dimension `d + 1` is obtained from the values on the tensor powers of `V_1` by the Chebyshev polynomial `S_d`
(`AddFun.chebyshev`): the linear map `X^j ↦ (-1)^j F(V_1^{⊗j})` (`powVal`) sends `S_d` to
`(-1)^d F(V_d)`.

-- Ref: [kassel1995] Ch. VII; [habiro2000] §2
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular
open scoped TensorProduct

universe u

section Hom

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}
  {M N P M' N' P' : Type u} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup P] [Module R P]
  [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N'] [AddCommGroup P'] [Module R P']

/-- A map commuting with `E`, `F` and `K` respects the weight decompositions, when distinct powers of `q` differ by units. -/
theorem isWtHom_of_Kp (hs : UnitGeneric s) {ρ : WtRep hsi (Module.End R M)} {ρ' : WtRep hsi (Module.End R M')} {f : M →ₗ[R] M'}
    (hE : f ∘ₗ ρ.E = ρ'.E ∘ₗ f) (hF : f ∘ₗ ρ.F = ρ'.F ∘ₗ f) (hK : f ∘ₗ ρ.Kp = ρ'.Kp ∘ₗ f) : IsWtHom ρ ρ' f := by
  refine ⟨hE, hF, fun a => LinearMap.ext fun x => ?_⟩
  have k1 : ∀ b y, ρ'.Kp (ρ'.P b y) = zpowOf s si hsi (2 * b) • ρ'.P b y := fun b y => LinearMap.congr_fun (ρ'.Kp_P b) y
  have k2 : ∀ b y, ρ'.P b (ρ'.Kp y) = zpowOf s si hsi (2 * b) • ρ'.P b y := fun b y => by
    have hy : y = ∑ c ∈ ρ'.S, ρ'.P c y := by rw [← LinearMap.sum_apply, ρ'.P_sum]; rfl
    have hPP : ∀ b c z, ρ'.P b (ρ'.P c z) = if b = c then ρ'.P b z else 0 := fun b c z => by
      have := LinearMap.congr_fun (ρ'.P_mul b c) z
      rw [Module.End.mul_apply] at this
      rw [this]; split_ifs <;> rfl
    rw [hy]
    simp only [map_sum, k1, map_smul, hPP, Finset.smul_sum]
    refine Finset.sum_congr rfl fun c _ => ?_
    split_ifs with h
    · rw [h]
    · rw [smul_zero, smul_zero]
  have h0 : ∀ b c, b ≠ c → ∀ y, ρ'.P b (f (ρ.P c y)) = 0 := fun b c hbc y => by
    have e1 : ρ'.Kp (f (ρ.P c y)) = zpowOf s si hsi (2 * c) • f (ρ.P c y) := by
      have e0 : ρ.Kp (ρ.P c y) = zpowOf s si hsi (2 * c) • ρ.P c y := LinearMap.congr_fun (ρ.Kp_P c) y
      rw [← map_smul, ← e0]
      exact (LinearMap.congr_fun hK _).symm
    have e2 := k2 b (f (ρ.P c y))
    rw [e1, map_smul] at e2
    have e3 : (zpowOf s si hsi (2 * c) - zpowOf s si hsi (2 * b)) • ρ'.P b (f (ρ.P c y)) = 0 := by rw [sub_smul, e2, sub_self]
    exact (hs.zpow_sub hsi (Ne.symm hbc)).smul_left_cancel.1 (e3.trans (smul_zero _).symm)
  have e1 : f (ρ.P a x) = ρ'.P a (f (ρ.P a x)) := by
    have hy : f (ρ.P a x) = ∑ c ∈ ρ'.S, ρ'.P c (f (ρ.P a x)) := by rw [← LinearMap.sum_apply, ρ'.P_sum]; rfl
    by_cases ha : a ∈ ρ'.S
    · nth_rewrite 1 [hy]
      exact Finset.sum_eq_single_of_mem a ha fun b _ hb => h0 b a hb x
    · nth_rewrite 1 [hy]
      rw [Finset.sum_eq_zero fun b hb => h0 b a (fun h => ha (h ▸ hb)) x, ρ'.P_eq_zero ha]; rfl
  have e2 : ρ'.P a (f x) = ρ'.P a (f (ρ.P a x)) := by
    have hy : x = ∑ c ∈ ρ.S, ρ.P c x := by rw [← LinearMap.sum_apply, ρ.P_sum]; rfl
    by_cases ha : a ∈ ρ.S
    · nth_rewrite 1 [hy]
      simp only [map_sum]
      exact Finset.sum_eq_single_of_mem a ha fun b _ hb => h0 a b (Ne.symm hb) x
    · nth_rewrite 1 [hy]
      simp only [map_sum]
      rw [Finset.sum_eq_zero fun b hb => h0 a b (fun h => ha (h ▸ hb)) x, ρ.P_eq_zero ha, LinearMap.zero_apply, map_zero, map_zero]
  exact e1.trans e2.symm

/-- The tensor product of two maps of weight modules. -/
theorem IsWtHom.tmap (hs : UnitGeneric s) {ρ : WtRep hsi (Module.End R M)} {ρ' : WtRep hsi (Module.End R M')}
    {σ : WtRep hsi (Module.End R N)} {σ' : WtRep hsi (Module.End R N')} {f : M →ₗ[R] M'} {g : N →ₗ[R] N'}
    (hf : IsWtHom ρ ρ' f) (hg : IsWtHom σ σ' g) : IsWtHom (ρ.ot σ) (ρ'.ot σ') (TensorProduct.map f g) := by
  have fE := LinearMap.congr_fun hf.E
  have fF := LinearMap.congr_fun hf.F
  have gE := LinearMap.congr_fun hg.E
  have gF := LinearMap.congr_fun hg.F
  have fKm : ∀ x, f (ρ.Km x) = ρ'.Km (f x) := fun x => by
    have h1 : ρ'.Km (ρ'.Kp (f (ρ.Km x))) = f (ρ.Km x) := LinearMap.congr_fun ρ'.Km_Kp _
    have h2 : ρ.Kp (ρ.Km x) = x := LinearMap.congr_fun ρ.Kp_Km _
    rw [← h1, ← hf.Kp, h2]
  simp only [LinearMap.comp_apply] at fE fF gE gF
  refine isWtHom_of_Kp hs (TensorProduct.ext' fun x y => ?_) (TensorProduct.ext' fun x y => ?_) (TensorProduct.ext' fun x y => ?_)
  · change TensorProduct.map f g (ρ.E x ⊗ₜ[R] σ.Kp y + x ⊗ₜ[R] σ.E y) = ρ'.E (f x) ⊗ₜ[R] σ'.Kp (g y) + f x ⊗ₜ[R] σ'.E (g y)
    rw [map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, fE, gE, hg.Kp]
  · change TensorProduct.map f g (ρ.F x ⊗ₜ[R] y + ρ.Km x ⊗ₜ[R] σ.F y) = ρ'.F (f x) ⊗ₜ[R] g y + ρ'.Km (f x) ⊗ₜ[R] σ'.F (g y)
    rw [map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, fF, gF, fKm]
  · exact congrArg₂ (· ⊗ₜ[R] ·) (hf.Kp x) (hg.Kp y)

end Hom

section Zero

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}

/-- `V_0 ⊗ V_1 ≃ V_1`, `x ⊗ y ↦ x₀ y`. -/
noncomputable def zeroTen : V R 0 ⊗[R] V R 1 ≃ₗ[R] V R 1 :=
  (TensorProduct.congr (LinearEquiv.funUnique (Fin 1) R R) (LinearEquiv.refl R _)).trans (TensorProduct.lid R _)

theorem zeroTen_tmul (x : V R 0) (y : V R 1) : zeroTen (x ⊗ₜ[R] y) = x 0 • y := rfl

theorem irrep_zero (q qi : R) (x : V R 0) :
    irrepE q qi 0 x = 0 ∧ irrepF q qi 0 x = 0 ∧ irrepKp q qi 0 x = x ∧ irrepKm q qi 0 x = x := by
  have h : ∀ {f g : Module.End R (V R 0)}, f (vb 0 0) = g (vb 0 0) → f x = g x := fun h =>
    LinearMap.congr_fun (ext_vb fun j => by rw [Subsingleton.elim (α := Fin 1) j 0]; exact h) x
  refine ⟨h (g := 0) ?_, h (g := 0) ?_, h (g := 1) ?_, h (g := 1) ?_⟩
  · rw [irrepE, opOn_vb]; simp
  · rw [irrepF, opOn_vb]; simp
  · rw [irrepKp, opOn_vb]; simp
  · rw [irrepKm, opOn_vb]; simp

theorem isWtHom_zeroTen (hs : UnitGeneric s) :
    IsWtHom ((irrepWt hsi 0).ot (irrepWt hsi 1)) (irrepWt hsi 1) zeroTen.toLinearMap := by
  refine isWtHom_of_Kp hs (TensorProduct.ext' fun x y => ?_) (TensorProduct.ext' fun x y => ?_) (TensorProduct.ext' fun x y => ?_)
  · change zeroTen (irrepE (s ^ 2) (si ^ 2) 0 x ⊗ₜ[R] irrepKp (s ^ 2) (si ^ 2) 1 y + x ⊗ₜ[R] irrepE (s ^ 2) (si ^ 2) 1 y) =
      irrepE (s ^ 2) (si ^ 2) 1 (zeroTen (x ⊗ₜ[R] y))
    rw [(irrep_zero _ _ x).1, TensorProduct.zero_tmul, zero_add (x ⊗ₜ[R] _), zeroTen_tmul, zeroTen_tmul, map_smul]
  · change zeroTen (irrepF (s ^ 2) (si ^ 2) 0 x ⊗ₜ[R] y + irrepKm (s ^ 2) (si ^ 2) 0 x ⊗ₜ[R] irrepF (s ^ 2) (si ^ 2) 1 y) =
      irrepF (s ^ 2) (si ^ 2) 1 (zeroTen (x ⊗ₜ[R] y))
    rw [(irrep_zero _ _ x).2.1, (irrep_zero _ _ x).2.2.2, TensorProduct.zero_tmul, zero_add (x ⊗ₜ[R] _), zeroTen_tmul, zeroTen_tmul, map_smul]
  · change zeroTen (irrepKp (s ^ 2) (si ^ 2) 0 x ⊗ₜ[R] irrepKp (s ^ 2) (si ^ 2) 1 y) =
      irrepKp (s ^ 2) (si ^ 2) 1 (zeroTen (x ⊗ₜ[R] y))
    rw [(irrep_zero _ _ x).2.2.1, zeroTen_tmul, zeroTen_tmul, map_smul]

end Zero

/-- A finite free weight module. -/
structure WtMod {R : Type u} [CommRing R] {s si : R} (hsi : s * si = 1) where
  M : Type u
  [acg : AddCommGroup M]
  [mod : Module R M]
  [free : Module.Free R M]
  [fin : Module.Finite R M]
  rep : WtRep hsi (Module.End R M)

namespace WtMod

attribute [instance] acg mod free fin

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}

/-- The irreducible module of dimension `d + 1`. -/
noncomputable def irr (hsi : s * si = 1) (d : ℕ) : WtMod hsi := ⟨V R d, irrepWt hsi d⟩

/-- `A ⊗ V_1`. -/
noncomputable def ten (A : WtMod hsi) : WtMod hsi := ⟨A.M ⊗[R] V R 1, A.rep.ot (irrepWt hsi 1)⟩

/-- `A` and `B` are isomorphic weight modules. -/
def Iso (A B : WtMod hsi) : Prop := ∃ e : A.M ≃ₗ[R] B.M, IsWtHom A.rep B.rep e.toLinearMap

/-- `C` is the direct sum of `A` and `B`. -/
def IsSum (A B C : WtMod hsi) : Prop :=
  ∃ (i : A.M →ₗ[R] C.M) (p : C.M →ₗ[R] A.M) (j : B.M →ₗ[R] C.M) (r : C.M →ₗ[R] B.M), IsWtHom A.rep C.rep i ∧ IsWtHom B.rep C.rep j ∧
    p ∘ₗ i = LinearMap.id ∧ r ∘ₗ j = LinearMap.id ∧ i ∘ₗ p + j ∘ₗ r = LinearMap.id

theorem Iso.ten (hs : UnitGeneric s) {A B : WtMod hsi} (h : Iso A B) : Iso A.ten B.ten := by
  obtain ⟨e, he⟩ := h
  refine ⟨TensorProduct.congr e (LinearEquiv.refl R _), ?_⟩
  exact IsWtHom.tmap hs he (IsWtHom.id _)

theorem IsSum.ten (hs : UnitGeneric s) {A B C : WtMod hsi} (h : IsSum A B C) : IsSum A.ten B.ten C.ten := by
  obtain ⟨i, p, j, r, hi, hj, h1, h2, h3⟩ := h
  refine ⟨TensorProduct.map i LinearMap.id, TensorProduct.map p LinearMap.id, TensorProduct.map j LinearMap.id,
    TensorProduct.map r LinearMap.id, IsWtHom.tmap hs hi (IsWtHom.id _), IsWtHom.tmap hs hj (IsWtHom.id _), ?_, ?_, ?_⟩
  · rw [← TensorProduct.map_comp, h1, LinearMap.id_comp, TensorProduct.map_id]
  · rw [← TensorProduct.map_comp, h2, LinearMap.id_comp, TensorProduct.map_id]
  · rw [← TensorProduct.map_comp, ← TensorProduct.map_comp, LinearMap.id_comp, ← TensorProduct.map_add_left, h3, TensorProduct.map_id]

/-- **Clebsch–Gordan**: `V_{d+1} ⊗ V_1` is the direct sum of `V_{d+2}` and `V_d`. -/
theorem isSum_irr (hs : UnitGeneric s) (d : ℕ) : IsSum (irr hsi (d + 2)) (irr hsi d) (irr hsi (d + 1)).ten := by
  have hD : IsUnit (qintOf (s ^ 2) (si ^ 2) (d + 2)) := by
    refine isUnit_of_mul_isUnit_left (y := s ^ 2 - si ^ 2) ?_
    rw [qintOf_mul_sub]; exact hs.pow_sub hsi (Nat.succ_pos _)
  have hq := sq_mul_sq hsi
  have c1 : cgInv (s ^ 2) (si ^ 2) d ∘ₗ cgMap (s ^ 2) (si ^ 2) d = LinearMap.id := cgInv_cgMap d hD
  have c2 := cgMap_cgInv (q := s ^ 2) (qi := si ^ 2) d hD
  have hE := cgMap_E hq d
  have hF := cgMap_F (q := s ^ 2) (qi := si ^ 2) d
  have hK := cgMap_Kp hq d
  refine ⟨cgMap (s ^ 2) (si ^ 2) d ∘ₗ LinearMap.inl R _ _, LinearMap.fst R _ _ ∘ₗ cgInv (s ^ 2) (si ^ 2) d,
    cgMap (s ^ 2) (si ^ 2) d ∘ₗ LinearMap.inr R _ _, LinearMap.snd R _ _ ∘ₗ cgInv (s ^ 2) (si ^ 2) d, ?_, ?_, ?_, ?_, ?_⟩
  · refine isWtHom_of_Kp hs (LinearMap.ext fun x => ?_) (LinearMap.ext fun x => ?_) (LinearMap.ext fun x => ?_)
    · refine Eq.trans ?_ (LinearMap.congr_fun hE (x, 0)).symm
      exact congrArg (cgMap (s ^ 2) (si ^ 2) d) (Prod.ext rfl (map_zero (irrepE (s ^ 2) (si ^ 2) d)).symm)
    · refine Eq.trans ?_ (LinearMap.congr_fun hF (x, 0)).symm
      exact congrArg (cgMap (s ^ 2) (si ^ 2) d) (Prod.ext rfl (map_zero (irrepF (s ^ 2) (si ^ 2) d)).symm)
    · refine Eq.trans ?_ (LinearMap.congr_fun hK (x, 0)).symm
      exact congrArg (cgMap (s ^ 2) (si ^ 2) d) (Prod.ext rfl (map_zero (irrepKp (s ^ 2) (si ^ 2) d)).symm)
  · refine isWtHom_of_Kp hs (LinearMap.ext fun x => ?_) (LinearMap.ext fun x => ?_) (LinearMap.ext fun x => ?_)
    · refine Eq.trans ?_ (LinearMap.congr_fun hE (0, x)).symm
      exact congrArg (cgMap (s ^ 2) (si ^ 2) d) (Prod.ext (map_zero (irrepE (s ^ 2) (si ^ 2) (d + 2))).symm rfl)
    · refine Eq.trans ?_ (LinearMap.congr_fun hF (0, x)).symm
      exact congrArg (cgMap (s ^ 2) (si ^ 2) d) (Prod.ext (map_zero (irrepF (s ^ 2) (si ^ 2) (d + 2))).symm rfl)
    · refine Eq.trans ?_ (LinearMap.congr_fun hK (0, x)).symm
      exact congrArg (cgMap (s ^ 2) (si ^ 2) d) (Prod.ext (map_zero (irrepKp (s ^ 2) (si ^ 2) (d + 2))).symm rfl)
  · exact LinearMap.ext fun x => congrArg Prod.fst (LinearMap.congr_fun c1 (x, 0))
  · exact LinearMap.ext fun x => congrArg Prod.snd (LinearMap.congr_fun c1 (0, x))
  · refine LinearMap.ext fun x => Eq.trans ?_ (LinearMap.congr_fun c2 x)
    change cgMap (s ^ 2) (si ^ 2) d ((cgInv (s ^ 2) (si ^ 2) d x).1, 0) + cgMap (s ^ 2) (si ^ 2) d (0, (cgInv (s ^ 2) (si ^ 2) d x).2) = _
    rw [← map_add]
    exact congrArg (cgMap (s ^ 2) (si ^ 2) d) (Prod.ext (add_zero _) (zero_add _))

/-- `V_0 ⊗ V_1 ≅ V_1`. -/
theorem iso_irr_zero (hs : UnitGeneric s) : Iso (irr hsi 0).ten (irr hsi 1) := ⟨zeroTen, isWtHom_zeroTen hs⟩

end WtMod

open WtMod

/-- A function on finite free weight modules, invariant under isomorphism and additive on direct sums. -/
structure AddFun {R : Type u} [CommRing R] {s si : R} (hsi : s * si = 1) (F : WtMod hsi → R) : Prop where
  iso : ∀ {A B}, Iso A B → F A = F B
  sum : ∀ {A B C}, IsSum A B C → F C = F A + F B

section Chebyshev

open Polynomial

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1} {F : WtMod hsi → R}

/-- `A ↦ F(A ⊗ V_1^{⊗j})` is again additive. -/
theorem AddFun.iter (hs : UnitGeneric s) (hF : AddFun hsi F) (j : ℕ) : AddFun hsi fun A => F (WtMod.ten^[j] A) := by
  induction j with
  | zero => exact hF
  | succ j ih => exact ⟨fun h => ih.iso (h.ten hs), fun h => ih.sum (h.ten hs)⟩

/-- The linear map `X^j ↦ (-1)^j F(V_0 ⊗ V_1^{⊗j})`. -/
noncomputable def powVal (F : WtMod hsi → R) : R[X] →ₗ[R] R :=
  Polynomial.lsum fun j => LinearMap.mulRight R ((-1) ^ j * F (WtMod.ten^[j] (irr hsi 0)))

theorem powVal_monomial (j : ℕ) (a : R) : powVal F (monomial j a) = a * ((-1) ^ j * F (WtMod.ten^[j] (irr hsi 0))) := by
  rw [powVal, Polynomial.lsum_apply, Polynomial.sum_monomial_index _ _ (LinearMap.map_zero _)]; rfl

theorem AddFun.powVal_X_pow_mul (hs : UnitGeneric s) (hF : AddFun hsi F) (d : ℕ) :
    ∀ j, powVal F (X ^ j * Chebyshev.S R d) = (-1) ^ (j + d) * F (WtMod.ten^[j] (irr hsi d)) := by
  induction d using Nat.twoStepInduction with
  | zero =>
    intro j
    rw [Nat.cast_zero, Chebyshev.S_zero, mul_one, ← monomial_one_right_eq_X_pow, powVal_monomial, one_mul, add_zero]
  | one =>
    intro j
    rw [Nat.cast_one, Chebyshev.S_one, ← pow_succ, ← monomial_one_right_eq_X_pow, powVal_monomial, one_mul,
      Function.iterate_succ_apply]
    exact congrArg _ ((hF.iter hs j).iso (iso_irr_zero hs))
  | more d h0 h1 =>
    intro j
    have e1 := (hF.iter hs j).sum (isSum_irr (hsi := hsi) hs d)
    have e2 : Chebyshev.S R ((d + 2 : ℕ) : ℤ) = X * Chebyshev.S R ((d + 1 : ℕ) : ℤ) - Chebyshev.S R (d : ℤ) := by
      have := Chebyshev.S_add_two R d
      push_cast; exact this
    rw [e2, mul_sub, ← mul_assoc, ← pow_succ, map_sub, h0, h1, Function.iterate_succ_apply]
    rw [e1]; ring

/-- **The Chebyshev polynomial `S_d` evaluates to the irreducible module `V_d`.** -/
theorem AddFun.chebyshev (hs : UnitGeneric s) (hF : AddFun hsi F) (d : ℕ) :
    powVal F (Chebyshev.S R d) = (-1) ^ d * F (irr hsi d) := by
  simpa using hF.powVal_X_pow_mul hs d 0

end Chebyshev

end QOU.Mass.QuantumSl2.Alg
