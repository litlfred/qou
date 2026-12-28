import BraidKnotOctonion.BMWLOperatorValues
import BraidKnotOctonion.BMWBaseChange
import BraidKnotOctonion.BMWWeightMap
import BraidKnotOctonion.BMWVectorFamily
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Module.ULift


/-!
# `Ř` of `so(N)` and `sp(N)` commutes with the quantum group generators

For a pair `a < b` of basis vectors let

* `X_ab = E_ba - η E_{a'b'}`, and `X_ab = E_ba` if `b = a'` (`root`; `E_ba e_a = e_b`),
* `K_ab = diag(s^{wt a b k})`, `wt a b k = [k = a] - [k = a'] - [k = b] + [k = b']` (`kOp`).

For `so(N)` with `η = 1`, and for `sp(N)`, `N` even, with `η = 1` on neighbours in the same half,
the simple pairs (`SoSimple`, `SpSimple`) give the generators `f = X_ab`, `e = X_ba`, `K = K_ab` of
the quantised enveloping algebra in the vector representation, and
`Δ(X) = K ⊗ X + X ⊗ K⁻¹`. The theorems `so_commute_cop` and `sp_commute_cop` say that `Ř`
commutes with `Δ(e)` and `Δ(f)`, for every commutative ring and every unit `s`, `q = s²`.
`commute_diagOp` gives `K ⊗ K`.

## Proof

By the RTT relation `Ř` commutes with `Σ_k L_ak ⊗ L_kb` (`commute_lOp₂`). For a simple pair only
`k = a` and `k = b` contribute, so this is `L_aa ⊗ L_ab + L_ab ⊗ L_bb` with `L_ab` a multiple of
`E_ba - w E_{a'b'}` and `L_aa`, `L_bb` diagonal. Multiplying by `m ⊗ m`,
`m² = (L_aa L_bb)⁻¹`, gives `Δ(f)` up to the scalar `z s⁻¹` (or `z (1 + q⁻²)`). The scalar is
cancelled over `ℤ[s, s⁻¹]`, and the result is specialised (`commute_of_generic`). The operators `e`
come from `Ř⁻¹`.

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

section Defs

variable {K : Type u} [CommRing K] {N : ℕ}

/-- The weight of `e_k` for the root of the pair `(a, b)`. -/
def wt (a b k : Fin N) : ℤ := wt₁ a k - wt₁ b k

/-- `K_ab = diag(s^{wt a b k})`. -/
noncomputable def kOp (s : Kˣ) (a b : Fin N) : Module.End K (Fin N → K) :=
  diagOp fun k => ((s ^ wt a b k : Kˣ) : K)

/-- `X_ab = E_ba - η E_{a'b'}`, and `E_ba` if `b = a'`. -/
noncomputable def root (K : Type u) [CommRing K] {N : ℕ} (a b : Fin N) :
    Module.End K (Fin N → K) :=
  if b = a.rev then unitOp b a else unitOp b a - unitOp a.rev b.rev

