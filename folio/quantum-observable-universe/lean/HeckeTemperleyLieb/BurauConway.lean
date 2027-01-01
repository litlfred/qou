import HeckeTemperleyLieb.BlockDeterminant
import HeckeTemperleyLieb.FunctionOperators
import HeckeTemperleyLieb.SkeinTraceValues
import Mathlib.Algebra.Polynomial.Laurent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Conway polynomial of a closed braid is a Burau determinant

The Burau representation acts on the functions `f` of `0, …, m`: a generator `σᵢ` adds `f(i) − f(i + 1)` times the vector `−t eᵢ + eᵢ₊₁`,
with `t = s²`. Every `B(b)` fixes the function `1` and the functional `f ↦ ∑ t^j f(j)`. So it commutes with their product `E`. Over every
commutative ring and for every number of strands,

  `(−s)^{−e} det(1 − B(b) + E) = (−s)^{−m} (1 + t + … + t^m)² ∇(b)`,

with `e` the exponent sum and `∇` the Conway polynomial of the closed braid at `z = s − s⁻¹` (`burau_det`). This is Burau's theorem
of 1936 for the Alexander polynomial, without a choice of minor and without a division.

A generator is `1` plus an endomorphism of rank one, so `det(1 − A σ + E)` is affine in the coefficient of that endomorphism
(`det_add_smul_rankOne`); this is the skein relation (`det_burauN_cross`). It remains to compare values at unlinks
(`BraidSkein.eq_zero_of_increasing`): for a split strand there is the null vector `(t^{m+1}, …, t^{m+1}, −(1 + … + t^m))`.
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl.MarkovTraceAtOne

variable {R : Type*} [CommRing R]

/-- The vector of the rank-one part of a generator. -/
def burauVec (t : R) {m : ℕ} (i : Fin m) : Sp R (Fin (m + 1)) := fun a => if a = i.castSucc then -t else if a = i.succ then 1 else 0

/-- The functional of the rank-one part of a generator. -/
def burauFun {m : ℕ} (i : Fin m) : Sp R (Fin (m + 1)) →ₗ[R] R where
  toFun f := f i.castSucc - f i.succ
  map_add' f g := by simp only [Sp.add_apply]; ring
  map_smul' c f := by simp only [Sp.smul_apply, RingHom.id_apply, smul_eq_mul]; ring

theorem burauFun_apply {m : ℕ} (i : Fin m) (f : Sp R (Fin (m + 1))) : burauFun i f = f i.castSucc - f i.succ := rfl

theorem burauFun_vec {m : ℕ} (t : R) (i : Fin m) : burauFun i (burauVec t i) = -(1 + t) := by
  rw [burauFun_apply]; simp [burauVec, i.castSucc_lt_succ.ne']; ring

/-- The rank-one part of a generator. -/
def burauRank (t : R) {m : ℕ} (i : Fin m) : Op R (Fin (m + 1)) := (burauFun i).smulRight (burauVec t i)

theorem burauRank_apply (t : R) {m : ℕ} (i : Fin m) (f : Sp R (Fin (m + 1))) : burauRank t i f = burauFun i f • burauVec t i := rfl

theorem burauRank_mul (t : R) {m : ℕ} (i j : Fin m) :
    burauRank t i * burauRank t j = burauFun i (burauVec t j) • (burauFun j).smulRight (burauVec t i) := smulRight_mul _ _ _ _

theorem burauRank_sq (t : R) {m : ℕ} (i : Fin m) : burauRank t i * burauRank t i = (-(1 + t)) • burauRank t i := by
  rw [burauRank_mul, burauFun_vec]; rfl

/-- The Burau operator of a generator. -/
def burauGen (t : Rˣ) {m : ℕ} (i : Fin m) : (Op R (Fin (m + 1)))ˣ where
  val := 1 + burauRank (t : R) i
  inv := 1 + (↑t⁻¹ : R) • burauRank (t : R) i
  val_inv := by
    have h : (1 + burauRank (t : R) i) * (1 + (↑t⁻¹ : R) • burauRank (t : R) i) = 1 + (1 + ↑t⁻¹ + ↑t⁻¹ * -(1 + (t : R))) • burauRank (t : R) i := by
      rw [mul_add, mul_one, add_mul, one_mul, mul_smul_comm, burauRank_sq, smul_smul]; module
    rw [h, show (1 + ↑t⁻¹ + ↑t⁻¹ * -(1 + (t : R)) : R) = 0 by linear_combination -Units.inv_mul t, zero_smul, add_zero]
  inv_val := by
    have h : (1 + (↑t⁻¹ : R) • burauRank (t : R) i) * (1 + burauRank (t : R) i) = 1 + (1 + ↑t⁻¹ + ↑t⁻¹ * -(1 + (t : R))) • burauRank (t : R) i := by
      rw [mul_add, mul_one, add_mul, one_mul, smul_mul_assoc, burauRank_sq, smul_smul]; module
    rw [h, show (1 + ↑t⁻¹ + ↑t⁻¹ * -(1 + (t : R)) : R) = 0 by linear_combination -Units.inv_mul t, zero_smul, add_zero]

theorem burauRank_far (t : R) {m : ℕ} {i j : Fin m} (h : i.val + 2 ≤ j.val) :
    burauRank t i * burauRank t j = 0 ∧ burauRank t j * burauRank t i = 0 := by
  constructor <;> rw [burauRank_mul, burauFun_apply] <;>
    simp only [burauVec, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] <;>
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), sub_self, zero_smul]

