import MathlibExt.LineInjectivity

/-!
# Two lines in a module of rank at least four

Let `R` be a commutative ring with many units, `k` a `ℚ`-algebra, and `E` a free `R`-module of rank `N ≥ 4`. Let
`C_n` be the alternating chains on `n` lines in general position in `E`, and `Z_n` the cycles.

* `LineInjectivity.leviClass_three_injective`: the boundary `H_2(GL(E); C_3) → H_2(GL(E); C_2)` is injective.
* `LineInjectivity.incl_two_injective`: `H_2(GL(E); Z_2) → H_2(GL(E); C_2)` is injective.
* `LineInjectivity.exists_of_two`: a class in `H_3(GL(E); Z_1)` is the boundary of a class in `H_3(GL(E); C_2)`.
-/

open CategoryTheory AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration LineStabilizer
  LineHomology LineFaces LineDetection LineGenerators AbelianHomology TensorProduct
open scoped Pointwise

universe u

namespace LineInjectivity

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

section Relations

variable (R : Type u) [CommRing R]

/-- The torus in `(Rˣ)³ × GL(R ⊕ Rᵐ)`. -/
abbrev T₃ := (Fin 3 → Rˣ) × Rˣ

variable {R}

/-- The scalar in the place `i`. -/
def unitAt (i : Fin 3) (a : Rˣ) : T₃ R := (Pi.mulSingle i a, 1)

/-- The last scalar. -/
def unitLast (a : Rˣ) : T₃ R := (1, a)

theorem eq_mul_three (x : T₃ R) :
    x = unitAt 0 (x.1 0) * unitAt 1 (x.1 1) * unitAt 2 (x.1 2) * unitLast x.2 := by
  refine Prod.ext (funext fun i => ?_) ?_
  · fin_cases i <;> simp [unitAt, unitLast]
  · simp [unitAt, unitLast]

/-- Two scalars as the first two of three. -/
def pad : (Fin 2 → Rˣ) →* (Fin 3 → Rˣ) where
  toFun x := ![x 0, x 1, 1]
  map_one' := funext fun j => by fin_cases j <;> rfl
  map_mul' x y := funext fun j => by
    fin_cases j
    · rfl
    · rfl
    · exact (one_mul _).symm

/-- The entry `i` and the last one are omitted. -/
def omitAt (i : Fin 3) : T₃ R →* T₃ R where
  toFun x := (pad (x.1 ∘ i.succAbove), 1)
  map_one' := Prod.ext (map_one pad) rfl
  map_mul' x y := Prod.ext (map_mul pad (x.1 ∘ i.succAbove) (y.1 ∘ i.succAbove)) (one_mul _).symm

