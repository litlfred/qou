import MathlibExt.KanComplex.Fibration
import Mathlib.GroupTheory.GroupAction.Defs

/-!
# Simplicial groups and principal fibrations

A simplicial group is given here as a simplicial set `G` with a group structure in each degree, such
that the structure maps are homomorphisms (`SSet.IsSimplicialGroup`).

* **Moore's theorem** (`SSet.hornFilling_of_isSimplicialGroup`): a simplicial group is a Kan complex.
* If `G` acts freely on `X` and `p : X ⟶ Y` is surjective with the orbits of `G` as fibres
  (`SSet.IsPrincipal`), then `p` is a Kan fibration (`SSet.IsPrincipal.hornLifting`).

Reference: May, *Simplicial objects in algebraic topology*, Theorem 17.1 and Lemma 18.2.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

/-- The structure maps of `G` are homomorphisms of groups. -/
class IsSimplicialGroup (G : SSet.{u}) [∀ Δ, Group (G.obj Δ)] : Prop where
  map_mul {Δ Δ' : SimplexCategoryᵒᵖ} (f : Δ ⟶ Δ') (a b : G.obj Δ) :
    G.map f (a * b) = G.map f a * G.map f b

section Moore

variable {G : SSet.{u}} [∀ Δ, Group (G.obj Δ)] [IsSimplicialGroup G] {n : ℕ}

theorem face_mul (i : ℕ) (a b : G _⦋n + 1⦌) : face i (a * b) = face i a * face i b :=
  IsSimplicialGroup.map_mul _ a b

theorem face_one (i : ℕ) : face i (1 : G _⦋n + 1⦌) = 1 := by
  rw [← mul_right_cancel_iff (a := face i (1 : G _⦋n + 1⦌)), ← face_mul, one_mul, one_mul]

theorem face_inv (i : ℕ) (a : G _⦋n + 1⦌) : face i a⁻¹ = (face i a)⁻¹ := by
  rw [eq_inv_iff_mul_eq_one, ← face_mul, inv_mul_cancel, face_one]

theorem degen_one (i : ℕ) : degen i (1 : G _⦋n⦌) = 1 := by
  have h : degen i (1 : G _⦋n⦌) = degen i 1 * degen i 1 :=
    (congrArg (degen i) (one_mul 1).symm).trans (IsSimplicialGroup.map_mul _ _ _)
  exact (mul_eq_left.mp h.symm)

variable {k : ℕ} {y : ℕ → G _⦋n + 1⦌}