theorem burauRank_near (t : R) {m : ℕ} {i j : Fin m} (h : i.val + 1 = j.val) :
    burauRank t i * burauRank t j * burauRank t i = t • burauRank t i
      ∧ burauRank t j * burauRank t i * burauRank t j = t • burauRank t j := by
  have e1 : burauFun i (burauVec t j) = t := by
    rw [burauFun_apply]; simp only [burauVec, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
    rw [if_neg (by omega), if_neg (by omega), if_pos (by omega)]; ring
  have e2 : burauFun j (burauVec t i) = 1 := by
    rw [burauFun_apply]; simp only [burauVec, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
    rw [if_neg (by omega), if_pos (by omega), if_neg (by omega), if_neg (by omega)]; ring
  constructor
  · rw [burauRank_mul, e1, smul_mul_assoc, burauRank, smulRight_mul, e2, one_smul]
  · rw [burauRank_mul, e2, one_smul, burauRank, smulRight_mul, e1]

/-- The (unreduced) Burau representation on `m + 1` strands. -/
def burauOp (t : Rˣ) (m : ℕ) : Braid m →* (Op R (Fin (m + 1)))ˣ :=
  lift (burauGen t)
    (fun i j h => by
      obtain ⟨e1, e2⟩ := burauRank_near (t : R) h
      have s1 := burauRank_sq (t : R) i
      have s2 := burauRank_sq (t : R) j
      ext1
      simp only [Units.val_mul, burauGen]
      set P := burauRank (t : R) i
      set Q := burauRank (t : R) j
      have l : (1 + P) * (1 + Q) * (1 + P) = 1 + 2 • P + Q + P * Q + Q * P + P * P + P * Q * P := by noncomm_ring
      have r : (1 + Q) * (1 + P) * (1 + Q) = 1 + 2 • Q + P + P * Q + Q * P + Q * Q + Q * P * Q := by noncomm_ring
      rw [l, r, e1, e2, s1, s2]
      module)
    (fun i j h => by
      obtain ⟨e1, e2⟩ := burauRank_far (t : R) h
      ext1
      simp only [Units.val_mul, burauGen]
      have l : ∀ P Q : Op R (Fin (m + 1)), (1 + P) * (1 + Q) = 1 + P + Q + P * Q := fun P Q => by
        noncomm_ring
      rw [l, l, e1, e2]
      abel)

variable {t : Rˣ}

theorem burauOp_σ {m : ℕ} (i : Fin m) : (burauOp t m (σ i) : Op R (Fin (m + 1))) = 1 + burauRank (t : R) i := by
  rw [burauOp, lift_σ]; rfl

theorem burauOp_σ_inv {m : ℕ} (i : Fin m) :
    (burauOp t m (σ i)⁻¹ : Op R (Fin (m + 1))) = 1 + (↑t⁻¹ : R) • burauRank (t : R) i := by
  rw [_root_.map_inv, burauOp, lift_σ]; rfl

theorem burauOp_mul_inv {m : ℕ} (x : Braid m) : (burauOp t m x : Op R (Fin (m + 1))) * burauOp t m x⁻¹ = 1 := by
  rw [← Units.val_mul, ← _root_.map_mul, mul_inv_cancel, _root_.map_one, Units.val_one]

theorem burauOp_inv_mul {m : ℕ} (x : Braid m) : (burauOp t m x⁻¹ : Op R (Fin (m + 1))) * burauOp t m x = 1 := by
  rw [← Units.val_mul, ← _root_.map_mul, inv_mul_cancel, _root_.map_one, Units.val_one]

/-- The function with the constant value one. -/
def oneFn (R : Type*) [CommRing R] (X : Type*) : Sp R X := fun _ => 1

/-- The functional `f ↦ ∑ t^j f(j)`. -/
def powFun (t : R) (m : ℕ) : Sp R (Fin (m + 1)) →ₗ[R] R where
  toFun f := ∑ j : Fin (m + 1), t ^ (j : ℕ) * f j
  map_add' f g := by simp only [Sp.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    simp only [Sp.smul_apply, RingHom.id_apply, smul_eq_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

theorem powFun_apply (t : R) (m : ℕ) (f : Sp R (Fin (m + 1))) : powFun t m f = ∑ j : Fin (m + 1), t ^ (j : ℕ) * f j := rfl

theorem powFun_vec {m : ℕ} (t : R) (i : Fin m) : powFun t m (burauVec t i) = 0 := by
  have : ∀ a : Fin (m + 1), t ^ (a : ℕ) * burauVec t i a
      = (if a = i.castSucc then -t ^ ((a : ℕ) + 1) else 0) + (if a = i.succ then t ^ (a : ℕ) else 0) := fun a => by
    unfold burauVec
    by_cases h : a = i.castSucc
    · subst h; simp [i.castSucc_lt_succ.ne]; ring
    · by_cases h' : a = i.succ <;> simp [h, h', i.castSucc_lt_succ.ne']
  rw [powFun_apply, Finset.sum_congr rfl fun a _ => this a, Finset.sum_add_distrib]
  simp

/-- Every Burau operator fixes the function `1`. -/
theorem burauOp_one {m : ℕ} (b : Braid m) : (burauOp t m b : Op R (Fin (m + 1))) (oneFn R _) = oneFn R _ := by
  induction b using braid_induction with
  | hσ i => rw [burauOp_σ, LinearMap.add_apply, burauRank_apply, burauFun_apply]; simp [oneFn]
  | h1 => rw [_root_.map_one]; rfl
  | hmul x y hx hy => rw [_root_.map_mul, Units.val_mul, Module.End.mul_apply, hy, hx]
  | hinv x hx => conv_lhs => rw [← hx, ← Module.End.mul_apply, burauOp_inv_mul, Module.End.one_apply]

/-- Every Burau operator fixes the functional `f ↦ ∑ t^j f(j)`. -/
theorem powFun_burauOp {m : ℕ} (b : Braid m) : ∀ f, powFun (t : R) m ((burauOp t m b : Op R (Fin (m + 1))) f) = powFun (t : R) m f := by
  induction b using braid_induction with
  | hσ i => intro f; rw [burauOp_σ, LinearMap.add_apply, map_add, burauRank_apply, map_smul, powFun_vec, smul_zero, add_zero]; rfl
  | h1 => intro f; rw [_root_.map_one]; rfl
  | hmul x y hx hy => intro f; rw [_root_.map_mul, Units.val_mul, Module.End.mul_apply, hx, hy]
  | hinv x hx => intro f; rw [← hx, ← Module.End.mul_apply, burauOp_mul_inv, Module.End.one_apply]

/-- The operator `1 − B(b) + E`, with `E f = (∑ t^j f(j)) · 1`. -/
def burauN (t : Rˣ) (m : ℕ) (b : Braid m) : Op R (Fin (m + 1)) :=
  1 - (burauOp t m b : Op R (Fin (m + 1))) + (powFun (t : R) m).smulRight (oneFn R _)

/-! ## The skein relation -/

theorem det_burauN_cross {m : ℕ} (β γ : Braid m) (i : Fin m) :
    (burauN t m (β * σ i * γ)).det - (t : R) * (burauN t m (β * (σ i)⁻¹ * γ)).det = (1 - (t : R)) * (burauN t m (β * γ)).det := by
  obtain ⟨K, hK⟩ : ∃ K : R, ∀ c : R, (burauN t m (β * γ) + c • (burauFun i ∘ₗ (burauOp t m γ : Op R (Fin (m + 1)))).smulRight
      ((burauOp t m β : Op R (Fin (m + 1))) (burauVec (t : R) i))).det = (burauN t m (β * γ)).det + c * K :=
    ⟨_, fun c => det_add_smul_rankOne _ _ _ c⟩
  have h : ∀ (g : Braid m) (c : R), (burauOp t m g : Op R (Fin (m + 1))) = 1 + c • burauRank (t : R) i →
      burauN t m (β * g * γ) = burauN t m (β * γ) + (-c) • (burauFun i ∘ₗ (burauOp t m γ : Op R (Fin (m + 1)))).smulRight
        ((burauOp t m β : Op R (Fin (m + 1))) (burauVec (t : R) i)) := fun g c hg => by
    rw [burauN, burauN, _root_.map_mul, _root_.map_mul, _root_.map_mul, Units.val_mul, Units.val_mul, Units.val_mul, hg, burauRank,
      mul_add, mul_one, add_mul, mul_smul_comm, smul_mul_assoc, mul_smulRight, smulRight_mul_op, neg_smul]
    abel
  have h1 := h (σ i) 1 (by rw [burauOp_σ, one_smul])
  have h2 := h (σ i)⁻¹ ↑t⁻¹ (burauOp_σ_inv i)
  rw [h1, h2, hK, hK]
  linear_combination (K : R) * Units.mul_inv t

/-! ## A split strand -/

/-- A function on `0, …, n` as a function on `0, …, n − 1` and its last value. -/
def splitLast (R : Type*) [CommRing R] (n : ℕ) : Sp R (Fin (n + 1)) ≃ₗ[R] Sp R (Fin n) × R where
  toFun f := (fun i => f i.castSucc, f (Fin.last n))
  invFun x := Fin.lastCases (motive := fun _ => R) x.2 x.1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by ext i; induction i using Fin.lastCases <;> simp
  right_inv x := by ext <;> simp

theorem splitLast_apply {n : ℕ} (f : Sp R (Fin (n + 1))) : splitLast R n f = (fun i => f i.castSucc, f (Fin.last n)) := rfl

@[simp] theorem splitLast_symm_cast {n : ℕ} (x : Sp R (Fin n) × R) (i : Fin n) : (splitLast R n).symm x i.castSucc = x.1 i :=
  congrFun (congrArg Prod.fst ((splitLast R n).apply_symm_apply x)) i

@[simp] theorem splitLast_symm_last {n : ℕ} (x : Sp R (Fin n) × R) : (splitLast R n).symm x (Fin.last n) = x.2 :=
  congrArg Prod.snd ((splitLast R n).apply_symm_apply x)

/-- An operator, extended by the identity on one more value. -/
def padOp (n : ℕ) : Op R (Fin n) →* Op R (Fin (n + 1)) where
  toFun X := (splitLast R n).symm.toLinearMap ∘ₗ blk X 0 0 1 ∘ₗ (splitLast R n).toLinearMap
  map_one' := by
    refine LinearMap.ext fun f => (splitLast R n).injective ?_
    simp [blk_apply]
  map_mul' X Y := by
    refine LinearMap.ext fun f => (splitLast R n).injective ?_
    simp [blk_apply]

theorem splitLast_padOp {n : ℕ} (X : Op R (Fin n)) (f : Sp R (Fin (n + 1))) :
    splitLast R n (padOp n X f) = (X (splitLast R n f).1, (splitLast R n f).2) := by
  simp [padOp, blk_apply]

theorem burauOp_stab {m : ℕ} (b : Braid m) : (burauOp t (m + 1) (QOU.LinkCarrier.stab m b) : Op R (Fin (m + 2)))
    = padOp (m + 1) (burauOp t m b : Op R (Fin (m + 1))) := by
  have h : (burauOp t (m + 1)).comp (QOU.LinkCarrier.stab m) = (Units.map (padOp (R := R) (m + 1))).comp (burauOp t m) :=
    hom_ext fun i => by
      ext1
      rw [MonoidHom.comp_apply, stab_σ, burauOp_σ, MonoidHom.comp_apply, Units.coe_map, burauOp_σ]
      have c1 : ∀ a : Fin (m + 1), burauVec (t : R) i.castSucc a.castSucc = burauVec (t : R) i a := fun a => by
        simp only [burauVec, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
      have c2 : burauVec (t : R) i.castSucc (Fin.last (m + 1)) = 0 := by
        simp only [burauVec, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ, Fin.val_last]
        rw [if_neg (by omega), if_neg (by omega)]
      refine LinearMap.ext fun f => (splitLast R (m + 1)).injective ?_
      refine Eq.trans ?_ (splitLast_padOp _ _).symm
      rw [splitLast_apply, splitLast_apply]
      refine Prod.ext (Sp.ext fun a => ?_) ?_
      · simp only [LinearMap.add_apply, burauRank_apply, Sp.add_apply, Sp.smul_apply, c1]; rfl
      · simp only [LinearMap.add_apply, burauRank_apply, Sp.add_apply, Sp.smul_apply, c2, mul_zero, add_zero]; rfl
  exact congrArg Units.val (DFunLike.congr_fun h b)

/-- The sum `1 + t + … + t^m`. -/
def geomT (t : R) (m : ℕ) : R := ∑ j : Fin (m + 1), t ^ (j : ℕ)

theorem geomT_succ (t : R) (m : ℕ) : geomT t (m + 1) = geomT t m + t ^ (m + 1) := by
  rw [geomT, Fin.sum_univ_castSucc]; simp [geomT]

theorem powFun_one (t : R) (m : ℕ) : powFun t m (oneFn R _) = geomT t m := by simp [powFun_apply, oneFn, geomT]

/-- The operator of a split strand, on the functions on the other strands and the last value. -/
theorem burauN_stab_conj {m : ℕ} (b : Braid m) : (splitLast R (m + 1)).toLinearMap ∘ₗ burauN (R := R) t (m + 1) (QOU.LinkCarrier.stab m b)
      ∘ₗ (splitLast R (m + 1)).symm.toLinearMap
    = blk (burauN t m b) (LinearMap.toSpanSingleton R _ ((t : R) ^ (m + 1) • oneFn R _)) (powFun (t : R) m) ((t : R) ^ (m + 1) • 1) := by
  refine LinearMap.ext fun x => ?_
  have h1 := splitLast_padOp (burauOp t m b : Op R (Fin (m + 1))) ((splitLast R (m + 1)).symm x)
  rw [LinearEquiv.apply_symm_apply] at h1
  have h2 : powFun (t : R) (m + 1) ((splitLast R (m + 1)).symm x) = powFun (t : R) m x.1 + (t : R) ^ (m + 1) * x.2 := by
    rw [powFun_apply, Fin.sum_univ_castSucc]; simp [powFun_apply]
  have h3 : splitLast R (m + 1) (oneFn R _) = (oneFn R _, 1) := rfl
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.coe_coe, burauN, burauOp_stab]
  simp only [LinearMap.add_apply, LinearMap.sub_apply, map_add, map_sub, h1, LinearMap.smulRight_apply, map_smul, h2, h3, Module.End.one_apply,
    LinearEquiv.apply_symm_apply, blk_apply, burauN, LinearMap.toSpanSingleton_apply]
  refine Prod.ext (Sp.ext fun a => ?_) ?_
  · simp [oneFn]; ring
  · simp

/-- The null vector `(t^{m+1}, …, t^{m+1}, −(1 + … + t^m))`. -/
def nullVec (t : R) (m : ℕ) : Sp R (Fin (m + 1)) × R := (t ^ (m + 1) • oneFn R _, -geomT t m)

/-- The null functional `(f, y) ↦ ∑ t^j f(j) − (1 + … + t^m) y`. -/
def nullFun (t : R) (m : ℕ) : Sp R (Fin (m + 1)) × R →ₗ[R] R := (powFun t m).coprod (-geomT t m • 1)

theorem burauN_one {m : ℕ} (b : Braid m) : burauN t m b (oneFn R _) = geomT (t : R) m • oneFn R _ := by
  rw [burauN, LinearMap.add_apply, LinearMap.sub_apply, burauOp_one, Module.End.one_apply, sub_self, zero_add, LinearMap.smulRight_apply, powFun_one]

theorem powFun_burauN {m : ℕ} (b : Braid m) (f : Sp R (Fin (m + 1))) : powFun (t : R) m (burauN t m b f) = geomT (t : R) m * powFun (t : R) m f := by
  rw [burauN, LinearMap.add_apply, LinearMap.sub_apply, map_add, map_sub, powFun_burauOp, Module.End.one_apply, sub_self, zero_add,
    LinearMap.smulRight_apply, map_smul, powFun_one, smul_eq_mul, mul_comm]

/-- The determinant after a crossing of rank one between the last two strands. -/
theorem det_burauN_split {m : ℕ} (b : Braid m) (u : Sp R (Fin (m + 1)) × R) (v : Sp R (Fin (m + 1)) × R →ₗ[R] R) (c : R) :
    geomT (t : R) m ^ 2 * ((splitLast R (m + 1)).toLinearMap ∘ₗ burauN (R := R) t (m + 1) (QOU.LinkCarrier.stab m b)
      ∘ₗ (splitLast R (m + 1)).symm.toLinearMap + c • v.smulRight u).det
      = c * nullFun (t : R) m u * v (nullVec (t : R) m) * (burauN (R := R) t m b).det := by
  rw [burauN_stab_conj]
  have h := det_add_rankOne_of_null (blk (burauN t m b) (LinearMap.toSpanSingleton R _ ((t : R) ^ (m + 1) • oneFn R _)) (powFun (t : R) m)
    ((t : R) ^ (m + 1) • 1)) u (nullVec (t : R) m) (nullFun (t : R) m) v c ?_ ?_
  · rw [show LinearMap.fst R _ R ∘ₗ blk (burauN t m b) (LinearMap.toSpanSingleton R _ ((t : R) ^ (m + 1) • oneFn R _)) (powFun (t : R) m)
      ((t : R) ^ (m + 1) • 1) ∘ₗ LinearMap.inl R _ R = burauN t m b from LinearMap.ext fun x => by simp [blk_apply]] at h
    rw [← h]
    simp [nullFun, nullVec]; ring
  · refine Prod.ext ?_ ?_
    · simp only [blk_apply, nullVec, map_smul, burauN_one, LinearMap.toSpanSingleton_apply, smul_smul, ← add_smul, Prod.fst_zero]
      rw [show (t : R) ^ (m + 1) * geomT (t : R) m + -geomT (t : R) m * (t : R) ^ (m + 1) = 0 by ring, zero_smul]
    · simp [blk_apply, nullVec, powFun_one]
  · refine LinearMap.ext fun x => ?_
    simp [blk_apply, nullFun, powFun_burauN, powFun_one]
    ring

theorem det_burauN_stab {m : ℕ} (b : Braid m) : geomT (t : R) m ^ 2 * (burauN (R := R) t (m + 1) (QOU.LinkCarrier.stab m b)).det = 0 := by
  have h := det_burauN_split (R := R) (t := t) b 0 0 0
  rwa [zero_smul, add_zero, LinearMap.det_conj, zero_mul, zero_mul, zero_mul] at h

theorem det_burauN_top {m : ℕ} (b : Braid m) :
    geomT (t : R) m ^ 2 * (burauN (R := R) t (m + 1) (QOU.LinkCarrier.stab m b * σlast m)).det
      = geomT (t : R) (m + 1) ^ 2 * (burauN (R := R) t m b).det := by
  set B := (burauOp t (m + 1) (QOU.LinkCarrier.stab m b) : Op R (Fin (m + 2))) with hB
  have h1 : burauN (R := R) t (m + 1) (QOU.LinkCarrier.stab m b * σlast m) = burauN t (m + 1) (QOU.LinkCarrier.stab m b)
      + (-1 : R) • (burauFun (Fin.last m)).smulRight (B (burauVec (t : R) (Fin.last m))) := by
    rw [burauN, burauN, _root_.map_mul, Units.val_mul, σlast, burauOp_σ, burauRank, mul_add, mul_one, mul_smulRight, ← hB, neg_one_smul]
    abel
  have h2 := det_burauN_split (R := R) (t := t) b (splitLast R (m + 1) (B (burauVec (t : R) (Fin.last m))))
    (burauFun (Fin.last m) ∘ₗ (splitLast R (m + 1)).symm.toLinearMap) (-1)
  have h3 : ∀ f, nullFun (t : R) m (splitLast R (m + 1) (B f)) = nullFun (t : R) m (splitLast R (m + 1) f) := fun f => by
    rw [hB, burauOp_stab, splitLast_padOp]
    simp [nullFun, powFun_burauOp]
  have h4 : nullFun (t : R) m (splitLast R (m + 1) (burauVec (t : R) (Fin.last m))) = -geomT (t : R) (m + 1) := by
    have h5 : powFun (t : R) m (splitLast R (m + 1) (burauVec (t : R) (Fin.last m))).1 = -(t : R) ^ (m + 1) := by
      rw [powFun_apply, Fin.sum_univ_castSucc]
      simp [splitLast_apply, burauVec, (Fin.castSucc_lt_last _).ne]; ring
    simp only [nullFun, LinearMap.coprod_apply, h5, geomT_succ]
    simp [splitLast_apply, burauVec, (Fin.castSucc_lt_last _).ne']
  have h6 : burauFun (Fin.last m) ((splitLast R (m + 1)).symm (nullVec (t : R) m)) = geomT (t : R) (m + 1) := by
    rw [burauFun_apply, Fin.succ_last, splitLast_symm_cast, splitLast_symm_last, geomT_succ]; simp [nullVec, oneFn, add_comm]
  rw [h3, h4, LinearMap.comp_apply, LinearEquiv.coe_coe, h6] at h2
  rw [h1, ← LinearMap.det_conj _ (splitLast R (m + 1))]
  rw [show (splitLast R (m + 1)).toLinearMap ∘ₗ (burauN t (m + 1) (QOU.LinkCarrier.stab m b)
      + (-1 : R) • (burauFun (Fin.last m)).smulRight (B (burauVec (t : R) (Fin.last m)))) ∘ₗ (splitLast R (m + 1)).symm.toLinearMap
      = (splitLast R (m + 1)).toLinearMap ∘ₗ burauN (R := R) t (m + 1) (QOU.LinkCarrier.stab m b)
      ∘ₗ (splitLast R (m + 1)).symm.toLinearMap + (-1 : R) • (burauFun (Fin.last m) ∘ₗ (splitLast R (m + 1)).symm.toLinearMap).smulRight
        (splitLast R (m + 1) (B (burauVec (t : R) (Fin.last m)))) from LinearMap.ext fun x => by simp, h2]
  ring

/-! ## The values at unlinks -/

theorem Increasing.det_burauN_of_ne_zero [IsDomain R] (h0 : ∀ m, geomT (t : R) m ≠ 0) {m k : ℕ} {w : Braid m}
    (h : Increasing m k w) : (burauN (R := R) t m w).det = if k = m then geomT (t : R) m ^ 2 else 0 := by
  induction h with
  | one =>
    have : burauN (R := R) t 0 1 = 1 := by
      refine Op.ext fun f x => ?_
      obtain rfl : x = 0 := Fin.fin_one_eq_zero x
      rw [burauN, _root_.map_one, Units.val_one, sub_self]
      simp [oneFn, powFun_apply]
    rw [this, map_one]; simp [geomT]
  | stab h _ =>
    rw [if_neg (Nat.ne_of_lt (Nat.lt_succ_of_le h.le))]
    exact (mul_eq_zero.1 (det_burauN_stab _)).resolve_left (pow_ne_zero 2 (h0 _))
  | @top m k w _ ih =>
    refine mul_left_cancel₀ (pow_ne_zero 2 (h0 m)) ?_
    rw [det_burauN_top, ih]
    simp only [Nat.succ_inj]
    split_ifs <;> ring

/-- The Burau operators commute with ring homomorphisms. -/
theorem burauOp_map {S : Type*} [CommRing S] (φ : R →+* S) {m : ℕ} (b : Braid m) : ∀ (f : Sp R (Fin (m + 1))) (a : Fin (m + 1)),
    φ ((burauOp t m b : Op R (Fin (m + 1))) f a) = (burauOp (Units.map (φ : R →* S) t) m b : Op S (Fin (m + 1))) (fun a => φ (f a)) a := by
  induction b using braid_induction with
  | hσ i =>
    intro f a
    rw [burauOp_σ, burauOp_σ]
    have c : φ (burauVec (t : R) i a) = burauVec (φ t) i a := by unfold burauVec; split_ifs <;> simp
    simp [burauRank_apply, burauFun_apply, c]
  | h1 => intro f a; rw [_root_.map_one, _root_.map_one]; rfl
  | hmul x y hx hy =>
    intro f a
    rw [_root_.map_mul, Units.val_mul, _root_.map_mul, Units.val_mul, Module.End.mul_apply, Module.End.mul_apply, hx]
    exact congrArg (fun g : Sp S (Fin (m + 1)) => (burauOp (Units.map (φ : R →* S) t) m x : Op S (Fin (m + 1))) g a) (Sp.ext (hy f))
  | hinv x hx =>
    intro f a
    have h : (fun a => φ (f a) : Sp S (Fin (m + 1))) = (burauOp (Units.map (φ : R →* S) t) m x : Op S (Fin (m + 1)))
        (fun a => φ ((burauOp t m x⁻¹ : Op R (Fin (m + 1))) f a)) := by
      funext a
      rw [← hx, ← Module.End.mul_apply, burauOp_mul_inv, Module.End.one_apply]
    rw [h, ← Module.End.mul_apply, burauOp_inv_mul, Module.End.one_apply]

theorem det_burauN_map {S : Type*} [CommRing S] (φ : R →+* S) {m : ℕ} (b : Braid m) :
    φ (burauN (R := R) t m b).det = (burauN (Units.map (φ : R →* S) t) m b).det := by
  refine Op.map_det φ fun x y => ?_
  have h1 : (fun a => φ ((Sp.single y : Sp R (Fin (m + 1))) a)) = (Sp.single y : Sp S (Fin (m + 1))) := by
    funext a; simp [Sp.single_apply, apply_ite φ]
  have h2 : ∀ a, φ ((Sp.single y : Sp R (Fin (m + 1))) a) = (Sp.single y : Sp S (Fin (m + 1))) a := congrFun h1
  simp only [ent, burauN, LinearMap.add_apply, LinearMap.sub_apply, Sp.add_apply, Sp.sub_apply, map_add, map_sub, burauOp_map,
    Module.End.one_apply, h2, LinearMap.smulRight_apply, Sp.smul_apply, map_mul, powFun_apply, map_sum, map_pow, oneFn, map_one]
  rfl

theorem geomT_map {S : Type*} [CommRing S] (f : R →+* S) (x : R) (m : ℕ) : f (geomT x m) = geomT (f x) m := by
  simp [geomT]

open LaurentPolynomial in
/-- The unit `T` of the Laurent polynomials with integer coefficients. -/
noncomputable def unitT : (ℤ[T;T⁻¹])ˣ := ⟨T 1, T (-1), by rw [← T_add]; rfl, by rw [← T_add]; rfl⟩

open LaurentPolynomial in
theorem eval₂_unitT (x : Rˣ) : eval₂ (Int.castRingHom R) x (unitT : ℤ[T;T⁻¹]) = x := by
  change eval₂ _ _ (T 1) = _; simp

open LaurentPolynomial in
theorem Increasing.det_burauN {m k : ℕ} {w : Braid m} (h : Increasing m k w) (t : Rˣ) :
    (burauN (R := R) t m w).det = if k = m then geomT (t : R) m ^ 2 else 0 := by
  have h0 : ∀ m, geomT (unitT : ℤ[T;T⁻¹]) m ≠ 0 := fun m hm => by
    have := congrArg (eval₂ (Int.castRingHom ℤ) (1 : ℤˣ)) hm
    rw [geomT_map, eval₂_unitT, map_zero] at this
    simp [geomT] at this
    omega
  have h1 := congrArg (eval₂ (Int.castRingHom R) t) (h.det_burauN_of_ne_zero (t := unitT) h0)
  rw [det_burauN_map] at h1
  have h2 : Units.map (eval₂ (Int.castRingHom R) t : ℤ[T;T⁻¹] →* R) unitT = t := Units.ext (eval₂_unitT t)
  rw [h2] at h1
  rw [h1, apply_ite (eval₂ (Int.castRingHom R) t), map_pow, geomT_map, eval₂_unitT, map_zero]

/-! ## The determinant formula -/

theorem det_burauN_mul_comm {m : ℕ} (x y : Braid m) : (burauN (R := R) t m (x * y)).det = (burauN (R := R) t m (y * x)).det := by
  have hx := burauOp_mul_inv (R := R) (t := t) x
  have h : burauN (R := R) t m (x * y) * (burauOp t m x : Op R (Fin (m + 1))) = (burauOp t m x : Op R (Fin (m + 1))) * burauN t m (y * x) := by
    rw [burauN, burauN, mul_add, mul_sub, add_mul, sub_mul, mul_one, one_mul, mul_smulRight, burauOp_one, smulRight_mul_op,
      show powFun (t : R) m ∘ₗ (burauOp t m x : Op R (Fin (m + 1))) = powFun (t : R) m from LinearMap.ext (powFun_burauOp x),
      _root_.map_mul, _root_.map_mul, Units.val_mul, Units.val_mul, mul_assoc]
  have h1 := congrArg LinearMap.det h
  have h2 := congrArg LinearMap.det hx
  rw [map_mul, map_mul] at h1
  rw [map_mul, map_one] at h2
  linear_combination (LinearMap.det (burauOp t m x⁻¹ : Op R (Fin (m + 1)))) * h1
    - ((burauN (R := R) t m (x * y)).det - (burauN (R := R) t m (y * x)).det) * h2

/-- **The Conway polynomial of a closed braid is a Burau determinant** (Burau 1936, for the Alexander polynomial), for every
number of strands and over every commutative ring. -/
theorem burau_det {s : Rˣ} {D : BraidClosure → R} (hD : IsConway s D) {m : ℕ} (b : Braid m) :
    (↑((-s⁻¹) ^ Multiplicative.toAdd (writhe m b)) : R) * (burauN (s ^ 2) m b).det
      = (-(↑s⁻¹ : R)) ^ m * geomT ((s : R) ^ 2) m ^ 2 * D (close ⟨m, b⟩) := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  rw [← sub_eq_zero]
  refine BraidSkein.eq_zero_of_increasing (s := s) (g := fun b =>
    (↑((-s⁻¹) ^ Multiplicative.toAdd (writhe m b)) : R) * (burauN (s ^ 2) m b).det
      - (-(↑s⁻¹ : R)) ^ m * geomT ((s : R) ^ 2) m ^ 2 * D (close ⟨m, b⟩)) ?_ ?_ ?_ b
  · intro β γ i
    have h1 := det_burauN_cross (R := R) (t := s ^ 2) β γ i
    have h2 := hD.skein m β γ i
    rw [Units.val_pow_eq_pow_val] at h1
    simp only [writhe_cross, writhe_cross_inv, zpow_add_one, zpow_sub_one, Units.val_mul, inv_neg, inv_inv, Units.val_neg]
    set F := (↑((-s⁻¹) ^ Multiplicative.toAdd (writhe m (β * γ))) : R)
    linear_combination -(F * ↑s⁻¹) * h1 - (-(↑s⁻¹ : R)) ^ m * geomT ((s : R) ^ 2) m ^ 2 * h2
      + F * (s : R) * ((burauN (s ^ 2) m (β * γ)).det - (burauN (s ^ 2) m (β * (σ i)⁻¹ * γ)).det) * hi
  · intro i _ y
    simp only [writhe_mul_comm _ y, close_mul_comm _ y, det_burauN_mul_comm _ y]
  · intro k w hw
    beta_reduce
    rw [hw.det_burauN, hw.conway hD, hw.writhe_eq, Units.val_pow_eq_pow_val]
    split_ifs with hk
    · subst hk; rw [zpow_natCast, Units.val_pow_eq_pow_val, Units.val_neg]; ring
    · ring

end QOU.LinkCarrier
