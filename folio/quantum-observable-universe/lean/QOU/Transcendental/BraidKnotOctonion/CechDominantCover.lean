import QOU.Core.Cech.DominantCover
import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface
import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface.BringKummerTrivialIff
import QOU.Core.CutLimit

/-!
# Covers with a dominant member, and `KummerSurfaceData` for a point

Route R3 of the C-5a scoping (`lifting-and-descent`) reduces "the Kummer class of
a surface is trivial iff `n ∣ χ`" to the hypothesis class `KummerSurfaceData`
(`CechKummerSurface`). This file tests that class against the simplest space
where every field can be **proved**, not assumed.

## Results, all sorry-free

* `TwoCocycle.rel_one_of_dominant`: in a thin category (all hom-sets
  subsingletons, e.g. `Opens X`), a 2-cocycle of a commutative presheaf on a
  family with a **dominant** member `U o` (every `U i` maps to `U o`) is a
  coboundary. The witness is the textbook one, `α_ij := c_ijo`; the cocycle
  identity at `(i,j,k,o)` gives `c = δα`.
* `cechClass_eq_one_of_dominant`: in the colimit `Ȟ²`, the class of any cocycle on
  an admissible cover containing a member that receives a map from the covered
  object is trivial.
* `eq_cechClass_one_of_forall_dominant`: if **every** admissible cover has such
  a member, `Ȟ²` is a single point.
* `Cech.kummerSurfaceData_of_forall_dominant`: in that case `KummerSurfaceData`
  holds with both degrees zero.
* `Cech.kummerSurfaceData_point`: for a one-point space and the open-cover
  predicate, every field of `KummerSurfaceData` is discharged.

## What this does NOT do

This is a **consistency check, not the surface case**. It shows the hypotheses
of `KummerSurfaceData` are jointly satisfiable and that `degN_eq_zero_iff` is
provable where `Ȟ²(X, μₙ)` is trivial. For a point the Euler-characteristic
hypothesis `hχ` of `kummer_class_trivial_iff` forces `χ = 0`, so the theorem
there reads "always trivial", which is correct and carries no surface content.

Discharging `KummerSurfaceData` for a closed surface needs `Ȟ²(S, ℤ) ≅ ℤ` and
`Ȟ²(S, μₙ) ≅ ℤ/n` (Čech–singular comparison for good covers plus the
fundamental class); that remains open (bean `qou-skn4`).

-- Ref: [manuscript] lifting-and-descent, route R3 (consistency check)
-/

universe w' w v u

namespace CentralExtension.Cech

open CategoryTheory Opposite TopologicalSpace CechGerbe

variable {X : Type} [TopologicalSpace X] (n : ℕ) [NeZero n]

/-- **`KummerSurfaceData` with both degrees zero**, whenever every admissible
cover of `X` has a member equal to the whole space. A consistency check on the
hypothesis class, not a surface statement. -/
noncomputable def kummerSurfaceData_of_forall_dominant {Cov : Cover.{0} (⊤ : Opens X) → Prop}
    (hdom : ∀ 𝒰 : Cover.{0} (⊤ : Opens X), Cov 𝒰 → ∃ o, Nonempty ((⊤ : Opens X) ⟶ 𝒰.obj o)) :
    KummerSurfaceData X n Cov where
  deg _ := 0
  degN _ := 0
  degN_eq_zero_iff 𝒰 h𝒰 x :=
    ⟨fun _ => eq_cechClass_one_of_forall_dominant contPresheaf_comm hdom x 𝒰 h𝒰,
      fun _ => rfl⟩
  degN_map _ := by simp

namespace SupForm

/-- The open-cover predicate on covers of `⊤ : Opens X`, in supremum form: `⊤ ≤ ⨆ i, 𝒰ᵢ`.
It sits in the sub-namespace `SupForm` because `QOU.Core.Cech.OpenCover` declares the pointwise
`CentralExtension.Cech.IsOpenCover`, and one fully-qualified name in two modules keeps them from
being imported together. The two predicates are equivalent by `Opens.mem_iSup`. -/
def IsOpenCover (𝒰 : Cover.{0} (⊤ : Opens X)) : Prop := ⊤ ≤ ⨆ i, 𝒰.obj i

end SupForm

/-- On a one-point space, every open cover contains the whole space. -/
theorem exists_top_of_isOpenCover [Unique X] (𝒰 : Cover.{0} (⊤ : Opens X))
    (h𝒰 : SupForm.IsOpenCover 𝒰) : ∃ o, Nonempty ((⊤ : Opens X) ⟶ 𝒰.obj o) := by
  have hx : (default : X) ∈ ⨆ i, 𝒰.obj i := h𝒰 (Set.mem_univ _)
  obtain ⟨o, ho⟩ := Opens.mem_iSup.1 hx
  refine ⟨o, ⟨homOfLE fun y _ => ?_⟩⟩
  rwa [Unique.eq_default y]

/-- **`KummerSurfaceData` for a point**, with every field proved. -/
noncomputable def kummerSurfaceData_point [Unique X] :
    KummerSurfaceData X n SupForm.IsOpenCover :=
  kummerSurfaceData_of_forall_dominant n fun 𝒰 h𝒰 => exists_top_of_isOpenCover 𝒰 h𝒰

/-- Located-cut certificate routing `SupForm.IsOpenCover`: on a one-point space `[Unique X]`,
the integer degree `(kummerSurfaceData_point n).deg x` of every Čech 2-class over
`SupForm.IsOpenCover` converges as a constant rational sequence cut
(`QOU.Core.CutLimit.ConvergesTo`) to `0`. -/
def kummerSurfaceData_point_deg_convergesTo [Unique X] :
    PLift (∀ x : CechH2 (contPresheaf X (Multiplicative ℤ)) (SupForm.IsOpenCover (X := X)),
      QOU.Core.CutLimit.ConvergesTo
        (fun _ : ℕ => (((kummerSurfaceData_point (X := X) n).deg x : ℤ) : ℚ)) 0) :=
  ⟨fun x => QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
    have h0 : (kummerSurfaceData_point (X := X) n).deg x = 0 := rfl
    simp [h0]⟩

end CentralExtension.Cech
