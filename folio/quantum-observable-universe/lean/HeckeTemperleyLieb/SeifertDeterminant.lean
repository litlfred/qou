import HeckeTemperleyLieb.JonesArf
import HeckeTemperleyLieb.BurauConway
import Mathlib.Algebra.Polynomial.Laurent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Alexander polynomial of a closed braid from its Seifert form

For a braid word on `m + 1` strands let `θ` be the Seifert form of its surface (`seifert`), on the functions `y` on the bands, and let
`C x` be the function `j ↦ x(i)` for the letter `j` equal to `σ_i^{±1}`, with transpose `Cᵀ`. The homology of the surface is the kernel of
`Cᵀ`. Let `N` be the operator of the form `s⁻¹ θ(x, y) − s θ(y, x)`. The bordered determinant

  `det ((x, y) ↦ (Cᵀ y, C x + N y)) = (−1)^m ∇(closed braid)`, `∇` at `z = s − s⁻¹`,

is `(−1)^m` times the determinant of `s⁻¹ θ − s θᵀ` on the homology. This is Seifert's theorem of 1934 for the surface of a braid word
(`seifert_det`), over every commutative ring. As a consequence there is a Conway polynomial over every commutative ring and at every
unit `s` (`existsUnique_isConway`), without a division by `z`.

Proof. A multiple of the border makes the block of the bands an upper triangular `T`, with a unit `s^{±1}` on the diagonal for each letter.
There is a map `S` with `T S = C A` and `Cᵀ S = 1 − ρ(b)` (`exists_elim`), where `A` is the tridiagonal operator `triA` and `ρ` is the reduced
Burau representation: its value at a letter is `s^{∓1} A` after the letters that follow. So `det A · (bordered determinant) = s^e det(ρ(b) − 1)`
(`bord_det`). The right side is a function on the braid group with the skein relation. The left side has the correct values at unlinks,
since a generator which does not occur gives a zero coordinate, and a generator which occurs once can be removed.
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl.MarkovTraceAtOne

variable {R : Type*} [CommRing R]

/-! ## The reduced Burau representation -/

section Rep
variable {m : ℕ} (s : Rˣ)

/-- The coefficients of the tridiagonal operator `A`. -/
def triCoeff (i j : Fin m) : R :=
  (if (i : ℕ) = j ∨ (i : ℕ) = j + 1 then (↑s⁻¹ : R) else 0) + if (j : ℕ) = i ∨ (j : ℕ) = i + 1 then (s : R) else 0

theorem triCoeff_self (i : Fin m) : triCoeff s i i = (s : R) + ↑s⁻¹ := by simp [triCoeff, add_comm]

/-- The value of `A f` at `i`. -/
def triFun (i : Fin m) : Sp R (Fin m) →ₗ[R] R where
  toFun f := ∑ j, triCoeff s i j * f j
  map_add' f g := by simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by simp [Finset.mul_sum, mul_left_comm]

theorem triFun_apply (i : Fin m) (f : Sp R (Fin m)) : triFun s i f = ∑ j, triCoeff s i j * f j := rfl

theorem triFun_single (i j : Fin m) : triFun s i (Sp.single j) = triCoeff s i j := by simp [triFun_apply, Sp.single_apply]

/-- The tridiagonal operator `A`. -/
def triA (s : Rˣ) (m : ℕ) : Op R (Fin m) where
  toFun f := fun i => triFun s i f
  map_add' f g := by ext i; exact map_add _ _ _
  map_smul' c f := by ext i; exact map_smul _ _ _

theorem triA_apply (f : Sp R (Fin m)) (i : Fin m) : triA s m f i = triFun s i f := rfl

theorem ent_triA (i j : Fin m) : ent (triA s m) i j = triCoeff s i j := triFun_single s i j

/-- The rank-one part of a generator. -/
def redRank (i : Fin m) : Op R (Fin m) := (triFun s i).smulRight (Sp.single i)

theorem redRank_apply (i : Fin m) (f : Sp R (Fin m)) : redRank s i f = triFun s i f • Sp.single i := rfl

theorem redRank_mul (i j : Fin m) : redRank s i * redRank s j = triCoeff s i j • (triFun s j).smulRight (Sp.single i) := by
  rw [redRank, redRank, smulRight_mul, triFun_single]

theorem redRank_sq (i : Fin m) : redRank s i * redRank s i = ((s : R) + ↑s⁻¹) • redRank s i := by rw [redRank_mul, triCoeff_self]; rfl

theorem redRank_far {i j : Fin m} (h : i.val + 2 ≤ j.val) : redRank s i * redRank s j = 0 ∧ redRank s j * redRank s i = 0 := by
  constructor <;> rw [redRank_mul, triCoeff, if_neg (by omega), if_neg (by omega), add_zero, zero_smul]

theorem redRank_near {i j : Fin m} (h : i.val + 1 = j.val) :
    redRank s i * redRank s j * redRank s i = redRank s i ∧ redRank s j * redRank s i * redRank s j = redRank s j := by
  have e1 : triCoeff s i j = s := by rw [triCoeff, if_neg (by omega), if_pos (by omega), zero_add]
  have e2 : triCoeff s j i = ↑s⁻¹ := by rw [triCoeff, if_pos (by omega), if_neg (by omega), add_zero]
  constructor
  · rw [redRank_mul, e1, smul_mul_assoc, redRank, smulRight_mul, triFun_single, e2, smul_smul, Units.mul_inv, one_smul]
  · rw [redRank_mul, e2, smul_mul_assoc, redRank, smulRight_mul, triFun_single, e1, smul_smul, Units.inv_mul, one_smul]

/-- The reduced Burau operator of a generator. -/
def redGen (i : Fin m) : (Op R (Fin m))ˣ where
  val := 1 - (↑s⁻¹ : R) • redRank s i
  inv := 1 - (s : R) • redRank s i
  val_inv := by
    have h : (1 - (↑s⁻¹ : R) • redRank s i) * (1 - (s : R) • redRank s i)
        = 1 + (↑s⁻¹ * (s * ((s : R) + ↑s⁻¹)) - ((s : R) + ↑s⁻¹)) • redRank s i := by
      rw [mul_sub, mul_one, sub_mul, one_mul, smul_mul_assoc, mul_smul_comm, redRank_sq]; module
    rw [h, show (↑s⁻¹ * (s * ((s : R) + ↑s⁻¹)) - ((s : R) + ↑s⁻¹) : R) = 0 by linear_combination ((s : R) + ↑s⁻¹) * Units.inv_mul s,
      zero_smul, add_zero]
  inv_val := by
    have h : (1 - (s : R) • redRank s i) * (1 - (↑s⁻¹ : R) • redRank s i)
        = 1 + (↑s⁻¹ * (s * ((s : R) + ↑s⁻¹)) - ((s : R) + ↑s⁻¹)) • redRank s i := by
      rw [mul_sub, mul_one, sub_mul, one_mul, smul_mul_assoc, mul_smul_comm, redRank_sq]; module
    rw [h, show (↑s⁻¹ * (s * ((s : R) + ↑s⁻¹)) - ((s : R) + ↑s⁻¹) : R) = 0 by linear_combination ((s : R) + ↑s⁻¹) * Units.inv_mul s,
      zero_smul, add_zero]

