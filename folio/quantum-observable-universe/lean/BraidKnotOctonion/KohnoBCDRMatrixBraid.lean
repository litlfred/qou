import BraidKnotOctonion.KohnoBCDPairExtension
import HeckeTemperleyLieb.YangBaxterBraidAction
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Algebra.BigOperators.Fin

/-!
# The vector `R`-matrices of `so(N)` and `sp(N)` satisfy the braid relation, for every `N`

Let `K` be a commutative ring, `s ∈ K` a unit, `q = s²`, and `i' = N - 1 - i` for the indices
`0, …, N - 1`. The Faddeev–Reshetikhin–Takhtajan operator `Ř` on `K^N ⊗ K^N` is (`rVal`)

* `e_a ⊗ e_b ↦ q^{δ_ab} e_b ⊗ e_a + [a < b] (q - q⁻¹) e_a ⊗ e_b` for `b ≠ a'`;
* `e_a ⊗ e_{a'} ↦ c_a e_{a'} ⊗ e_a + [a < a'] (q - q⁻¹) e_a ⊗ e_{a'}
  - (q - q⁻¹) Σ_{i > a} (d_i / d_a) e_{i'} ⊗ e_i`, with `c_a = 1` if `a = a'` and `q⁻¹` otherwise.

The weights are `d_i = ε_i s^{2ρ_i}` (`soWeight`, `spWeight`).

* `so_isBraiding`, `sp_isBraiding`: `Ř` satisfies the braid relation on `K^N ⊗ K^N ⊗ K^N`, for
  every `N` (even `N` for `sp`).
* `so_isUnit`, `sp_isUnit`: `Ř` is invertible, so `YangBaxterBraidAction.braidAction` makes the
  braid group act on every tensor power of `K^N`.
* `isBMW`, `rMat_isBraiding`: the general statement, for all unit weights with
  `d_{i'} q^{i' - i} = ρ d_i` for `i < i'`, where `ρ - ρ⁻¹ = q - q⁻¹`. The individual `d_i` with
  `i ≤ i'` are free. The orthogonal case is `ρ = q` and the symplectic case is `ρ = -q⁻¹`; for odd
  `N` only `ρ = q` occurs. `isBMW` also gives `Ř Ω = r Ω`, `β Ř = r β` with `r = ρ q^{-N}`, the
  skein relation, the zigzag identities and the sliding relations.

## Proof

Induction from `N` to `N + 2`. Removing `e_0` and `e_{N+1}` from the basis of `K^{N+2}` leaves the
same operator for `N`, with weights `d_i / d_0`, and `Ř` is obtained from it by the formulas of
`PairExtension.IsPairExtension` (`isPairExtension`). By `IsPairExtension.isBMW` the relations pass
to `N + 2`. The induction starts at `N = 0`, where there is nothing to prove, and at `N = 1`, where
`Ř = 1`.

## Base ring (§7c)

Any commutative ring. `q` and `ρ` are given with their inverses, and no element `q - q⁻¹` or
quantum integer has to be invertible.

-- Ref: [faddeev-reshetikhin-takhtajan1988] "Quantization of Lie groups and Lie algebras"
-- Ref: [klimyk-schmudgen1997] "Quantum Groups and Their Representations", §8.4
-/

namespace QOU.KohnoBCD.RMatrixBraid

open TensorProduct PairExtension

variable {R : Type*} [CommRing R] {N : ℕ}

/-- The standard basis vector `e_i`. -/
noncomputable abbrev e (i : Fin N) : Fin N → R := Pi.basisFun R (Fin N) i

