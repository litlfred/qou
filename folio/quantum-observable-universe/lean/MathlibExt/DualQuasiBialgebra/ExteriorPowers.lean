import MathlibExt.DualQuasiBialgebra.LinearTensor
import MathlibExt.ForceSector
import MathlibExt.KoszulPair.AntisymmetricWords

/-!
# The exterior powers of a strand, as comodules

`H` is a bialgebra over a commutative ring `R` whose comodules are braided. `Y` is a comodule with a basis of `n` letters,
on which its crossing is the quantum crossing with unit parameters `q` and `r` (`hβ` below), and `1 + q²` is a unit.

* `exteriorPower`: for every `j`, the universal antisymmetric quotient `Λʲ Y` of `j` copies of `Y` exists. Its carrier is
  free on the sets of `j` letters, so its rank is `n` choose `j`, and its coaction is the one induced by the quotient map.
* `antisymm_above`: on `n + 1` copies of `Y` every antisymmetric map is zero.
* `hasTrivialDet`: if the quantum volume form is a map of comodules to the unit object, `Λⁿ Y` is the unit object and `Y`
  has trivial determinant in degree `n`. The volume form is the quotient map.

No map of comodules is assumed to split: the quotient map has a linear section only.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.KoszulPair MathlibExt.RegularRank MathlibExt.ForceOfAStrand

namespace DualQuasiBialgebra

universe u w

section Descend

variable {R H V W : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H] [AddCommGroup V] [Module R V]
  [AddCommGroup W] [Module R W]

