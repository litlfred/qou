import MathlibExt.DualQuasiBialgebra.ExteriorPowers
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

/-!
# The dual of an exterior power is the complementary exterior power

`Y` is a comodule with a basis of `n` letters whose crossing is the quantum crossing, as in `ExteriorPowers`, and its volume
form is a map of comodules. Joining words and taking the volume form pairs `Λᵃ Y` with `Λᵇ Y`, for `a + b = n`.

* `wedgePairing`: this pairing `Λᵃ Y ⊗ Λᵇ Y ⟶ 𝟙` is a map of comodules.
* `wedgePairing_bijective`: it is perfect. On sets of letters it is zero unless the sets are complementary, and then it is a
  unit.
* `wedgeExactPairing`: if `Λᵇ Y` has a right dual, then `Λᵃ Y` is one.

This is the quantum form of the classical duality of exterior powers by the determinant.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.KoszulPair MathlibExt.RegularRank MathlibExt.ForceOfAStrand

namespace MathlibExt.KoszulPair

variable {K : Type*} [CommRing K] {k : ℕ} (p : Fin k → Fin k → Kˣ)

/-- The form of `I` is zero on a word whose letters are not `I`. -/
theorem partialForm_eq_zero : ∀ (l : List (Fin k)) (I : Finset (Fin k)), l.toFinset ≠ I → partialForm p I l = 0
  | [], I, h => ite_eq_right fun e => h e.symm
  | a :: l, I, h => by
    rw [partialForm]
    by_cases ha : a ∈ I
    · rw [ite_eq_left ha, partialForm_eq_zero l _ fun e => h (by rw [List.toFinset_cons, e, Finset.insert_erase ha]), mul_zero]
    · exact ite_eq_right ha

/-- On a word without repetition the form of its letters is a unit. -/
theorem isUnit_partialForm : ∀ l : List (Fin k), l.Nodup → IsUnit (partialForm p l.toFinset l)
  | [], _ => by simp [partialForm]
  | a :: l, h => by
    have h1 := List.nodup_cons.1 h
    rw [partialForm, List.toFinset_cons, ite_eq_left (Finset.mem_insert_self a _),
      Finset.erase_insert fun e => h1.1 (List.mem_toFinset.1 e)]
    exact (frontUnit p _ a).isUnit.mul (isUnit_partialForm l h1.2)

/-- The complement of a set of letters. -/
def complLetters {n a b : ℕ} (h : a + b = n) (J : Letters n b) : Letters n a :=
  ⟨J.1ᶜ, by rw [Finset.card_compl, Fintype.card_fin, J.2]; omega⟩

variable (q : Kˣ)

theorem quantumForm_compl {a b : ℕ} (h : a + b = k) (J : Letters k b) :
    IsUnit (quantumForm (fun _ _ => q) (increasing (complLetters h J).1 ++ increasing J.1)) := by
  have h1 : (increasing (complLetters h J).1 ++ increasing J.1).toFinset = Finset.univ := by
    rw [List.toFinset_append, increasing_toFinset, increasing_toFinset]
    exact (Finset.union_comm _ _).trans (Finset.union_compl _)
  have hn : (increasing (complLetters h J).1 ++ increasing J.1).Nodup := by
    refine List.nodup_append'.2 ⟨Finset.sort_nodup _ _, Finset.sort_nodup _ _, fun x hx hx' => ?_⟩
    exact Finset.mem_compl.1 ((Finset.mem_sort _).1 hx) ((Finset.mem_sort _).1 hx')
  have h2 := isUnit_partialForm (fun _ _ => q) _ hn
  rwa [h1] at h2

theorem quantumForm_of_ne {a b : ℕ} (h : a + b = k) (J : Letters k b) (I : Letters k a) (hI : I ≠ complLetters h J) :
    quantumForm (fun _ _ => q) (increasing I.1 ++ increasing J.1) = 0 := by
  refine partialForm_eq_zero _ _ _ fun e => hI (Subtype.ext ?_)
  rw [List.toFinset_append, increasing_toFinset, increasing_toFinset] at e
  have h1 : J.1ᶜ ⊆ I.1 := fun x hx =>
    (Finset.mem_union.1 (e ▸ Finset.mem_univ x)).resolve_right (Finset.mem_compl.1 hx)
  exact (Finset.eq_of_subset_of_card_le h1 (le_of_eq (I.2.trans (complLetters h J).2.symm))).symm

end MathlibExt.KoszulPair

namespace DualQuasiBialgebra.Comod

universe u w

variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H]

