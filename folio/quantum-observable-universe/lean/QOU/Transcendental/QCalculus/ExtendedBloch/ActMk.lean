import QOU.Transcendental.QCalculus.ExtendedBloch.CoordsEqOfRel

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `act_mk`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace Cover

/-- The logarithmic coordinates `(z, log z + pπi, −log(1−z) + qπi)` on `Ĉ`. -/
noncomputable def dev : Cover → ℂ × ℂ × ℂ := Quot.lift coords fun _ _ h => coords_eq_of_rel h

/-- The projection `Ĉ → ℂ ∖ {0,1}`. -/
noncomputable def proj (c : Cover) : ℂ := c.dev.1

/-- **`R` is well defined on `Ĉ`** with values in `ℂ/π²ℤ`. -/
noncomputable def rogers : Cover → CModPiSq :=
  Quot.lift (fun t => rogersPQ t.1 t.2.1 t.2.2) fun t t' h => by
    change rogersPQ t.1 t.2.1 t.2.2 = rogersPQ t'.1 t'.2.1 t'.2.2
    rw [← rog_coords, ← rog_coords, show (t.1, t.2.1, t.2.2) = t from rfl,
      show (t'.1, t'.2.1, t'.2.2) = t' from rfl, coords_eq_of_rel h]

/-- The covering transformation by `(p, q)`. -/
def act (p q : ℤ) : Cover → Cover :=
  Quot.lift (fun t => mk t.1 (t.2.1 + p) (t.2.2 + q)) fun t t' h => by
    refine Quot.sound ?_
    cases h with
    | left w w' m n hz hre him up down =>
      have := CutRel.left w w' (m + p) (n + q) hz hre him up down
      rwa [show m + p + 2 = m + 2 + p by ring] at this
    | right w w' m n hz hre him up down =>
      have := CutRel.right w w' (m + p) (n + q) hz hre him up down
      rwa [show n + q + 2 = n + 2 + q by ring] at this

theorem act_mk (p q m n : ℤ) (w : SplitPlane) : act p q (mk w m n) = mk w (m + p) (n + q) := rfl

end Cover

end ExtendedBloch