/-- **The coaction on a quotient** of a comodule `W` by a linear map `p` with a linear section `s`, when the coaction
passes to the quotient. -/
noncomputable def Coaction.descend (X : Coaction R H W) (p : W →ₗ[R] V) (s : V →ₗ[R] W) (hs : p ∘ₗ s = .id)
    (hp : (TensorProduct.map p .id ∘ₗ X.ρ) ∘ₗ s ∘ₗ p = TensorProduct.map p .id ∘ₗ X.ρ) : Coaction R H V where
  ρ := (TensorProduct.map p .id ∘ₗ X.ρ) ∘ₗ s
  coassoc v := by
    generalize hw : s v = w
    have hv : v = p w := by rw [← hw]; exact (LinearMap.congr_fun hs v).symm
    subst hv
    have h0 : ((TensorProduct.map p .id ∘ₗ X.ρ) ∘ₗ s) (p w) = TensorProduct.map p .id (X.ρ w) := LinearMap.congr_fun hp w
    rw [h0, map_map_apply, map_map_apply, LinearMap.comp_assoc, hp]
    have h1 := congrArg (TensorProduct.map p (.id : H ⊗[R] H →ₗ[R] H ⊗[R] H)) (X.coassoc w)
    rw [map_map_apply] at h1
    refine .trans ?_ h1
    generalize X.ρ w = t
    refine LinearMap.congr_fun (f := (TensorProduct.assoc R V H H).toLinearMap ∘ₗ
      TensorProduct.map (TensorProduct.map p .id ∘ₗ X.ρ) (.id ∘ₗ .id)) (g := TensorProduct.map p .id ∘ₗ
        (TensorProduct.assoc R W H H).toLinearMap ∘ₗ TensorProduct.map X.ρ .id) (TensorProduct.ext' fun x h => ?_) t
    change TensorProduct.assoc R V H H (TensorProduct.map p .id (X.ρ x) ⊗ₜ h) =
      TensorProduct.map p .id (TensorProduct.assoc R W H H (X.ρ x ⊗ₜ h))
    generalize X.ρ x = y
    exact LinearMap.congr_fun (f := (TensorProduct.assoc R V H H).toLinearMap ∘ₗ
      (TensorProduct.mk R (V ⊗[R] H) H).flip h ∘ₗ TensorProduct.map p .id) (g := TensorProduct.map p .id ∘ₗ
        (TensorProduct.assoc R W H H).toLinearMap ∘ₗ (TensorProduct.mk R (W ⊗[R] H) H).flip h)
      (TensorProduct.ext' fun _ _ => rfl) y
  rid_counit v := by
    have h1 : ∀ y : W ⊗[R] H, TensorProduct.rid R V (TensorProduct.map .id Coalgebra.counit (TensorProduct.map p (.id : H →ₗ[R] H) y)) =
        p (TensorProduct.rid R W (TensorProduct.map .id Coalgebra.counit y)) := fun y =>
      LinearMap.congr_fun (f := (TensorProduct.rid R V).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit ∘ₗ
        TensorProduct.map p .id) (g := p ∘ₗ (TensorProduct.rid R W).toLinearMap ∘ₗ TensorProduct.map .id Coalgebra.counit)
        (TensorProduct.ext' fun w h => (map_smul p (Coalgebra.counit (R := R) h) w).symm) y
    refine (h1 _).trans ?_
    rw [X.rid_counit]
    exact LinearMap.congr_fun hs v

end Descend

/-- An object isomorphic to the unit object is a line. -/
theorem isLine_of_iso {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] {L : C} (i : L ≅ 𝟙_ C) :
    IsLine L := by
  refine ⟨𝟙_ C, exactPairingCongrLeft i, ?_⟩
  change IsIso ((𝟙_ C) ◁ i.hom ≫ (ρ_ (𝟙_ C)).hom)
  infer_instance

namespace Comod

variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H]
  (Y : Comod (ofBialgebra R H)) {n : ℕ} (e : Module.Basis (Fin n) R Y.carrier)

/-! ### Words -/

/-- The word `l` as an element of `k` copies of `Y`, for `l` of length `k`. -/
noncomputable def letterVec : ∀ k, List (Fin n) → (copies Y k).carrier
  | 0, _ => (1 : R)
  | _ + 1, [] => 0
  | k + 1, a :: l => e a ⊗ₜ[R] letterVec k l

variable {N : Type*} [AddCommGroup N] [Module R N]

/-- Linear maps that agree on words are equal. -/
theorem letterVec_ext : ∀ (k : ℕ) {f g : (copies Y k).carrier →ₗ[R] N},
    (∀ l : List (Fin n), l.length = k → f (letterVec Y e k l) = g (letterVec Y e k l)) → f = g
  | 0, _, _, h => LinearMap.ext_ring (h [] rfl)
  | k + 1, _, _, h => TensorProduct.ext (e.ext fun a => letterVec_ext k fun l hl => h (a :: l) (by rw [List.length_cons, hl]))

/-- The linear map with given values on words. -/
noncomputable def ofWords : ∀ k, (List (Fin n) → N) → (copies Y k).carrier →ₗ[R] N
  | 0, φ => LinearMap.toSpanSingleton R N (φ [])
  | k + 1, φ => TensorProduct.lift (e.constr R fun a => ofWords k fun l => φ (a :: l))

theorem ofWords_letterVec : ∀ (k : ℕ) (φ : List (Fin n) → N) (l : List (Fin n)), l.length = k →
    ofWords Y e k φ (letterVec Y e k l) = φ l
  | 0, φ, [], _ => one_smul R (φ [])
  | k + 1, φ, a :: l, h => by
    refine (TensorProduct.lift.tmul _ _).trans ?_
    rw [e.constr_basis]
    exact ofWords_letterVec k (fun l => φ (a :: l)) l (by simpa using h)

/-! ### Crossings of neighbours on words -/

variable {q r : Rˣ} [BraidedCategory (Comod (ofBialgebra R H))]

/-- The crossing of `Y` is the quantum crossing on the letters `e`. -/
def QuantumLetters (q r : Rˣ) : Prop := ∀ i j : Fin n, (β_ Y Y).hom.lin (e i ⊗ₜ[R] e j) =
  ∑ a, ∑ b, (crossing q r i j a b : R) • (e a ⊗ₜ[R] e b : Y.carrier ⊗[R] Y.carrier)

variable {Y e}

theorem first_letterVec (hβ : QuantumLetters Y e q r) (k : ℕ) (i j : Fin n) (v : List (Fin n)) :
    ((α_ Y Y (copies Y k)).inv ≫ (β_ Y Y).hom ▷ copies Y k ≫ (α_ Y Y (copies Y k)).hom).lin
      (letterVec Y e (k + 2) (i :: j :: v)) =
        ∑ a, ∑ b, (crossing q r i j a b : R) • letterVec Y e (k + 2) (a :: b :: v) := by
  have hA : (α_ Y Y (copies Y k)).inv.lin (letterVec Y e (k + 2) (i :: j :: v)) =
      (e i ⊗ₜ[R] e j) ⊗ₜ[R] letterVec Y e k v := assoc_inv_lin_apply _ _ _ _
  have hB : ((β_ Y Y).hom ▷ copies Y k).lin ((e i ⊗ₜ[R] e j) ⊗ₜ[R] letterVec Y e k v) =
      (β_ Y Y).hom.lin (e i ⊗ₜ[R] e j) ⊗ₜ[R] letterVec Y e k v := TensorProduct.map_tmul _ _ _ _
  have h1 := congrArg (α_ Y Y (copies Y k)).hom.lin ((congrArg ((β_ Y Y).hom ▷ copies Y k).lin hA).trans hB)
  let F : Y.carrier ⊗[R] Y.carrier →ₗ[R] (copies Y (k + 2)).carrier := (α_ Y Y (copies Y k)).hom.lin ∘ₗ
    (TensorProduct.mk R (Y.carrier ⊗[R] Y.carrier) (copies Y k).carrier).flip (letterVec Y e k v)
  have h2 : ∀ a b, F (e a ⊗ₜ[R] e b) = letterVec Y e (k + 2) (a :: b :: v) := fun a b => assoc_hom_lin_apply _ _ _ _
  refine h1.trans ((congrArg F (hβ i j)).trans ?_)
  simp only [map_sum, map_smul, h2]

/-- Every crossing of neighbours is the quantum crossing at some place of a word. -/
theorem crossing_letterVec (hβ : QuantumLetters Y e q r) {k : ℕ} {g : copies Y k ⟶ copies Y k} (hg : Crossing Y k g)
    (l : List (Fin n)) (hl : l.length = k) : ∃ (u v : List (Fin n)) (i j : Fin n), l = u ++ i :: j :: v ∧
      g.lin (letterVec Y e k l) = ∑ a, ∑ b, (crossing q r i j a b : R) • letterVec Y e k (u ++ a :: b :: v) := by
  induction hg generalizing l with
  | first k =>
    obtain ⟨i, l, rfl⟩ := List.exists_cons_of_length_eq_add_one hl
    obtain ⟨j, v, rfl⟩ := List.exists_cons_of_length_eq_add_one (by simpa using hl : l.length = k + 1)
    exact ⟨[], v, i, j, rfl, first_letterVec hβ k i j v⟩
  | @later k g _ ih =>
    obtain ⟨c, l, rfl⟩ := List.exists_cons_of_length_eq_add_one hl
    obtain ⟨u, v, i, j, rfl, h⟩ := ih l (by simpa using hl)
    refine ⟨c :: u, v, i, j, rfl, (congrArg (e c ⊗ₜ[R] ·) h).trans ?_⟩
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul]
    rfl

/-- The quantum crossing at every place of a word is a crossing of neighbours. -/
theorem exists_crossing (hβ : QuantumLetters Y e q r) (u v : List (Fin n)) (i j : Fin n) :
    ∀ k, (u ++ i :: j :: v).length = k → ∃ g, Crossing Y k g ∧ g.lin (letterVec Y e k (u ++ i :: j :: v)) =
      ∑ a, ∑ b, (crossing q r i j a b : R) • letterVec Y e k (u ++ a :: b :: v) := by
  induction u with
  | nil => rintro _ rfl; exact ⟨_, .first v.length, first_letterVec hβ _ i j v⟩
  | cons c u ih =>
    rintro _ rfl
    obtain ⟨g, hg, h⟩ := ih _ rfl
    refine ⟨Y ◁ g, .later hg, (congrArg (e c ⊗ₜ[R] ·) h).trans ?_⟩
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul]
    rfl

