import MathlibExt.KanComplex.EilenbergMacLane
import MathlibExt.KanComplex.FibrationLow

/-!
# Homotopy groups of the Eilenberg–MacLane complexes

* `SSet.EM.ext_sphere`: a sphere of dimension `m` in `K(A, m)` is determined by its value on the
  identity.
* `SSet.EM.isConnectedAt_one`: `K(A, m)` is connected for `m > 0`.
* `SSet.EM.subsingleton_pi`: `π_j(K(A, m)) = 0` for `j > 0`, `j ≠ m`.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

section General

variable {X Y : SSet.{u}}

/-- A contraction that fixes the constant simplices makes the homotopy groups trivial. -/
theorem Cone.subsingleton_pi [HornFilling X] (c : Cone X) (hc : ∀ n, c.s n (SSet.pt c.pt n) = SSet.pt c.pt (n + 1))
    (n : ℕ) : Subsingleton (KanPi c.pt n) := by
  refine ⟨fun a b => (?_ : ∀ a : KanPi c.pt n, a = 1) a |>.trans ((?_ : ∀ a : KanPi c.pt n, a = 1) b).symm⟩ <;>
  · intro a
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    have h : Sphere.IsProd 1 a 1 := ⟨c.s _ a.1, fun j => by
      refine Fin.cases (c.δ_zero _ _) (fun j => ?_) j
      rw [c.δ_succ, a.2, hc]
      rcases j with ⟨_ | _ | _ | j, hj⟩ <;> rfl⟩
    have h := KanPi.isProd_iff.mp h
    rwa [KanPi.mk_one, one_mul] at h

theorem IsConnectedAt.of_bijective {f : X ⟶ Y} (hf : ∀ m, Function.Bijective (f.app (op ⦋m⦌))) {x : X _⦋0⦌}
    (h : IsConnectedAt x) : IsConnectedAt (f.app _ x) := fun v => by
  obtain ⟨v, rfl⟩ := (hf 0).2 v
  obtain ⟨e, rfl, he⟩ := h v
  exact ⟨f.app _ e, (app_δ f 0 e).symm, by rw [← he, app_δ]⟩