/-- The value of `Ř` on `e_a ⊗ e_b`. -/
noncomputable def rVal (q q' : R) (d : Fin N → Rˣ) (a b : Fin N) :
    (Fin N → R) ⊗[R] (Fin N → R) :=
  if b = a.rev then
    (if a = b then 1 else q') • e b ⊗ₜ e a + (if a < b then q - q' else 0) • e a ⊗ₜ e b
      - (q - q') • ∑ i, if a < i then ((d i * (d a)⁻¹ : Rˣ) : R) • e i.rev ⊗ₜ e i else 0
  else (if a = b then q else 1) • e b ⊗ₜ e a + (if a < b then q - q' else 0) • e a ⊗ₜ e b

/-- `Ř` on `R^N ⊗ R^N`. -/
noncomputable def rMat (q q' : R) (d : Fin N → Rˣ) : Module.End R ((Fin N → R) ⊗[R] (Fin N → R)) :=
  ((Pi.basisFun R (Fin N)).tensorProduct (Pi.basisFun R (Fin N))).constr R
    fun p => rVal q q' d p.1 p.2

/-- The invariant tensor `Σ_i d_i e_{i'} ⊗ e_i`. -/
noncomputable def cupT (d : Fin N → Rˣ) : (Fin N → R) ⊗[R] (Fin N → R) :=
  ∑ i, (d i : R) • e i.rev ⊗ₜ e i

/-- The invariant form, `e_a ⊗ e_b ↦ d_a⁻¹` for `b = a'` and `0` otherwise. -/
noncomputable def capT (d : Fin N → Rˣ) : (Fin N → R) ⊗[R] (Fin N → R) →ₗ[R] R :=
  ((Pi.basisFun R (Fin N)).tensorProduct (Pi.basisFun R (Fin N))).constr R
    fun p => if p.2 = p.1.rev then (((d p.1)⁻¹ : Rˣ) : R) else 0

lemma rMat_apply (q q' : R) (d : Fin N → Rˣ) (a b : Fin N) :
    rMat q q' d (e a ⊗ₜ e b) = rVal q q' d a b := by
  rw [← Module.Basis.tensorProduct_apply, rMat, Module.Basis.constr_basis]

lemma capT_apply (d : Fin N → Rˣ) (a b : Fin N) :
    capT d (e a ⊗ₜ e b) = if b = a.rev then (((d a)⁻¹ : Rˣ) : R) else 0 := by
  rw [← Module.Basis.tensorProduct_apply, capT, Module.Basis.constr_basis]

lemma tensor_ext {M : Type*} [AddCommGroup M] [Module R M]
    {g h : (Fin N → R) ⊗[R] (Fin N → R) →ₗ[R] M}
    (H : ∀ a b, g (e a ⊗ₜ e b) = h (e a ⊗ₜ e b)) : g = h :=
  ((Pi.basisFun R (Fin N)).tensorProduct (Pi.basisFun R (Fin N))).ext fun p => by
    rw [Module.Basis.tensorProduct_apply]; exact H _ _

/-! ### The outer pair -/

/-- The inner indices `1, …, N` of `0, …, N + 1`. -/
def inn (i : Fin N) : Fin (N + 2) := i.castSucc.succ

lemma inn_val (i : Fin N) : (inn i : ℕ) = i + 1 := rfl
lemma rev_inn (i : Fin N) : (inn i).rev = inn i.rev := by
  ext; simp only [Fin.val_rev, inn_val]; omega
lemma inn_inj {i j : Fin N} : inn i = inn j ↔ i = j := by
  simp only [Fin.ext_iff, inn_val]; omega
lemma inn_lt {i j : Fin N} : inn i < inn j ↔ i < j := by
  simp only [Fin.lt_def, inn_val]; omega

lemma sum_outer {M : Type*} [AddCommMonoid M] (g : Fin (N + 2) → M) :
    ∑ i, g i = g 0 + (∑ i, g (inn i) + g (Fin.last _)) := by
  rw [Fin.sum_univ_succ, Fin.sum_univ_castSucc]; rfl

/-- The inclusion of the inner coordinates. -/
noncomputable def incl : (Fin N → R) →ₗ[R] (Fin (N + 2) → R) :=
  (Pi.basisFun R (Fin N)).constr R fun i => e (inn i)

lemma incl_e (i : Fin N) : incl (R := R) (e i) = e (inn i) := Module.Basis.constr_basis _ _ _ _

/-- The inner weights, normalised by the outermost one. -/
def dIn (d : Fin (N + 2) → Rˣ) (i : Fin N) : Rˣ := (d 0)⁻¹ * d (inn i)

lemma map_incl (a b : Fin N) : TensorProduct.map incl incl (e a ⊗ₜ[R] e b) =
    e (inn a) ⊗ₜ[R] e (inn b) := by
  rw [TensorProduct.map_tmul, incl_e, incl_e]

lemma exists_outer (v : Fin (N + 2) → R) :
    ∃ (a b : R) (w : Fin N → R), v = a • e 0 + b • e (Fin.last _) + incl w := by
  refine ⟨v 0, v (Fin.last _), fun i => v (inn i), ?_⟩
  have hv := (Pi.basisFun R (Fin (N + 2))).sum_repr v
  have hw := (Pi.basisFun R (Fin N)).sum_repr fun i => v (inn i)
  rw [← hw, map_sum]
  conv_lhs => rw [← hv, sum_outer]
  simp only [Pi.basisFun_repr, map_smul]
  rw [add_assoc, add_comm (∑ i, _)]
  congr 2
  exact Finset.sum_congr rfl fun i _ => congrArg _ (incl_e i).symm

lemma rVal_ne (q q' : R) (d : Fin N → Rˣ) {a b : Fin N} (h : b ≠ a.rev) : rVal q q' d a b =
    (if a = b then q else 1) • e b ⊗ₜ e a + (if a < b then q - q' else 0) • e a ⊗ₜ e b :=
  if_neg h

/-- `Ř` on `R^{N+2}` extends the inner `Ř` by the pair `e_0, e_{N+1}`. -/
theorem isPairExtension (q q' r r' : R) (d : Fin (N + 2) → Rˣ)
    (h1 : ((d (Fin.last _) : Rˣ) : R) = r * q' * (d 0 : Rˣ))
    (h2 : r * q' * (r' * q) = 1) :
    IsPairExtension q q' r r' incl (e 0) (e (Fin.last _)) (rMat q q' (dIn d)) (cupT (dIn d))
      (capT (dIn d)) (rMat q q' d) (((d 0)⁻¹ : Rˣ).1 • cupT d) ((d 0 : R) • capT d) := by
  have r0 : (0 : Fin (N + 2)).rev = Fin.last _ := Fin.rev_zero _
  have rl : (Fin.last (N + 1)).rev = 0 := Fin.rev_last _
  have i0 (i : Fin N) : inn i ≠ 0 := Fin.succ_ne_zero _
  have il (i : Fin N) : inn i ≠ Fin.last _ := by
    simp only [ne_eq, Fin.ext_iff, inn_val, Fin.val_last]; omega
  have l0 (i : Fin N) : 0 < inn i := Fin.succ_pos _
  have ll (i : Fin N) : inn i < Fin.last _ := lt_of_le_of_ne (Fin.le_last _) (il i)
  have h0l : (0 : Fin (N + 2)) < Fin.last _ := Fin.last_pos
  have hdl : (((d (Fin.last _)) * (d 0)⁻¹ : Rˣ) : R) = r * q' := by
    rw [Units.val_mul, h1, mul_assoc, Units.mul_inv, mul_one]
  have hld : (((d (Fin.last _))⁻¹ * (d 0) : Rˣ) : R) = r' * q := by
    have : ((d (Fin.last _) * (d 0)⁻¹ : Rˣ) : R) * (((d (Fin.last _))⁻¹ * (d 0) : Rˣ) : R) = 1 := by
      rw [← Units.val_mul, mul_mul_mul_comm, mul_inv_cancel, inv_mul_cancel, one_mul,
        Units.val_one]
    rw [hdl] at this
    linear_combination (r' * q) * this - ((d (Fin.last _))⁻¹ * (d 0) : Rˣ).1 * h2
  have hsum : TensorProduct.map incl incl (cupT (dIn d)) =
      ∑ i : Fin N, ((d (inn i) * (d 0)⁻¹ : Rˣ) : R) • e (inn i).rev ⊗ₜ[R] e (inn i) := by
    simp only [cupT, map_sum, map_smul, map_incl, rev_inn, dIn, mul_comm (d 0)⁻¹]
  have basis {M : Type _} [AddCommGroup M] [Module R M] {g h : (Fin N → R) →ₗ[R] M}
      (H : ∀ i, g (e i) = h (e i)) (w) : g w = h w :=
    LinearMap.congr_fun ((Pi.basisFun R (Fin N)).ext H) w
  constructor
  case span => exact exists_outer
  case ee => rw [rMat_apply, rVal_ne _ _ _ (by rw [r0]; exact h0l.ne)]; simp
  case ff => rw [rMat_apply, rVal_ne _ _ _ (by rw [rl]; exact h0l.ne')]; simp
  case ew =>
    refine basis (g := rMat q q' d ∘ₗ TensorProduct.mk R _ _ (e 0) ∘ₗ incl)
      (h := (TensorProduct.mk R _ _).flip (e 0) ∘ₗ incl +
        (q - q') • (TensorProduct.mk R _ _ (e 0) ∘ₗ incl)) fun i => ?_
    simp [-Pi.basisFun_apply, incl_e, rMat_apply, rVal_ne, r0, il, l0, (i0 i).symm]
  case we =>
    refine basis (g := rMat q q' d ∘ₗ (TensorProduct.mk R _ _).flip (e 0) ∘ₗ incl)
      (h := TensorProduct.mk R _ _ (e 0) ∘ₗ incl) fun i => ?_
    simp [-Pi.basisFun_apply, incl_e, rMat_apply, rVal_ne, rev_inn, i0, (i0 _).symm]
  case wf =>
    refine basis (g := rMat q q' d ∘ₗ (TensorProduct.mk R _ _).flip (e (Fin.last _)) ∘ₗ incl)
      (h := TensorProduct.mk R _ _ (e (Fin.last _)) ∘ₗ incl +
        (q - q') • ((TensorProduct.mk R _ _).flip (e (Fin.last _)) ∘ₗ incl)) fun i => ?_
    simp [-Pi.basisFun_apply, incl_e, rMat_apply, rVal_ne, rev_inn, il, (il _).symm, ll]
  case fw =>
    refine basis (g := rMat q q' d ∘ₗ TensorProduct.mk R _ _ (e (Fin.last _)) ∘ₗ incl)
      (h := (TensorProduct.mk R _ _).flip (e (Fin.last _)) ∘ₗ incl) fun i => ?_
    simp [-Pi.basisFun_apply, incl_e, rMat_apply, rVal_ne, rl, i0, (il i).symm, (ll i).not_gt]
  case fe =>
    rw [rMat_apply, rVal, if_pos rl.symm, if_neg h0l.ne', if_neg h0l.not_gt,
      Finset.sum_eq_zero fun i _ => if_neg (Fin.le_last i).not_gt]
    simp
  case ef =>
    rw [rMat_apply, rVal, if_pos r0.symm, if_neg h0l.ne, if_pos h0l, sum_outer,
      if_neg (lt_irrefl _), if_pos h0l, hsum, hdl, rl, zero_add]
    simp only [l0, if_true]
  case ww =>
    refine fun x => LinearMap.congr_fun (f := rMat q q' d ∘ₗ TensorProduct.map incl incl)
      (g := TensorProduct.map incl incl ∘ₗ rMat q q' (dIn d) - ((q - q') * (r * q')) •
        (LinearMap.toSpanSingleton R _ (e 0 ⊗ₜ e (Fin.last _)) ∘ₗ capT (dIn d)))
      (tensor_ext fun a b => ?_) x |>.trans (by simp [mul_smul])
    simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.smul_apply, map_incl,
      rMat_apply, capT_apply, LinearMap.toSpanSingleton_apply]
    by_cases hb : b = a.rev
    · have hb' : inn b = (inn a).rev := by rw [hb, rev_inn]
      rw [rVal, rVal, if_pos hb, if_pos hb', if_pos hb, sum_outer, if_neg (l0 a).not_gt,
        if_pos (ll a), rl, zero_add]
      simp only [inn_inj, inn_lt, map_add, map_sub, map_smul, map_sum, map_incl, apply_ite
        (TensorProduct.map incl incl), map_zero, rev_inn]
      have e1 : ((d (Fin.last _) * (d (inn a))⁻¹ : Rˣ) : R) =
          r * q' * (((dIn d a)⁻¹ : Rˣ) : R) := by
        rw [← hdl, ← Units.val_mul, dIn, mul_inv, inv_inv, mul_assoc, inv_mul_cancel_left]
      have e2 (i : Fin N) : dIn d i * (dIn d a)⁻¹ = d (inn i) * (d (inn a))⁻¹ := by
        rw [dIn, dIn, mul_inv, inv_inv, mul_mul_mul_comm, inv_mul_cancel, one_mul]
      simp only [e1, e2]
      module
    · have hb' : inn b ≠ (inn a).rev := by rw [rev_inn, ne_eq, inn_inj]; exact hb
      rw [rVal_ne _ _ _ hb, rVal_ne _ _ _ hb', if_neg hb]
      simp only [inn_inj, inn_lt, map_add, map_smul, map_incl, zero_smul, smul_zero, sub_zero]
  case cup =>
    rw [hsum, cupT, sum_outer, r0, rl, smul_add, smul_add, Finset.smul_sum]
    simp only [smul_smul, ← Units.val_mul, mul_comm (d 0)⁻¹, mul_inv_cancel,
      Units.val_one, one_smul, hdl, add_assoc]
  case cap_ee => simp [-Pi.basisFun_apply, capT_apply, r0, h0l.ne]
  case cap_ff => simp [-Pi.basisFun_apply, capT_apply, rl, h0l.ne']
  case cap_ew =>
    refine basis (g := ((d 0 : R) • capT d) ∘ₗ TensorProduct.mk R _ _ (e 0) ∘ₗ incl) (h := 0)
      fun i => ?_
    simp [-Pi.basisFun_apply, incl_e, capT_apply, r0, il]
  case cap_we =>
    refine basis (g := ((d 0 : R) • capT d) ∘ₗ (TensorProduct.mk R _ _).flip (e 0) ∘ₗ incl)
      (h := 0) fun i => ?_
    simp [-Pi.basisFun_apply, incl_e, capT_apply, rev_inn, (i0 _).symm]
  case cap_wf =>
    refine basis (g := ((d 0 : R) • capT d) ∘ₗ (TensorProduct.mk R _ _).flip (e (Fin.last _)) ∘ₗ
      incl) (h := 0) fun i => ?_
    simp [-Pi.basisFun_apply, incl_e, capT_apply, rev_inn, (il _).symm]
  case cap_fw =>
    refine basis (g := ((d 0 : R) • capT d) ∘ₗ TensorProduct.mk R _ _ (e (Fin.last _)) ∘ₗ incl)
      (h := 0) fun i => ?_
    simp [-Pi.basisFun_apply, incl_e, capT_apply, rl, i0]
  case cap_fe =>
    rw [LinearMap.smul_apply, capT_apply, if_pos rl.symm, smul_eq_mul, ← hld, Units.val_mul,
      mul_comm]
  case cap_ef =>
    rw [LinearMap.smul_apply, capT_apply, if_pos r0.symm, smul_eq_mul, Units.mul_inv]
  case cap_ww =>
    refine fun x => LinearMap.congr_fun (f := ((d 0 : R) • capT d) ∘ₗ TensorProduct.map incl incl)
      (tensor_ext fun a b => ?_) x
    simp only [LinearMap.comp_apply, LinearMap.smul_apply, map_incl, capT_apply, rev_inn, inn_inj]
    split_ifs
    · rw [smul_eq_mul, ← Units.val_mul, dIn, mul_inv, inv_inv]
    · rw [smul_zero]

/-! ### Every `N` -/

lemma subsingleton_tmul {M M' : Type*} [AddCommGroup M] [Module R M] [AddCommGroup M']
    [Module R M'] [Subsingleton M] : Subsingleton (M ⊗[R] M') :=
  subsingleton_of_forall_eq 0 fun x => by
    induction x using TensorProduct.induction_on with
    | zero => rfl
    | tmul a b => rw [Subsingleton.elim a 0, zero_tmul]
    | add a b ha hb => rw [ha, hb, add_zero]

/-- **All the relations for every `N`.** -/
theorem isBMW (q q' ρ ρ' : R) (hq : q * q' = 1) (hρ : ρ * ρ' = 1) (h0 : q - q' + ρ' - ρ = 0) :
    ∀ (N : ℕ) (_ : Odd N → ρ = q) (d : Fin N → Rˣ)
      (_ : ∀ i : Fin N, i < i.rev → (d i.rev : R) * q ^ ((i.rev : ℕ) - i) = ρ * d i),
      IsBMW q q' (ρ * q' ^ N) (ρ' * q ^ N) (rMat q q' d) (cupT d) (capT d)
  | 0, _, d, _ => by
    have hs : Subsingleton ((Fin 0 → R) ⊗[R] (Fin 0 → R)) := subsingleton_tmul
    have hs3 : Subsingleton (((Fin 0 → R) ⊗[R] (Fin 0 → R)) ⊗[R] (Fin 0 → R)) :=
      subsingleton_tmul
    have hb (x) : capT d x = 0 := by rw [Subsingleton.elim x 0, map_zero]
    exact
      { braid := fun _ => Subsingleton.elim _ _
        map_cup := Subsingleton.elim _ _
        cap_map := fun x => by rw [hb, hb, mul_zero]
        skein := fun _ => Subsingleton.elim _ _
        loop := by rw [hb]; linear_combination -h0
        zig := fun _ => Subsingleton.elim _ _
        zag := fun _ => Subsingleton.elim _ _
        slide_cup := fun _ => Subsingleton.elim _ _
        slide_cap := fun _ => Subsingleton.elim _ _ }
  | 1, hN, d, _ => by
    obtain rfl := hN odd_one
    have fin1 (a : Fin 1) : a = 0 := Subsingleton.elim _ _
    have hT : rMat ρ q' d = LinearMap.id := tensor_ext fun a b => by
      rw [fin1 a, fin1 b, rMat_apply, rVal, if_pos rfl, if_pos rfl, if_neg (lt_irrefl _)]
      simp
    have hΩ : cupT d = (d 0 : R) • e 0 ⊗ₜ e 0 := by
      rw [cupT, Fin.sum_univ_one]; rfl
    have hβ : capT d (e 0 ⊗ₜ e 0) = ((d 0)⁻¹ : Rˣ) := by
      rw [capT_apply, if_pos (Subsingleton.elim _ _)]
    have hu : (d 0 : R) * ((d 0)⁻¹ : Rˣ) = 1 := Units.mul_inv _
    have hl1 : leg1 (rMat ρ q' d) = LinearMap.id := by rw [hT, leg1, LinearMap.rTensor_id]
    have hl2 : leg2 (rMat ρ q' d) = LinearMap.id := by
      rw [hT, leg2, LinearMap.lTensor_id]; ext; rfl
    have hc : cup1 (cupT d) = cup2 (cupT d) := (Pi.basisFun R (Fin 1)).ext fun i => by
      rw [fin1 i, cup1_eq, cup2_eq, hΩ, map_smul, map_smul]; rfl
    have hz : cap1 (capT d) ∘ₗ cup2 (cupT d) = LinearMap.id :=
      (Pi.basisFun R (Fin 1)).ext fun i => by
        rw [fin1 i, LinearMap.comp_apply, cup2_eq, hΩ, map_smul, map_smul, pre_tmul, cap1_tmul, hβ,
          smul_smul, hu, one_smul]; rfl
    have hk : cap1 (capT d) = cap2 (capT d) := by
      refine TensorProduct.ext (tensor_ext fun a b => (Pi.basisFun R (Fin 1)).ext fun c => ?_)
      rw [fin1 a, fin1 b, fin1 c]; rfl
    have hsk (x) : capT d x • cupT d = x := LinearMap.congr_fun
      (f := LinearMap.toSpanSingleton R _ (cupT d) ∘ₗ capT d) (g := LinearMap.id)
      (tensor_ext fun a b => by
        rw [fin1 a, fin1 b, LinearMap.comp_apply, hβ, hΩ, LinearMap.toSpanSingleton_apply,
          smul_smul, mul_comm, hu, one_smul]; rfl) x
    have h1 : ρ * q' ^ 1 = 1 := by rw [pow_one, hq]
    have h1' : ρ' * ρ ^ 1 = 1 := by rw [pow_one, mul_comm, hρ]
    have hz' (w) : cap1 (capT d) (cup2 (cupT d) w) = w := LinearMap.congr_fun hz w
    rw [h1, h1']
    exact
      { braid := fun x => by rw [hl1, hl2]
        map_cup := by rw [hT, one_smul]; rfl
        cap_map := fun x => by rw [hT, one_mul]; rfl
        skein := fun x => by
          rw [hT, LinearMap.id_apply, LinearMap.id_apply, mul_one, mul_smul, hsk]; module
        loop := by rw [hΩ, map_smul, hβ, smul_eq_mul, hu]; ring
        zig := hz'
        zag := fun w => by rw [← hk, hc, hz']
        slide_cup := fun w => by rw [hl1, hl2, hc]; exact (sub_add_cancel _ _).symm
        slide_cap := fun x => by rw [hl1, hl2, hk]; exact (sub_add_cancel _ _).symm }
  | N + 2, hN, d, hd => by
    have hq' (n : ℕ) : q ^ n * q' ^ n = 1 := by rw [← mul_pow, hq, one_pow]
    have ih := isBMW q q' ρ ρ' hq hρ h0 N (fun h => hN (by simpa [Nat.odd_add] using h)) (dIn d)
      fun i hi => by
        have := hd (inn i) (by rw [rev_inn, inn_lt]; exact hi)
        simp only [rev_inn, inn_val, Nat.add_sub_add_right] at this
        rw [dIn, dIn, Units.val_mul, Units.val_mul]
        linear_combination (((d 0)⁻¹ : Rˣ) : R) * this
    have hr : ρ * q' ^ N * (ρ' * q ^ N) = 1 := by
      linear_combination ρ * ρ' * hq' N + hρ
    have E := isPairExtension q q' (ρ * q' ^ N) (ρ' * q ^ N) d (by
      have := hd 0 (by rw [Fin.rev_zero]; exact Fin.last_pos)
      simp only [Fin.rev_zero, Fin.val_last, Fin.val_zero, Nat.sub_zero] at this
      linear_combination q' ^ (N + 1) * this - (d (Fin.last _) : R) * hq' (N + 1))
      (by linear_combination hr * q * q' + hq)
    have := (E.isBMW ih hq hr).rescale (d 0)
    rw [smul_smul, smul_smul, Units.mul_inv, Units.inv_mul, one_smul, one_smul] at this
    rwa [mul_assoc, ← pow_add, mul_assoc, ← pow_add] at this

/-- `Ř` is invertible, with inverse `Ř - (q - q⁻¹)(1 - Ω ∘ β)`. -/
theorem isUnit_rMat {q q' ρ ρ' : R} (hq : q * q' = 1) (hρ : ρ * ρ' = 1)
    (h0 : q - q' + ρ' - ρ = 0) (hN : Odd N → ρ = q) (d : Fin N → Rˣ)
    (hd : ∀ i : Fin N, i < i.rev → (d i.rev : R) * q ^ ((i.rev : ℕ) - i) = ρ * d i) :
    IsUnit (rMat q q' d) := by
  have h := isBMW q q' ρ ρ' hq hρ h0 N hN d hd
  let S : Module.End R ((Fin N → R) ⊗[R] (Fin N → R)) :=
    rMat q q' d - (q - q') • (1 : Module.End R _)
      + (q - q') • (LinearMap.toSpanSingleton R _ (cupT d) ∘ₗ capT d)
  refine ⟨⟨rMat q q' d, S, LinearMap.ext fun x => ?_, LinearMap.ext fun x => ?_⟩, rfl⟩
  · simp only [S, Module.End.mul_apply, LinearMap.add_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, Module.End.one_apply, LinearMap.comp_apply,
      LinearMap.toSpanSingleton_apply, map_add, map_sub, map_smul, h.skein, h.map_cup]
    module
  · simp only [S, Module.End.mul_apply, LinearMap.add_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, Module.End.one_apply, LinearMap.comp_apply,
      LinearMap.toSpanSingleton_apply, h.skein, h.cap_map]
    module

section Braid

universe u

variable {K : Type u} [CommRing K]

/-- **The braid relation for every `N`.** `(Ř ⊗ 1)(1 ⊗ Ř)(Ř ⊗ 1) = (1 ⊗ Ř)(Ř ⊗ 1)(1 ⊗ Ř)` on
`K^N ⊗ K^N ⊗ K^N`, over any commutative ring, for every system of unit weights with
`d_{i'} q^{i' - i} = ρ d_i` (`i < i'`), where `ρ` is a unit with `ρ - ρ⁻¹ = q - q⁻¹`, and `ρ = q`
when `N` is odd. The orthogonal case is `ρ = q`, the symplectic case `ρ = -q⁻¹`. -/
theorem rMat_isBraiding {q q' ρ ρ' : K} (hq : q * q' = 1) (hρ : ρ * ρ' = 1)
    (h0 : q - q' + ρ' - ρ = 0) (hN : Odd N → ρ = q) (d : Fin N → Kˣ)
    (hd : ∀ i : Fin N, i < i.rev → (d i.rev : K) * q ^ ((i.rev : ℕ) - i) = ρ * d i) :
    HeckeTemperleyLieb.YangBaxterBraidAction.IsBraiding (rMat q q' d) :=
  LinearMap.ext (isBMW q q' ρ ρ' hq hρ h0 N hN d hd).braid

/-- `s^{2ρ_i}` for `so(N)`: `2ρ_i = N - 2i - 2`, `0`, `N - 2i` for `i < i'`, `i = i'`, `i > i'`,
with `i` counted from `0`. -/
def soWeight (s : Kˣ) (i : Fin N) : Kˣ :=
  if i < i.rev then s ^ ((N : ℤ) - 2 * i - 2) else if i = i.rev then 1 else s ^ ((N : ℤ) - 2 * i)

/-- `ε_i s^{2ρ_i}` for `sp(N)`: `s^{N - 2i}` for `i < i'` and `-s^{N - 2i - 2}` otherwise, with `i`
counted from `0`. -/
def spWeight (s : Kˣ) (i : Fin N) : Kˣ :=
  if i < i.rev then s ^ ((N : ℤ) - 2 * i) else -s ^ ((N : ℤ) - 2 * i - 2)

lemma soWeight_rev (s : Kˣ) (i : Fin N) (h : i < i.rev) :
    ((soWeight s i.rev : Kˣ) : K) * (s ^ 2 : Kˣ).1 ^ ((i.rev : ℕ) - i) =
      (s ^ 2 : Kˣ).1 * soWeight s i := by
  have hv : (i.rev : ℕ) = N - (i + 1) := Fin.val_rev i
  have hi := i.isLt
  have hl : (i : ℕ) < i.rev := h
  rw [soWeight, soWeight, Fin.rev_rev, if_neg h.not_gt, if_neg h.ne', if_pos h,
    ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul, ← pow_mul, ← zpow_natCast,
    ← zpow_natCast, ← zpow_add, ← zpow_add]
  congr 2
  omega

lemma spWeight_rev (s : Kˣ) (i : Fin N) (h : i < i.rev) :
    ((spWeight s i.rev : Kˣ) : K) * (s ^ 2 : Kˣ).1 ^ ((i.rev : ℕ) - i) =
      (-(s ^ 2)⁻¹ : Kˣ).1 * spWeight s i := by
  have hv : (i.rev : ℕ) = N - (i + 1) := Fin.val_rev i
  have hi := i.isLt
  have hl : (i : ℕ) < i.rev := h
  rw [spWeight, spWeight, Fin.rev_rev, if_neg h.not_gt, if_pos h,
    ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul, ← pow_mul, ← zpow_natCast,
    ← zpow_natCast, ← zpow_neg, neg_mul, neg_mul, ← zpow_add, ← zpow_add]
  congr 3
  omega

/-- **`so(N)`, every `N`**: the vector `Ř` satisfies the braid relation over every commutative
ring with a unit `s`, `q = s²`. -/
theorem so_isBraiding (s : Kˣ) (N : ℕ) :
    HeckeTemperleyLieb.YangBaxterBraidAction.IsBraiding
      (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (soWeight (N := N) s)) :=
  rMat_isBraiding (Units.mul_inv _) (Units.mul_inv _) (by ring) (fun _ => rfl) _ (soWeight_rev s)

/-- **`sp(N)`, every even `N`**: the vector `Ř` satisfies the braid relation over every
commutative ring with a unit `s`, `q = s²`. -/
theorem sp_isBraiding (s : Kˣ) {N : ℕ} (hN : Even N) :
    HeckeTemperleyLieb.YangBaxterBraidAction.IsBraiding
      (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (spWeight (N := N) s)) :=
  rMat_isBraiding (ρ := (-(s ^ 2)⁻¹ : Kˣ).1) (ρ' := (-(s ^ 2) : Kˣ).1) (Units.mul_inv _)
    (by rw [← Units.val_mul, neg_mul_neg, inv_mul_cancel, Units.val_one])
    (by rw [Units.val_neg, Units.val_neg]; ring)
    (fun h => absurd hN (Nat.not_even_iff_odd.mpr h)) _ (spWeight_rev s)

theorem so_isUnit (s : Kˣ) (N : ℕ) :
    IsUnit (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (soWeight (N := N) s)) :=
  isUnit_rMat (Units.mul_inv _) (Units.mul_inv _) (by ring) (fun _ => rfl) _ (soWeight_rev s)

theorem sp_isUnit (s : Kˣ) {N : ℕ} (hN : Even N) :
    IsUnit (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (spWeight (N := N) s)) :=
  isUnit_rMat (ρ := (-(s ^ 2)⁻¹ : Kˣ).1) (ρ' := (-(s ^ 2) : Kˣ).1) (Units.mul_inv _)
    (by rw [← Units.val_mul, neg_mul_neg, inv_mul_cancel, Units.val_one])
    (by rw [Units.val_neg, Units.val_neg]; ring)
    (fun h => absurd hN (Nat.not_even_iff_odd.mpr h)) _ (spWeight_rev s)

end Braid

end QOU.KohnoBCD.RMatrixBraid
