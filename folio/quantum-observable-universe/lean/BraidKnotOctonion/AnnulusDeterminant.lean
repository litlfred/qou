/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusTower
import BraidKnotOctonion.AnnulusBend
import MathlibExt.MixedJacobiTrudi

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Hadji–Morton, Theorem 3.1

`E` and `F` are dual strands with the Homfly skein relation. `hZ` is the sequence of closed row
idempotents in the annulus, extended by `0` to negative indices. `det star w` is the determinant whose
row `i` is `h_{w_i}, h_{w_i + 1}, …` for `E`, or `h*_{w_i}, h*_{w_i - 1}, …` for the opposite strand
`F` if `star i`. Every such determinant is an eigenvector of the two meridian maps
(`meridian_det_left`, `meridian_det_right`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus,
Theorem 3.1
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl
  QOU.OrientedSkein.Morton

universe r v w

variable {R : Type r} [CommRing R] {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

/-- **The skein of the annulus**, `End(𝟙)`, a commutative algebra -/
noncomputable abbrev Ann (R : Type r) [CommRing R] (C : Type w) [Category.{v} C] [Preadditive C]
    [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]
    [BraidedCategory C] : Type _ := End (𝟙_ (HTr R C))

noncomputable instance : CommRing (Ann R C) where
  mul_comm X Y := by
    refine End.ext ?_
    change Y.asHom ≫ X.asHom = X.asHom ≫ Y.asHom
    have := sideR_natural X.asHom Y.asHom
    rwa [sideR_unit] at this

/-- the skein of the annulus with two boundary points, when it is commutative -/
@[reducible] noncomputable def annE (E : C)
    (comm : ∀ x y : End (⟨E⟩ : HTr R C), x * y = y * x) : CommRing (End (⟨E⟩ : HTr R C)) where
  mul_comm := comm

/-- a sequence, extended by `0` -/
def ext0 {M : Type*} [Zero M] (f : ℕ → M) (n : ℤ) : M := if 0 ≤ n then f n.toNat else 0

theorem ext0_neg {M : Type*} [Zero M] (f : ℕ → M) {n : ℤ} (hn : n < 0) : ext0 f n = 0 :=
  if_neg (by omega)

theorem ext0_nat {M : Type*} [Zero M] (f : ℕ → M) (n : ℕ) : ext0 f (n : ℤ) = f n := by
  simp [ext0]

/-- a recursion on `ℕ` extends to `ℤ` -/
theorem ext0_rec {M N : Type*} [AddCommGroup M] [Zero N] {y : ℕ → M} {h : ℕ → N} {a : M → M}
    {l : N → M} (ha : a 0 = 0) (hl : l 0 = 0) (h0 : y 0 = l (h 0))
    (hr : ∀ n, y (n + 1) = a (y n) + l (h (n + 1))) (n : ℤ) :
    ext0 y n = a (ext0 y (n - 1)) + l (ext0 h n) := by
  rcases lt_trichotomy n 0 with hn | rfl | hn
  · rw [ext0_neg _ hn, ext0_neg _ hn, ext0_neg _ (by omega), ha, hl, add_zero]
  · rw [ext0_neg y (show (0 : ℤ) - 1 < 0 by norm_num), ha, zero_add]; exact h0
  · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = (m + 1 : ℕ) := ⟨n.toNat - 1, by omega⟩
    rw [show ((m + 1 : ℕ) : ℤ) - 1 = m by push_cast; ring, ext0_nat, ext0_nat, ext0_nat, hr]

variable {s v : Rˣ} {E F : C} {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}

/-- the closed row idempotents `h_n`, with `h_n = 0` for `n < 0` -/
noncomputable def hZ (h : Skein (s : R) ((s⁻¹ : Rˣ) : R) E)
    (H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n) : ℤ → Ann R C :=
  ext0 fun n => End.of (hh R (rowM h H) n)

/-- **The determinant `A_w`** of Hadji and Morton -/
noncomputable def det (hE : Skein (s : R) ((s⁻¹ : Rˣ) : R) E)
    (hF : Skein (s : R) ((s⁻¹ : Rˣ) : R) F) (H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n) {N : ℕ}
    (star : Fin N → Bool) (w : Fin N → ℤ) : Ann R C :=
  D N (entry (hZ hE H) (hZ hF H) star w)

theorem ext0_smul {M : Type*} [AddCommGroup M] [Module R M] {φ : M →ₗ[R] M} {h : ℕ → M} {c : ℕ → R}
    {d : ℤ → R} (hd : ∀ n : ℕ, d n = c n) (hc : ∀ n, φ (h n) = c n • h n) (n : ℤ) :
    φ (ext0 h n) = d n • ext0 h n := by
  rcases lt_or_ge n 0 with hn | hn
  · rw [ext0_neg _ hn, map_zero, smul_zero]
  · lift n to ℕ using hn
    rw [ext0_nat, hc, hd]

theorem zp (s : Rˣ) (n : ℕ) (k : ℤ) :
    ((s ^ (k + 2 * (n : ℤ)) : Rˣ) : R) = ((s ^ k : Rˣ) : R) * (s : R) ^ (2 * n) := by
  rw [zpow_add, Units.val_mul, zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val, pow_mul]
  norm_cast

section Bent

variable (R) (E F) [ExactPairing F E]

/-- bend the strand `F` in the annulus -/
noncomputable def bendA : End (⟨F⟩ : HTr R C) → End (⟨E⟩ : HTr R C) := fun f =>
  End.of (bend ((incl (R := R)).map (η_ F E)) (incl.map (ε_ F E)) f.asHom)

theorem bendA_one : bendA R E F 1 = 1 := by
  letI := pairA R F E
  letI : HasRightDual (⟨F⟩ : HTr R C) := ⟨⟨E⟩⟩
  exact End.ext (rightAdjointMate_id (X := (⟨F⟩ : HTr R C)))

theorem bendA_comp (f g : (⟨F⟩ : HTr R C) ⟶ ⟨F⟩) :
    bendA R E F (End.of (f ≫ g)) = bendA R E F (End.of f) * bendA R E F (End.of g) := by
  exact End.ext (bend_comp' (pairA R F E).coevaluation_evaluation' (pairA R F E).evaluation_coevaluation' f g)

theorem bendA_sideL (X : Ann R C) : bendA R E F (End.of (sideL ⟨F⟩ X.asHom)) = End.of (sideR ⟨E⟩ X.asHom) := by
  have := bend_sideL (n := (incl (R := R)).map (η_ F E)) (e := incl.map (ε_ F E)) X.asHom (𝟙 (⟨F⟩ : HTr R C))
  rw [Category.comp_id] at this
  have h1 : bend ((incl (R := R)).map (η_ F E)) (incl.map (ε_ F E)) (𝟙 _) = 𝟙 _ :=
    congrArg End.asHom (bendA_one R E F)
  rw [h1, Category.comp_id] at this; exact End.ext this

theorem bendA_sideR (X : Ann R C) : bendA R E F (End.of (sideR ⟨F⟩ X.asHom)) = End.of (sideL ⟨E⟩ X.asHom) := by
  have := bend_sideR (n := (incl (R := R)).map (η_ F E)) (e := incl.map (ε_ F E)) X.asHom (𝟙 (⟨F⟩ : HTr R C))
  rw [Category.comp_id] at this
  have h1 : bend ((incl (R := R)).map (η_ F E)) (incl.map (ε_ F E)) (𝟙 _) = 𝟙 _ :=
    congrArg End.asHom (bendA_one R E F)
  rw [h1, Category.comp_id] at this; exact End.ext this

theorem bendA_add (f g : End (⟨F⟩ : HTr R C)) :
    bendA R E F (f + g) = bendA R E F f + bendA R E F g := End.ext (bend_add _ _)

theorem bendA_smul (c : R) (f : End (⟨F⟩ : HTr R C)) : bendA R E F (c • f) = c • bendA R E F f :=
  End.ext (bend_smul _ _)

variable {R} {E F} (hF : Skein (s : R) ((s⁻¹ : Rˣ) : R) F)
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) hF.su H)

variable (E H) in
/-- the bent sequence `y*_n` -/
noncomputable def ys (n : ℕ) : End (⟨E⟩ : HTr R C) :=
  bendA R E F (End.of (yy (s : R) ((s⁻¹ : Rˣ) : R) (rowM hF H) n))

include hH

/-- **Hadji–Morton (8)** -/
theorem ys_L (n : ℕ) : ys E H hF (n + 1) = (s : R) • (bendA R E F (End.of (turn R F)) * ys E H hF n) +
    sideRHom R (⟨E⟩ : HTr R C) (End.of (hh R (rowM hF H) (n + 1))) := by
  obtain ⟨T⟩ := Tower.ofNeg hF hH
  rw [ys, yy_succ_L hF.su T]
  exact (bendA_add R E F _ _).trans (congrArg₂ (· + ·) ((bendA_smul R E F _ _).trans
    (congrArg ((s : R) • ·) (bendA_comp R E F _ _))) (bendA_sideL R E F _))

/-- **Hadji–Morton (9)** -/
theorem ys_R (n : ℕ) : ys E H hF (n + 1) =
    ((s⁻¹ : Rˣ) : R) • (bendA R E F (End.of (turn R F)) * ys E H hF n) +
      sideLHom R (⟨E⟩ : HTr R C) (End.of (hh R (rowM hF H) (n + 1))) := by
  obtain ⟨T⟩ := Tower.ofPos hF hH
  rw [ys, yy_succ_R hF.su T]
  exact (bendA_add R E F _ _).trans (congrArg₂ (· + ·) ((bendA_smul R E F _ _).trans
    (congrArg (((s⁻¹ : Rˣ) : R) • ·) (bendA_comp R E F _ _))) (bendA_sideR R E F _))

theorem ys_zero : ys E H hF 0 = 1 := by
  obtain ⟨T⟩ := Tower.ofNeg hF hH
  rw [ys, yy_zero (rowM_zero hF) T]; exact bendA_one R E F

end Bent

section Main

theorem hZ_left {A B : C} {δ : R} (hE : Skein (s : R) ((s⁻¹ : Rˣ) : R) A)
    (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) hE.su H)
    {cup : 𝟙_ C ⟶ A ⊗ B} {cap : A ⊗ B ⟶ 𝟙_ C} (hl : cup ≫ cap = δ • 𝟙 _)
    (h1 : ptrR cup cap (β_ A A).inv = (v : R) • 𝟙 _) (n : ℤ) :
    meridian (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap) (hZ hE H n).asHom =
      ((v : R) * (((s ^ (1 - 2 * n) : Rˣ) : R) - s) + δ) • (hZ hE H n).asHom := by
  obtain ⟨Tn⟩ := Tower.ofNeg hE hH
  obtain ⟨Tp⟩ := Tower.ofPos hE hH
  refine congrArg End.asHom (ext0_smul (φ := meridianL (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) R (incl.map cup) (incl.map cap))
    (d := fun n => (v : R) * (((s ^ (1 - 2 * n) : Rˣ) : R) - s) + δ)
    (fun n => ?_) (fun n => End.ext (meridian_left hE.su (rowM_zero hE) hl h1 Tn Tp n)) n)
  have := zp s⁻¹ n (-1)
  rw [show -1 + 2 * (n : ℤ) = -(1 - 2 * n) by ring, inv_zpow', neg_neg, inv_zpow', neg_neg,
    zpow_one] at this
  beta_reduce
  rw [this]

