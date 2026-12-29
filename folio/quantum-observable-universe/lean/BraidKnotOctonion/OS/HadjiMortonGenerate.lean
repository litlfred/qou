/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.HadjiMorton
import BraidKnotOctonion.AnnulusGenerate

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The closed rows generate the Homfly skein of the annulus

Turaev proved that the skein of the annulus is generated, as an algebra, by the closures of the strands
that turn `j` times around the annulus, `j` a non-zero integer. The proof of Morton's commutativity
theorem gives the same statement for the closed powers of the turn (`annulus_mem_zero`). By
`closed_turn_mem` these are polynomials in the closed rows `h_n` and `h*_n` (`adjoin_rows`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian QOU.SchurWeyl
  QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

universe r

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)
  {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H)

include hH

/-- **The closed rows `h_n`, `h*_n` generate the skein of the annulus.** -/
theorem adjoin_rows :
    Algebra.adjoin R (Set.range (h hδ H) ∪ Set.range (h' hδ H)) = ⊤ := by
  letI := Letters.braided (good hδ)
  letI := pairEF (good hδ)
  rw [eq_top_iff]
  intro x _
  have hx := annulus_mem_zero (good hδ) x.asHom
  refine Algebra.adjoin_le (S := rows (skein_E (good hδ)) (skein_F (good hδ)) H) ?_ hx
  rintro _ ⟨j, rfl⟩
  have comm := morton_annulus_comm (good hδ)
  let a : (End (⟨OSCat.E _ _ _ _⟩ : HTr R (T s v δ)))ˣ :=
    ⟨tE R (OSCat.E _ _ _ _), bendA R (OSCat.E _ _ _ _) (OSCat.F _ _ _ _)
        (End.of (turn R (OSCat.F _ _ _ _))),
      (comm _ _).trans (End.ext turn_bend), End.ext turn_bend⟩
  have key := closed_turn_mem (skein_E (good hδ)) (skein_F (good hδ)) hH comm
    (loopE (dim_loop (good hδ))) (loopE_E (cup_frame (good hδ)))
    (loopE_F (cup_frame (good hδ)) (cap_frame (good hδ)))
  have hcup : (incl (R := R)).map (η_ (OSCat.E _ _ _ _) (OSCat.F _ _ _ _)) =
      (v : R) • incl.map (cupE v (OSCat.E (s : R) ((s⁻¹ : Rˣ) : R) ((v⁻¹ : Rˣ) : R) δ) (OSCat.F _ _ _ _)) := by
    rw [← incl_smul, cupE, smul_smul, v.mul_inv, one_smul]; rfl
  have e := (tr_turn (annulusStrand (good hδ)) a rfl j).trans
    (End.ext ((congrArg (· ≫ _) hcup).trans (Linear.smul_comp _ _ _ _ _ _)))
  refine (congrArg (· ∈ rows (skein_E (good hδ)) (skein_F (good hδ)) H) e).mpr
    ((rows _ _ H).smul_mem ?_ _)
  cases j with
  | ofNat k => 
    have hk : ((a ^ Int.ofNat k : (End (⟨OSCat.E _ _ _ _⟩ : HTr R (T s v δ)))ˣ) :
        End (⟨OSCat.E _ _ _ _⟩ : HTr R (T s v δ))) = tE R (OSCat.E _ _ _ _) ^ k := by
      rw [Int.ofNat_eq_natCast, zpow_natCast, Units.val_pow_eq_pow_val]
    have := (key k).1
    rw [← hk] at this
    exact this
  | negSucc k =>
    have hk : ((a ^ Int.negSucc k : (End (⟨OSCat.E _ _ _ _⟩ : HTr R (T s v δ)))ˣ) :
        End (⟨OSCat.E _ _ _ _⟩ : HTr R (T s v δ))) =
        bendA R (OSCat.E _ _ _ _) (OSCat.F _ _ _ _) (End.of (turn R (OSCat.F _ _ _ _))) ^ (k + 1) := by
      rw [zpow_negSucc, ← inv_pow, Units.val_pow_eq_pow_val]
      rfl
    have := (key (k + 1)).2
    rw [← hk] at this
    exact this

end

end QOU.OrientedSkein.OS
