import MathlibExt.KanComplex.SimplicialGroup

/-!
# The end of the long exact sequence, and the case of a principal fibration

Let `p : X ⟶ Y` be a Kan fibration of Kan complexes and `F` the fibre through the vertex `x`.

* If `F` is connected, then `π₁(X) → π₁(Y)` is surjective (`SSet.map_surjective_of_isConnectedAt`).
* If `X` is connected and `π₁(Y)` is trivial, then `F` is connected
  (`SSet.isConnectedAt_fibreVertex`).

If `p` is the quotient map of a free action of a simplicial group `G`, then the homotopy groups of the
fibre are those of `G` (`SSet.orbitMap_pi_bijective`).
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

/-- Every vertex is joined to `x` by an edge. For a Kan complex this says that it is connected. -/
def IsConnectedAt {X : SSet.{u}} (x : X _⦋0⦌) : Prop :=
  ∀ v : X _⦋0⦌, ∃ e : X _⦋1⦌, X.δ 0 e = v ∧ X.δ 1 e = x

variable {X Y : SSet.{u}}

theorem pt_zero (x : X _⦋0⦌) : pt x 0 = x := by
  rw [pt, SimplexCategory.isTerminalZero.hom_ext (SimplexCategory.const ⦋0⦌ ⦋0⦌ 0) (𝟙 _), op_id,
    X.map_id]
  rfl

variable (p : X ⟶ Y) [HornLifting p] (x : X _⦋0⦌)

