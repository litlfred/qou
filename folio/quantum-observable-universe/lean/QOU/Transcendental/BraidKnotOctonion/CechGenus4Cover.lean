import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space

/-!
# `H²` of the open-star cover of a triangulated surface (route R3, step S2b)

Let `S.openStar` be the open-star cover of the realised surface `S.Surf` of a valid
`S : TriSurface` (`CechGenus4Space`), and `G` a discrete commutative topological group. A
2-cochain is a function on ordered triples of vertices (`nval`,
`CechNerveValues`), and its degree `degS` is the combinatorial degree
`TriSurface.deg`.

## Results, all sorry-free

* `rel_of_degS_eq`, `degH2_injective`: equal degrees force cohomologous cocycles.
* `degS_ofNval`, `degH2_surjective`: every `g : G` is a degree.
* `h2Equiv`: hence `H²(S.openStar, G) ≃ G`.
* `degH2_eq_one_iff`: the degree detects the trivial class.

## What this does NOT do

This is `H²` of ONE cover. It does not compare with the colimit `Ȟ²` over all
open covers (steps S3–S4), and it does not identify `S.Surf` with Bring's curve.
Bean `qou-skn4`.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S2

The linear algebra of the degree (`deg_sub`, `V2_map`, `deg_map`) now lives in
`QOU.Core.Cech.Genus4DegreeLinear` (same names; strangler bean `qou-tnz4`).
-/
open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)

local notation "NC" => NerveNormalize.cob

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)

theorem U_inter4 (i j k l : Fin nV) :
    ((S.openStar i ⊓ S.openStar j ⊓ S.openStar k ⊓ S.openStar l : Opens S.Surf) : Set S.Surf) =
      {x : S.Surf | ∀ v ∈ ({i, j, k, l} : Finset (Fin nV)), 0 < x.1 v} := by
  ext x; simp [TriSurface.openStar, Genus4.star, and_assoc]

/-- Four stars meet iff the four vertices lie in one face. -/
theorem star4_nonempty_iff (i j k l : Fin nV) :
    ((S.openStar i ⊓ S.openStar j ⊓ S.openStar k ⊓ S.openStar l : Opens S.Surf) : Set S.Surf).Nonempty ↔ S.Q {i, j, k, l} := by
  show _ ↔ ∃ f, ({i, j, k, l} : Finset (Fin nV)) ⊆ S.face f
  rw [U_inter4, ← Genus4.inter_nonempty_iff S.face (by simp : ({i, j, k, l} : Finset (Fin nV)).Nonempty),
    ← Genus4.star_set_eq, Set.image_nonempty]

/-! ### The degree of a cochain on the star cover -/

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G] [NeZero nF] [S.Valid]

/-- Values of a 2-cochain, written additively. -/
noncomputable def vals (c : TwoCochain S.openStar (contPresheaf S.Surf G)) (i j k : Fin nV) :
    Additive G :=
  Additive.ofMul (nval c i j k)

theorem vals_cocycle (c : TwoCocycle S.openStar (contPresheaf S.Surf G)) :
    IsCocycle S.Q (S.vals c.toTwoCochain) := fun i j k l hq => by
  have e := congrArg Additive.ofMul
    (nval_cocycle S.connFamily_star c i j k l ((S.star4_nonempty_iff i j k l).mpr hq))
  simpa only [vals, ofMul_mul] using e

/-- **The degree** of a 2-cochain of the star cover. -/
noncomputable def degS (c : TwoCochain S.openStar (contPresheaf S.Surf G)) : G :=
  Additive.toMul (S.deg (S.vals c))

theorem degS_rel {c₁ c₂ : TwoCocycle S.openStar (contPresheaf S.Surf G)} (h : TwoCocycle.Rel c₁ c₂) :
    S.degS c₂.toTwoCochain = S.degS c₁.toTwoCochain := by
  obtain ⟨w, hw⟩ := (rel_iff_nval S.connFamily_star c₁ c₂).mp h
  unfold degS
  congr 1
  refine deg_eq_of_rel (fun i j => Additive.ofMul (w i j)) fun a b c hq => ?_
  have e := congrArg Additive.ofMul (hw a b c ((S.star3_nonempty_iff a b c).mpr hq))
  simp only [ofMul_mul, ofMul_inv] at e
  simp only [vals, NerveNormalize.cob, e, sub_eq_add_neg]