/-! ### A perfect pairing gives the dual -/

section Perfect

variable {X D E : Comod (ofBialgebra R H)} [ExactPairing X D]

/-- An element of the dual that vanishes on `X` is zero. -/
theorem dual_eq_zero (d : D.carrier) (h : ∀ x : X.carrier, (ε_ X D).lin (d ⊗ₜ[R] x) = 0) : d = 0 := by
  have h1 := LinearMap.congr_fun (congrArg Hom.lin (ExactPairing.coevaluation_evaluation X D)) (d ⊗ₜ[R] (1 : R))
  have h2 : (ρ_ D).hom ≫ (λ_ D).inv = (ρ_ D).hom ≫ (λ_ D).inv := rfl
  change TensorProduct.map (ε_ X D).lin .id ((α_ D X D).inv.lin (d ⊗ₜ[R] (η_ X D).lin (1 : R))) =
    (1 : R) ⊗ₜ[R] ((1 : R) • d) at h1
  rw [assoc_inv_lin_apply] at h1
  have h3 : ∀ t : X.carrier ⊗[R] D.carrier, TensorProduct.map (ε_ X D).lin (.id : D.carrier →ₗ[R] D.carrier)
      ((TensorProduct.assoc R D.carrier X.carrier D.carrier).symm (d ⊗ₜ[R] t)) = 0 := fun t => by
    induction t with
    | add s t hs ht => rw [TensorProduct.tmul_add, map_add, map_add, hs, ht, add_zero]
    | tmul x y => exact (congrArg (· ⊗ₜ[R] y) (h x)).trans (TensorProduct.zero_tmul _ _)
  have h4 := (h3 _).symm.trans h1
  have h5 := congrArg (TensorProduct.lid R D.carrier) h4
  rw [map_zero, TensorProduct.lid_tmul, one_smul, one_smul] at h5
  exact h5.symm

/-- The map to the dual given by a pairing. -/
noncomputable def toDual (ev : E ⊗ X ⟶ 𝟙_ (Comod (ofBialgebra R H))) : E ⟶ D :=
  tensorRightHomEquiv E X D _ ev ≫ (λ_ D).hom

theorem toDual_spec (ev : E ⊗ X ⟶ 𝟙_ (Comod (ofBialgebra R H))) : toDual (D := D) ev ▷ X ≫ ε_ X D = ev := by
  have h := (tensorRightHomEquiv E X D (𝟙_ (Comod (ofBialgebra R H)))).symm_apply_apply ev
  change tensorRightHomEquiv E X D _ ev ▷ X ≫ (α_ _ _ _).hom ≫ 𝟙_ _ ◁ ε_ X D ≫ (ρ_ _).hom = ev at h
  rw [toDual, comp_whiskerRight, Category.assoc]
  refine Eq.trans ?_ h
  congr 1
  rw [← unitors_equal, leftUnitor_naturality, leftUnitor_whiskerRight_assoc]