/-- `Δ(X) = K ⊗ X + X ⊗ K⁻¹`. -/
noncomputable def cop (k k' x : Module.End K (Fin N → K)) :
    Module.End K ((Fin N → K) ⊗[K] (Fin N → K)) :=
  TensorProduct.map k x + TensorProduct.map x k'

/-- The simple pairs of `so(N)`: neighbours in the first half, up to the middle vector if `N` is
odd, and `(m - 2, m)` if `N = 2m`. -/
def SoSimple (a b : Fin N) : Prop :=
  ((a : ℕ) + 1 = b ∧ b ≤ b.rev) ∨ ((a : ℕ) + 1 = b.rev ∧ (a : ℕ) + 2 = b)

/-- The simple pairs of `sp(N)`, `N = 2m`: neighbours in the first half, and `(m - 1, m)`. -/
def SpSimple (a b : Fin N) : Prop := (a : ℕ) + 1 = b ∧ a < a.rev

/-- **`Ř` commutes with `D ⊗ D`** for a diagonal `D` with `D_k D_{k'} = 1`. -/
theorem commute_diagOp (q q' : K) (d : Fin N → Kˣ) {w : Fin N → K} (hw : ∀ k, w k * w k.rev = 1) :
    Commute (rMat q q' d) (TensorProduct.map (diagOp w) (diagOp w)) := by
  refine tensor_ext fun a b => ?_
  have h (x y : Fin N) : TensorProduct.map (diagOp w) (diagOp w) (e x ⊗ₜ[K] e y) =
      (w x * w y) • (e x ⊗ₜ e y) := by
    rw [map_tmul, diagOp_e, diagOp_e, smul_tmul_smul]
  rw [Module.End.mul_apply, Module.End.mul_apply, h, map_smul, rMat_apply, rVal]
  by_cases hb : b = a.rev
  · subst hb
    have h' (i : Fin N) : w i.rev * w i = 1 := by rw [mul_comm, hw]
    simp only [if_true, map_sub, map_add, map_smul, map_sum, h, hw, h', one_smul,
      apply_ite (TensorProduct.map (diagOp w) (diagOp w)), map_zero]
  · simp only [if_neg hb, map_add, map_smul, h]
    rw [mul_comm (w b)]
    module

end Defs

section Core

variable {K : Type u} [CommRing K] {N : ℕ}

/-- The coproduct of a generator from the RTT relation. -/
lemma commute_cop_of_lOp {c c' : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))}
    (hL : ∀ a b, Commute c (lOp₂ c' a b)) {a b : Fin N} (hab : a ≠ b)
    (hmid : ∀ k, k ≠ a → k ≠ b → lOp c' a k = 0 ∨ lOp c' k b = 0) {ga gb m : Fin N → K}
    (ha : lOp c' a a = diagOp ga) (hb : lOp c' b b = diagOp gb) {u : K}
    {x : Module.End K (Fin N → K)} (hx : lOp c' a b * diagOp m = u • x)
    (hu : ∀ y : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)), u • y = 0 → y = 0)
    (hm : Commute c (TensorProduct.map (diagOp m) (diagOp m))) :
    Commute c (cop (diagOp (ga * m)) (diagOp (gb * m)) x) := by
  have h1 : lOp₂ c' a b = TensorProduct.map (diagOp ga) (lOp c' a b) +
      TensorProduct.map (lOp c' a b) (diagOp gb) := by
    rw [lOp₂, Finset.sum_eq_add a b hab, ha, hb]
    · intro k _ hk
      rcases hmid k hk.1 hk.2 with h | h
      · rw [h]; exact TensorProduct.map_zero_left _
      · rw [h]; exact TensorProduct.map_zero_right _
    · exact fun h => absurd (Finset.mem_univ _) h
    · exact fun h => absurd (Finset.mem_univ _) h
  have h2 := (hL a b).mul_right hm
  rw [h1, add_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul, hx, diagOp_mul, diagOp_mul,
    TensorProduct.map_smul_left, TensorProduct.map_smul_right, ← smul_add] at h2
  have h3 (y : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))) (hy : Commute c (u • y)) :
      Commute c y := by
    refine sub_eq_zero.1 (hu _ ?_)
    rw [smul_sub, sub_eq_zero, ← mul_smul_comm, ← smul_mul_assoc]; exact hy
  exact h3 _ h2

lemma unitOp_mul_diagOp (y x : Fin N) (w : Fin N → K) :
    unitOp y x * diagOp w = w x • unitOp y x :=
  end_ext fun k => by
    rw [Module.End.mul_apply, diagOp_e, map_smul, LinearMap.smul_apply, unitOp_e]
    by_cases h : k = x
    · subst h; rfl
    · rw [if_neg h, smul_zero, smul_zero]

/-- `(E_ba - w E_{a'b'}) m = u X_ab`. -/
lemma root_mul_diagOp {a b : Fin N} {m : Fin N → K} {w u : K}
    (h1 : b ≠ a.rev → m a = u ∧ w * m b.rev = u) (h2 : b = a.rev → (1 - w) * m a = u) :
    (unitOp b a - w • unitOp a.rev b.rev) * diagOp m = u • root K a b := by
  rw [sub_mul, smul_mul_assoc, unitOp_mul_diagOp, unitOp_mul_diagOp, root]
  by_cases h : b = a.rev
  · rw [if_pos h, ← h2 h]
    subst h
    rw [Fin.rev_rev]; module
  · obtain ⟨e1, e2⟩ := h1 h
    rw [if_neg h, smul_smul, e1, e2, smul_sub]

/-- `lOp_rMat_lt` times a diagonal operator, over any ring. -/
private lemma lOp_rMat_lt_mul_diagOp {a b : Fin N} (hab : a < b) (q q' : K) (d : Fin N → Kˣ)
    {m : Fin N → K} {n : K}
    (h1 : b ≠ a.rev → m a = n ∧ ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K) * m b.rev = n)
    (h2 : b = a.rev → (1 - ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K)) * m a = n) :
    lOp (rMat q q' d) a b * diagOp m = ((q - q') * n) • root K a b := by
  rw [lOp_rMat_lt hab, smul_mul_assoc, root_mul_diagOp h1 h2, smul_smul]

/-- `lOp_rInv_gt` times a diagonal operator, over any ring. -/
private lemma lOp_rInv_gt_mul_diagOp {a b : Fin N} (hab : b < a) (q q' : K) (d : Fin N → Kˣ)
    {m : Fin N → K} {n : K}
    (h1 : b ≠ a.rev → m a = n ∧ ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K) * m b.rev = n)
    (h2 : b = a.rev → (1 - ((d a.rev * (d b.rev)⁻¹ : Kˣ) : K)) * m a = n) :
    lOp (rInvMat q q' d) a b * diagOp m = (-(q - q') * n) • root K a b := by
  rw [lOp_rInv_gt hab, smul_mul_assoc, root_mul_diagOp h1 h2, smul_smul]

end Core

/-! ### Specialisation from `ℤ[s, s⁻¹]` -/