/-- The reduced Burau representation on `m + 1` strands. -/
def redBurau (m : ℕ) : Braid m →* (Op R (Fin m))ˣ :=
  lift (redGen s)
    (fun i j h => by
      obtain ⟨e1, e2⟩ := redRank_near s h
      have s1 := redRank_sq s i
      have s2 := redRank_sq s j
      ext1
      simp only [Units.val_mul, redGen]
      set P := redRank s i
      set Q := redRank s j
      set c := (↑s⁻¹ : R) with hc
      have key : ∀ P Q : Op R (Fin m), (1 - c • P) * (1 - c • Q) * (1 - c • P)
          = 1 - c • P - c • P - c • Q + (c * c) • (P * Q) + (c * c) • (Q * P) + (c * c) • (P * P) - (c * c * c) • (P * Q * P) := fun P Q => by
        simp only [sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_sub, mul_assoc]; module
      have hcs : c * c * ((s : R) + c) = c + c * c * c := by linear_combination c * Units.inv_mul s
      rw [key, key, e1, e2, s1, s2, smul_smul, smul_smul, hcs]
      module)
    (fun i j h => by
      obtain ⟨e1, e2⟩ := redRank_far s h
      ext1
      simp only [Units.val_mul, redGen]
      simp only [sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, e1, e2, smul_zero]
      abel)

theorem redBurau_σ (i : Fin m) : (redBurau s m (σ i) : Op R (Fin m)) = 1 - (↑s⁻¹ : R) • redRank s i := by
  rw [redBurau, lift_σ]; rfl

theorem redBurau_σ_inv (i : Fin m) : (redBurau s m (σ i)⁻¹ : Op R (Fin m)) = 1 - (s : R) • redRank s i := by
  rw [_root_.map_inv, redBurau, lift_σ]; rfl

/-- The function `s^e det(ρ(b) − 1)`. -/
noncomputable def redDet (b : Braid m) : R := ↑(s ^ Multiplicative.toAdd (writhe m b)) * ((redBurau s m b : Op R (Fin m)) - 1).det

theorem redDet_skein (β γ : Braid m) (i : Fin m) :
    redDet s (β * σ i * γ) - redDet s (β * (σ i)⁻¹ * γ) = ((s : R) - ↑s⁻¹) * redDet s (β * γ) := by
  obtain ⟨K, hK⟩ : ∃ K : R, ∀ c : R, ((redBurau s m (β * γ) : Op R (Fin m)) - 1 + c • (triFun s i ∘ₗ (redBurau s m γ : Op R (Fin m))).smulRight
      ((redBurau s m β : Op R (Fin m)) (Sp.single i))).det = ((redBurau s m (β * γ) : Op R (Fin m)) - 1).det + c * K :=
    ⟨_, fun c => det_add_smul_rankOne _ _ _ c⟩
  have h : ∀ (g : Braid m) (c : R), (redBurau s m g : Op R (Fin m)) = 1 - c • redRank s i →
      ((redBurau s m (β * g * γ) : Op R (Fin m)) - 1).det = ((redBurau s m (β * γ) : Op R (Fin m)) - 1).det + (-c) * K :=
    fun g c hg => by
      rw [← hK]
      congr 1
      rw [_root_.map_mul, _root_.map_mul, _root_.map_mul, Units.val_mul, Units.val_mul, Units.val_mul, hg, redRank, mul_sub, mul_one,
        sub_mul, mul_smul_comm, smul_mul_assoc, mul_smulRight, smulRight_mul_op, neg_smul]
      abel
  simp only [redDet, writhe_cross, writhe_cross_inv, zpow_add_one, zpow_sub_one, Units.val_mul]
  rw [h _ _ (redBurau_σ s i), h _ _ (redBurau_σ_inv s i)]
  ring

theorem redDet_mul_comm (x y : Braid m) : redDet s (x * y) = redDet s (y * x) := by
  have hx : (redBurau s m x : Op R (Fin m)) * (redBurau s m x⁻¹ : Op R (Fin m)) = 1 := by
    rw [← Units.val_mul, ← _root_.map_mul, mul_inv_cancel, _root_.map_one, Units.val_one]
  have h : ((redBurau s m (x * y) : Op R (Fin m)) - 1) * (redBurau s m x : Op R (Fin m))
      = (redBurau s m x : Op R (Fin m)) * ((redBurau s m (y * x) : Op R (Fin m)) - 1) := by
    rw [mul_sub, sub_mul, mul_one, one_mul, _root_.map_mul, _root_.map_mul, Units.val_mul, Units.val_mul, mul_assoc]
  have h1 : ((redBurau s m (x * y) : Op R (Fin m)) - 1).det * (redBurau s m x : Op R (Fin m)).det
      = (redBurau s m x : Op R (Fin m)).det * ((redBurau s m (y * x) : Op R (Fin m)) - 1).det := by
    rw [← map_mul LinearMap.det, h, map_mul LinearMap.det]
  have h2 := congrArg LinearMap.det hx
  rw [map_mul LinearMap.det, map_one LinearMap.det] at h2
  rw [redDet, redDet, writhe_mul_comm]
  congr 1
  linear_combination (LinearMap.det (redBurau s m x⁻¹ : Op R (Fin m))) * h1
    - (((redBurau s m (x * y) : Op R (Fin m)) - 1).det - ((redBurau s m (y * x) : Op R (Fin m)) - 1).det) * h2

end Rep

/-! ## The bordered Seifert operator -/

section Bord
variable {m n : ℕ} (s : Rˣ) (col : Fin n → Fin m) (neg : Fin n → Bool)

