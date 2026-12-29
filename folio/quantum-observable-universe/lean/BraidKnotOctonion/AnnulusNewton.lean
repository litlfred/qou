/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.NewtonPolynomialRing
import BraidKnotOctonion.AnnulusGenerate

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Newton's identities for the closed powers of the turn

The closed powers of the turn and the closed rows `h_n` satisfy Newton's identities (`closed_turn_newton`). The
coefficient of `h_n` is a unit times the quantum integer of `n`, and the coefficient of the closed `n`-th power of the
turn is a unit.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian _root_.MathlibExt.MurphySeries QOU.SchurWeyl QOU.OrientedSkein.Morton

universe r v w

theorem closeR_one {D : Type*} [Category D] [MonoidalCategory D] {A B : D} (cup : 𝟙_ D ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ D) :
    closeR cup cap (𝟙 A) = cup ≫ cap := by simp [closeR]

/-- Newton's identities from the recursion of the strands `y_n` -/
theorem newton_of {R L B : Type*} [CommRing R] [CommRing L] [Algebra R L] [Ring B] [Algebra R B]
    (cl : B →ₗ[R] L) (l : L → B) (hl : ∀ X Y, cl (l X * Y) = X * cl Y)
    (comm : ∀ x y : B, x * y = y * x) {c δ : R} (a : B) (y : ℕ → B) (h : ℕ → L) {e : ℕ → R} (e0 : e 0 = 0)
    (h0 : h 0 = 1) (y0 : y 0 = 1) (hy : ∀ n, y (n + 1) = c • (a * y n) + l (h (n + 1)))
    (hcl : ∀ n, cl (y n) = (δ + e n) • h n) : Newton c e h fun k => cl (a ^ k) where
  zero := h0
  succ n := by
    have key : ∀ n m, cl (a ^ m * y n) =
        ∑ k ∈ Finset.range (n + 1), c ^ (n - k) • (h k * cl (a ^ (m + (n - k)))) := by
      intro n
      induction n with
      | zero => intro m; simp [y0, h0]
      | succ n ih =>
        intro m
        rw [hy, mul_add, map_add, mul_smul_comm, map_smul, ← mul_assoc, ← pow_succ, comm (a ^ m) (l _), hl, ih,
          Finset.sum_range_succ _ (n + 1), Finset.smul_sum]
        refine congrArg₂ (· + ·) (Finset.sum_congr rfl fun k hk => ?_) (by simp)
        have hk := Finset.mem_range.1 hk
        rw [smul_smul, ← pow_succ', show n + 1 - k = n - k + 1 by omega, show m + 1 + (n - k) = m + (n - k + 1) by omega]
    have h1 := key (n + 1) 0
    have h2 : cl 1 = δ • 1 := by rw [← y0, hcl, e0, h0, add_zero]
    rw [pow_zero, one_mul, hcl, Finset.sum_range_succ] at h1
    simp only [Nat.sub_self, pow_zero, one_smul, zero_add, add_zero, h2] at h1
    rw [add_smul, add_comm, mul_smul_comm, mul_one] at h1
    exact add_right_cancel h1

variable {R : Type r} [CommRing R] {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]
  {s v : Rˣ} {E F : C} {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
  (hE : Skein (s : R) ((s⁻¹ : Rˣ) : R) E) (hF : Skein (s : R) ((s⁻¹ : Rˣ) : R) F)
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) hE.su H) [ExactPairing F E]
  (comm : ∀ x y : End (⟨E⟩ : HTr R C), x * y = y * x) {δ : R}

include hF hH comm

/-- **Newton's identities** for the closed powers of the turn, for both directions. -/
theorem closed_turn_newton {cup : 𝟙_ C ⟶ E ⊗ F} (hl : cup ≫ ε_ F E = δ • 𝟙 _)
    (h1 : ptrR cup (ε_ F E) (β_ E E).inv = (v : R) • 𝟙 _)
    (h2 : ptrL cup (ε_ F E) (β_ F F).hom = ((v⁻¹ : Rˣ) : R) • 𝟙 _) :
    Newton (L := Ann R C) ((s⁻¹ : Rˣ) : R) (fun n => ((s⁻¹ : Rˣ) : R) * v * cc ((s⁻¹ : Rˣ) : R) n)
        (fun n => End.of (hh R (rowM hE H) n))
        (fun k => (closeRL (D := HTr R C) (A := ⟨E⟩) (B := ⟨F⟩) R (incl.map cup) (incl.map (ε_ F E))
          (tE R E ^ k) : Ann R C)) ∧
      Newton (L := Ann R C) (s : R) (fun n => (s : R) * ((v⁻¹ : Rˣ) : R) * cc (s : R) n)
        (fun n => End.of (hh R (rowM hF H) n))
        (fun k => (closeRL (D := HTr R C) (A := ⟨E⟩) (B := ⟨F⟩) R (incl.map cup) (incl.map (ε_ F E))
          ((bendA R E F (End.of (turn R F))) ^ k) : Ann R C)) := by
  obtain ⟨Tn⟩ := Tower.ofNeg hE hH
  obtain ⟨Tp⟩ := Tower.ofPos hE hH
  obtain ⟨Un⟩ := Tower.ofNeg hF hH
  obtain ⟨Up⟩ := Tower.ofPos hF hH
  let cl : End (⟨E⟩ : HTr R C) →ₗ[R] Ann R C :=
    closeRL (D := HTr R C) (A := ⟨E⟩) (B := ⟨F⟩) R (incl.map cup) (incl.map (ε_ F E))
  have hlin : ∀ (X : Ann R C) (Y : End (⟨E⟩ : HTr R C)), cl (sideRHom R (⟨E⟩ : HTr R C) X * Y) = X * cl Y := by
    intro X Y
    rw [comm, mul_comm X]
    exact End.ext (closeR_sideR_comp X.asHom Y.asHom)
  constructor
  · exact newton_of (L := Ann R C) (δ := δ) cl _ hlin comm (tE R E)
      (fun n => End.of (yy (s : R) ((s⁻¹ : Rˣ) : R) (rowM hE H) n)) (fun n => End.of (hh R (rowM hE H) n))
      (by simp [cc]) (End.ext (hh_zero (rowM_zero hE))) (End.ext (yy_zero (rowM_zero hE) Tn))
      (fun n => by rw [comm (tE R E)]; exact End.ext (yy_succ_R hE.su Tp n))
      (fun n => End.ext (closeR_yy (R := R) hE.su hl h1 Tn Tp n))
  · exact newton_of (L := Ann R C) (δ := δ) cl _ hlin comm (bendA R E F (End.of (turn R F)))
      (ys E H hF) (fun n => End.of (hh R (rowM hF H) n)) (by simp [cc]) (End.ext (hh_zero (rowM_zero hF))) (ys_zero hF hH) (ys_L hF hH)
      (fun n => by
        letI := pairA R F E
        exact End.ext ((closeR_bend (E := (⟨E⟩ : HTr R C)) (F := ⟨F⟩) (incl.map cup)
          (yy (s : R) ((s⁻¹ : Rˣ) : R) (rowM hF H) n)).trans (closeL_yy (R := R) hF.su hl h2 Un Up n)))

end QOU.OrientedSkein.AnnulusRow