section Generic

/-- `ℤ[s, s⁻¹]`, in the universe `u`. -/
def GRing : Type u := LaurentPolynomial (ULift.{u} ℤ)

noncomputable instance : CommRing GRing.{u} :=
  inferInstanceAs (CommRing (LaurentPolynomial (ULift.{u} ℤ)))

instance : IsDomain (ULift.{u} ℤ) := ULift.ringEquiv.toMulEquiv.isDomain ℤ

instance : IsDomain GRing.{u} := inferInstanceAs (IsDomain (LaurentPolynomial (ULift.{u} ℤ)))

/-- The unit `s`. -/
noncomputable def gs : GRing.{u}ˣ :=
  have h (n m : ℤ) (hnm : n + m = 0) : LaurentPolynomial.T n * LaurentPolynomial.T m =
      (1 : LaurentPolynomial (ULift.{u} ℤ)) := by
    rw [← LaurentPolynomial.T_add, hnm, LaurentPolynomial.T_zero]
  ⟨(LaurentPolynomial.T 1 : LaurentPolynomial (ULift.{u} ℤ)),
    (LaurentPolynomial.T (-1) : LaurentPolynomial (ULift.{u} ℤ)), h 1 (-1) rfl, h (-1) 1 rfl⟩

/-- `s ↦ s`. -/
noncomputable def spec {K : Type*} [CommRing K] (s : Kˣ) : GRing.{u} →+* K :=
  LaurentPolynomial.eval₂ ((Int.castRingHom K).comp ULift.ringEquiv.toRingHom) s

lemma spec_gs {K : Type*} [CommRing K] (s : Kˣ) :
    Units.map (spec.{u} s).toMonoidHom gs = s :=
  Units.ext (by
    exact (LaurentPolynomial.eval₂_T _ _ 1).trans (by rw [zpow_one]))

lemma spec_gs_zpow {K : Type*} [CommRing K] (s : Kˣ) (n : ℤ) :
    spec.{u} s ((gs ^ n : GRing.{u}ˣ) : GRing.{u}) = ((s ^ n : Kˣ) : K) := by
  conv_rhs => rw [← spec_gs.{u} s, ← map_zpow]
  rfl

/-- `f(2) ≠ 0` implies `f ≠ 0`. -/
lemma ne_zero_of_spec {x : GRing.{u}}
    (h : spec.{u} (Units.mk0 (2 : ℚ) two_ne_zero) x ≠ 0) : x ≠ 0 :=
  fun hx => h (by rw [hx, map_zero])

variable {K : Type u} [CommRing K] {N : ℕ}

lemma diagOp_vecMap (s : Kˣ) (n : Fin N → ℤ) (x : Fin N → GRing.{u}) :
    diagOp (fun k => ((s ^ n k : Kˣ) : K)) (vecMap (spec s) N x) =
      vecMap (spec s) N (diagOp (fun k => ((gs ^ n k : GRing.{u}ˣ) : GRing.{u})) x) := by
  refine LinearMap.congr_fun
    (f := (diagOp fun k => ((s ^ n k : Kˣ) : K)).comp (vecMap (spec s) N))
    (g := (vecMap (spec s) N).comp (diagOp fun k => ((gs ^ n k : GRing.{u}ˣ) : GRing.{u})))
    ((Pi.basisFun _ (Fin N)).ext fun k => ?_) x
  change diagOp _ (vecMap (spec s) N (e k)) = vecMap (spec s) N (diagOp _ (e k))
  rw [vecMap_e, diagOp_e, diagOp_e, map_smulₛₗ, vecMap_e, spec_gs_zpow]

lemma unitOp_vecMap {L : Type u} [CommRing L] (σ : L →+* K) (a b : Fin N) (x : Fin N → L) :
    unitOp a b (vecMap σ N x) = vecMap σ N (unitOp a b x) := by
  refine LinearMap.congr_fun (f := (unitOp a b).comp (vecMap σ N))
    (g := (vecMap σ N).comp (unitOp a b)) ((Pi.basisFun _ (Fin N)).ext fun k => ?_) x
  change unitOp a b (vecMap σ N (e k)) = vecMap σ N (unitOp a b (e k))
  rw [vecMap_e, unitOp_e, unitOp_e, apply_ite (vecMap σ N), vecMap_e, map_zero]

lemma root_vecMap {L : Type u} [CommRing L] (σ : L →+* K) (a b : Fin N) (x : Fin N → L) :
    root K a b (vecMap σ N x) = vecMap σ N (root L a b x) := by
  rw [root, root]
  split_ifs
  · exact unitOp_vecMap σ _ _ x
  · rw [LinearMap.sub_apply, LinearMap.sub_apply, map_sub, unitOp_vecMap, unitOp_vecMap]

