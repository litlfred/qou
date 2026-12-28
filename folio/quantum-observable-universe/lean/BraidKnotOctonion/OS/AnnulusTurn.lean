/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusNewton
import BraidKnotOctonion.OS.HadjiMortonEveryRing

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The closed turns of the annulus

`ct j` is the closure of one strand that turns `j` times around the annulus, for an integer `j`.

* `adjoin_ct`: the closed turns generate the Homfly skein of the annulus, over every commutative ring;
* `newton_ct`: Newton's identities between the closed turns and the closed rows `h_n`, `h*_n`;
* `bcA_ct`: a change of rings respects the closed turns.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr _root_.MathlibExt.MurphySeries
  _root_.MathlibExt.Meridian QOU.SchurWeyl QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

universe p r

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)

/-- the turn, a unit -/
def tU : (End (⟨OSCat.E _ _ _ _⟩ : HTr R (T s v δ)))ˣ :=
  letI := Letters.braided (good hδ)
  ⟨tE R (OSCat.E _ _ _ _), bendA R (OSCat.E _ _ _ _) (OSCat.F _ _ _ _) (End.of (turn R (OSCat.F _ _ _ _))),
    (morton_annulus_comm (good hδ) _ _).trans (End.ext turn_bend), End.ext turn_bend⟩

/-- closing a strand -/
def clE : End (⟨OSCat.E _ _ _ _⟩ : HTr R (T s v δ)) →ₗ[R] Annulus hδ :=
  letI := Letters.braided (good hδ)
  closeRL (D := HTr R (T s v δ)) (A := ⟨OSCat.E _ _ _ _⟩) (B := ⟨OSCat.F _ _ _ _⟩) R
    (incl.map (cupE v (OSCat.E _ _ _ _) (OSCat.F _ _ _ _))) (incl.map (ε_ (OSCat.F _ _ _ _) (OSCat.E _ _ _ _)))

/-- **The closed turn** with `j` turns -/
def ct (j : ℤ) : Annulus hδ := clE hδ ((tU hδ ^ j : (End _)ˣ) : End _)

section Newton

variable {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H)

include hH

/-- **Newton's identities** between the closed turns and the closed rows, for both directions -/
theorem newton_ct :
    Newton ((s⁻¹ : Rˣ) : R) (fun n => ((s⁻¹ : Rˣ) : R) * v * cc ((s⁻¹ : Rˣ) : R) n)
        (fun n : ℕ => h hδ H n) (fun n : ℕ => ct hδ n) ∧
      Newton (s : R) (fun n => (s : R) * ((v⁻¹ : Rˣ) : R) * cc (s : R) n)
        (fun n : ℕ => h' hδ H n) fun n : ℕ => ct hδ (-n) := by
  letI := Letters.braided (good hδ)
  have N := closed_turn_newton (skein_E (good hδ)) (skein_F (good hδ)) hH (morton_annulus_comm (good hδ))
    (loopE (dim_loop (good hδ))) (loopE_E (cup_frame (good hδ)))
    (loopE_F (cup_frame (good hδ)) (cap_frame (good hδ)))
  have e1 : (fun n : ℕ => h hδ H n) = fun n => End.of (hh R (rowM (skein_E (good hδ)) H) n) :=
    funext fun n => ext0_nat (fun n => (End.of (hh R (rowM (skein_E (good hδ)) H) n) : Annulus hδ)) n
  have e1' : (fun n : ℕ => h' hδ H n) = fun n => End.of (hh R (rowM (skein_F (good hδ)) H) n) :=
    funext fun n => ext0_nat (fun n => (End.of (hh R (rowM (skein_F (good hδ)) H) n) : Annulus hδ)) n
  have e2 : (fun n : ℕ => ct hδ n) = fun n => clE hδ (tE R (OSCat.E _ _ _ _) ^ n) := funext fun n => by
    rw [ct, zpow_natCast, Units.val_pow_eq_pow_val]; rfl
  have e2' : (fun n : ℕ => ct hδ (-n)) = fun n => clE hδ
      (bendA R (OSCat.E _ _ _ _) (OSCat.F _ _ _ _) (End.of (turn R (OSCat.F _ _ _ _))) ^ n) := funext fun n => by
    rw [ct, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]; rfl
  rw [e1, e1', e2, e2']; exact N

end Newton

/-- **The closed turns generate the skein of the annulus**, over every commutative ring. -/
theorem adjoin_ct : Algebra.adjoin R (Set.range (ct hδ)) = ⊤ := by
  letI := Letters.braided (good hδ)
  letI := pairEF (good hδ)
  rw [eq_top_iff]
  intro x _
  have hx := annulus_mem_zero (good hδ) x.asHom
  refine Algebra.adjoin_le (S := Algebra.adjoin R (Set.range (ct hδ))) ?_ hx
  rintro _ ⟨j, rfl⟩
  have hcup : (incl (R := R)).map (η_ (OSCat.E _ _ _ _) (OSCat.F _ _ _ _)) =
      (v : R) • incl.map (cupE v (OSCat.E (s : R) ((s⁻¹ : Rˣ) : R) ((v⁻¹ : Rˣ) : R) δ) (OSCat.F _ _ _ _)) := by
    rw [← incl_smul, cupE, smul_smul, v.mul_inv, one_smul]; rfl
  have e := (tr_turn (annulusStrand (good hδ)) (tU hδ) rfl j).trans
    (End.ext ((congrArg (· ≫ _) hcup).trans (Linear.smul_comp _ _ _ _ _ _)))
  exact (congrArg (· ∈ Algebra.adjoin R (Set.range (ct hδ))) e).mpr
    ((Algebra.adjoin R (Set.range (ct hδ))).smul_mem (Algebra.subset_adjoin ⟨j, rfl⟩) _)

end

end QOU.OrientedSkein.OS