/-- **Equal degrees force cohomologous cocycles.** -/
theorem rel_of_degS_eq (c₁ c₂ : TwoCocycle S.openStar (contPresheaf S.Surf G))
    (hd : S.degS c₁.toTwoCochain = S.degS c₂.toTwoCochain) : TwoCocycle.Rel c₁ c₂ := by
  rw [rel_iff_nval S.connFamily_star]
  set V : Fin nV → Fin nV → Fin nV → Additive G := fun i j k =>
    S.vals c₂.toTwoCochain i j k - S.vals c₁.toTwoCochain i j k
  have hV : IsCocycle S.Q V := fun i j k l hq => by
    have e₁ := S.vals_cocycle c₁ i j k l hq
    have e₂ := S.vals_cocycle c₂ i j k l hq
    simp only [V]; linear_combination (norm := abel) e₂ - e₁
  have hd' : S.deg V = 0 := by
    simp only [V]; rw [deg_sub]
    have := congrArg Additive.ofMul hd
    simp only [degS, ofMul_toMul] at this
    rw [this, sub_self]
  obtain ⟨w, hw⟩ := exists_cob_of_deg_eq_zero hV hd'
  refine ⟨fun i j => Additive.toMul (w i j), fun i j k hne => ?_⟩
  have e := hw i j k ((S.star3_nonempty_iff i j k).mp hne)
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_inv, ofMul_toMul]
  simp only [V, vals, NerveNormalize.cob] at e
  linear_combination (norm := abel) e

/-- The degree on `H²` of the star cover. -/
noncomputable def degH2 : H2 S.openStar (contPresheaf S.Surf G) → G :=
  Quot.lift (fun c => S.degS c.toTwoCochain) (fun _ _ h => (S.degS_rel h).symm)

theorem degH2_injective : Function.Injective (S.degH2 (G := G)) := by
  intro x y h
  induction x using Quot.ind with
  | mk c₁ =>
    induction y using Quot.ind with
    | mk c₂ => exact Quot.sound (S.rel_of_degS_eq c₁ c₂ h)

/-- The cocycle realising degree `g`. -/
noncomputable def gCocycle (g : G) : TwoCocycle S.openStar (contPresheaf S.Surf G) :=
  ofNval (fun i j k => Additive.toMul (S.Vg (Additive.ofMul g) i j k)) fun i j k l hne => by
    have e := Vg_cocycle (Additive.ofMul g) i j k l ((S.star4_nonempty_iff i j k l).mp hne)
    apply Additive.ofMul.injective
    simpa only [ofMul_mul, ofMul_toMul] using e

omit [DiscreteTopology G] in
theorem degS_gCocycle (g : G) : S.degS (S.gCocycle g).toTwoCochain = g := by
  unfold degS
  rw [deg_congr (V' := S.Vg (Additive.ofMul g)) fun a b c hq => by
    simp only [vals, gCocycle]
    rw [nval_ofNval _ _ a b c ((S.star3_nonempty_iff a b c).mpr hq), ofMul_toMul]]
  rw [deg_Vg, toMul_ofMul]

theorem degH2_surjective : Function.Surjective (S.degH2 (G := G)) :=
  fun g => ⟨Quot.mk _ (S.gCocycle g), S.degS_gCocycle g⟩

/-- **`H²` of the star cover is `G`.** -/
noncomputable def h2Equiv : H2 S.openStar (contPresheaf S.Surf G) ≃ G :=
  Equiv.ofBijective S.degH2 ⟨S.degH2_injective, S.degH2_surjective⟩

omit [DiscreteTopology G] in
theorem degS_one : S.degS (TwoCocycle.one : TwoCocycle S.openStar (contPresheaf S.Surf G)).toTwoCochain = 1 := by
  have h0 : S.vals (TwoCocycle.one : TwoCocycle S.openStar (contPresheaf S.Surf G)).toTwoCochain =
      fun _ _ _ => 0 := by
    funext i j k
    simp only [vals]
    unfold nval; split_ifs <;> rfl
  rw [degS, h0]
  have : S.deg (fun _ _ _ => (0 : Additive G)) = 0 := by simp [deg, V2_zero]
  rw [this]; rfl

/-- **The degree detects the trivial class.** -/
theorem degH2_eq_one_iff (c : TwoCocycle S.openStar (contPresheaf S.Surf G)) :
    S.degS c.toTwoCochain = 1 ↔ TwoCocycle.Rel TwoCocycle.one c := by
  constructor
  · intro h; exact S.rel_of_degS_eq _ _ (by rw [S.degS_one, h])
  · intro h; rw [S.degS_rel h, S.degS_one]

end CentralExtension.Cech.TriSurface
