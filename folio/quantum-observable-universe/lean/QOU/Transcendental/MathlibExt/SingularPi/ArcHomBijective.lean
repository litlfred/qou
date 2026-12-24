import QOU.Transcendental.MathlibExt.SingularPi.ArcClassTrans

/-!
# SingularPi: `arcHom_bijective`

* `arcHom`: the comparison in dimension one.
* `arcHom_bijective`

Archimedean step: T3 `arcHom_bijective`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

variable {N : Type} [DecidableEq N] {x : X}

variable (X x) in
/-- The comparison in dimension one. -/
noncomputable def arcHom (i : N) : letI : Nonempty N := ⟨i⟩
    HomotopyGroup N X x →* KanPi (singVertex (constCube (N := { j // j ≠ i }) (x := x))) 0 :=
  letI : Nonempty N := ⟨i⟩
  MonoidHom.mk' (Quotient.lift (arcClass i) fun p q h => mk_arc_eq (GenLoop.homotopicTo i h))
    fun a b => by
      induction a using Quotient.inductionOn with | _ p
      induction b using Quotient.inductionOn with | _ q
      have h : ((· * ·) : _ → _ → HomotopyGroup N X x) ⟦p⟧ ⟦q⟧ = ⟦GenLoop.transAt i q p⟧ :=
        HomotopyGroup.mul_spec
      exact (congrArg _ h).trans (arcClass_trans i p q)

theorem arcHom_bijective (i : N) : letI : Nonempty N := ⟨i⟩
    Function.Bijective (arcHom X x i) := by
  letI : Nonempty N := ⟨i⟩
  constructor
  · refine (injective_iff_map_eq_one _).mpr fun a ha => ?_
    induction a using Quotient.inductionOn with | _ p
    have h := homotopic_of_mk_arc (Z := cubeSpace { j // j ≠ i } X x) ha
    exact Quotient.sound (GenLoop.homotopicFrom i h)
  · intro b
    obtain ⟨b, rfl⟩ := KanPi.mk_surjective b
    obtain ⟨γ, rfl⟩ := arc_surjective b
    exact ⟨⟦GenLoop.fromLoop i γ⟧, congrArg (fun γ => KanPi.mk (arc γ)) (GenLoop.to_from i γ)⟩

end TopCat