/-- A linear map that every crossing of neighbours multiplies by `-(r q⁻¹)`. -/
def AntiLinear (Y : Comod (ofBialgebra R H)) (q r : Rˣ) {k : ℕ} (φ : (copies Y k).carrier →ₗ[R] N) : Prop :=
  ∀ g, Crossing Y k g → φ ∘ₗ g.lin = (-(r * (q⁻¹ : Rˣ)) : R) • φ

theorem antisymm_iff {k : ℕ} {Z : Comod (ofBialgebra R H)} (f : copies Y k ⟶ Z) :
    Antisymm (-(r * (q⁻¹ : Rˣ)) : R) f ↔ AntiLinear Y q r f.lin :=
  ⟨fun h g hg => congrArg Hom.lin (h g hg), fun h g hg => Hom.ext (h g hg)⟩

/-- The values of a linear map on the words of length `k`, and zero on other words. -/
noncomputable def values (e : Module.Basis (Fin n) R Y.carrier) {k : ℕ} (φ : (copies Y k).carrier →ₗ[R] N)
    (l : List (Fin n)) : N := if l.length = k then φ (letterVec Y e k l) else 0

theorem antiLinear_iff (hβ : QuantumLetters Y e q r) {k : ℕ} (φ : (copies Y k).carrier →ₗ[R] N) :
    AntiLinear Y q r φ ↔ CrossingRule q r (values e φ) := by
  constructor
  · intro h u v i j
    by_cases hl : (u ++ i :: j :: v).length = k
    · have hl' : ∀ a b, (u ++ a :: b :: v).length = k := fun a b => by simpa using hl
      obtain ⟨g, hg, hw⟩ := exists_crossing hβ u v i j k hl
      have h1 := LinearMap.congr_fun (h g hg) (letterVec Y e k (u ++ i :: j :: v))
      simp only [LinearMap.comp_apply, hw, map_sum, map_smul, LinearMap.smul_apply] at h1
      simpa only [values, hl', ite_true] using h1
    · have hl' : ∀ a b, ¬(u ++ a :: b :: v).length = k := fun a b => by simpa using hl
      simp only [values, hl, hl', ite_false, smul_zero, Finset.sum_const_zero]
  · intro h g hg
    refine letterVec_ext Y e k fun l hl => ?_
    obtain ⟨u, v, i, j, rfl, hw⟩ := crossing_letterVec hβ hg l hl
    have hl' : ∀ a b, (u ++ a :: b :: v).length = k := fun a b => by simpa using hl
    have h1 := h u v i j
    simp only [values, hl', ite_true] at h1
    simpa only [LinearMap.comp_apply, hw, map_sum, map_smul, LinearMap.smul_apply] using h1

/-! ### The quotient -/

variable (Y e q)

/-- The quotient map onto the free module on the sets of `j` letters. -/
noncomputable def wedgeProj (j : ℕ) : (copies Y j).carrier →ₗ[R] (Letters n j → R) :=
  ofWords Y e j fun l I => partialForm (fun _ _ => q) I.1 l

/-- The linear section: a set of letters goes to its increasing word. -/
noncomputable def wedgeSection (j : ℕ) : (Letters n j → R) →ₗ[R] (copies Y j).carrier :=
  ∑ I : Letters n j, (LinearMap.proj I).smulRight (letterVec Y e j (increasing I.1))

variable {Y e q}

omit [BraidedCategory (Comod (ofBialgebra R H))] in
theorem wedgeProj_section (j : ℕ) : wedgeProj Y e q j ∘ₗ wedgeSection Y e j = .id := by
  refine LinearMap.ext fun x => funext fun J => ?_
  simp only [wedgeSection, LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.smulRight_apply, LinearMap.proj_apply,
    map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, LinearMap.id_apply]
  rw [Finset.sum_eq_single J]
  · rw [wedgeProj, ofWords_letterVec _ _ _ _ _ ((increasing_length _).trans J.2), partialForm_increasing (increasing_chain _),
      ite_eq_left (increasing_toFinset _), smul_eq_mul, _root_.mul_one]
  · intro I _ hI
    rw [wedgeProj, ofWords_letterVec _ _ _ _ _ ((increasing_length _).trans I.2), partialForm_increasing (increasing_chain _),
      ite_eq_right (fun h => hI (Subtype.ext ((increasing_toFinset _).symm.trans h))), smul_zero]
  · simp

theorem wedgeProj_anti (hβ : QuantumLetters Y e q r) (j : ℕ) : AntiLinear Y q r (wedgeProj Y e q j) := by
  rw [antiLinear_iff hβ]
  have h : values e (wedgeProj Y e q j) = fun l (I : Letters n j) => partialForm (fun _ _ => q) I.1 l := by
    funext l
    by_cases hl : l.length = j
    · rw [values, ite_eq_left hl, wedgeProj, ofWords_letterVec _ _ _ _ _ hl]
    · rw [values, ite_eq_right hl]
      exact funext fun I => (partialForm_length (fun h => hl (h.trans I.2))).symm
  rw [h]
  intro u v a b
  refine funext fun I => ?_
  simp only [Finset.sum_apply, Pi.smul_apply]
  exact (partialForm_exchange I.1).crossing u v a b

/-- **An antisymmetric linear map factors through the quotient.** -/
theorem AntiLinear.factor (hβ : QuantumLetters Y e q r) (hq : IsUnit (1 + (q : R) ^ 2)) {j : ℕ}
    {φ : (copies Y j).carrier →ₗ[R] N} (h : AntiLinear Y q r φ) :
    φ ∘ₗ wedgeSection Y e j ∘ₗ wedgeProj Y e q j = φ := by
  refine letterVec_ext Y e j fun l hl => ?_
  have h1 := (((antiLinear_iff hβ φ).1 h).exchange hq).expand l hl
  have h2 : ∀ I : Letters n j, (increasing I.1).length = j := fun I => (increasing_length _).trans I.2
  simp only [values, hl, h2, ite_true] at h1
  simp only [wedgeSection, wedgeProj, LinearMap.comp_apply, ofWords_letterVec _ _ _ _ _ hl, LinearMap.sum_apply,
    LinearMap.smulRight_apply, LinearMap.proj_apply, map_sum, map_smul]
  exact h1.symm

theorem AntiLinear.coaction {j : ℕ} {φ : (copies Y j).carrier →ₗ[R] N} (h : AntiLinear Y q r φ) :
    AntiLinear Y q r (TensorProduct.map φ (.id : H →ₗ[R] H) ∘ₗ (copies Y j).coaction.ρ) := by
  intro g hg
  rw [LinearMap.comp_assoc, hom_comm g, ← LinearMap.comp_assoc, ← TensorProduct.map_comp, h g hg, TensorProduct.map_smul_left]
  rfl

section Power

variable (hβ : QuantumLetters Y e q r) (hq : IsUnit (1 + (q : R) ^ 2)) (j : ℕ)

/-- The comodule `Λʲ Y`. -/
noncomputable def wedge : Comod (ofBialgebra R H) where
  carrier := Letters n j → R
  coaction := (copies Y j).coaction.descend (wedgeProj Y e q j) (wedgeSection Y e j) (wedgeProj_section j)
    ((wedgeProj_anti hβ j).coaction.factor hβ hq)

/-- The quotient map of comodules. -/
noncomputable def wedgeMap : copies Y j ⟶ wedge hβ hq j :=
  homMk (wedgeProj Y e q j) ((wedgeProj_anti hβ j).coaction.factor hβ hq)

/-- **The exterior powers of the strand** exist, as comodules, with the sets of `j` letters as a basis. -/
noncomputable def exteriorPower : ExteriorPower (-(r * (q⁻¹ : Rˣ)) : R) Y j where
  obj := wedge hβ hq j
  π := wedgeMap hβ hq j
  anti := (antisymm_iff _).2 (wedgeProj_anti hβ j)
  desc {Z} f hf := homMk (f.lin ∘ₗ wedgeSection Y e j) (by
    have h1 := ((antisymm_iff f).1 hf).factor hβ hq
    change Z.coaction.ρ ∘ₗ f.lin ∘ₗ wedgeSection Y e j = TensorProduct.map (f.lin ∘ₗ wedgeSection Y e j) .id ∘ₗ
      (TensorProduct.map (wedgeProj Y e q j) .id ∘ₗ (copies Y j).coaction.ρ) ∘ₗ wedgeSection Y e j
    rw [← LinearMap.comp_assoc, hom_comm f, ← LinearMap.comp_assoc, ← LinearMap.comp_assoc, ← TensorProduct.map_comp,
      LinearMap.comp_assoc (wedgeProj Y e q j), h1, LinearMap.id_comp])
  fac f hf := Hom.ext (((antisymm_iff f).1 hf).factor hβ hq)
  uniq g g' h := Hom.ext (by
    have h1 : g.lin ∘ₗ wedgeProj Y e q j = g'.lin ∘ₗ wedgeProj Y e q j := congrArg Hom.lin h
    refine LinearMap.ext fun x => ?_
    have h2 : wedgeProj Y e q j (wedgeSection Y e j x) = x := LinearMap.congr_fun (wedgeProj_section j) x
    have h3 := LinearMap.congr_fun h1 (wedgeSection Y e j x)
    exact (congrArg g.lin h2).symm.trans (h3.trans (congrArg g'.lin h2)))

/-- The rank of `Λʲ Y` is `n` choose `j`. -/
theorem wedge_basis : Nonempty (Module.Basis (Letters n j) R (exteriorPower hβ hq j).obj.carrier) ∧
    Fintype.card (Letters n j) = n.choose j :=
  ⟨⟨Pi.basisFun R _⟩, by rw [Fintype.card_finset_len, Fintype.card_fin]⟩

include hβ hq in
/-- **Nothing above the degree**: on `n + 1` copies every antisymmetric map is zero. -/
theorem antisymm_above {Z : Comod (ofBialgebra R H)} (f : copies Y (n + 1) ⟶ Z)
    (hf : Antisymm (-(r * (q⁻¹ : Rˣ)) : R) f) : f = 0 := by
  have h : IsEmpty (Letters n (n + 1)) := ⟨fun I => by
    have := Finset.card_le_univ I.1
    rw [I.2, Fintype.card_fin] at this
    omega⟩
  refine Hom.ext ((((antisymm_iff f).1 hf).factor hβ hq).symm.trans (LinearMap.ext fun x => ?_))
  have h1 : wedgeProj Y e q (n + 1) x = 0 := Subsingleton.elim _ _
  rw [LinearMap.comp_apply, LinearMap.comp_apply, h1, map_zero, map_zero]
  rfl

/-! ### The top -/

/-- The quantum volume form on `n` copies of `Y`. -/
noncomputable def volume (e : Module.Basis (Fin n) R Y.carrier) (q : Rˣ) : (copies Y n).carrier →ₗ[R] R :=
  ofWords Y e n (quantumForm fun _ _ => q)

instance : Unique (Letters n n) where
  default := ⟨Finset.univ, Finset.card_fin n⟩
  uniq I := Subtype.ext (Finset.eq_univ_of_card _ (I.2.trans (Fintype.card_fin n).symm))

omit [BraidedCategory (Comod (ofBialgebra R H))] in
theorem volume_eq : volume e q = LinearMap.proj (default : Letters n n) ∘ₗ wedgeProj Y e q n :=
  letterVec_ext Y e n fun l hl => by
    rw [volume, ofWords_letterVec _ _ _ _ _ hl, LinearMap.comp_apply, wedgeProj, ofWords_letterVec _ _ _ _ _ hl]; rfl

include hβ in
theorem volume_anti : AntiLinear Y q r (volume e q) := by
  intro g hg
  rw [volume_eq, LinearMap.comp_assoc, wedgeProj_anti hβ n g hg, LinearMap.comp_smul]

variable (hv : (𝟙_ (Comod (ofBialgebra R H))).coaction.ρ ∘ₗ volume e q =
  TensorProduct.map (volume e q) .id ∘ₗ (copies Y n).coaction.ρ)

/-- The volume form as a map of comodules. -/
noncomputable def volumeMap : copies Y n ⟶ 𝟙_ (Comod (ofBialgebra R H)) := homMk (volume e q) hv

include hβ in
theorem volumeMap_anti : Antisymm (-(r * (q⁻¹ : Rˣ)) : R) (volumeMap hv) :=
  (antisymm_iff _).2 (volume_anti hβ)

/-- **The top exterior power is the unit object**, if the volume form is a map of comodules. -/
noncomputable def topIso : (exteriorPower hβ hq n).obj ≅ 𝟙_ (Comod (ofBialgebra R H)) :=
  isoMk (LinearEquiv.funUnique (Letters n n) R R) (by
    have h : ((exteriorPower hβ hq n).desc _ (volumeMap_anti hβ hv)).lin =
        (LinearEquiv.funUnique (Letters n n) R R).toLinearMap := by
      change volume e q ∘ₗ wedgeSection Y e n = _
      rw [volume_eq, LinearMap.comp_assoc, wedgeProj_section, LinearMap.comp_id]; rfl
    exact h ▸ ((exteriorPower hβ hq n).desc _ (volumeMap_anti hβ hv)).covariant)

/-- The volume form is the quotient map onto the top exterior power. -/
theorem proj_topIso : (exteriorPower hβ hq n).π ≫ (topIso hβ hq hv).hom = volumeMap hv := Hom.ext volume_eq.symm

include hβ hq in
/-- **Trivial determinant in degree `n`**, for every `n`. -/
theorem hasTrivialDet (hv : (𝟙_ (Comod (ofBialgebra R H))).coaction.ρ ∘ₗ volume e q =
    TensorProduct.map (volume e q) .id ∘ₗ (copies Y n).coaction.ρ) :
    HasTrivialDet (-(r * (q⁻¹ : Rˣ)) : R) Y n :=
  have i := topIso hβ hq hv
  { degree :=
      { top := ⟨exteriorPower hβ hq n, isLine_of_iso i⟩
        above := fun f hf => antisymm_above hβ hq f hf }
    det := ⟨exteriorPower hβ hq n, ⟨i⟩⟩ }

end Power

end Comod

end DualQuasiBialgebra