/-- **A perfect pairing of comodules** `E ⊗ X ⟶ 𝟙` makes `E` the right dual of `X`, if `X` has one. -/
@[reducible] noncomputable def exactPairingOfPerfect (ev : E ⊗ X ⟶ 𝟙_ (Comod (ofBialgebra R H)))
    (h1 : ∀ e : E.carrier, (∀ x : X.carrier, ev.lin (e ⊗ₜ[R] x) = 0) → e = 0)
    (h2 : ∀ φ : X.carrier →ₗ[R] R, ∃ e : E.carrier, ∀ x : X.carrier, ev.lin (e ⊗ₜ[R] x) = φ x) : ExactPairing X E :=
  have hs : ∀ (e : E.carrier) (x : X.carrier), (ε_ X D).lin ((toDual (X := X) (D := D) ev).lin e ⊗ₜ[R] x) = ev.lin (e ⊗ₜ[R] x) :=
    fun e x => LinearMap.congr_fun (congrArg Hom.lin (toDual_spec (X := X) (D := D) ev)) (e ⊗ₜ[R] x)
  have hb : Function.Bijective (toDual (X := X) (D := D) ev).lin :=
    ⟨(injective_iff_map_eq_zero _).2 fun e he => h1 e fun x => by rw [← hs, he, TensorProduct.zero_tmul, map_zero],
      fun d => by
        obtain ⟨e, he⟩ := h2 ((ε_ X D).lin ∘ₗ TensorProduct.mk R _ _ d)
        refine ⟨e, sub_eq_zero.1 (dual_eq_zero (X := X) _ fun x => ?_)⟩
        rw [TensorProduct.sub_tmul, map_sub, hs, he]
        exact sub_self _⟩
  exactPairingCongrRight (isoMk (LinearEquiv.ofBijective _ hb) (toDual (X := X) (D := D) ev).covariant)

end Perfect

/-! ### Joining words -/

section Words

variable (Y : Comod (ofBialgebra R H))

/-- `a` copies next to `b` copies are `b + a` copies. -/
noncomputable def join (b : ℕ) : ∀ a, copies Y a ⊗ copies Y b ⟶ copies Y (b + a)
  | 0 => (λ_ _).hom
  | a + 1 => (α_ Y (copies Y a) (copies Y b)).hom ≫ Y ◁ join b a

variable {n : ℕ} (e : Module.Basis (Fin n) R Y.carrier)