lemma map_vecMap {L : Type u} [CommRing L] (σ : L →+* K) {f g : Module.End K (Fin N → K)}
    {f' g' : Module.End L (Fin N → L)} (hf : ∀ x, f (vecMap σ N x) = vecMap σ N (f' x))
    (hg : ∀ x, g (vecMap σ N x) = vecMap σ N (g' x)) (p : (Fin N → L) ⊗[L] (Fin N → L)) :
    TensorProduct.map f g (TensorProduct.map (vecMap σ N) (vecMap σ N) p) =
      TensorProduct.map (vecMap σ N) (vecMap σ N) (TensorProduct.map f' g' p) := by
  induction p using TensorProduct.induction_on with
  | zero => simp only [LinearMap.map_zero]
  | add x y hx hy => simp only [LinearMap.map_add, hx, hy]
  | tmul x y => simp only [map_tmul, hf, hg]

/-- A commutation relation over `L` holds after a change of rings. -/
lemma commute_of_map {L : Type u} [CommRing L] (σ : L →+* K)
    {c y : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))}
    {c' y' : Module.End L ((Fin N → L) ⊗[L] (Fin N → L))}
    (hc : ∀ p, c (TensorProduct.map (vecMap σ N) (vecMap σ N) p) =
      TensorProduct.map (vecMap σ N) (vecMap σ N) (c' p))
    (hy : ∀ p, y (TensorProduct.map (vecMap σ N) (vecMap σ N) p) =
      TensorProduct.map (vecMap σ N) (vecMap σ N) (y' p)) (h : Commute c' y') : Commute c y := by
  refine tensor_ext fun a b => ?_
  have e1 : (e a ⊗ₜ e b : (Fin N → K) ⊗[K] (Fin N → K)) =
      TensorProduct.map (vecMap σ N) (vecMap σ N) (e a ⊗ₜ e b) := by
    rw [map_tmul, vecMap_e, vecMap_e]
  rw [e1, Module.End.mul_apply, Module.End.mul_apply, hy, hc, hc, hy]
  exact congrArg _ (LinearMap.congr_fun h (e a ⊗ₜ e b))

/-- **Specialisation** of the commutation relation from `ℤ[s, s⁻¹]`. -/
lemma commute_of_generic (s : Kˣ) {d : Fin N → Kˣ} {d' : Fin N → GRing.{u}ˣ}
    (hd : ∀ i, d i = Units.map (spec s).toMonoidHom (d' i)) (a b a' b' : Fin N)
    (h : Commute (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d')
      (cop (kOp gs a b) (kOp gs⁻¹ a b) (root GRing.{u} a' b'))) :
    Commute (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 d)
      (cop (kOp s a b) (kOp s⁻¹ a b) (root K a' b')) := by
  have e1 : ((s ^ 2 : Kˣ) : K) = spec s ((gs ^ 2 : GRing.{u}ˣ) : GRing.{u}) :=
    (spec_gs_zpow s 2).symm
  have e2 : (((s ^ 2)⁻¹ : Kˣ) : K) = spec s (((gs ^ 2)⁻¹ : GRing.{u}ˣ) : GRing.{u}) := by
    have h := (spec_gs_zpow.{u} s (-2)).symm
    rwa [zpow_neg, zpow_neg] at h
  rw [e1, e2]
  refine commute_of_map (spec s) (rMat_map (fun i => congrArg Units.val (hd i)) _ _) (fun p => ?_) h
  have hk (x) : kOp s a b (vecMap (spec s) N x) = vecMap (spec s) N (kOp gs a b x) :=
    diagOp_vecMap s (wt a b) x
  have hk' (x) : kOp s⁻¹ a b (vecMap (spec s) N x) = vecMap (spec s) N (kOp gs⁻¹ a b x) := by
    simp only [kOp, inv_zpow, ← zpow_neg]
    exact diagOp_vecMap s (fun k => -wt a b k) x
  rw [cop, cop, LinearMap.add_apply, LinearMap.add_apply, map_add,
    map_vecMap (spec s) hk (root_vecMap (spec s) a' b'),
    map_vecMap (spec s) (root_vecMap (spec s) a' b') hk']

/-- **The two generators of a pair**, over `ℤ[s, s⁻¹]`. -/
lemma commute_cop_generic {d : Fin N → GRing.{u}ˣ} {r r' : GRing.{u}}
    (hB : IsBMW (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 r r'
      (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d) (cupT d) (capT d))
    (hbr : IsBraiding (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d))
    {a b : Fin N} (hab : a < b)
    (hmid : ∀ k, a < k → k < b → k = b.rev ∧ d k = d b)
    {n₁ n₂ : GRing.{u}} (hn₁ : n₁ ≠ 0) (hn₂ : n₂ ≠ 0)
    (hf : (b ≠ a.rev → ((gs ^ (-(wt₁ a a + wt₁ b a)) : GRing.{u}ˣ) : GRing.{u}) = n₁ ∧
        ((d a.rev * (d b.rev)⁻¹ : GRing.{u}ˣ) : GRing.{u}) *
          ((gs ^ (-(wt₁ a b.rev + wt₁ b b.rev)) : GRing.{u}ˣ) : GRing.{u}) = n₁) ∧
      (b = a.rev → (1 - ((d a.rev * (d b.rev)⁻¹ : GRing.{u}ˣ) : GRing.{u})) *
        ((gs ^ (-(wt₁ a a + wt₁ b a)) : GRing.{u}ˣ) : GRing.{u}) = n₁))
    (he : (a ≠ b.rev → ((gs ^ (wt₁ a b + wt₁ b b) : GRing.{u}ˣ) : GRing.{u}) = n₂ ∧
        ((d b.rev * (d a.rev)⁻¹ : GRing.{u}ˣ) : GRing.{u}) *
          ((gs ^ (wt₁ a a.rev + wt₁ b a.rev) : GRing.{u}ˣ) : GRing.{u}) = n₂) ∧
      (a = b.rev → (1 - ((d b.rev * (d a.rev)⁻¹ : GRing.{u}ˣ) : GRing.{u})) *
        ((gs ^ (wt₁ a b + wt₁ b b) : GRing.{u}ˣ) : GRing.{u}) = n₂)) :
    Commute (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d)
        (cop (kOp gs a b) (kOp gs⁻¹ a b) (root GRing.{u} a b)) ∧
      Commute (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d)
        (cop (kOp gs a b) (kOp gs⁻¹ a b) (root GRing.{u} b a)) := by
  have hz : ((gs ^ 2 : GRing.{u}ˣ) : GRing.{u}) - ((gs ^ 2)⁻¹ : GRing.{u}ˣ) ≠ 0 := by
    refine ne_zero_of_spec ?_
    have e1 := spec_gs_zpow.{u} (Units.mk0 (2 : ℚ) two_ne_zero) 2
    have e2 := spec_gs_zpow.{u} (Units.mk0 (2 : ℚ) two_ne_zero) (-2)
    rw [zpow_neg gs] at e2
    rw [map_sub]
    refine ne_of_eq_of_ne (congrArg₂ (· - ·) e1 e2) ?_
    simp only [Units.val_zpow_eq_zpow_val, Units.val_mk0]
    norm_num
  have reg {u : GRing.{u}} (hu : u ≠ 0)
      (y : Module.End GRing.{u} ((Fin N → GRing.{u}) ⊗[GRing.{u}] (Fin N → GRing.{u})))
      (h : u • y = 0) : y = 0 := (smul_eq_zero.1 h).resolve_left hu
  have hgg (w w' : Fin N → ℤ) : (fun k => (((gs ^ 2) ^ w k : GRing.{u}ˣ) : GRing.{u})) *
      (fun k => ((gs ^ w' k : GRing.{u}ˣ) : GRing.{u})) =
      fun k => ((gs ^ (2 * w k + w' k) : GRing.{u}ˣ) : GRing.{u}) := funext fun k => by
    rw [Pi.mul_apply, ← Units.val_mul, zpow_add, zpow_mul]; rfl
  have hrev (k : Fin N) : wt₁ a k.rev = -wt₁ a k := by
    simp only [wt₁, Fin.rev_inj, show k.rev = a ↔ k = a.rev from
      ⟨fun h => by rw [← h, Fin.rev_rev], fun h => by rw [h, Fin.rev_rev]⟩]; ring
  have hrev' (k : Fin N) : wt₁ b k.rev = -wt₁ b k := by
    simp only [wt₁, Fin.rev_inj, show k.rev = b ↔ k = b.rev from
      ⟨fun h => by rw [← h, Fin.rev_rev], fun h => by rw [h, Fin.rev_rev]⟩]; ring
  have hkk (w : ℤ) (k : Fin N) : ((gs⁻¹ ^ w : GRing.{u}ˣ) : GRing.{u}) =
      ((gs ^ (-w) : GRing.{u}ˣ) : GRing.{u}) := by rw [inv_zpow, zpow_neg]
  have h0 (u : GRing.{u}) (x : Module.End GRing.{u} (Fin N → GRing.{u})) : u • (x - x) = 0 := by
    rw [sub_self, smul_zero]
  constructor
  · have h := commute_cop_of_lOp (fun a b => commute_lOp₂ hbr a b) hab.ne (fun k hka hkb => ?_)
      (lOp_rMat_self a (gs ^ 2) d) (lOp_rMat_self b (gs ^ 2) d) (m := fun k =>
        ((gs ^ (-(wt₁ a k + wt₁ b k)) : GRing.{u}ˣ) : GRing.{u})) (x := root GRing.{u} a b)
      (u := (((gs ^ 2 : GRing.{u}ˣ) : GRing.{u}) - ((gs ^ 2)⁻¹ : GRing.{u}ˣ)) * n₁)
      (lOp_rMat_lt_mul_diagOp hab _ _ d hf.1 hf.2)
      (reg (mul_ne_zero hz hn₁)) (commute_diagOp _ _ d fun k => ?_)
    · rw [hgg, hgg] at h
      convert h using 2
      · exact congrArg diagOp (funext fun k => by rw [wt]; congr 2; ring)
      · exact congrArg diagOp (funext fun k => by rw [hkk _ k, wt]; congr 2; ring)
    · rcases lt_or_gt_of_ne hka with h | h
      · exact .inl (lOp_rMat_gt h _ _ d)
      · rcases lt_or_gt_of_ne hkb with h' | h'
        · obtain ⟨e1, e2⟩ := hmid k h h'
          refine .inr ?_
          have e3 : k.rev = b := by rw [e1, Fin.rev_rev]
          rw [lOp_rMat_lt h', e3, ← e1, e2, mul_inv_cancel, Units.val_one, one_smul]
          exact h0 _ _
        · exact .inr (lOp_rMat_gt h' _ _ d)
    · rw [← Units.val_mul, ← zpow_add, hrev, hrev',
        show -(wt₁ a k + wt₁ b k) + -(-wt₁ a k + -wt₁ b k) = 0 by ring, zpow_zero, Units.val_one]
  · obtain ⟨i1, i2⟩ := hB.rMat_mul_rInvMat
    have h := commute_cop_of_lOp (fun a b => commute_lOp₂ (intertwine_inv hbr i1 i2) a b) hab.ne'
      (fun k hka hkb => ?_)
      (lOp_rInv_self b (gs ^ 2) d) (lOp_rInv_self a (gs ^ 2) d) (m := fun k =>
        ((gs ^ (wt₁ a k + wt₁ b k) : GRing.{u}ˣ) : GRing.{u})) (x := root GRing.{u} b a)
      (u := -(((gs ^ 2 : GRing.{u}ˣ) : GRing.{u}) - ((gs ^ 2)⁻¹ : GRing.{u}ˣ)) * n₂)
      (lOp_rInv_gt_mul_diagOp hab _ _ d he.1 he.2)
      (reg (mul_ne_zero (neg_ne_zero.2 hz) hn₂)) (commute_diagOp _ _ d fun k => ?_)
    · rw [hgg (fun k => -wt₁ b k), hgg (fun k => -wt₁ a k)] at h
      convert h using 2
      · exact congrArg diagOp (funext fun k => by rw [wt]; congr 2; ring)
      · exact congrArg diagOp (funext fun k => by rw [hkk _ k, wt]; congr 2; ring)
    · rcases lt_or_gt_of_ne hka with h | h
      · rcases lt_or_gt_of_ne hkb with h' | h'
        · exact .inr (lOp_rInv_lt h' _ _ d)
        · obtain ⟨e1, e2⟩ := hmid k h' h
          refine .inl ?_
          have e3 : k.rev = b := by rw [e1, Fin.rev_rev]
          rw [lOp_rInv_gt h, e3, ← e1, e2, mul_inv_cancel, Units.val_one, one_smul]
          exact h0 _ _
      · exact .inl (lOp_rInv_lt h _ _ d)
    · rw [← Units.val_mul, ← zpow_add, hrev, hrev',
        show wt₁ a k + wt₁ b k + (-wt₁ a k + -wt₁ b k) = 0 by ring, zpow_zero, Units.val_one]

/-- Values of `wt₁` for a pair `a ≠ b`, `a ≠ a'`, `b ≠ a'`. -/
private lemma wt₁_values {a b : Fin N} (h1 : b ≠ a.rev) (h2 : a ≠ b.rev) (h3 : a ≠ a.rev)
    (h4 : a ≠ b) : wt₁ a a + wt₁ b a = 1 ∧
      wt₁ a b.rev + wt₁ b b.rev = (if b = b.rev then 0 else -1) ∧
      wt₁ a b + wt₁ b b = (if b = b.rev then 0 else 1) ∧
      wt₁ a a.rev + wt₁ b a.rev = -1 := by
  have h5 : b.rev ≠ a.rev := fun h => h4 (Fin.rev_inj.1 h).symm
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [wt₁, if_true, if_neg h3, if_neg h4, if_neg h2]; norm_num
  · simp only [wt₁, if_true, if_neg h2.symm, if_neg h5, eq_comm (a := b.rev) (b := b)]
    split_ifs <;> norm_num
  · simp only [wt₁, if_true, if_neg h4.symm, if_neg h1]
    split_ifs <;> norm_num
  · simp only [wt₁, if_true, if_neg h3.symm, if_neg h1.symm, if_neg h5.symm]; norm_num

/-- The generic case: `d_{a'} / d_{b'}` is `s⁻²`, or `s⁻¹` if `b = b'`. -/
private lemma commute_cop_of_ratio {d : Fin N → GRing.{u}ˣ} {r r' : GRing.{u}}
    (hB : IsBMW (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 r r'
      (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d) (cupT d) (capT d))
    (hbr : IsBraiding (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d))
    {a b : Fin N} (hab : a < b) (hmid : ∀ k, a < k → k < b → k = b.rev ∧ d k = d b)
    (h1 : b ≠ a.rev) (h2 : a ≠ b.rev) (h3 : a ≠ a.rev)
    (hd : d a.rev = gs ^ (if b = b.rev then (-1 : ℤ) else -2) * d b.rev) :
    Commute (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d)
        (cop (kOp gs a b) (kOp gs⁻¹ a b) (root GRing.{u} a b)) ∧
      Commute (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 d)
        (cop (kOp gs a b) (kOp gs⁻¹ a b) (root GRing.{u} b a)) := by
  obtain ⟨e1, e2, e3, e4⟩ := wt₁_values h1 h2 h3 hab.ne
  have w1 : d a.rev * (d b.rev)⁻¹ = gs ^ (if b = b.rev then (-1 : ℤ) else -2) := by
    rw [hd, mul_inv_cancel_right]
  have w2 : d b.rev * (d a.rev)⁻¹ = gs ^ (if b = b.rev then (1 : ℤ) else 2) := by
    rw [← inv_inj, mul_inv, inv_inv, mul_comm, w1, ← zpow_neg]
    split_ifs <;> rfl
  refine commute_cop_generic (n₁ := ((gs ^ (-1 : ℤ) : GRing.{u}ˣ) : GRing.{u}))
    (n₂ := ((gs ^ (if b = b.rev then (0 : ℤ) else 1) : GRing.{u}ˣ) : GRing.{u}))
    hB hbr hab hmid (Units.ne_zero _) (Units.ne_zero _)
    ⟨fun _ => ⟨by rw [e1], ?_⟩, fun h => absurd h h1⟩
    ⟨fun _ => ⟨by rw [e3], ?_⟩, fun h => absurd h h2⟩
  · rw [e2, w1, ← Units.val_mul, ← zpow_add]
    split_ifs <;> rfl
  · rw [e4, w2, ← Units.val_mul, ← zpow_add]
    split_ifs <;> rfl

/-- **`so(N)`: `Ř` commutes with the coproducts of `f` and `e`** for every simple pair. -/
theorem so_commute_cop (s : Kˣ) {a b : Fin N} (hab : SoSimple a b) :
    Commute (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (soWeight s))
        (cop (kOp s a b) (kOp s⁻¹ a b) (root K a b)) ∧
      Commute (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (soWeight s))
        (cop (kOp s a b) (kOp s⁻¹ a b) (root K b a)) := by
  have hv (i : Fin N) : (i.rev : ℕ) = N - (i + 1) := Fin.val_rev i
  have ha := a.isLt
  have hb := b.isLt
  have hra := hv a
  have hrb := hv b
  have hs : (a : ℕ) < b ∧ (b : ℕ) ≠ a.rev ∧ (a : ℕ) < a.rev ∧ (a : ℕ) ≠ b.rev := by
    rcases hab with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [Fin.le_def] at h2; omega
    · omega
  have hd (i : Fin N) : soWeight s i = Units.map (spec s).toMonoidHom (soWeight gs i) := by
    rw [← soWeight_map, spec_gs]
  have key := commute_cop_of_ratio (so_isBMW (gs.{u}) N) (so_isBraiding gs N)
    (Fin.lt_def.2 hs.1) (fun k hk hk' => ?_) (fun h => hs.2.1 (congrArg Fin.val h))
    (fun h => hs.2.2.2 (congrArg Fin.val h)) (fun h => hs.2.2.1.ne (congrArg Fin.val h)) ?_
  · exact ⟨commute_of_generic s hd a b a b key.1, commute_of_generic s hd a b b a key.2⟩
  · rw [Fin.lt_def] at hk hk'
    have hrk := hv k
    have hk1 : (k : ℕ) = b.rev := by rcases hab with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
    have hk2 : (b : ℕ) = k + 1 := by rcases hab with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
    have hN : N = 2 * b := by omega
    refine ⟨Fin.ext hk1, ?_⟩
    rw [soWeight, soWeight, if_pos (Fin.lt_def.2 (by omega)),
      if_neg (fun h => absurd (Fin.lt_def.1 h) (by omega)),
      if_neg (fun h => absurd (congrArg Fin.val h) (by omega))]
    congr 1; omega
  · rw [soWeight, soWeight, Fin.rev_rev, Fin.rev_rev,
      if_neg (fun h => absurd (Fin.lt_def.1 h) (by omega)),
      if_neg (fun h => absurd (congrArg Fin.val h) (by omega))]
    rcases lt_trichotomy (b : ℕ) b.rev with h | h | h
    · rw [if_neg (fun h => absurd (congrArg Fin.val h) (by omega)),
        if_neg (fun h => absurd (Fin.lt_def.1 h) (by omega)),
        if_neg (fun h => absurd (congrArg Fin.val h) (by omega)), ← zpow_add]
      congr 1; rcases hab with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
    · have h' : b = b.rev := Fin.ext h
      rw [if_pos h', if_neg (fun h => absurd (Fin.lt_def.1 h) (by omega)), if_pos h'.symm, mul_one]
      congr 1; rcases hab with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
    · rw [if_neg (fun h => absurd (congrArg Fin.val h) (by omega)),
        if_pos (Fin.lt_def.2 h), ← zpow_add]
      congr 1
      rcases hab with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · rw [Fin.le_def] at h2; omega
      · omega

/-- **`sp(N)`, `N` even: `Ř` commutes with the coproducts of `f` and `e`** for every simple
pair. -/
theorem sp_commute_cop (s : Kˣ) (hN : Even N) {a b : Fin N} (hab : SpSimple a b) :
    Commute (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (spWeight s))
        (cop (kOp s a b) (kOp s⁻¹ a b) (root K a b)) ∧
      Commute (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (spWeight s))
        (cop (kOp s a b) (kOp s⁻¹ a b) (root K b a)) := by
  obtain ⟨h1, h2⟩ := hab
  obtain ⟨m, hm⟩ := hN
  rw [Fin.lt_def] at h2
  have hv (i : Fin N) : (i.rev : ℕ) = N - (i + 1) := Fin.val_rev i
  have ha := a.isLt
  have hb := b.isLt
  have hra := hv a
  have hrb := hv b
  have hlt : a < b := Fin.lt_def.2 (by omega)
  have hmid (k : Fin N) (hk : a < k) (hk' : k < b) :
      k = b.rev ∧ spWeight gs.{u} k = spWeight gs b := by
    rw [Fin.lt_def] at hk hk'; omega
  have hd (i : Fin N) : spWeight s i = Units.map (spec s).toMonoidHom (spWeight gs i) := by
    rw [← spWeight_map, spec_gs]
  suffices key : Commute (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 (spWeight gs))
        (cop (kOp gs a b) (kOp gs⁻¹ a b) (root GRing.{u} a b)) ∧
      Commute (rMat (gs ^ 2 : GRing.{u}ˣ).1 ((gs ^ 2)⁻¹ : GRing.{u}ˣ).1 (spWeight gs))
        (cop (kOp gs a b) (kOp gs⁻¹ a b) (root GRing.{u} b a)) from
    ⟨commute_of_generic s hd a b a b key.1, commute_of_generic s hd a b b a key.2⟩
  have wa : spWeight gs.{u} a.rev = -gs ^ ((N : ℤ) - 2 * a.rev - 2) := by
    rw [spWeight, Fin.rev_rev, if_neg (fun h => absurd (Fin.lt_def.1 h) (by omega))]
  by_cases h : b = a.rev
  · have h' : a = b.rev := by rw [h, Fin.rev_rev]
    have hbv : (b : ℕ) = a.rev := congrArg Fin.val h
    have wb : spWeight gs.{u} b.rev = gs ^ (2 : ℤ) := by
      rw [← h', spWeight, if_pos (Fin.lt_def.2 h2)]
      congr 1; omega
    have wa : spWeight gs.{u} a.rev = -gs ^ (-2 : ℤ) := by
      rw [wa]; congr 2; omega
    have wab : a ≠ b := hlt.ne
    have e1 : wt₁ a a + wt₁ b a = 0 := by
      simp only [wt₁, ← h, ← h', if_true, if_neg wab]; norm_num
    have e2 : wt₁ a b + wt₁ b b = 0 := by
      simp only [wt₁, ← h, ← h', if_true, if_neg wab.symm]; norm_num
    have nz (n : ℤ) : (1 : GRing.{u}) + ((gs ^ n : GRing.{u}ˣ) : GRing.{u}) ≠ 0 := by
      refine ne_zero_of_spec ?_
      rw [map_add, map_one, spec_gs_zpow, Units.val_zpow_eq_zpow_val, Units.val_mk0]
      exact (add_pos one_pos (zpow_pos two_pos n)).ne'
    refine commute_cop_generic (sp_isBMW (gs.{u}) ⟨m, hm⟩) (sp_isBraiding gs ⟨m, hm⟩) hlt hmid
      (nz (-4)) (nz 4) ⟨fun h1 => absurd h h1, fun _ => ?_⟩ ⟨fun h1 => absurd h' h1, fun _ => ?_⟩
    · rw [e1, neg_zero, zpow_zero, Units.val_one, mul_one, wa, wb, neg_mul, Units.val_neg,
        sub_neg_eq_add, ← zpow_neg, ← zpow_add]
      rfl
    · rw [e2, zpow_zero, Units.val_one, mul_one, wa, wb, inv_neg, mul_neg, Units.val_neg,
        sub_neg_eq_add, ← zpow_neg, ← zpow_add]
      rfl
  · have hbv : (b : ℕ) ≠ a.rev := fun h' => h (Fin.ext h')
    refine commute_cop_of_ratio (sp_isBMW (gs.{u}) ⟨m, hm⟩) (sp_isBraiding gs ⟨m, hm⟩) hlt hmid h
      (fun h' => h (by rw [h', Fin.rev_rev])) (fun h' => h2.ne (congrArg Fin.val h')) ?_
    rw [wa, spWeight, Fin.rev_rev, if_neg (fun h => absurd (Fin.lt_def.1 h) (by omega)),
      if_neg (fun h => absurd (congrArg Fin.val h) (by omega)), mul_neg, ← zpow_add]
    congr 2; omega

end Generic

end QOU.KohnoBCD.BMWTensor