/-- Exactness at `π₁(Y)`, for a connected fibre. -/
theorem map_surjective_of_isConnectedAt [HornFilling X] [HornFilling Y]
    (h : IsConnectedAt (fibreVertex p x)) : Function.Surjective (KanPi.map p x 0) := fun s => by
  obtain ⟨s, rfl⟩ := KanPi.mk_surjective s
  obtain ⟨z, hz, h₀⟩ := HornLifting.lift_zero (p := p) 1 (by omega) x s.1 fun i _ _ =>
    (s.face_val i).trans (pt_zero _)
  have h₀ := h₀ 0 (by omega) (by omega)
  have hF : face 1 z ∈ (fibre p (p.app _ x)).obj (op ⦋0⦌) := by
    rw [mem_fibre, app_face, hz, s.face_val]
  obtain ⟨e, he, he'⟩ := h ⟨_, hF⟩
  have he : face 0 e.1 = face 1 z := (face_eq (by omega) e.1).trans (congrArg Subtype.val he)
  have he' : face 1 e.1 = x := (face_eq (by omega) e.1).trans (congrArg Subtype.val he')
  obtain ⟨t, ht⟩ := HornFilling.fill_face (X := X) (n := 0) (k := 1) (by omega)
    (fun j => if j = 0 then z else e.1) fun i j _ _ _ _ => by
      obtain rfl : i = 0 := by omega
      obtain rfl : j = 1 := by omega
      exact he
  have ht₀ : face 0 t = z := ht 0 (by omega) (by omega)
  have ht₂ : face 2 t = e.1 := ht 2 (by omega) (by omega)
  let a : Sphere x 0 := Sphere.ofFaces (face 1 t) fun i hi => by
    rw [pt_zero]
    rcases i with _ | _ | i
    · rw [face_face (Nat.zero_le 0) (by omega), ht₀, h₀]
    · rw [← face_face le_rfl (by omega), ht₂, he']
    · omega
  refine ⟨KanPi.mk a, ((KanPi.isProd_iff (a := 1) (b := s) (c := Sphere.map p a)).mp
    (Sphere.bounds_iff_face.mpr ⟨p.app _ t, fun j hj => ?_⟩)).symm.trans (one_mul _)⟩
  rw [← app_face]
  rcases j with _ | _ | _ | j
  · rw [ht₀, hz]
    rfl
  · rfl
  · rw [ht₂]
    exact e.2
  · omega

/-- The fibre is connected if `X` is connected and `π₁(Y)` is trivial. -/
theorem isConnectedAt_fibreVertex [HornFilling Y] (h : IsConnectedAt x)
    (h₁ : Subsingleton (KanPi (p.app _ x) 0)) : IsConnectedAt (fibreVertex p x) := fun v => by
  obtain ⟨e, he, he'⟩ := h v.1
  have he : face 0 e = v.1 := (face_eq (by omega) e).trans he
  have he' : face 1 e = x := (face_eq (by omega) e).trans he'
  let s : Sphere (p.app _ x) 0 := Sphere.ofFaces (p.app _ e) fun i hi => by
    rw [← app_face]
    rcases i with _ | _ | i
    · rw [he]
      exact v.2
    · rw [he', pt_zero]
    · omega
  obtain ⟨w, hw⟩ := Sphere.bounds_iff_face.mp
    (Sphere.bounds_last_two.mpr (Subsingleton.elim (KanPi.mk s) (KanPi.mk 1)))
  have hv : p.app _ (pt v.1 1) = pt (p.app _ x) 1 := by
    rw [app_pt, show p.app _ v.1 = _ from v.2]
    exact congrArg (pt · 1) (pt_zero _)
  obtain ⟨t, ht, ht'⟩ := HornLifting.lift (p := p) 0 1 (by omega)
    (fun j => if j = 0 then pt v.1 1 else e) (fun i j _ _ _ _ => by
      obtain rfl : i = 0 := by omega
      obtain rfl : j = 1 := by omega
      exact he.trans ((face_pt v.1 0 1).trans (pt_zero _)).symm) w fun i hi hi' => by
        rw [hw i hi]
        rcases i with _ | _ | _ | i
        · exact hv.symm
        · exact absurd rfl hi'
        · rfl
        · omega
  have hF : face 1 t ∈ (fibre p (p.app _ x)).obj (op ⦋1⦌) := by
    rw [mem_fibre, app_face, ht, hw _ (by omega)]
    rfl
  refine ⟨⟨_, hF⟩, Subtype.ext ?_, Subtype.ext ?_⟩
  · refine (face_eq (by omega) _).symm.trans ((face_face (Nat.zero_le 0) (by omega) t).trans ?_)
    rw [ht' 0 (by omega) (by omega)]
    exact (face_pt v.1 0 0).trans (pt_zero _)
  · refine (face_eq (by omega) _).symm.trans ((face_face le_rfl (by omega) t).symm.trans ?_)
    rw [ht' 2 (by omega) (by omega)]
    exact he'

omit [HornLifting p] in
/-- A map that is bijective in each degree is bijective on homotopy groups. -/
theorem KanPi.map_bijective [HornFilling X] [HornFilling Y] (n : ℕ)
    (hp : ∀ m, Function.Bijective (p.app (op ⦋m⦌))) : Function.Bijective (KanPi.map p x n) := by
  constructor
  · refine (injective_iff_map_eq_one _).mpr fun a ha => ?_
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    obtain ⟨w, hw⟩ := (KanPi.mk_eq.mp ha : Sphere.IsProd (Sphere.map p a) 1 1)
    obtain ⟨z, rfl⟩ := (hp _).2 w
    refine KanPi.mk_eq.mpr ⟨z, fun j => (hp _).1 ?_⟩
    rw [app_δ, hw]
    rcases j with ⟨_ | _ | _ | _ | j, hj⟩
    · exact (app_pt p x _).symm
    · exact (app_pt p x _).symm
    · rfl
    · exact (app_pt p x _).symm
    · exact (app_pt p x _).symm
  · intro s
    obtain ⟨s, rfl⟩ := KanPi.mk_surjective s
    obtain ⟨a, ha⟩ := (hp _).2 s.1
    exact ⟨KanPi.mk ⟨a, fun i => (hp _).1 (by rw [app_δ, ha, s.2, app_pt])⟩,
      congrArg KanPi.mk (Subtype.ext ha)⟩

section Principal

variable {G : SSet.{u}} [∀ Δ, Group (G.obj Δ)] [∀ Δ, MulAction (G.obj Δ) (X.obj Δ)]
  [IsSimplicialAction G X] {p} (hp : IsPrincipal G p)

omit [HornLifting p] in
theorem orbitMap_one : (orbitMap G hp x).app _ (1 : G _⦋0⦌) = fibreVertex p x :=
  Subtype.ext ((one_smul (G _⦋0⦌) (pt x 0)).trans (pt_zero x))

/-- **The homotopy groups of the fibre of a principal fibration are those of the group.** -/
theorem orbitMap_pi_bijective [HornFilling G] (g : G _⦋0⦌) (n : ℕ) :
    Function.Bijective (KanPi.map (orbitMap G hp x) g n) :=
  KanPi.map_bijective _ g n fun _ => orbitMap_bijective hp x _

end Principal

end SSet