theorem join_letterVec (b : ℕ) : ∀ (a : ℕ) (l l' : List (Fin n)), l.length = a →
    (join Y b a).lin (letterVec Y e a l ⊗ₜ[R] letterVec Y e b l') = letterVec Y e (b + a) (l ++ l')
  | 0, [], _, _ => one_smul R _
  | a + 1, c :: l, l', h => by
    have h1 := assoc_hom_lin_apply Y (copies Y a) (copies Y b) ((e c ⊗ₜ[R] letterVec Y e a l) ⊗ₜ[R] letterVec Y e b l')
    refine (congrArg (TensorProduct.map .id (join Y b a).lin) h1).trans ?_
    exact congrArg (e c ⊗ₜ[R] ·) (join_letterVec b a l l' (by simpa using h))

variable {Y e} {q r : Rˣ} [BraidedCategory (Comod (ofBialgebra R H))]
variable {N : Type*} [AddCommGroup N] [Module R N]

/-- A rule for crossings on words gives an antisymmetric linear map. -/
theorem antiLinear_ofWords (hβ : QuantumLetters Y e q r) (k : ℕ) {f : List (Fin n) → N} (hf : CrossingRule q r f) :
    AntiLinear Y q r (ofWords Y e k f) := by
  rw [antiLinear_iff hβ]
  have h : ∀ l, values e (ofWords Y e k f) l = if l.length = k then f l else 0 := fun l => by
    by_cases hl : l.length = k
    · rw [values, ite_eq_left hl, ite_eq_left hl, ofWords_letterVec _ _ _ _ _ hl]
    · rw [values, ite_eq_right hl, ite_eq_right hl]
  intro u v i j
  simp only [h, List.length_append, List.length_cons]
  by_cases hl : u.length + (v.length + 1 + 1) = k
  · simp only [hl, ite_true]; exact hf u v i j
  · simp only [hl, ite_false, smul_zero, Finset.sum_const_zero]

end Words

/-! ### The pairing of exterior powers -/

section Pairing

variable {Y : Comod (ofBialgebra R H)} {a b : ℕ} {e : Module.Basis (Fin (b + a)) R Y.carrier} {q r : Rˣ}

/-- The volume of two words next to each other. -/
noncomputable def joinVolume (e : Module.Basis (Fin (b + a)) R Y.carrier) (q : Rˣ) :
    (copies Y a).carrier ⊗[R] (copies Y b).carrier →ₗ[R] R := volume e q ∘ₗ (join Y b a).lin

theorem joinVolume_letterVec {l l' : List (Fin (b + a))} (h : l.length = a) (h' : l'.length = b) :
    joinVolume e q (letterVec Y e a l ⊗ₜ[R] letterVec Y e b l') = quantumForm (fun _ _ => q) (l ++ l') :=
  (congrArg (volume e q) (join_letterVec Y e b a l l' h)).trans
    (ofWords_letterVec Y e _ _ _ (by rw [List.length_append, h, h', Nat.add_comm]))

variable [BraidedCategory (Comod (ofBialgebra R H))] (hβ : QuantumLetters Y e q r) (hq : IsUnit (1 + (q : R) ^ 2))

include hβ hq in
/-- The volume of two words depends only on their antisymmetric parts. -/
theorem joinVolume_factor : joinVolume e q ∘ₗ TensorProduct.map (wedgeSection Y e a ∘ₗ wedgeProj Y e q a)
    (wedgeSection Y e b ∘ₗ wedgeProj Y e q b) = joinVolume e q := by
  have hQ := partialForm_exchange (q := q) (Finset.univ : Finset (Fin (b + a)))
  have hl : ∀ l : List (Fin (b + a)), l.length = a → ∀ y : (copies Y b).carrier,
      joinVolume e q (letterVec Y e a l ⊗ₜ[R] (wedgeSection Y e b (wedgeProj Y e q b y))) =
        joinVolume e q (letterVec Y e a l ⊗ₜ[R] y) := fun l h y => by
    have h1 : joinVolume e q ∘ₗ TensorProduct.mk R _ _ (letterVec Y e a l) =
        ofWords Y e b fun l' => quantumForm (fun _ _ => q) (l ++ l') :=
      letterVec_ext Y e b fun l' h' => (joinVolume_letterVec h h').trans (ofWords_letterVec Y e b (fun l' => quantumForm (fun _ _ => q) (l ++ l')) _ h').symm
    have h2 : AntiLinear Y q r (joinVolume e q ∘ₗ TensorProduct.mk R _ _ (letterVec Y e a l)) :=
      h1 ▸ antiLinear_ofWords hβ b (ExchangeRule.crossing
        { equal := fun u v i => by rw [← List.append_assoc]; exact hQ.equal _ v i
          swap := fun u v i j hij => by rw [← List.append_assoc, ← List.append_assoc]; exact hQ.swap _ v hij })
    exact LinearMap.congr_fun (h2.factor hβ hq) y
  have hr : ∀ l' : List (Fin (b + a)), l'.length = b → ∀ x : (copies Y a).carrier,
      joinVolume e q (wedgeSection Y e a (wedgeProj Y e q a x) ⊗ₜ[R] letterVec Y e b l') =
        joinVolume e q (x ⊗ₜ[R] letterVec Y e b l') := fun l' h' x => by
    have h1 : joinVolume e q ∘ₗ (TensorProduct.mk R _ _).flip (letterVec Y e b l') =
        ofWords Y e a fun l => quantumForm (fun _ _ => q) (l ++ l') :=
      letterVec_ext Y e a fun l h => (joinVolume_letterVec h h').trans (ofWords_letterVec Y e a (fun l => quantumForm (fun _ _ => q) (l ++ l')) _ h).symm
    have h2 : AntiLinear Y q r (joinVolume e q ∘ₗ (TensorProduct.mk R _ _).flip (letterVec Y e b l')) :=
      h1 ▸ antiLinear_ofWords hβ a (ExchangeRule.crossing
        { equal := fun u v i => by rw [List.append_assoc]; exact hQ.equal u _ i
          swap := fun u v i j hij => by rw [List.append_assoc, List.append_assoc]; exact hQ.swap u _ hij })
    exact LinearMap.congr_fun (h2.factor hβ hq) x
  have hl' : ∀ (x : (copies Y a).carrier) (y : (copies Y b).carrier),
      joinVolume e q (x ⊗ₜ[R] (wedgeSection Y e b (wedgeProj Y e q b y))) = joinVolume e q (x ⊗ₜ[R] y) := fun x y => by
    have := letterVec_ext Y e a (f := joinVolume e q ∘ₗ (TensorProduct.mk R _ _).flip (wedgeSection Y e b (wedgeProj Y e q b y)))
      (g := joinVolume e q ∘ₗ (TensorProduct.mk R _ _).flip y) fun l h => hl l h y
    exact LinearMap.congr_fun this x
  have hr' : ∀ (x : (copies Y a).carrier) (y : (copies Y b).carrier),
      joinVolume e q (wedgeSection Y e a (wedgeProj Y e q a x) ⊗ₜ[R] y) = joinVolume e q (x ⊗ₜ[R] y) := fun x y => by
    have := letterVec_ext Y e b (f := joinVolume e q ∘ₗ TensorProduct.mk R _ _ (wedgeSection Y e a (wedgeProj Y e q a x)))
      (g := joinVolume e q ∘ₗ TensorProduct.mk R _ _ x) fun l h => hr l h x
    exact LinearMap.congr_fun this y
  exact TensorProduct.ext' fun x y => (hl' _ y).trans (hr' x y)

variable (hv : (𝟙_ (Comod (ofBialgebra R H))).coaction.ρ ∘ₗ volume e q =
  TensorProduct.map (volume e q) .id ∘ₗ (copies Y (b + a)).coaction.ρ)

omit [BraidedCategory (Comod (ofBialgebra R H))] in
/-- A linear map out of a quotient of comodules is a map of comodules if it is one on the whole. -/
theorem covariant_of_surjective {A B Z : Comod (ofBialgebra R H)} (p : A ⟶ B) (hp : Function.Surjective p.lin) (f : A ⟶ Z)
    (g : B.carrier →ₗ[R] Z.carrier) (h : g ∘ₗ p.lin = f.lin) :
    Z.coaction.ρ ∘ₗ g = TensorProduct.map g .id ∘ₗ B.coaction.ρ := by
  refine LinearMap.ext fun x => ?_
  obtain ⟨x, rfl⟩ := hp x
  have h1 := LinearMap.congr_fun (hom_comm f) x
  have h2 := LinearMap.congr_fun (hom_comm p) x
  rw [← h] at h1
  refine h1.trans (Eq.trans ?_ (congrArg (TensorProduct.map g .id) h2).symm)
  exact ((map_map_apply _ _ _ _ _).trans (by rw [LinearMap.id_comp]; rfl)).symm

/-- **The pairing of complementary exterior powers**, as a map of comodules. -/
noncomputable def wedgePairing : wedge hβ hq a ⊗ wedge hβ hq b ⟶ 𝟙_ (Comod (ofBialgebra R H)) :=
  homMk (joinVolume e q ∘ₗ TensorProduct.map (wedgeSection Y e a) (wedgeSection Y e b))
    (covariant_of_surjective (wedgeMap hβ hq a ⊗ₘ wedgeMap hβ hq b)
      (TensorProduct.map_surjective (g := wedgeProj Y e q a) (g' := wedgeProj Y e q b) (fun x => ⟨_, LinearMap.congr_fun (wedgeProj_section a) x⟩)
        fun x => ⟨_, LinearMap.congr_fun (wedgeProj_section b) x⟩)
      (join Y b a ≫ volumeMap hv) _ (by
        refine Eq.trans ?_ (joinVolume_factor hβ hq)
        exact TensorProduct.ext' fun _ _ => rfl))

/-- On an element and a set of letters, only the coordinate at the complement counts. -/
theorem wedgePairing_single (x : Letters (b + a) a → R) (J : Letters (b + a) b) :
    (wedgePairing hβ hq hv).lin (x ⊗ₜ[R] (Pi.single J 1 : Letters (b + a) b → R)) =
      x (complLetters (Nat.add_comm a b) J) *
        quantumForm (fun _ _ => q) (increasing (complLetters (Nat.add_comm a b) J).1 ++ increasing J.1) := by
  have h1 : wedgeSection Y e b (Pi.single J 1) = letterVec Y e b (increasing J.1) := by
    simp only [wedgeSection, LinearMap.sum_apply, LinearMap.smulRight_apply, LinearMap.proj_apply]
    rw [Finset.sum_eq_single J (fun I _ hI => by rw [Pi.single_eq_of_ne hI, zero_smul])
      fun h => absurd (Finset.mem_univ J) h, Pi.single_eq_same, one_smul]
  change joinVolume e q (wedgeSection Y e a x ⊗ₜ[R] wedgeSection Y e b (Pi.single J 1)) = _
  rw [h1, wedgeSection, LinearMap.sum_apply, TensorProduct.sum_tmul, map_sum,
    Finset.sum_eq_single (complLetters (Nat.add_comm a b) J)]
  · rw [LinearMap.smulRight_apply, LinearMap.proj_apply, ← TensorProduct.smul_tmul', map_smul, smul_eq_mul,
      joinVolume_letterVec ((increasing_length _).trans (complLetters _ J).2) ((increasing_length _).trans J.2)]
  · intro I _ hI
    rw [LinearMap.smulRight_apply, LinearMap.proj_apply, ← TensorProduct.smul_tmul', map_smul, smul_eq_mul,
      joinVolume_letterVec ((increasing_length _).trans I.2) ((increasing_length _).trans J.2),
      quantumForm_of_ne q _ J I hI, mul_zero]
  · exact fun h => absurd (Finset.mem_univ _) h

theorem compl_compl' (I : Letters (b + a) a) :
    complLetters (Nat.add_comm a b) (complLetters rfl I) = I := Subtype.ext (_root_.compl_compl I.1)

/-- **The exterior powers of complementary degrees are dual to each other.** -/
@[reducible] noncomputable def wedgeExactPairing {D : Comod (ofBialgebra R H)} [ExactPairing (wedge hβ hq b) D] :
    ExactPairing (wedge hβ hq b) (wedge hβ hq a) :=
  exactPairingOfPerfect (D := D) (wedgePairing hβ hq hv)
    (fun x hx => funext fun I => by
      have h := (wedgePairing_single hβ hq hv x (complLetters rfl I)).symm.trans (hx _)
      have h' := (quantumForm_compl q (Nat.add_comm a b) (complLetters rfl I)).mul_left_eq_zero.1 h
      rwa [compl_compl'] at h')
    (fun φ => by
      choose u hu using fun J : Letters (b + a) b => quantumForm_compl q (Nat.add_comm a b) J
      refine ⟨fun I => φ (Pi.single (complLetters rfl I) 1) * ((u (complLetters rfl I))⁻¹ : Rˣ), fun x => ?_⟩
      refine LinearMap.congr_fun (f := (wedgePairing hβ hq hv).lin ∘ₗ TensorProduct.mk R _ _ _) (g := φ) ?_ x
      refine (Pi.basisFun R (Letters (b + a) b)).ext fun J => ?_
      rw [Pi.basisFun_apply]
      refine (wedgePairing_single hβ hq hv _ J).trans ?_
      have hJ : complLetters rfl (complLetters (Nat.add_comm a b) J) = J := Subtype.ext (_root_.compl_compl J.1)
      rw [hJ, ← hu J, mul_assoc, Units.inv_mul, _root_.mul_one]; rfl)

/-- The same, for any number of letters. -/
@[reducible] noncomputable def wedgeExactPairingOf {n : ℕ} (h : b + a = n) {e : Module.Basis (Fin n) R Y.carrier}
    (hβ : QuantumLetters Y e q r)
    (hv : (𝟙_ (Comod (ofBialgebra R H))).coaction.ρ ∘ₗ volume e q =
      TensorProduct.map (volume e q) .id ∘ₗ (copies Y n).coaction.ρ)
    {D : Comod (ofBialgebra R H)} [ExactPairing (wedge hβ hq b) D] : ExactPairing (wedge hβ hq b) (wedge hβ hq a) := by
  subst h
  exact wedgeExactPairing (D := D) hβ hq hv

end Pairing

end DualQuasiBialgebra.Comod