theorem pt_one {G : SSet.{u}} [∀ Δ, Group (G.obj Δ)] [IsSimplicialGroup G] (n : ℕ) :
    pt (1 : G _⦋0⦌) n = 1 := (MonoidHom.mk' _ (IsSimplicialGroup.map_mul _)).map_one

end General

variable {A : Type u} [CommGroup A] {m : ℕ}

instance (G : SSet.{u}) [∀ Δ, Group (G.obj Δ)] [IsSimplicialGroup G] : HornFilling G :=
  hornFilling_of_isSimplicialGroup G

theorem Coch.subsingleton_pi (n : ℕ) : Subsingleton (KanPi (1 : (Coch A m) _⦋0⦌) n) :=
  (Coch.cone A m).subsingleton_pi (fun n => by
    refine (congrArg _ (pt_one (G := Coch A m) n)).trans
      (Eq.trans ?_ (pt_one (G := Coch A m) (n + 1)).symm)
    exact funext fun t => dite_eq_right_iff.mpr fun _ => rfl) n

namespace EM

/-- The value of a sphere on a simplex that is not onto. -/
theorem sphere_apply {n : ℕ} (a : Sphere (1 : (EM A m) _⦋0⦌) n) (t : ⦋m⦌ ⟶ ⦋n + 1⦌)
    (ht : ¬Function.Surjective t.toOrderHom) : a.1.1 t = 1 := by
  obtain ⟨i, t, rfl⟩ := SimplexCategory.eq_comp_δ_of_not_surjective t ht
  have h := (a.2 i).trans (pt_one n)
  exact congrFun (congrArg Subtype.val h) t

/-- The value of a sphere of dimension `m` in `K(A, m)`. -/
def value {n : ℕ} (a : Sphere (1 : (EM A (n + 1)) _⦋0⦌) n) : A := a.1.1 (𝟙 _)

theorem ext_sphere {n : ℕ} {a b : Sphere (1 : (EM A (n + 1)) _⦋0⦌) n} (h : value a = value b) : a = b := by
  refine Subtype.ext (Subtype.ext (funext fun t => ?_))
  by_cases ht : Function.Surjective t.toOrderHom
  · have : Epi t := SimplexCategory.epi_iff_surjective.mpr ht
    rw [SimplexCategory.eq_id_of_epi t]
    exact h
  · rw [sphere_apply a t ht, sphere_apply b t ht]

theorem subsingleton_pi_of_lt {n : ℕ} (h : m < n + 1) : Subsingleton (KanPi (1 : (EM A m) _⦋0⦌) n) := by
  have key : ∀ a b : Sphere (1 : (EM A m) _⦋0⦌) n, a = b := fun a b =>
    Subtype.ext (Subtype.ext (funext fun t => by
      have ht : ¬Function.Surjective t.toOrderHom := fun ht => by
        have := Fintype.card_le_of_surjective _ ht
        simp at this
        omega
      rw [sphere_apply a t ht, sphere_apply b t ht]))
  refine ⟨fun a b => ?_⟩
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  obtain ⟨b, rfl⟩ := KanPi.mk_surjective b
  rw [key a b]

theorem coboundary_one : (coboundary A m).app _ (1 : (Coch A m) _⦋0⦌) = 1 :=
  Subtype.ext (funext fun s =>
    (Finset.prod_eq_one fun _ _ => one_zpow _ : cod (fun _ : ⦋m⦌ ⟶ ⦋0⦌ => (1 : A)) s = 1))

/-- `K(A, m)` is connected for `m > 0`. -/
theorem isConnectedAt_one : IsConnectedAt (1 : (EM A (m + 1)) _⦋0⦌) := fun v => by
  obtain ⟨b, rfl⟩ := isPrincipal_coboundary.surjective _ v
  refine ⟨(coboundary A m).app _ ((Coch.cone A m).s 0 b), ?_, ?_⟩
  · rw [← app_δ, (Coch.cone A m).δ_zero]
  · rw [← app_δ, (Coch.cone A m).δ_one]
    exact coboundary_one

/-- The homotopy groups of the fibre of a principal fibration with group `K(A, m)`. -/
theorem _root_.SSet.IsPrincipal.subsingleton_fibre_pi {G X Y : SSet.{u}} [∀ Δ, Group (G.obj Δ)]
    [IsSimplicialGroup G] [∀ Δ, MulAction (G.obj Δ) (X.obj Δ)] [IsSimplicialAction G X] {p : X ⟶ Y}
    (hp : IsPrincipal G p) [HornLifting p] (x : X _⦋0⦌) {n : ℕ} (h : Subsingleton (KanPi (1 : G _⦋0⦌) n)) :
    Subsingleton (KanPi (fibreVertex p x) n) := by
  have h₁ := (orbitMap_pi_bijective x hp (1 : G _⦋0⦌) n).2.subsingleton
  rwa [orbitMap_one] at h₁

instance : HornLifting (coboundary A m) := isPrincipal_coboundary.hornLifting

/-- **The homotopy groups of `K(A, m)` are trivial in the other positive degrees.** -/
theorem subsingleton_pi {n : ℕ} (h : m ≠ n + 1) : Subsingleton (KanPi (1 : (EM A m) _⦋0⦌) n) := by
  rcases Nat.lt_or_ge m (n + 1) with h₁ | h₁
  · exact subsingleton_pi_of_lt h₁
  obtain ⟨m, rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
  induction n generalizing m with
  | zero =>
    obtain ⟨m, rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
    have h₂ : IsConnectedAt (fibreVertex (coboundary A (m + 1)) 1) := by
      rw [← orbitMap_one 1 isPrincipal_coboundary]
      exact isConnectedAt_one.of_bijective fun _ => orbitMap_bijective _ _ _
    have h₃ := map_surjective_of_isConnectedAt (coboundary A (m + 1)) 1 h₂
    rw [← coboundary_one (m := m + 1)]
    have := Coch.subsingleton_pi (A := A) (m := m + 1) 0
    exact h₃.subsingleton
  | succ n ih =>
    obtain ⟨m, rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
    have h₂ := isPrincipal_coboundary.subsingleton_fibre_pi (1 : (Coch A (m + 1)) _⦋0⦌)
      (ih m (by omega) (by omega))
    have := Coch.subsingleton_pi (A := A) (m := m + 1) (n + 1)
    rw [← coboundary_one (m := m + 1)]
    refine ⟨fun a b => ?_⟩
    have h₃ (a : KanPi ((coboundary A (m + 1)).app _ (1 : (Coch A (m + 1)) _⦋0⦌)) (n + 1)) : a = 1 := by
      have h₄ : a ∈ (KanPi.boundary (coboundary A (m + 1)) (1 : (Coch A (m + 1)) _⦋0⦌) n).ker := Subsingleton.elim _ _
      rw [exact_boundary_left] at h₄
      obtain ⟨c, rfl⟩ := h₄
      rw [Subsingleton.elim c 1]
      exact map_one (KanPi.map (coboundary A (m + 1)) (1 : (Coch A (m + 1)) _⦋0⦌) (n + 1))
    rw [h₃ a, h₃ b]

end EM

end SSet