theorem hZ_right {A B : C} {δ : R} (hF : Skein (s : R) ((s⁻¹ : Rˣ) : R) B)
    (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) hF.su H)
    {cup : 𝟙_ C ⟶ A ⊗ B} {cap : A ⊗ B ⟶ 𝟙_ C} (hl : cup ≫ cap = δ • 𝟙 _)
    (h2 : ptrL cup cap (β_ B B).hom = ((v⁻¹ : Rˣ) : R) • 𝟙 _) (n : ℤ) :
    meridian (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap) (hZ hF H n).asHom =
      (((v⁻¹ : Rˣ) : R) * (((s ^ (2 * n - 1) : Rˣ) : R) - ((s⁻¹ : Rˣ) : R)) + δ) • (hZ hF H n).asHom := by
  obtain ⟨Tn⟩ := Tower.ofNeg hF hH
  obtain ⟨Tp⟩ := Tower.ofPos hF hH
  refine congrArg End.asHom (ext0_smul (φ := meridianL (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) R (incl.map cup) (incl.map cap))
    (d := fun n => ((v⁻¹ : Rˣ) : R) * (((s ^ (2 * n - 1) : Rˣ) : R) - ((s⁻¹ : Rˣ) : R)) + δ)
    (fun n => ?_) (fun n => End.ext (meridian_right hF.su (rowM_zero hF) hl h2 Tn Tp n)) n)
  have := zp s n (-1)
  rw [show -1 + 2 * (n : ℤ) = 2 * n - 1 by ring, zpow_neg_one] at this
  beta_reduce
  rw [this]