/-- A map on pairs that satisfies the relations of three lines is the alternating sum of its faces. -/
theorem eq_sum_of_relations {M : Type*} [AddCommGroup M] (P : Additive (T₃ R) →+ Additive (T₃ R) →+ M)
    (hz : ∀ (x y : T₃ R) (i j : Fin 3), i ≠ j → x.1 i = x.1 j → y.1 i = y.1 j → P (.ofMul x) (.ofMul y) = 0)
    (hs : ∀ (x y : T₃ R) (i j : Fin 3), i ≠ j →
      P (.ofMul (x.1 ∘ Equiv.swap i j, x.2)) (.ofMul (y.1 ∘ Equiv.swap i j, y.2)) = -P (.ofMul x) (.ofMul y))
    (x y : T₃ R) : P (.ofMul x) (.ofMul y) = P (.ofMul (omitAt 0 x)) (.ofMul (omitAt 0 y)) -
      P (.ofMul (omitAt 1 x)) (.ofMul (omitAt 1 y)) + P (.ofMul (omitAt 2 x)) (.ofMul (omitAt 2 y)) := by
  have hu (i j l : Fin 3) (a : Rˣ) :
      ((unitAt i a).1 ∘ Equiv.swap j l, (unitAt i a).2) = unitAt (Equiv.swap j l i) a :=
    Prod.ext (funext fun t => by fin_cases i <;> fin_cases j <;> fin_cases l <;> fin_cases t <;> rfl) rfl
  have hsw (i j l t : Fin 3) (hlt : l ≠ t) (a b : Rˣ) :
      P (.ofMul (unitAt (Equiv.swap l t i) a)) (.ofMul (unitAt (Equiv.swap l t j) b)) =
        -P (.ofMul (unitAt i a)) (.ofMul (unitAt j b)) := by
    rw [← hu i l t a, ← hu j l t b, hs _ _ l t hlt]
  have h₁₀ (a b : Rˣ) := hsw 0 1 0 1 (by decide) a b
  have h₀₂ (a b : Rˣ) := hsw 0 1 1 2 (by decide) a b
  have h₁₂ (a b : Rˣ) := hsw 1 0 0 2 (by decide) a b
  have h₂₀ (a b : Rˣ) := hsw 0 2 0 2 (by decide) a b
  have h₂₁ (a b : Rˣ) := hsw 1 2 1 2 (by decide) a b
  have hd (i : Fin 3) (a b : Rˣ) : P (.ofMul (unitAt i a)) (.ofMul (unitAt i b)) = 0 := by
    fin_cases i
    · exact hz _ _ 1 2 (by decide) rfl rfl
    · exact hz _ _ 0 2 (by decide) rfl rfl
    · exact hz _ _ 0 1 (by decide) rfl rfl
  have hl (i : Fin 3) (a b : Rˣ) : P (.ofMul (unitAt i a)) (.ofMul (unitLast b)) = 0 := by
    fin_cases i
    · exact hz _ _ 1 2 (by decide) rfl rfl
    · exact hz _ _ 0 2 (by decide) rfl rfl
    · exact hz _ _ 0 1 (by decide) rfl rfl
  have hl' (i : Fin 3) (a b : Rˣ) : P (.ofMul (unitLast a)) (.ofMul (unitAt i b)) = 0 := by
    fin_cases i
    · exact hz _ _ 1 2 (by decide) rfl rfl
    · exact hz _ _ 0 2 (by decide) rfl rfl
    · exact hz _ _ 0 1 (by decide) rfl rfl
  have hll (a b : Rˣ) : P (.ofMul (unitLast a)) (.ofMul (unitLast b)) = 0 := hz _ _ 0 1 (by decide) rfl rfl
  have key (x y : T₃ R) : P (.ofMul x) (.ofMul y) = P (.ofMul (unitAt 0 (x.1 0))) (.ofMul (unitAt 1 (y.1 1))) -
      P (.ofMul (unitAt 0 (x.1 1))) (.ofMul (unitAt 1 (y.1 0))) -
      P (.ofMul (unitAt 0 (x.1 0))) (.ofMul (unitAt 1 (y.1 2))) +
      P (.ofMul (unitAt 0 (x.1 2))) (.ofMul (unitAt 1 (y.1 0))) +
      P (.ofMul (unitAt 0 (x.1 1))) (.ofMul (unitAt 1 (y.1 2))) -
      P (.ofMul (unitAt 0 (x.1 2))) (.ofMul (unitAt 1 (y.1 1))) := by
    conv_lhs => rw [eq_mul_three x, eq_mul_three y]
    simp only [ofMul_mul, map_add, AddMonoidHom.add_apply, hd, hl, hl', hll]
    have e₁₀ (a b : Rˣ) : P (.ofMul (unitAt 1 a)) (.ofMul (unitAt 0 b)) = -P (.ofMul (unitAt 0 a)) (.ofMul (unitAt 1 b)) :=
      h₁₀ a b
    have e₀₂ (a b : Rˣ) : P (.ofMul (unitAt 0 a)) (.ofMul (unitAt 2 b)) = -P (.ofMul (unitAt 0 a)) (.ofMul (unitAt 1 b)) :=
      h₀₂ a b
    have e₁₂ (a b : Rˣ) : P (.ofMul (unitAt 1 a)) (.ofMul (unitAt 2 b)) = P (.ofMul (unitAt 0 a)) (.ofMul (unitAt 1 b)) :=
      (h₁₂ a b).trans (by rw [e₁₀, neg_neg])
    have e₂₀ (a b : Rˣ) : P (.ofMul (unitAt 2 a)) (.ofMul (unitAt 0 b)) = P (.ofMul (unitAt 0 a)) (.ofMul (unitAt 1 b)) :=
      (h₂₀ a b).trans (by rw [e₀₂, neg_neg])
    have e₂₁ (a b : Rˣ) : P (.ofMul (unitAt 2 a)) (.ofMul (unitAt 1 b)) = -P (.ofMul (unitAt 0 a)) (.ofMul (unitAt 1 b)) :=
      (h₂₁ a b).trans (by rw [e₁₂])
    simp only [e₁₀, e₀₂, e₁₂, e₂₀, e₂₁]
    abel
  have h1 : unitAt (R := R) 0 1 = 1 := Prod.ext (Pi.mulSingle_one _) rfl
  have h1' : unitAt (R := R) 1 1 = 1 := Prod.ext (Pi.mulSingle_one _) rfl
  have o (i : Fin 3) (x : T₃ R) : (omitAt i x).1 0 = x.1 (i.succAbove 0) ∧ (omitAt i x).1 1 = x.1 (i.succAbove 1) ∧
      (omitAt i x).1 2 = 1 := ⟨rfl, rfl, rfl⟩
  rw [key x y, key (omitAt 0 x), key (omitAt 1 x), key (omitAt 2 x)]
  simp only [(o _ _).1, (o _ _).2.1, (o _ _).2.2, h1, h1', ofMul_one, map_zero, AddMonoidHom.zero_apply]
  change _ = P (.ofMul (unitAt 0 (x.1 1))) (.ofMul (unitAt 1 (y.1 2))) - P (.ofMul (unitAt 0 (x.1 2))) (.ofMul (unitAt 1 (y.1 1))) - 0 + 0 + 0 - 0 -
    (P (.ofMul (unitAt 0 (x.1 0))) (.ofMul (unitAt 1 (y.1 2))) - P (.ofMul (unitAt 0 (x.1 2))) (.ofMul (unitAt 1 (y.1 0))) - 0 + 0 + 0 - 0) +
    (P (.ofMul (unitAt 0 (x.1 0))) (.ofMul (unitAt 1 (y.1 1))) - P (.ofMul (unitAt 0 (x.1 1))) (.ofMul (unitAt 1 (y.1 0))) - 0 + 0 + 0 - 0)
  abel

end Relations

variable {R E : Type u} [CommRing R] [AddCommGroup E] [Module R E] {m : ℕ} (k : Type u) [CommRing k] [Algebra ℚ k]

section Three

/-- The block diagonal automorphisms given by four scalars. -/
abbrev inc₃ : T₃ R →* (Fin 3 → Rˣ) × GL R (R × (Fin m → R)) := (MonoidHom.id _).prodMap (first R m)

/-- Two scalars as the first two of three. -/
def extend : (Fin 2 → Rˣ) × GL R (R × (R × (Fin m → R))) →* (Fin 3 → Rˣ) × GL R (R × (Fin m → R)) :=
  (MonoidHom.inl _ _).comp (pad.comp (MonoidHom.fst _ _))

theorem extend_drop_inc (i : Fin 3) :
    ((extend (m := m)).comp (drop R (R × (Fin m → R)) i)).comp inc₃ = inc₃.comp (omitAt i) :=
  MonoidHom.ext fun _ => Prod.ext rfl (map_one (first R m)).symm

variable [DecidableEq (GL R E)] (θ₃ : ((Fin 3 → R) × (R × (Fin m → R))) ≃ₗ[R] E) {N : ℕ}
  (h₃ : frame θ₃ ∈ (lines R E N).S 3)

/-- The class of three lines given by two scalars. -/
def extendClass : groupHomology (Rep.trivial k ((Fin 2 → Rˣ) × GL R (R × (R × (Fin m → R)))) k) 2 →ₗ[k]
    groupHomology ((lines R E N).C k 3) 2 := leviClass θ₃ k h₃ 2 ∘ₗ homologyMap k extend 2

/-- **A class of three lines is given by its faces.** -/
theorem leviClass_eq_sum [ManyUnits R] [DecidableEq R] (z) : leviClass θ₃ k h₃ 2 z =
    ∑ i : Fin 3, (-1 : k) ^ (i : ℕ) • extendClass k θ₃ h₃ (homologyMap k (drop R (R × (Fin m → R)) i) 2 z) := by
  have h2 : IsUnit (2 : k) := PlaneLines.isUnit_two
  let F (i : Fin 3) := extendClass k θ₃ h₃ ∘ₗ homologyMap k (drop R (R × (Fin m → R)) i) 2
  have hsum : ∑ i : Fin 3, (-1 : k) ^ (i : ℕ) • F i = F 0 - F 1 + F 2 := by
    rw [Fin.sum_univ_three]
    change (-1 : k) ^ 0 • F 0 + (-1 : k) ^ 1 • F 1 + (-1 : k) ^ 2 • F 2 = _
    rw [pow_zero, pow_one, neg_one_sq, one_smul, one_smul, neg_smul, one_smul, sub_eq_add_neg]
  suffices h : z ∈ LinearMap.ker (leviClass θ₃ k h₃ 2 - (F 0 - F 1 + F 2)) by
    refine (sub_eq_zero.1 h).trans ?_
    rw [← hsum, LinearMap.sum_apply]
    rfl
  refine mem_of_gen (first R m) (first_surjective k) _ (fun a b => ?_) (fun y => ?_) z
  · let L : groupHomology (Rep.trivial k (T₃ R) k) 2 →ₗ[k] groupHomology ((lines R E N).C k 3) 2 :=
      leviClass θ₃ k h₃ 2 ∘ₗ homologyMap k inc₃ 2
    let P : Additive (T₃ R) →+ Additive (T₃ R) →+ groupHomology ((lines R E N).C k 3) 2 :=
      (AddMonoidHom.compHom L.toAddMonoidHom).comp (pair k)
    have hP (a b : T₃ R) : P (.ofMul a) (.ofMul b) =
        leviClass θ₃ k h₃ 2 (homologyMap k inc₃ 2 (pair k (.ofMul a) (.ofMul b))) := rfl
    have hF (i : Fin 3) : F i (homologyMap k inc₃ 2 (pair k (.ofMul a) (.ofMul b))) =
        P (.ofMul (omitAt i a)) (.ofMul (omitAt i b)) := by
      change leviClass θ₃ k h₃ 2 (homologyMap k extend 2 (homologyMap k (drop R (R × (Fin m → R)) i) 2 _)) = _
      rw [← homologyMap_comp, ← homologyMap_comp, extend_drop_inc, homologyMap_comp, homologyMap_pair, hP]
    refine LinearMap.mem_ker.2 (sub_eq_zero.2 ?_)
    change P (.ofMul a) (.ofMul b) = F 0 _ - F 1 _ + F 2 _
    rw [hF, hF, hF]
    refine eq_sum_of_relations P (fun x y i j hij hx hy => ?_) (fun x y i j hij => ?_) a b
    · let H : Subgroup (T₃ R) :=
        { carrier := {x | x.1 i = x.1 j}
          one_mem' := rfl
          mul_mem' := fun ha hb => congrArg₂ (· * ·) ha hb
          inv_mem' := fun ha => congrArg Inv.inv ha }
      have e := homologyMap_pair k H.subtype ⟨x, hx⟩ ⟨y, hy⟩
      rw [hP]
      refine (congrArg (fun w => leviClass θ₃ k h₃ 2 (homologyMap k inc₃ 2 w)) e.symm).trans ?_
      rw [← homologyMap_comp]
      exact leviClass_eq_zero θ₃ k h₃ 2 h2 hij _ (fun s => s.2) _
    · let s : T₃ R →* T₃ R :=
        { toFun := fun x => (x.1 ∘ Equiv.swap i j, x.2), map_one' := rfl, map_mul' := fun _ _ => rfl }
      have h := leviClass_perm θ₃ k h₃ 2 (Equiv.swap i j) (inc₃ (m := m)) ((inc₃ (m := m)).comp s) (fun _ => rfl)
        (pair k (.ofMul x) (.ofMul y))
      rw [Equiv.Perm.sign_swap hij, Units.neg_smul, one_smul, homologyMap_comp, homologyMap_pair] at h
      exact h
  · have h01 : (0 : Fin 3) ≠ 1 := by decide
    have hF (i : Fin 3) : F i (homologyMap k (MonoidHom.inr _ _) 2 y) = 0 := by
      change leviClass θ₃ k h₃ 2 (homologyMap k extend 2 (homologyMap k (drop R (R × (Fin m → R)) i) 2 _)) = _
      rw [← homologyMap_comp, ← homologyMap_comp]
      exact leviClass_eq_zero θ₃ k h₃ 2 h2 h01 _ (fun _ => rfl) y
    refine LinearMap.mem_ker.2 (sub_eq_zero.2 ?_)
    rw [leviClass_eq_zero θ₃ k h₃ 2 h2 h01 _ (fun _ => rfl)]
    change 0 = F 0 _ - F 1 _ + F 2 _
    rw [hF, hF, hF, sub_zero, add_zero]

omit [Algebra ℚ k] in
theorem extendClass_perm (σ : Equiv.Perm (Fin 2)) (y) :
    extendClass k θ₃ h₃ (homologyMap k (permHom R (R × (R × (Fin m → R))) σ) 2 y) =
      Equiv.Perm.sign σ • extendClass k θ₃ h₃ y := by
  have h : ∀ σ : Equiv.Perm (Fin 2), σ = 1 ∨ σ = Equiv.swap 0 1 := by decide
  rcases h σ with rfl | rfl
  · rw [Equiv.Perm.sign_one, one_smul]
    refine congrArg (extendClass k θ₃ h₃) ?_
    exact homologyMap_id' k 2 y
  · have e := leviClass_perm θ₃ k h₃ 2 (Equiv.swap 0 1) (extend (m := m))
      ((extend (m := m)).comp (permHom R (R × (R × (Fin m → R))) (Equiv.swap 0 1)))
      (fun s => Prod.ext (funext fun i => by fin_cases i <;> rfl) rfl) y
    rw [Equiv.Perm.sign_swap (by decide), homologyMap_comp] at e
    rw [Equiv.Perm.sign_swap (by decide)]
    exact e

include h₃ in
/-- **The boundary of a class of three lines is not zero**, unless the class is zero. -/
theorem leviClass_three_injective [ManyUnits R] [DecidableEq R] (hN : 3 ≤ N) {z}
    (hz : hmap ((lines R E N).toZ k 2 ≫ (lines R E N).incl k 2) 2 (leviClass θ₃ k h₃ 2 z) = 0) :
    leviClass θ₃ k h₃ 2 z = 0 := by
  let θ₂ := (insertEquiv R (R × (Fin m → R)) (n := 2) 2).trans θ₃
  have h₂ : frame θ₂ ∈ (lines R E N).S 2 := by
    rw [frame_insert]; exact (lines R E N).face_mem _ h₃
  let D := ∑ i : Fin 3, (-1 : k) ^ (i : ℕ) • homologyMap k (drop R (R × (Fin m → R)) i) 2 z
  have hD : leviClass θ₂ k h₂ 2 D = 0 := by
    refine Eq.trans ?_ hz
    rw [bd_leviClass k 2 θ₃ θ₂ h₃ h₂, map_sum]
    exact Finset.sum_congr rfl fun i _ => map_smul _ _ _
  have h₁ := congrArg (fun y => extendClass k θ₃ h₃ (detect θ₂ k h₂ 2 (by omega) y)) hD
  beta_reduce at h₁
  rw [detect_leviClass, map_sum, map_zero, map_zero] at h₁
  have h₄ : (2 : k) • extendClass k θ₃ h₃ D = 0 := by
    rw [← h₁, Finset.sum_congr rfl fun σ _ => (LinearMap.map_smul_of_tower (extendClass k θ₃ h₃) (Equiv.Perm.sign σ) _).trans
      ((congrArg _ (extendClass_perm k θ₃ h₃ σ D)).trans ((smul_smul _ _ _).trans
        ((congrArg (· • _) (Int.units_mul_self _)).trans (one_smul _ _)))), Finset.sum_const, Finset.card_univ,
      Fintype.card_perm, Fintype.card_fin, two_smul, Nat.factorial_two, two_nsmul]
  have h₅ : leviClass θ₃ k h₃ 2 z = extendClass k θ₃ h₃ D := by
    rw [leviClass_eq_sum k θ₃ h₃ z, map_sum]
    exact Finset.sum_congr rfl fun i _ => (map_smul _ _ _).symm
  obtain ⟨c, hc⟩ := (PlaneLines.isUnit_two (k := k)).exists_left_inv
  rw [h₅, ← one_smul k (extendClass k θ₃ h₃ D), ← hc, mul_smul, h₄, smul_zero]

end Three

section Rank

variable [ManyUnits R] [DecidableEq R] [DecidableEq (GL R E)] (θ : ((Fin 4 → R) × (Fin m → R)) ≃ₗ[R] E)

include θ in
/-- `H_0(GL(E); Z_4) = 0`. -/
theorem zero_four (w : groupHomology ((lines R E (4 + m)).Z k 4) 0) : w = 0 := by
  have hg : (lines R E (4 + m)).GeneralPosition := generalPosition (by omega)
  obtain ⟨c, rfl⟩ := toZ_surjective_zero hg w
  suffices hc : c = 0 by rw [hc, map_zero]
  have h2 : IsUnit (2 : k) := PlaneLines.isUnit_two
  match m with
  | 0 =>
    obtain ⟨v, hv⟩ := hg 4 {frame θ} (Set.finite_singleton _) (by
      rintro _ rfl; exact LineGenerators.frame_mem θ (Pi.basisFun R (Fin 0)) rfl)
    exact eq_zero_succ k h2 (isUnit_factorial k 5) (by norm_num) (hv _ rfl) 0 c
  | m + 1 =>
    let θ₅ : ((Fin 5 → R) × (Fin m → R)) ≃ₗ[R] E :=
      ((split R (show 5 + m = 4 + (m + 1) by omega)).trans (split R rfl).symm).trans θ
    let _ := decidableEqGL (Pi.basisFun R (Fin m))
    let _ := decidableEqHom (M' := Fin 5 → R) (Pi.basisFun R (Fin m))
    exact eq_zero_of_lt (θ := θ₅) k h2 (isUnit_factorial k 5) (by omega)
      (LineGenerators.frame_mem θ₅ (Pi.basisFun R (Fin m)) (by omega)) (by omega) c

include θ in
/-- `H_1(GL(E); Z_3) = 0`. -/
theorem one_three (w : groupHomology ((lines R E (4 + m)).Z k 3) 1) : w = 0 := by
  have hg : (lines R E (4 + m)).GeneralPosition := generalPosition (by omega)
  obtain ⟨c, rfl⟩ := exists_of_con_eq_zero hg (zero_four k θ (con k hg 3 0 w))
  let _ := decidableEqGL (Pi.basisFun R (Fin m))
  let _ := decidableEqHom (M' := Fin 4 → R) (Pi.basisFun R (Fin m))
  rw [eq_zero_of_lt (θ := θ) k PlaneLines.isUnit_two (isUnit_factorial k 4) (by omega)
      (LineGenerators.frame_mem θ (Pi.basisFun R (Fin m)) rfl) (by omega) c, map_zero]

include θ in
/-- **`H_2(GL(E); Z_2) → H_2(GL(E); C_2)` is injective.** -/
theorem incl_two_injective {w : groupHomology ((lines R E (4 + m)).Z k 2) 2}
    (hw : hmap ((lines R E (4 + m)).incl k 2) 2 w = 0) : w = 0 := by
  have hg : (lines R E (4 + m)).GeneralPosition := generalPosition (by omega)
  obtain ⟨c, rfl⟩ := exists_of_con_eq_zero hg (one_three k θ (con k hg 2 1 w))
  let θ₃ : ((Fin 3 → R) × (R × (Fin m → R))) ≃ₗ[R] E := (insertEquiv R (Fin m → R) 3).trans θ
  have h₃ : frame θ₃ ∈ (lines R E (4 + m)).S 3 := LineGenerators.frame_mem θ₃ (basisProd R m) (by omega)
  let _ := decidableEqGL (basisProd R m)
  let _ := decidableEqHom (M' := Fin 3 → R) (basisProd R m)
  obtain ⟨z, rfl⟩ := leviClass_surjective θ₃ k h₃ 2 (isUnit_factorial k 3) (by omega) c
  rw [← hmap_comp] at hw
  rw [leviClass_three_injective k θ₃ h₃ (by omega) hw, map_zero]

include θ in
/-- **A class in `H_3(GL(E); Z_1)` is the boundary of a class of two lines.** -/
theorem exists_of_two (y : groupHomology ((lines R E (4 + m)).Z k 1) 3) :
    ∃ c, hmap ((lines R E (4 + m)).toZ k 1) 3 c = y := by
  have hg : (lines R E (4 + m)).GeneralPosition := generalPosition (by omega)
  exact exists_of_con_eq_zero hg (incl_two_injective k θ (incl_con k hg 1 2 y))

end Rank

end

end LineInjectivity