/-- The correction of the face `j` has trivial faces where the horn is already filled. -/
theorem face_correction_lt (h : ∀ i j, i ≤ j → j < n + 2 → i ≠ k → j + 1 ≠ k →
    face i (y (j + 1)) = face j (y i)) {z : G _⦋n + 2⦌} {i j : ℕ} (hij : i ≤ j) (hj : j < n + 2)
    (hi : i ≠ k) (hj' : j + 1 ≠ k) (hz : face i z = y i) :
    face i ((face (j + 1) z)⁻¹ * y (j + 1)) = 1 := by
  rw [face_mul, face_inv, face_face hij hj, hz, h i j hij hj hi hj', inv_mul_cancel]

theorem face_correction_gt (h : ∀ i j, i ≤ j → j < n + 2 → i ≠ k → j + 1 ≠ k →
    face i (y (j + 1)) = face j (y i)) {z : G _⦋n + 2⦌} {i j : ℕ} (hij : i ≤ j) (hj : j < n + 2)
    (hi : i ≠ k) (hj' : j + 1 ≠ k) (hz : face (j + 1) z = y (j + 1)) :
    face j ((face i z)⁻¹ * y i) = 1 := by
  rw [face_mul, face_inv, ← face_face hij hj, hz, h i j hij hj hi hj', inv_mul_cancel]

theorem exists_filler_lt (hk : k < n + 3) (h : ∀ i j, i ≤ j → j < n + 2 → i ≠ k → j + 1 ≠ k →
    face i (y (j + 1)) = face j (y i)) (r : ℕ) (hr : r ≤ k) :
    ∃ z : G _⦋n + 2⦌, ∀ i < r, face i z = y i := by
  induction r with
  | zero => exact ⟨1, fun i hi => absurd hi (by omega)⟩
  | succ r ih =>
    obtain ⟨z, hz⟩ := ih (by omega)
    refine ⟨z * degen r ((face r z)⁻¹ * y r), fun i hi => ?_⟩
    rw [face_mul]
    rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hi
    · rw [face_degen_self (by omega), mul_inv_cancel_left]
    · obtain ⟨r, rfl⟩ : ∃ l, r = l + 1 := ⟨r - 1, by omega⟩
      rw [face_degen_lt (by omega) (by omega),
        face_correction_lt h (by omega) (by omega) (by omega) (by omega) (hz i hi), degen_one, mul_one,
        hz i hi]

theorem exists_filler_gt (hk : k < n + 3) (h : ∀ i j, i ≤ j → j < n + 2 → i ≠ k → j + 1 ≠ k →
    face i (y (j + 1)) = face j (y i)) (r : ℕ) :
    ∃ z : G _⦋n + 2⦌, ∀ i < n + 3, i < k ∨ (k < i ∧ n + 3 ≤ i + r) → face i z = y i := by
  induction r with
  | zero =>
    obtain ⟨z, hz⟩ := exists_filler_lt hk h k le_rfl
    exact ⟨z, fun i hi hi' => hz i (by omega)⟩
  | succ r ih =>
    obtain ⟨z, hz⟩ := ih
    by_cases hm : k + r < n + 2
    · obtain ⟨m, hm⟩ : ∃ m, m + 1 + r = n + 2 := ⟨n + 1 - r, by omega⟩
      refine ⟨z * degen m ((face (m + 1) z)⁻¹ * y (m + 1)), fun i hi hi' => ?_⟩
      rw [face_mul]
      rcases lt_trichotomy i (m + 1) with h₁ | rfl | h₁
      · obtain ⟨m, rfl⟩ : ∃ l, m = l + 1 := ⟨m - 1, by omega⟩
        have := hz i hi (by omega)
        rw [face_degen_lt (by omega) (by omega),
          face_correction_lt h (by omega) (by omega) (by omega) (by omega) this, degen_one, mul_one, this]
      · rw [face_degen_succ (by omega), mul_inv_cancel_left]
      · obtain ⟨i, rfl⟩ : ∃ l, i = l + 1 := ⟨i - 1, by omega⟩
        have := hz (i + 1) hi (by omega)
        rw [face_degen_gt (by omega) (by omega),
          face_correction_gt h (by omega) (by omega) (by omega) (by omega) this, degen_one, mul_one, this]
    · exact ⟨z, fun i hi hi' => hz i hi (by omega)⟩

variable (G) in
/-- **Moore's theorem.** A simplicial group is a Kan complex. -/
theorem hornFilling_of_isSimplicialGroup : HornFilling G where
  fill_zero k y := ⟨degen 0 y, fun i _ => by
    rw [← face_eq i.2]
    rcases i with ⟨_ | _ | i, hi⟩
    · exact face_degen_self (j := 0) (by omega) y
    · exact face_degen_succ (j := 0) (by omega) y
    · exact absurd (show i + 2 < 2 from hi) (by omega)⟩
  fill n k y h := by
    obtain ⟨z, hz⟩ := exists_filler_gt (n := n)
      (y := fun i : ℕ => y (⟨min i (n + 2), by omega⟩ : Fin (n + 3))) k.2
      (fun i j hij hj hi hj' => by
        have h₁ := h ⟨i, by omega⟩ ⟨j, hj⟩ hij (fun h => hi (congrArg Fin.val h))
          fun h => hj' (congrArg Fin.val h)
        simp only [min_eq_left (show i ≤ n + 2 by omega), min_eq_left (show j + 1 ≤ n + 2 by omega)]
        rw [face_eq (by omega), face_eq hj]
        exact h₁) (n + 3)
    refine ⟨z, fun i hi => (face_eq i.2 z).symm.trans ((hz i i.2 ?_).trans ?_)⟩
    · have : (i : ℕ) ≠ k := fun h => hi (Fin.ext h)
      omega
    · exact congrArg y (Fin.ext (min_eq_left (Nat.le_of_lt_succ i.2)))

end Moore

/-- The structure maps of `X` are compatible with the action of `G`. -/
class IsSimplicialAction (G X : SSet.{u}) [∀ Δ, Group (G.obj Δ)]
    [∀ Δ, MulAction (G.obj Δ) (X.obj Δ)] : Prop where
  map_smul {Δ Δ' : SimplexCategoryᵒᵖ} (f : Δ ⟶ Δ') (g : G.obj Δ) (z : X.obj Δ) :
    X.map f (g • z) = G.map f g • X.map f z

section Principal

variable (G : SSet.{u}) [∀ Δ, Group (G.obj Δ)] {X Y : SSet.{u}}
  [∀ Δ, MulAction (G.obj Δ) (X.obj Δ)]

/-- `p` is the quotient map of a free action of `G`. -/
structure IsPrincipal (p : X ⟶ Y) : Prop where
  surjective : ∀ Δ, Function.Surjective (p.app Δ)
  app_eq_iff : ∀ {Δ} (z z' : X.obj Δ), p.app Δ z = p.app Δ z' ↔ ∃ g : G.obj Δ, g • z = z'
  free : ∀ {Δ} (g g' : G.obj Δ) (z : X.obj Δ), g • z = g' • z → g = g'

variable {G} [IsSimplicialAction G X]

theorem face_smul {n : ℕ} (i : ℕ) (g : G _⦋n + 1⦌) (z : X _⦋n + 1⦌) :
    face i (g • z) = face i g • face i z := IsSimplicialAction.map_smul _ g z

/-- **The quotient map of a free action of a simplicial group is a Kan fibration.** -/
theorem IsPrincipal.hornLifting [IsSimplicialGroup G] {p : X ⟶ Y} (hp : IsPrincipal G p) :
    HornLifting p where
  lift_zero k hk y w hw := by
    obtain ⟨z, rfl⟩ := hp.surjective _ w
    obtain ⟨g, hg⟩ := (hp.app_eq_iff _ _).mp
      ((app_face p (1 - k) z).trans (hw (1 - k) (by omega) (by omega)))
    refine ⟨degen 0 g • z, (hp.app_eq_iff _ _).mpr ⟨(degen 0 g)⁻¹, inv_smul_smul _ _⟩, fun i hi hi' => ?_⟩
    obtain rfl : i = 1 - k := by omega
    rw [face_smul, ← hg]
    congr 1
    rcases Nat.lt_or_ge (1 - k) 1 with h | h
    · rw [Nat.lt_one_iff.mp h, face_degen_self (by omega)]
    · rw [show 1 - k = 0 + 1 by omega, face_degen_succ (by omega)]
  lift n k hk y h w hw := by
    obtain ⟨z, rfl⟩ := hp.surjective _ w
    have : ∀ i, ∃ g : G _⦋n + 1⦌, i < n + 3 → i ≠ k → g • face i z = y i := fun i => by
      by_cases hi : i < n + 3 ∧ i ≠ k
      · obtain ⟨g, hg⟩ := (hp.app_eq_iff _ _).mp ((app_face p i z).trans (hw i hi.1 hi.2))
        exact ⟨g, fun _ _ => hg⟩
      · exact ⟨1, fun h₁ h₂ => absurd ⟨h₁, h₂⟩ hi⟩
    choose g hg using this
    have := hornFilling_of_isSimplicialGroup G
    obtain ⟨b, hb⟩ := HornFilling.fill_face hk g fun i j hij hj hi hj' => by
      refine hp.free _ _ (face i (face (j + 1) z)) ?_
      rw [← face_smul, hg (j + 1) (by omega) hj', h i j hij hj hi hj', face_face hij hj, ← face_smul,
        hg i (by omega) hi]
    refine ⟨b • z, (hp.app_eq_iff _ _).mpr ⟨b⁻¹, inv_smul_smul _ _⟩, fun i hi hi' => ?_⟩
    rw [face_smul, hb i hi hi', hg i hi hi']

variable (G) in
/-- The orbit of a vertex, as a map to the fibre. -/
def orbitMap {p : X ⟶ Y} (hp : IsPrincipal G p) (x : X _⦋0⦌) : G ⟶ (fibre p (p.app _ x) : SSet.{u}) where
  app Δ := TypeCat.ofHom fun g => ⟨g • X.map (SimplexCategory.const Δ.unop ⦋0⦌ 0).op x,
    ((hp.app_eq_iff _ _).mpr ⟨g⁻¹, inv_smul_smul _ _⟩).trans (NatTrans.naturality_apply p _ x)⟩
  naturality Δ Δ' f := by
    refine ConcreteCategory.hom_ext _ _ fun g => Subtype.ext ?_
    refine Eq.trans ?_ (IsSimplicialAction.map_smul f g _).symm
    refine congrArg (G.map f g • ·) ?_
    change _ = (X.map _ ≫ X.map _) x
    rw [← X.map_comp]
    rfl

/-- **The simplicial group is isomorphic to the fibre.** -/
theorem orbitMap_bijective {p : X ⟶ Y} (hp : IsPrincipal G p) (x : X _⦋0⦌) (Δ : SimplexCategoryᵒᵖ) :
    Function.Bijective ((orbitMap G hp x).app Δ) := by
  constructor
  · exact fun g g' h => hp.free _ _ _ (congrArg Subtype.val h)
  · rintro ⟨z, hz⟩
    obtain ⟨g, hg⟩ := (hp.app_eq_iff _ _).mp ((NatTrans.naturality_apply p _ x).trans hz.symm)
    exact ⟨g, Subtype.ext hg⟩

end Principal

section Quotient

variable (G X : SSet.{u}) [∀ Δ, Group (G.obj Δ)] [∀ Δ, MulAction (G.obj Δ) (X.obj Δ)]
  [IsSimplicialAction G X]

/-- The quotient of a simplicial set by the action of a simplicial group. -/
def orbitQuotient : SSet.{u} where
  obj Δ := MulAction.orbitRel.Quotient (G.obj Δ) (X.obj Δ)
  map f := TypeCat.ofHom <| Quotient.map' (X.map f) fun _ z' ⟨g, hg⟩ =>
    ⟨G.map f g, (IsSimplicialAction.map_smul f g z').symm.trans (congrArg (X.map f) hg)⟩
  map_id Δ := by
    refine ConcreteCategory.hom_ext _ _ ?_
    rintro ⟨a⟩
    exact congrArg (Quotient.mk (MulAction.orbitRel (G.obj Δ) (X.obj Δ))) (ConcreteCategory.congr_hom (X.map_id Δ) a)
  map_comp f f' := by
    refine ConcreteCategory.hom_ext _ _ ?_
    rintro ⟨z⟩
    exact congrArg (Quotient.mk (MulAction.orbitRel (G.obj _) (X.obj _))) (ConcreteCategory.congr_hom (X.map_comp f f') z)

/-- The quotient map. -/
def toOrbitQuotient : X ⟶ orbitQuotient G X where
  app _ := TypeCat.ofHom Quotient.mk''

theorem isPrincipal_toOrbitQuotient
    (h : ∀ {Δ} (g : G.obj Δ) (z : X.obj Δ), g • z = z → g = 1) :
    IsPrincipal G (toOrbitQuotient G X) where
  surjective _ := Quotient.mk''_surjective
  app_eq_iff z z' := by
    refine Quotient.eq''.trans ⟨fun ⟨g, hg⟩ => ⟨g⁻¹, ?_⟩, fun ⟨g, hg⟩ => ⟨g⁻¹, ?_⟩⟩
    · rw [← hg]
      exact inv_smul_smul _ _
    · rw [← hg]
      exact inv_smul_smul _ _
  free g g' z hz := by
    rw [← inv_mul_eq_one]
    exact h _ z (by rw [mul_smul, ← hz, inv_smul_smul])

end Quotient

end SSet