variable (hE : Skein (s : R) ((s⁻¹ : Rˣ) : R) E) (hF : Skein (s : R) ((s⁻¹ : Rˣ) : R) F)
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) hE.su H)

include hH

/-- the relations (6)–(9), for all integers, with a unit `a` -/
theorem relations [ExactPairing F E] (comm : ∀ x y : End (⟨E⟩ : HTr R C), x * y = y * x) :
    letI := annE E comm
    ∃ (a : (End (⟨E⟩ : HTr R C))ˣ) (y ys : ℤ → End (⟨E⟩ : HTr R C)),
      (∀ n, y n = ((s⁻¹ : Rˣ) : R) • (a * y (n - 1)) + sideRHom R (⟨E⟩ : HTr R C) (hZ hE H n)) ∧
      (∀ n, y n = (s : R) • (a * y (n - 1)) + sideLHom R (⟨E⟩ : HTr R C) (hZ hE H n)) ∧
      (∀ n, ys n = (s : R) • (((a⁻¹ : (End (⟨E⟩ : HTr R C))ˣ) : End (⟨E⟩ : HTr R C)) * ys (n - 1)) +
        sideRHom R (⟨E⟩ : HTr R C) (hZ hF H n)) ∧
      ∀ n, ys n = ((s⁻¹ : Rˣ) : R) •
        (((a⁻¹ : (End (⟨E⟩ : HTr R C))ˣ) : End (⟨E⟩ : HTr R C)) * ys (n - 1)) +
          sideLHom R (⟨E⟩ : HTr R C) (hZ hF H n) := by
  obtain ⟨Tn⟩ := Tower.ofNeg hE hH
  obtain ⟨Tp⟩ := Tower.ofPos hE hH
  letI := annE E comm
  let a : (End (⟨E⟩ : HTr R C))ˣ := Units.mkOfMulEqOne (End.of (turn R E)) (bendA R E F (End.of (turn R F)))
    ((mul_comm _ _).trans (End.ext turn_bend))
  have hy0 := congrArg End.of (yy_zero (s := (s : R)) (rowM_zero hE) Tn)
  have hy0' := ys_zero (E := E) hF hH
  have c : ∀ n, End.of (turn R E ≫ yy (s : R) ((s⁻¹ : Rˣ) : R) (rowM hE H) n) =
      Mul.mul (α := End (⟨E⟩ : HTr R C)) a (End.of (yy (s : R) ((s⁻¹ : Rˣ) : R) (rowM hE H) n)) :=
    fun n => comm (End.of (yy (s : R) ((s⁻¹ : Rˣ) : R) (rowM hE H) n)) (End.of (turn R E))
  refine ⟨a, ext0 fun n => End.of (yy (s : R) ((s⁻¹ : Rˣ) : R) (rowM hE H) n), ext0 (ys E H hF), ?_, ?_, ?_, ?_⟩
  · refine ext0_rec (a := fun z => ((s⁻¹ : Rˣ) : R) • ((a : End (⟨E⟩ : HTr R C)) * z)) (by simp)
      (map_zero _) ?_ fun n => ?_
    · rw [hy0, hh_zero (rowM_zero hE)]; exact (map_one (sideRHom R (⟨E⟩ : HTr R C))).symm
    · rw [yy_succ_R hE.su Tp]
      exact congrArg (fun z => ((s⁻¹ : Rˣ) : R) • z + sideRHom R (⟨E⟩ : HTr R C)
        (End.of (hh R (rowM hE H) (n + 1)))) (c n)
  · refine ext0_rec (a := fun z => (s : R) • ((a : End (⟨E⟩ : HTr R C)) * z)) (by simp)
      (map_zero _) ?_ fun n => ?_
    · rw [hy0, hh_zero (rowM_zero hE)]; exact (map_one (sideLHom R (⟨E⟩ : HTr R C))).symm
    · rw [yy_succ_L hE.su Tn]
      exact congrArg (fun z => (s : R) • z + sideLHom R (⟨E⟩ : HTr R C)
        (End.of (hh R (rowM hE H) (n + 1)))) (c n)
  · refine ext0_rec (a := fun z => (s : R) • (((a⁻¹ : (End (⟨E⟩ : HTr R C))ˣ) : End (⟨E⟩ : HTr R C)) * z))
      (by simp) (map_zero _) ?_ fun n => ?_
    · rw [hy0', hh_zero (rowM_zero hF)]; exact (map_one (sideRHom R (⟨E⟩ : HTr R C))).symm
    · exact ys_L hF hH n
  · refine ext0_rec (a := fun z => ((s⁻¹ : Rˣ) : R) •
      (((a⁻¹ : (End (⟨E⟩ : HTr R C))ˣ) : End (⟨E⟩ : HTr R C)) * z)) (by simp) (map_zero _) ?_ fun n => ?_
    · rw [hy0', hh_zero (rowM_zero hF)]; exact (map_one (sideLHom R (⟨E⟩ : HTr R C))).symm
    · exact ys_R hF hH n

variable [ExactPairing F E] (comm : ∀ x y : End (⟨E⟩ : HTr R C), x * y = y * x) {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)

include comm hδ

/-- **Hadji–Morton, Theorem 3.1**, for the loop with `E` on the left (the map `φ̄`). -/
theorem meridian_det_left {cup : 𝟙_ C ⟶ E ⊗ F} {cap : E ⊗ F ⟶ 𝟙_ C} (hl : cup ≫ cap = δ • 𝟙 _)
    (h1 : ptrR cup cap (β_ E E).inv = (v : R) • 𝟙 _)
    (h2 : ptrL cup cap (β_ F F).hom = ((v⁻¹ : Rˣ) : R) • 𝟙 _)
    {N : ℕ} (star : Fin N → Bool) (w : Fin N → ℤ) :
    meridian (D := HTr R C) (A := ⟨E⟩) (B := ⟨F⟩) (incl.map cup) (incl.map cap)
      (det hE hF H star w).asHom = value s v δ star w • (det hE hF H star w).asHom := by
  letI := annE E comm
  obtain ⟨a, y, ys, r1, r2, r3, r4⟩ := relations hE hF hH comm
  refine congrArg End.asHom (mixed_eigen (l := sideRHom R (⟨E⟩ : HTr R C)) (r := sideLHom R (⟨E⟩ : HTr R C))
    (cl := closeRL (D := HTr R C) (A := ⟨E⟩) (B := ⟨F⟩) R (incl.map cup) (incl.map cap))
    (fun Y X => End.ext (closeR_sideR_comp X.asHom Y.asHom)) ?_ r1 r2 r3 r4
    (fun n => End.ext (hZ_left hE hH hl h1 n)) (fun n => End.ext (hZ_right hF hH hl h2 n)) hδ star w)
  rw [Algebra.algebraMap_eq_smul_one]
  exact End.ext (closeR_id.trans (incl_loop hl))

/-- **Hadji–Morton, Theorem 3.1**, for the loop with `F` on the left (the map `φ`). -/
theorem meridian_det_right {cup : 𝟙_ C ⟶ F ⊗ E} {cap : F ⊗ E ⟶ 𝟙_ C} (hl : cup ≫ cap = δ • 𝟙 _)
    (h1 : ptrR cup cap (β_ F F).inv = (v : R) • 𝟙 _)
    (h2 : ptrL cup cap (β_ E E).hom = ((v⁻¹ : Rˣ) : R) • 𝟙 _)
    {N : ℕ} (star : Fin N → Bool) (w : Fin N → ℤ) :
    meridian (D := HTr R C) (A := ⟨F⟩) (B := ⟨E⟩) (incl.map cup) (incl.map cap)
      (det hE hF H star w).asHom = value s⁻¹ v⁻¹ δ star w • (det hE hF H star w).asHom := by
  letI := annE E comm
  obtain ⟨a, y, ys, r1, r2, r3, r4⟩ := relations hE hF hH comm
  have key := mixed_eigen (s := s⁻¹) (v := v⁻¹) (l := sideLHom R (⟨E⟩ : HTr R C))
    (r := sideRHom R (⟨E⟩ : HTr R C)) (h := hZ hE H) (hs := hZ hF H) (y := y) (ys := ys) (a := a) (δ := δ)
    (cl := closeLL (D := HTr R C) (A := ⟨F⟩) (B := ⟨E⟩) R (incl.map cup) (incl.map cap))
    (fun Y X => End.ext (closeL_sideL_comp X.asHom Y.asHom)) ?_ (by rw [inv_inv]; exact r2) r1 r4 (by rw [inv_inv]; exact r3)
    ?_ ?_ (by rw [inv_inv, inv_inv]; linear_combination -hδ) star w
  · exact (closeL_sideR _).symm.trans (congrArg End.asHom key)
  · rw [Algebra.algebraMap_eq_smul_one]
    exact End.ext (closeL_id.trans (incl_loop hl))
  · intro n
    refine End.ext (((closeL_sideR _).trans (hZ_right hE hH hl h2 n)).trans
      (congrArg (· • (hZ hE H n).asHom) ?_))
    rw [inv_zpow', neg_sub]
  · intro n
    refine End.ext (((closeL_sideR _).trans (hZ_left hF hH hl h1 n)).trans
      (congrArg (· • (hZ hF H n).asHom) ?_))
    rw [inv_zpow', neg_sub, inv_inv, inv_inv]

end Main

end QOU.OrientedSkein.AnnulusRow