/-- The operator of an array of coefficients. -/
def arrayMap {X Y : Type*} [Fintype Y] (a : X → Y → R) : Sp R Y →ₗ[R] Sp R X where
  toFun f := fun x => ∑ y, a x y * f y
  map_add' f g := by
    funext x
    show ∑ y, a x y * (f y + g y) = (∑ y, a x y * f y) + ∑ y, a x y * g y
    simp only [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    funext x
    show ∑ y, a x y * (c * f y) = c * ∑ y, a x y * f y
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring

theorem arrayMap_apply {X Y : Type*} [Fintype Y] (a : X → Y → R) (f : Sp R Y) (x : X) : arrayMap a f x = ∑ y, a x y * f y := rfl

/-- The map `C`: the value at a letter `σ_i^{±1}` is the value at `i`. -/
def bandMap (R : Type*) [CommRing R] : Sp R (Fin m) →ₗ[R] Sp R (Fin n) where
  toFun x := fun j => x (col j)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem bandMap_apply (x : Sp R (Fin m)) (j : Fin n) : bandMap col R x j = x (col j) := rfl

/-- The transpose of `C`: the sums over the letters `σ_i^{±1}`. -/
def bandSum (R : Type*) [CommRing R] : Sp R (Fin n) →ₗ[R] Sp R (Fin m) where
  toFun y := fun i => ∑ j, if col j = i then y j else 0
  map_add' f g := by
    funext i
    show (∑ j, if col j = i then f j + g j else 0) =
      (∑ j, if col j = i then f j else 0) + ∑ j, if col j = i then g j else 0
    rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun _ _ => by split_ifs <;> simp
  map_smul' c f := by
    funext i
    show (∑ j, if col j = i then c * f j else 0) = c * ∑ j, if col j = i then f j else 0
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by split_ifs <;> simp

theorem bandSum_apply (y : Sp R (Fin n)) (i : Fin m) : bandSum col R y i = ∑ j, if col j = i then y j else 0 := rfl

/-- The coefficients of the form `s⁻¹ θ(x, y) − s θ(y, x)`. -/
def alexCoeff (j k : Fin n) : R := (↑s⁻¹ : R) * seifertCoeff col neg j k - (s : R) * seifertCoeff col neg k j

/-- The bordered operator of `s⁻¹ θ − s θᵀ`. -/
def seifertBord : Module.End R (Sp R (Fin m) × Sp R (Fin n)) := blk 0 (bandSum col R) (bandMap col R) (arrayMap (alexCoeff s col neg))

/-- The coefficients of the triangular operator. -/
def upCoeff (j k : Fin n) : R := if j = k then (if neg j then (↑s⁻¹ : R) else s) else if j < k then triCoeff s (col j) (col k) else 0

/-- The multiple of the border which makes the block of the bands triangular. -/
def shearMap : Sp R (Fin n) →ₗ[R] Sp R (Fin m) := arrayMap fun i k => if (col k : ℕ) = i ∨ (col k : ℕ) = i + 1 then (s : R) else 0

theorem alex_add_shear : arrayMap (alexCoeff s col neg) + bandMap col R ∘ₗ shearMap s col = arrayMap (upCoeff s col neg) := by
  refine LinearMap.ext fun f => Sp.ext fun j => ?_
  rw [LinearMap.add_apply, Sp.add_apply, LinearMap.comp_apply, bandMap_apply, shearMap, arrayMap_apply, arrayMap_apply, arrayMap_apply,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [← add_mul]
  congr 1
  simp only [alexCoeff, upCoeff, seifertCoeff, triCoeff]
  rcases lt_trichotomy j k with h | h | h
  · rw [if_neg h.ne, if_neg h.ne', if_neg h.ne, if_pos h]
    simp only [h, h.not_gt, true_and, false_and, if_false]
    split_ifs <;> simp [add_comm]
  · subst h
    simp only [if_true, true_or]
    split_ifs <;> simp
  · rw [if_neg h.ne', if_neg h.ne, if_neg h.ne', if_neg h.not_gt]
    simp only [h, h.not_gt, true_and, false_and, if_false]
    split_ifs <;> simp

theorem ent_arrayMap (a : Fin n → Fin n → R) (j k : Fin n) : ent (arrayMap a : Op R (Fin n)) j k = a j k := by
  simp [ent, arrayMap_apply, Sp.single_apply]

theorem det_up : (arrayMap (upCoeff s col neg) : Op R (Fin n)).det = ↑(s ^ Multiplicative.toAdd (writhe m (arrayBraid col neg))) := by
  rw [Op.det_upper _ fun j k h => by rw [ent_arrayMap, upCoeff, if_neg h.ne', if_neg h.not_gt]]
  simp only [ent_arrayMap, upCoeff, if_true]
  induction n with
  | zero => rw [arrayBraid, List.ofFn_zero, List.prod_nil, _root_.map_one, toAdd_one, zpow_zero]; simp
  | succ n ih =>
    rw [Fin.prod_univ_succ, arrayBraid_succ, _root_.map_mul, toAdd_mul, zpow_add, Units.val_mul, ← ih]
    congr 1
    split_ifs <;> simp [writhe_σ]

/-- **Elimination of the letters.** -/
theorem exists_elim {n : ℕ} : ∀ (col : Fin n → Fin m) (neg : Fin n → Bool), ∃ S : Sp R (Fin m) →ₗ[R] Sp R (Fin n),
    arrayMap (upCoeff s col neg) ∘ₗ S = bandMap col R ∘ₗ triA s m
      ∧ bandSum col R ∘ₗ S = (1 - (redBurau s m (arrayBraid col neg) : Op R (Fin m)) : Op R (Fin m)) := by
  induction n with
  | zero =>
    intro col neg
    refine ⟨0, LinearMap.ext fun f => Sp.ext fun j => j.elim0, ?_⟩
    rw [arrayBraid, List.ofFn_zero, List.prod_nil, _root_.map_one, Units.val_one, sub_self, LinearMap.comp_zero]
  | succ n ih =>
    intro col neg
    obtain ⟨S, h1, h2⟩ := ih (Fin.tail col) (Fin.tail neg)
    set ρ := (redBurau s m (arrayBraid (Fin.tail col) (Fin.tail neg)) : Op R (Fin m)) with hρ
    let d : R := if neg 0 then (s : R) else ↑s⁻¹
    let S' : Sp R (Fin m) →ₗ[R] Sp R (Fin (n + 1)) :=
      { toFun f := Fin.cons (α := fun _ => R) (d * triFun s (col 0) (ρ f)) (S f)
        map_add' f g := by
          refine Sp.ext fun j => ?_
          induction j using Fin.cases with
          | zero => erw [Sp.add_apply]; simp [mul_add]
          | succ j => show S (f + g) j = S f j + S g j; rw [map_add]; rfl
        map_smul' c f := by
          refine Sp.ext fun j => ?_
          induction j using Fin.cases with
          | zero => erw [Sp.smul_apply]; simp [mul_left_comm]
          | succ j => show S (c • f) j = c * S f j; rw [map_smul]; rfl }
    have s0 : ∀ f, S' f 0 = d * triFun s (col 0) (ρ f) := fun f => rfl
    have s1 : ∀ f j, S' f (Fin.succ j) = S f j := fun f j => rfl
    have h1' : ∀ f j, ∑ k, upCoeff s (Fin.tail col) (Fin.tail neg) j k * S f k = triFun s (col j.succ) f := fun f j =>
      congrFun (LinearMap.congr_fun h1 f) j
    have h2' : ∀ f i, (∑ j : Fin n, if col j.succ = i then S f j else 0) = f i - ρ f i := fun f i => congrFun (LinearMap.congr_fun h2 f) i
    refine ⟨S', LinearMap.ext fun f => Sp.ext fun j => ?_, LinearMap.ext fun f => Sp.ext fun i => ?_⟩
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, arrayMap_apply, bandMap_apply, triA_apply, Fin.sum_univ_succ, s0]
      simp only [s1]
      induction j using Fin.cases with
      | zero =>
        have e1 : ∑ k : Fin n, upCoeff s col neg 0 k.succ * S f k = triFun s (col 0) f - triFun s (col 0) (ρ f) := by
          rw [← map_sub, triFun_apply]
          simp only [Sp.sub_apply, ← h2', Finset.mul_sum]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun k _ => ?_
          rw [upCoeff, if_neg (Fin.succ_ne_zero k).symm, if_pos (Fin.succ_pos k)]
          simp
        have e2 : upCoeff s col neg 0 0 * d = 1 := by
          rw [upCoeff, if_pos rfl]; simp only [d]; split_ifs <;> simp
        rw [e1]
        linear_combination triFun s (col 0) (ρ f) * e2
      | succ j =>
        have e1 : upCoeff s col neg j.succ 0 = 0 := by rw [upCoeff, if_neg (Fin.succ_ne_zero j), if_neg (Fin.not_lt_zero _)]
        rw [e1, zero_mul, zero_add, ← h1']
        refine Finset.sum_congr rfl fun k _ => ?_
        simp only [upCoeff, Fin.succ_inj, Fin.succ_lt_succ_iff]; rfl
    · rw [LinearMap.comp_apply, bandSum_apply, Fin.sum_univ_succ, s0]
      simp only [s1]
      rw [h2', LinearMap.sub_apply, Sp.sub_apply, Module.End.one_apply, arrayBraid_succ, _root_.map_mul, Units.val_mul, Module.End.mul_apply, ← hρ]
      have e : (redBurau s m (if neg 0 then (σ (col 0))⁻¹ else σ (col 0)) : Op R (Fin m)) = 1 - d • redRank s (col 0) := by
        simp only [d]; split_ifs
        · exact redBurau_σ_inv s _
        · exact redBurau_σ s _
      rw [e, LinearMap.sub_apply, LinearMap.smul_apply, redRank_apply, Module.End.one_apply, Sp.sub_apply, Sp.smul_apply, Sp.smul_apply,
        Sp.single_apply]
      simp only [eq_comm (a := col 0)]
      split_ifs <;> ring

/-- **The bordered Seifert determinant and the reduced Burau operator.** -/
theorem bord_det : (seifertBord s col neg).det * (triA s m).det = redDet s (arrayBraid col neg) := by
  obtain ⟨S, h1, h2⟩ := exists_elim s col neg
  have h : seifertBord s col neg * blk 1 (shearMap s col) 0 1 * blk (triA s m) 0 (-S) 1
      = blk ((redBurau s m (arrayBraid col neg) : Op R (Fin m)) - 1) (bandSum col R) 0 (arrayMap (upCoeff s col neg)) := by
    rw [seifertBord, blk_mul, blk_mul]
    congr 1
    · rw [LinearMap.comp_neg]
      simp only [LinearMap.zero_comp, LinearMap.comp_zero, zero_add, add_zero]
      rw [show bandSum col R ∘ₗ (1 : Op R (Fin n)) = bandSum col R from rfl, h2, neg_sub]
    · simp only [LinearMap.zero_comp, LinearMap.comp_zero, zero_add]; rfl
    · rw [LinearMap.comp_neg, show bandMap col R ∘ₗ shearMap s col + arrayMap (alexCoeff s col neg) ∘ₗ (1 : Op R (Fin n))
        = arrayMap (upCoeff s col neg) from (add_comm _ _).trans (alex_add_shear s col neg), h1]
      simp only [LinearMap.comp_zero, add_zero]
      exact add_neg_cancel _
    · simp only [LinearMap.comp_zero, zero_add]
      exact (add_comm _ _).trans (alex_add_shear s col neg)
  have h3 := congrArg LinearMap.det h
  rw [map_mul, map_mul, det_blk_shear, det_blk_lower, det_blk_upper, map_one, mul_one, mul_one, det_up] at h3
  rw [h3, redDet, mul_comm]

end Bord

/-! ## Values at unlinks -/

theorem det_eq_zero_of_coord {m n : ℕ} (T : Module.End R (Sp R (Fin (m + 1)) × Sp R (Fin n))) (h : ∀ x, (T x).1 (Fin.last m) = 0) :
    T.det = 0 := by
  let p : Op R (Fin (m + 1)) := (splitLast R m).symm.toLinearMap ∘ₗ blk 1 0 0 0 ∘ₗ (splitLast R m).symm.symm.toLinearMap
  have h1 : T = blk p 0 0 1 * T := by
    refine LinearMap.ext fun x => ?_
    refine Prod.ext (Sp.ext fun i => ?_) ?_
    · simp only [Module.End.mul_apply, blk_apply, LinearMap.zero_apply, add_zero, p, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_symm]
      induction i using Fin.lastCases with
      | last => rw [splitLast_symm_last, h]
      | cast i => rw [splitLast_symm_cast]; rfl
    · simp [blk_apply]
  rw [h1, map_mul, det_blk_diag, LinearMap.det_conj, det_blk_diag]; simp

theorem Increasing.exists_word_bord {m k : ℕ} {w : Braid m} (hw : Increasing m k w) : ∃ (n : ℕ) (col : Fin n → Fin m) (neg : Fin n → Bool),
    arrayBraid col neg = w ∧ ∀ {R : Type*} [CommRing R] (s : Rˣ), (seifertBord s col neg).det = if k = m then (-1) ^ m else 0 := by
  induction hw with
  | one =>
    refine ⟨0, Fin.elim0, Fin.elim0, rfl, fun {R} _ s => ?_⟩
    haveI : Subsingleton (Sp R (Fin 0)) := inferInstanceAs (Subsingleton (Fin 0 → R))
    rw [LinearMap.det_eq_one_of_subsingleton]; simp
  | @stab m k w h ih =>
    obtain ⟨n, col, neg, rfl, hd⟩ := ih
    refine ⟨n, fun j => (col j).castSucc, neg, ?_, fun s => ?_⟩
    · rw [arrayBraid, arrayBraid, map_list_prod, List.map_ofFn]
      congr 2; funext j
      simp only [Function.comp]
      split_ifs <;> simp [stab_σ]
    · rw [if_neg (Nat.ne_of_lt (Nat.lt_succ_of_le h.le))]
      refine det_eq_zero_of_coord _ fun x => ?_
      simp [seifertBord, blk_apply, bandSum_apply, (Fin.castSucc_lt_last _).ne]
  | @top m k w h ih =>
    obtain ⟨n, col, neg, rfl, hd⟩ := ih
    refine ⟨n + 1, Fin.snoc (fun j => (col j).castSucc) (Fin.last m), Fin.snoc neg false, ?_, fun {R} _ s => ?_⟩
    · rw [arrayBraid, arrayBraid, List.ofFn_succ', List.prod_concat, map_list_prod, List.map_ofFn]
      simp only [Fin.snoc_last, Fin.snoc_castSucc]
      congr 2
      congr 1; funext j
      simp only [Function.comp]
      split_ifs <;> simp [stab_σ]
    · set col' : Fin (n + 1) → Fin (m + 1) := Fin.snoc (fun j => (col j).castSucc) (Fin.last m)
      set neg' : Fin (n + 1) → Bool := Fin.snoc neg false
      have c1 : ∀ j k : Fin n, alexCoeff s col' neg' j.castSucc k.castSucc = alexCoeff s col neg j k := fun j k => by
        simp [alexCoeff, seifertCoeff, col', neg']
      have c2 : alexCoeff s col' neg' (Fin.last n) (Fin.last n) = 0 := by simp [alexCoeff, seifertCoeff, neg']
      have l1 : ∀ j, col' (Fin.castSucc j) = (col j).castSucc := fun j => by simp [col']
      have l2 : col' (Fin.last n) = Fin.last m := by simp [col']
      let e : (Sp R (Fin (m + 1)) × Sp R (Fin (n + 1))) ≃ₗ[R] (Sp R (Fin m) × Sp R (Fin n)) × (R × R) :=
        (LinearEquiv.prodCongr (splitLast R m) (splitLast R n)).trans (LinearEquiv.prodProdProdComm R _ _ _ _)
      let c : Sp R (Fin n) := fun j => alexCoeff s col' neg' j.castSucc (Fin.last n)
      let r : Sp R (Fin n) →ₗ[R] R :=
        { toFun f := ∑ k, alexCoeff s col' neg' (Fin.last n) k.castSucc * f k
          map_add' f g := by simp [mul_add, Finset.sum_add_distrib]
          map_smul' a f := by simp [Finset.mul_sum, mul_left_comm] }
      have hr : ∀ f, r f = ∑ k, alexCoeff s col' neg' (Fin.last n) k.castSucc * f k := fun f => rfl
      let B : R × R →ₗ[R] Sp R (Fin m) × Sp R (Fin n) := LinearMap.inr R _ _ ∘ₗ LinearMap.toSpanSingleton R _ c ∘ₗ LinearMap.snd R R R
      let C : Sp R (Fin m) × Sp R (Fin n) →ₗ[R] R × R := LinearMap.inr R R R ∘ₗ r ∘ₗ LinearMap.snd R _ _
      have h1 : e.toLinearMap ∘ₗ seifertBord s col' neg' ∘ₗ e.symm.toLinearMap = blk (seifertBord s col neg) B C (blk 0 1 1 0) := by
        refine LinearMap.ext fun x => ?_
        obtain ⟨y, rfl⟩ := e.surjective x
        have e0 : ∀ y, e y = ((fun i => y.1 i.castSucc, fun i => y.2 i.castSucc), (y.1 (Fin.last m), y.2 (Fin.last n))) := fun y => rfl
        rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, e0, e0]
        refine Prod.ext (Prod.ext (Sp.ext fun i => ?_) (Sp.ext fun j => ?_)) (Prod.ext ?_ ?_)
        · simp [seifertBord, blk_apply, bandSum_apply, Fin.sum_univ_castSucc, l1, l2, B, (Fin.castSucc_lt_last _).ne']
        · simp [seifertBord, blk_apply, bandMap_apply, arrayMap_apply, Fin.sum_univ_castSucc, l1, c1, B, c]
          ring
        · simp [seifertBord, blk_apply, bandSum_apply, Fin.sum_univ_castSucc, l1, l2, C, (Fin.castSucc_lt_last _).ne]
        · simp [seifertBord, blk_apply, bandMap_apply, arrayMap_apply, Fin.sum_univ_castSucc, l2, c2, C, hr]
          ring
      have h2 : B ∘ₗ blk 0 1 1 0 ∘ₗ C = 0 := by refine LinearMap.ext fun x => ?_; simp [B, C, blk_apply]
      have hfr : (-1 : R) ^ Module.finrank R R = -1 := by
        rcases subsingleton_or_nontrivial R with hR | hR
        · exact Subsingleton.elim _ _
        · rw [Module.finrank_self, pow_one]
      rw [← LinearMap.det_conj _ e, h1, det_blk_pivot _ B C _ (blk 0 1 1 0) (by refine LinearMap.ext fun x => ?_; simp [blk_apply]), h2, sub_zero,
        hd s, det_blk_swap, hfr]
      simp only [Nat.succ_inj]
      split_ifs <;> simp [pow_succ]

/-! ## The theorem -/

open LaurentPolynomial in
/-- The determinant of `A` is not zero over the Laurent polynomials. -/
theorem det_triA_ne_zero (m : ℕ) : (triA (sqrtT : (ℤ[T;T⁻¹])ˣ) m).det ≠ 0 := by
  let B : Op (Polynomial ℤ) (Fin m) := arrayMap fun i j =>
    (if (i : ℕ) = j ∨ (i : ℕ) = j + 1 then 1 else 0) + if (j : ℕ) = i ∨ (j : ℕ) = i + 1 then Polynomial.X ^ 2 else 0
  have h1 : Polynomial.toLaurent (R := ℤ) B.det = ((sqrtT : ℤ[T;T⁻¹]) • triA sqrtT m).det := Op.map_det _ fun i j => by
    rw [ent_arrayMap, ent_smul, ent_triA]
    simp only [triCoeff, map_add, mul_add, apply_ite (Polynomial.toLaurent (R := ℤ)), map_one, map_zero, map_pow,
      Polynomial.toLaurent_X, mul_ite, mul_zero, Units.mul_inv]
    congr 2
    rw [pow_two]; rfl
  have h2 : B.det ≠ 0 := fun h => by
    let B0 : Op ℤ (Fin m) := arrayMap fun i j => if (i : ℕ) = j ∨ (i : ℕ) = j + 1 then 1 else 0
    have h3 : Polynomial.evalRingHom (0 : ℤ) B.det = B0.det := Op.map_det _ fun i j => by
      rw [ent_arrayMap, ent_arrayMap, map_add, apply_ite (Polynomial.evalRingHom (0 : ℤ)), apply_ite (Polynomial.evalRingHom (0 : ℤ))]
      simp
    rw [h, map_zero, Op.det_lower _ fun i j hij => by
      have : (i : ℕ) < j := hij
      rw [ent_arrayMap, if_neg (by omega)]] at h3
    simp [B0, ent_arrayMap] at h3
  intro h
  rw [LinearMap.det_smul, h, mul_zero] at h1
  exact h2 (Polynomial.toLaurent_injective (by rw [map_zero]; exact h1))

section
variable {s : Rˣ} {D : BraidClosure → R}

theorem redDet_eq (hD : IsConway s D) {m : ℕ} (b : Braid m) : redDet s b = (-1) ^ m * (triA s m).det * D (close ⟨m, b⟩) := by
  rw [← sub_eq_zero]
  refine BraidSkein.eq_zero_of_increasing (s := s) (g := fun b => redDet s b - (-1) ^ m * (triA s m).det * D (close ⟨m, b⟩)) ?_ ?_ ?_ b
  · intro β γ i
    linear_combination redDet_skein s β γ i - (-1) ^ m * (triA s m).det * hD.skein m β γ i
  · intro i _ y
    simp only [redDet_mul_comm s _ y, close_mul_comm _ y]
  · intro k w hw
    obtain ⟨n, col, neg, rfl, hd⟩ := hw.exists_word_bord
    beta_reduce
    rw [hw.conway hD, ← bord_det, hd s]
    split_ifs <;> ring

/-- A function with the Conway skein relation is compatible with ring homomorphisms. -/
theorem IsConway.map (hD : IsConway s D) {S : Type*} [CommRing S] (φ : R →+* S) :
    IsConway (Units.map φ.toMonoidHom s) (fun c => φ (D c)) where
  skein m β γ i := by
    have := congrArg φ (hD.skein m β γ i)
    simp only [map_sub, _root_.map_mul, ← _root_.map_inv, Units.coe_map] at this ⊢
    exact this
  unknot := by rw [hD.unknot, map_one]
  stab m b := by rw [hD.stab, map_zero]

theorem IsConway.unique {D' : BraidClosure → R} (hD : IsConway s D) (hD' : IsConway s D') : D = D' := by
  funext c
  induction c using Quot.ind with
  | mk p =>
    obtain ⟨m, b⟩ := p
    refine sub_eq_zero.1 (BraidSkein.eq_zero_of_increasing (s := s) (g := fun b => D (close ⟨m, b⟩) - D' (close ⟨m, b⟩)) ?_ ?_ ?_ b)
    · intro β γ i
      linear_combination hD.skein m β γ i - hD'.skein m β γ i
    · intro i _ y
      simp only [close_mul_comm _ y]
    · intro k w hw
      beta_reduce
      rw [hw.conway hD, hw.conway hD', sub_self]

end

theorem seifertBord_map {S : Type*} [CommRing S] (φ : R →+* S) (s : Rˣ) {m n : ℕ} (col : Fin n → Fin m) (neg : Fin n → Bool) :
    φ (seifertBord s col neg).det = (seifertBord (Units.map φ.toMonoidHom s) col neg).det := by
  refine map_det_prod φ fun f => Prod.ext (Sp.ext fun i => ?_) (Sp.ext fun j => ?_)
  · simp [seifertBord, blk_apply, bandSum_apply, apply_ite φ]
  · simp only [seifertBord, blk_apply, Sp.add_apply, bandMap_apply, arrayMap_apply, map_add, map_sum, map_mul, alexCoeff, map_sub, map_natCast,
      ← _root_.map_inv]
    rfl

open LaurentPolynomial in
theorem exists_isConway_of_hom {K : Type*} [CommRing K] [IsDomain K] {φ : ℤ[T;T⁻¹] →+* K} (hφ : Function.Injective φ) {q : Kˣ}
    (hq : Units.map φ.toMonoidHom sqrtT = q) {zinv : K} (hz : ((q : K) - ↑q⁻¹) * zinv = 1) :
    ∃ D : BraidClosure → ℤ[T;T⁻¹], IsConway sqrtT D ∧
    ∀ {m n : ℕ} (col : Fin n → Fin m) (neg : Fin n → Bool), (seifertBord sqrtT col neg).det = (-1) ^ m * D (close ⟨m, arrayBraid col neg⟩) := by
  have q1 : φ ↑sqrtT = q := congrArg Units.val hq
  have q2 : φ ↑sqrtT⁻¹ = ↑q⁻¹ := congrArg Units.val ((map_inv (Units.map φ.toMonoidHom) sqrtT).trans (by rw [hq]))
  have hs : ∀ m : ℕ, ((-1 : K) ^ m) * (-1) ^ m = 1 := fun m => by rw [← mul_pow, neg_one_mul, neg_neg, one_pow]
  obtain ⟨P, hP⟩ : ∃ P : BraidClosure → K, IsConway q P := ⟨_, isConway_conway _ hz⟩
  have hA : ∀ m, (triA q m).det ≠ 0 := fun m h => det_triA_ne_zero m (hφ (by
    rw [map_zero, ← h]
    refine Op.map_det φ fun i j => ?_
    simp only [ent_triA, triCoeff, map_add, apply_ite φ, map_zero, q1, q2]))
  have h1 : ∀ {m n : ℕ} (col : Fin n → Fin m) (neg : Fin n → Bool),
      φ ((-1) ^ m * (seifertBord sqrtT col neg).det) = P (close ⟨m, arrayBraid col neg⟩) := fun {m n} col neg => by
    rw [map_mul, seifertBord_map, hq]
    have h2 := bord_det q col neg
    rw [redDet_eq hP] at h2
    have h3 := hs m
    refine mul_right_cancel₀ (hA m) ?_
    rw [mul_assoc, h2, map_pow, map_neg, map_one]
    linear_combination (triA q m).det * P (close ⟨m, arrayBraid col neg⟩) * h3
  have h2 : ∀ c, ∃ x, φ x = P c := fun c => by
    induction c using Quot.ind with
    | mk p =>
      obtain ⟨m, b⟩ := p
      obtain ⟨n, col, neg, rfl⟩ := exists_word b
      exact ⟨_, h1 col neg⟩
  choose D hD using h2
  refine ⟨D, ⟨fun m β γ i => hφ ?_, hφ ?_, fun m b => hφ ?_⟩, fun {m n} col neg => hφ ?_⟩
  · rw [map_sub, map_mul, map_sub, q1, q2, hD, hD, hD]; exact hP.skein m β γ i
  · rw [hD, map_one]; exact hP.unknot
  · rw [hD, map_zero]; exact hP.stab m b
  · have h3 := hs m
    rw [map_mul, hD, ← h1, map_mul, map_pow, map_neg, map_one]
    linear_combination -(φ (seifertBord sqrtT col neg).det) * h3

open LaurentPolynomial in
theorem exists_isConway_laurent : ∃ D : BraidClosure → ℤ[T;T⁻¹], IsConway sqrtT D ∧
    ∀ {m n : ℕ} (col : Fin n → Fin m) (neg : Fin n → Bool), (seifertBord sqrtT col neg).det = (-1) ^ m * D (close ⟨m, arrayBraid col neg⟩) := by
  have hφ : Function.Injective (algebraMap ℤ[T;T⁻¹] (FractionRing ℤ[T;T⁻¹])) := IsFractionRing.injective _ _
  refine exists_isConway_of_hom hφ rfl (mul_inv_cancel₀ fun h => nonZeroDivisors.ne_zero sqrtT_sub_inv_mem (hφ ?_))
  rw [map_zero, map_sub, ← h]; rfl

open LaurentPolynomial in
/-- **Existence and uniqueness of the Conway polynomial of closed braids**, over every commutative ring and at every unit `s`. -/
theorem existsUnique_isConway (s : Rˣ) : ∃! D : BraidClosure → R, IsConway s D := by
  obtain ⟨D, hD, -⟩ := exists_isConway_laurent
  have hs : Units.map (eval₂ (Int.castRingHom R) s).toMonoidHom sqrtT = s := by ext; simp [sqrtT]
  have h := hD.map (eval₂ (Int.castRingHom R) s)
  rw [hs] at h
  exact ⟨_, h, fun W hW => hW.unique h⟩

open LaurentPolynomial in
/-- **Seifert's theorem for closed braids**: the bordered determinant of `s⁻¹ θ − s θᵀ`, with `θ` the Seifert form of the surface of a
braid word, is `(−1)^m` times the Conway polynomial at `z = s − s⁻¹`, over every commutative ring and for every braid word. -/
theorem seifert_det {s : Rˣ} {D : BraidClosure → R} (hD : IsConway s D) {m n : ℕ} (col : Fin n → Fin m) (neg : Fin n → Bool) :
    (seifertBord s col neg).det = (-1) ^ m * D (close ⟨m, arrayBraid col neg⟩) := by
  obtain ⟨E, hE, h1⟩ := exists_isConway_laurent
  have hs : Units.map (eval₂ (Int.castRingHom R) s).toMonoidHom sqrtT = s := by ext; simp [sqrtT]
  have h := hE.map (eval₂ (Int.castRingHom R) s)
  rw [hs] at h
  have h2 := congrArg (eval₂ (Int.castRingHom R) s) (h1 col neg)
  rw [seifertBord_map, hs, map_mul, map_pow, map_neg, map_one] at h2
  rw [h2, ← congrFun (h.unique hD)]

/-! ## The determinant in a basis of the homology -/

section Basis
variable {m n : ℕ} {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- **Seifert's theorem for closed braids, in a basis of the homology**: `∇ = det(s⁻¹ θ − s θᵀ)`, with `θ` the Seifert form in a basis. Here
`z` maps the functions on the basis to cycles. With a section `q` of the map to the sums over the letters `σ_i^{±1}` it gives a basis of the
functions on the bands. -/
theorem seifert_det_basis {s : Rˣ} {D : BraidClosure → R} (hD : IsConway s D) (col : Fin n → Fin m) (neg : Fin n → Bool)
    (e : Fin m ⊕ κ ≃ Fin n) (q : Sp R (Fin m) →ₗ[R] Sp R (Fin n)) (z : Sp R κ →ₗ[R] Sp R (Fin n))
    (hq : ∀ f, bandSum col R (q f) = f) (hz : ∀ f, IsCycle col (z f)) (hdet : ((splitSum R e).toLinearMap ∘ₗ q.coprod z).det ^ 2 = 1) :
    (arrayMap fun k l : κ => (↑s⁻¹ : R) * seifert col neg (z (Sp.single k)) (z (Sp.single l))
      - (s : R) * seifert col neg (z (Sp.single l)) (z (Sp.single k)) : Op R κ).det = D (close ⟨m, arrayBraid col neg⟩) := by
  let N : Op R (Fin n) := arrayMap (alexCoeff s col neg)
  let P : Op R (Fin n) := q.coprod z ∘ₗ (splitSum R e).toLinearMap
  have hP : P.det ^ 2 = 1 := by
    rw [← hdet, ← LinearMap.det_conj P (splitSum R e)]
    congr 2
    refine LinearMap.ext fun x => ?_
    simp only [P, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply]
  have hPa : ∀ f, P f = q (splitSum R e f).1 + z (splitSum R e f).2 := fun f => rfl
  -- the pairing
  let pr : Sp R (Fin n) → Sp R (Fin n) → R := fun x y => ∑ j, x j * y j
  have ptr : ∀ f j, P.tr f j = pr (P (Sp.single j)) f := fun f j => rfl
  have pq : ∀ (x : Sp R (Fin m)) y, pr y (bandMap col R x) = ∑ i, bandSum col R y i * x i := fun x y => by
    simp only [pr, bandMap_apply, bandSum_apply, Finset.sum_mul, ite_mul, zero_mul]
    rw [Finset.sum_comm]
    simp
  have hsum : ∀ f, bandSum col R (P f) = (splitSum R e f).1 := fun f => by
    rw [hPa, map_add, hq, show bandSum col R (z (splitSum R e f).2) = 0 from Sp.ext (hz _), add_zero]
  have hN : ∀ x y : Sp R (Fin n), pr x (N y) = (↑s⁻¹ : R) * seifert col neg x y - (s : R) * seifert col neg y x := fun x y => by
    have e2 : seifert col neg y x = ∑ j, ∑ k, (seifertCoeff col neg k j : R) * (y k * x j) := Finset.sum_comm
    rw [e2]
    simp only [pr, N, arrayMap_apply, alexCoeff, seifert, Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring
  let E := splitSum R e
  let G : Module.End R (Sp R (Fin m) × Sp R κ) := E.toLinearMap ∘ₗ (P.tr * N * P) ∘ₗ E.symm.toLinearMap
  have h1 : blk 1 0 0 P.tr * seifertBord s col neg * blk 1 0 0 P
      = blk 0 (LinearMap.fst R _ _ ∘ₗ E.toLinearMap) (E.symm.toLinearMap ∘ₗ LinearMap.inl R _ _) (P.tr * N * P) := by
    have a1 : bandSum col R ∘ₗ P = LinearMap.fst R _ _ ∘ₗ E.toLinearMap := LinearMap.ext hsum
    have a2 : P.tr ∘ₗ bandMap col R = E.symm.toLinearMap ∘ₗ LinearMap.inl R _ _ := by
      refine LinearMap.ext fun x => E.injective ?_
      rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply, LinearMap.inl_apply]
      refine Prod.ext (Sp.ext fun i => ?_) (Sp.ext fun k => ?_)
      · change P.tr (bandMap col R x) (e (.inl i)) = x i
        rw [ptr, pq, hsum]; simp [splitSum_apply, Sp.single_apply]
      · change P.tr (bandMap col R x) (e (.inr k)) = 0
        rw [ptr, pq, hsum]; simp [splitSum_apply, Sp.single_apply]
    rw [seifertBord, blk_mul, blk_mul]
    simp only [LinearMap.comp_zero, LinearMap.zero_comp, add_zero, zero_add, ← a1, ← a2]
    rfl
  -- exchange of the factors
  let e' : (Sp R (Fin m) × Sp R (Fin n)) ≃ₗ[R] Sp R κ × (Sp R (Fin m) × Sp R (Fin m)) :=
    ((LinearEquiv.refl R _).prodCongr E).trans ((LinearEquiv.prodAssoc R _ _ _).symm.trans (LinearEquiv.prodComm R _ _))
  let inK : Sp R κ →ₗ[R] Sp R (Fin m) × Sp R κ := LinearMap.inr R _ _
  let inV : Sp R (Fin m) →ₗ[R] Sp R (Fin m) × Sp R κ := LinearMap.inl R _ _
  let prV : Sp R (Fin m) × Sp R κ →ₗ[R] Sp R (Fin m) := LinearMap.fst R _ _
  let prK : Sp R (Fin m) × Sp R κ →ₗ[R] Sp R κ := LinearMap.snd R _ _
  let sV : Sp R (Fin m) × Sp R (Fin m) →ₗ[R] Sp R (Fin m) := LinearMap.snd R _ _
  have h2 : e'.toLinearMap ∘ₗ blk 0 (LinearMap.fst R _ _ ∘ₗ E.toLinearMap) (E.symm.toLinearMap ∘ₗ LinearMap.inl R _ _) (P.tr * N * P)
        ∘ₗ e'.symm.toLinearMap
      = blk (prK ∘ₗ G ∘ₗ inK) (prK ∘ₗ G ∘ₗ inV ∘ₗ sV) (LinearMap.inr R _ _ ∘ₗ prV ∘ₗ G ∘ₗ inK) (blk 0 1 1 (prV ∘ₗ G ∘ₗ inV)) := by
    refine LinearMap.ext fun ⟨k, x, y⟩ => ?_
    have b1 : e'.symm (k, x, y) = (x, E.symm (y, k)) := rfl
    have b2 : ∀ a b, e' (a, b) = ((E b).2, (a, (E b).1)) := fun a b => rfl
    have b3 : (y, k) = inV y + inK k := by simp [inV, inK]
    have b4 : ∀ w, (P.tr * N * P) (E.symm w) = E.symm (G w) := fun w => by simp [G]
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.coe_coe, b1, blk_apply, b2]
    simp only [b4, map_add, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply, LinearMap.zero_apply, zero_add]
    rw [b3, map_add]
    simp only [blk_apply, LinearMap.comp_apply, LinearMap.inl_apply, LinearMap.inr_apply, LinearMap.fst_apply, Prod.snd_add, Prod.fst_add]
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [prK, sV, add_comm]
    · simp [inV, inK]
    · simp [prV, add_comm, add_left_comm]
  have h3 : (prK ∘ₗ G ∘ₗ inK : Op R κ) = arrayMap fun k l : κ => (↑s⁻¹ : R) * seifert col neg (z (Sp.single k)) (z (Sp.single l))
      - (s : R) * seifert col neg (z (Sp.single l)) (z (Sp.single k)) := by
    refine Op.ext_ent fun k l => ?_
    have c1 : ∀ k, P (E.symm (inK (Sp.single k))) = z (Sp.single k) := fun k => by
      rw [hPa]; simp only [E, LinearEquiv.apply_symm_apply]; simp [inK]
    have c2 : (Sp.single (e (.inr k)) : Sp R (Fin n)) = E.symm (inK (Sp.single k)) := E.injective (by
      rw [LinearEquiv.apply_symm_apply]
      refine Prod.ext (Sp.ext fun i => ?_) (Sp.ext fun j => ?_) <;> simp [E, splitSum_apply, Sp.single_apply, inK])
    have c3 : ent (arrayMap fun k l : κ => (↑s⁻¹ : R) * seifert col neg (z (Sp.single k)) (z (Sp.single l))
        - (s : R) * seifert col neg (z (Sp.single l)) (z (Sp.single k)) : Op R κ) k l = (↑s⁻¹ : R) * seifert col neg (z (Sp.single k)) (z (Sp.single l))
        - (s : R) * seifert col neg (z (Sp.single l)) (z (Sp.single k)) := by simp [ent, arrayMap_apply, Sp.single_apply]
    rw [c3, ← hN]
    change P.tr (N (P (E.symm (inK (Sp.single l))))) (e (.inr k)) = _
    rw [ptr, c1, c2, c1]
  have h4 := congrArg LinearMap.det h1
  rw [map_mul, map_mul, det_blk_diag, det_blk_diag, map_one, one_mul, one_mul, Op.det_tr, ← LinearMap.det_conj (blk 0 _ _ _) e', h2,
    det_blk_pivot _ _ _ _ (blk (-(prV ∘ₗ G ∘ₗ inV)) 1 1 0) (by refine LinearMap.ext fun x => ?_; simp [blk_apply]), det_blk_swap] at h4
  have h5 : (prK ∘ₗ G ∘ₗ inV ∘ₗ sV) ∘ₗ blk (-(prV ∘ₗ G ∘ₗ inV)) 1 1 0 ∘ₗ LinearMap.inr R _ _ ∘ₗ prV ∘ₗ G ∘ₗ inK = 0 := by
    refine LinearMap.ext fun x => ?_
    simp [blk_apply, sV]
  have h8 : ((-1 : R) ^ m) * (-1) ^ m = 1 := by rw [← mul_pow, neg_one_mul, neg_neg, one_pow]
  have hfr : ((-1 : R)) ^ Module.finrank R (Sp R (Fin m)) = (-1) ^ m := by
    rcases subsingleton_or_nontrivial R with hR | hR
    · exact Subsingleton.elim _ _
    · rw [show Module.finrank R (Sp R (Fin m)) = m from Module.finrank_fin_fun R]
  rw [h5, sub_zero, hfr, seifert_det hD] at h4
  rw [← h3]
  linear_combination -(-1) ^ m * h4 + D (close ⟨m, arrayBraid col neg⟩) * hP * ((-1) ^ m * (-1) ^ m)
    + (D (close ⟨m, arrayBraid col neg⟩) - (prK ∘ₗ G ∘ₗ inK : Op R κ).det) * h8

/-- If every generator occurs in the word, so for every knot, the homology has a basis as in `seifert_det_basis`, with integer coefficients. -/
theorem exists_homology_basis {col : Fin n → Fin m} (hc : Function.Surjective col) :
    ∃ (κ : Type) (_ : Fintype κ) (_ : DecidableEq κ) (e : Fin m ⊕ κ ≃ Fin n) (q : Sp ℤ (Fin m) →ₗ[ℤ] Sp ℤ (Fin n))
      (z : Sp ℤ κ →ₗ[ℤ] Sp ℤ (Fin n)), (∀ f, bandSum col ℤ (q f) = f) ∧ (∀ f, IsCycle col (z f))
        ∧ ((splitSum ℤ e).toLinearMap ∘ₗ q.coprod z).det = 1 := by
  obtain ⟨f, hf⟩ := hc.hasRightInverse
  have hf' : ∀ i, col (f i) = i := hf
  have inj : Function.Injective f := hf.injective
  let κ := {j : Fin n // f (col j) ≠ j}
  let e : Fin m ⊕ κ ≃ Fin n :=
    { toFun := Sum.elim f Subtype.val
      invFun := fun j => if h : f (col j) = j then .inl (col j) else .inr ⟨j, h⟩
      left_inv := fun x => by
        rcases x with i | k
        · simp [hf']
        · simp [k.2]
      right_inv := fun j => by
        by_cases h : f (col j) = j <;> simp [h] }
  let q : Sp ℤ (Fin m) →ₗ[ℤ] Sp ℤ (Fin n) := (splitSum ℤ e).symm.toLinearMap ∘ₗ LinearMap.inl ℤ _ _
  let B : Sp ℤ κ →ₗ[ℤ] Sp ℤ (Fin m) := arrayMap fun i k => -(if col k.1 = i then 1 else 0)
  let z : Sp ℤ κ →ₗ[ℤ] Sp ℤ (Fin n) := (splitSum ℤ e).symm.toLinearMap ∘ₗ B.prod LinearMap.id
  have hs : ∀ x : Sp ℤ (Fin m) × Sp ℤ κ, bandSum col ℤ ((splitSum ℤ e).symm x) = fun i => x.1 i + ∑ k : κ, if col k.1 = i then x.2 k else 0 := fun x => by
    ext i
    rw [bandSum_apply, ← e.sum_comp, Fintype.sum_sum_type]
    have e1 : ∀ i, (splitSum ℤ e).symm x (e (.inl i)) = x.1 i := fun i => congrFun (congrArg Prod.fst ((splitSum ℤ e).apply_symm_apply x)) i
    have e2 : ∀ k, (splitSum ℤ e).symm x (e (.inr k)) = x.2 k := fun k => congrFun (congrArg Prod.snd ((splitSum ℤ e).apply_symm_apply x)) k
    simp only [e1, e2]
    congr 1
    simp [e, hf']
  refine ⟨κ, inferInstance, inferInstance, e, q, z, fun g => ?_, fun g => ?_, ?_⟩
  · simp only [q, LinearMap.comp_apply, LinearEquiv.coe_coe, hs]; ext i; simp
  · refine fun i => (congrFun (hs (B g, g)) i).trans ?_
    simp [B, arrayMap_apply]
  · have h1 : (splitSum ℤ e).toLinearMap ∘ₗ q.coprod z = blk 1 B 0 1 := by
      refine LinearMap.ext fun x => ?_
      simp [q, z, blk_apply]
    rw [h1, det_blk_shear]

end Basis

end QOU.LinkCarrier
