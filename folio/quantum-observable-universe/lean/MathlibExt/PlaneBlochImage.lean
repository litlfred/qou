import MathlibExt.AbelianSecondHomology
import MathlibExt.PlaneBloch
import MathlibExt.PlaneTorus
import MathlibExt.UniversalUnit

/-!
# The image of the Bloch map

Let `R` be a commutative ring with many units and `k` a `ℚ`-algebra. The threefold connecting map for the
alternating chains on lines in `R²` is a map `H_3(GL₂(R); k) → H_0(GL₂(R); Z_3) ≅ k ⊗ P(R)`.

* `PlaneBlochImage.exists_lift_std`: the class of four lines with cross-ratio `u` is the image of a class in
  `H_2(GL₂(R); Z_1)`, whose image in `H_2(GL₂(R); C_1)` is, modulo boundaries, `c₁ f₁(u, 1 - u) + c₂ f₂(u, 1 - u)`
  for alternating biadditive maps `f₁`, `f₂` on `Rˣ` and constants `c₁`, `c₂` that do not depend on `u`.
* `PlaneBlochImage.exists_of_dehnSuslin_eq_zero`: an element of `k ⊗ P(R)` is in the image of `H_3(GL₂(R); k)` if
  its image under `[u] ↦ u ∧ (1 - u)` is zero.

The constants come from the universal case `R = ℤ[x, 1/x, 1/(1 - x)]`.
-/

open CategoryTheory TensorProduct AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration
  LineBaseChange PlaneBloch PlaneCrossRatio PlaneTorus AbelianHomology MathlibExt.PlaneConfiguration
  MathlibExt.BlochSuslinAndGoncharovB3
open scoped Pointwise

universe u

namespace PlaneBlochImage

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

section Decidable

variable {R : Type u} [CommRing R] [DecidableEq R]

instance decidableEqGL (N : ℕ) : DecidableEq (GL R (Fin N → R)) := fun g h =>
  decidable_of_iff (∀ i, g.1 (Pi.single i 1) = h.1 (Pi.single i 1)) ⟨fun H => Units.ext ((Pi.basisFun R (Fin N)).ext
    fun i => by rw [Pi.basisFun_apply]; exact H i), fun H i => by rw [H]⟩

instance decidableEqHom (N : ℕ) : DecidableEq (R →ₗ[R] (Fin N → R)) := fun f g =>
  decidable_of_iff (f 1 = g 1) ⟨fun H => LinearMap.ext_ring H, fun H => by rw [H]⟩

instance decidableEqGLOne : DecidableEq (GL R R) := fun f g =>
  decidable_of_iff (f.1 1 = g.1 1) ⟨fun H => Units.ext (LinearMap.ext_ring H), fun H => by rw [H]⟩

end Decidable

section Forms

variable {R : Type u} [CommRing R] [DecidableEq R] (k : Type u) [CommRing k] [Algebra ℚ k]

variable (R) in
/-- The boundaries of classes of two lines. -/
abbrev bounds : Submodule k (groupHomology ((lines R (Fin 2 → R) 2).C k 1) 2) :=
  LinearMap.range (hmap ((lines R (Fin 2 → R) 2).toZ k 1 ≫ (lines R (Fin 2 → R) 2).incl k 1) 2)

variable (R) in
/-- The class of a line modulo boundaries. -/
def cl : groupHomology (Rep.trivial k (Rˣ × Rˣ) k) 2 →ₗ[k]
    groupHomology ((lines R (Fin 2 → R) 2).C k 1) 2 ⧸ bounds R k := (bounds R k).mkQ ∘ₗ torusClass k 2

omit [Algebra ℚ k] in
theorem cl_swap (z) : cl R k (homologyMap k (MulEquiv.prodComm (M := Rˣ) (N := Rˣ)).toMonoidHom 2 z) = cl R k z :=
  (Submodule.Quotient.eq _).2 ⟨_, (torusClass_swap k 2 z).symm⟩

/-- The biadditive map given by two homomorphisms to the diagonal matrices. -/
def form (g h : Rˣ →* Rˣ × Rˣ) : Additive Rˣ →+ Additive Rˣ →+
    groupHomology ((lines R (Fin 2 → R) 2).C k 1) 2 ⧸ bounds R k :=
  AddMonoidHom.mk' (fun a => ((cl R k).toAddMonoidHom.comp (pair k (g.toAdditive a))).comp h.toAdditive) fun a b =>
    AddMonoidHom.ext fun c => by
      change cl R k (pair k (g.toAdditive (a + b)) _) = _
      rw [map_add, map_add, AddMonoidHom.add_apply, map_add]
      rfl

omit [DecidableEq R] [Algebra ℚ k] in
theorem form_apply (g h : Rˣ →* Rˣ × Rˣ) (a b : Rˣ) :
    form k g h (.ofMul a) (.ofMul b) = cl R k (pair k (.ofMul (g a)) (.ofMul (h b))) := rfl

omit [Algebra ℚ k] in
theorem form_swap (g h : Rˣ →* Rˣ × Rˣ) :
    form k ((MulEquiv.prodComm (M := Rˣ) (N := Rˣ)).toMonoidHom.comp g)
      ((MulEquiv.prodComm (M := Rˣ) (N := Rˣ)).toMonoidHom.comp h) = form k g h :=
  AddMonoidHom.ext fun a => AddMonoidHom.ext fun b => by
    refine Eq.trans ?_ (cl_swap k (pair k (.ofMul (g a.toMul)) (.ofMul (h b.toMul))))
    rw [homologyMap_pair]
    rfl

omit [DecidableEq R] [Algebra ℚ k] in
theorem form_flip (g h : Rˣ →* Rˣ × Rˣ) (a b : Additive Rˣ) : form k h g b a = -form k g h a b := by
  change cl R k (pair k _ _) = -cl R k (pair k _ _)
  rw [pair_swap, map_neg]

variable (R) in
/-- The first alternating map. -/
abbrev f₁ := form (R := R) k (MonoidHom.inl Rˣ Rˣ) (MonoidHom.inl Rˣ Rˣ)

variable (R) in
/-- The second alternating map. -/
abbrev f₂ := form (R := R) k (MonoidHom.inl Rˣ Rˣ) (MonoidHom.inr Rˣ Rˣ)

omit [DecidableEq R] [Algebra ℚ k] in
theorem f₁_self (a : Additive Rˣ) : f₁ R k a a = 0 := by
  change cl R k (pair k _ _) = 0
  rw [pair_self, map_zero]

theorem f₂_self (a : Additive Rˣ) : f₂ R k a a = 0 := by
  have h := form_flip k (MonoidHom.inl Rˣ Rˣ) (MonoidHom.inr Rˣ Rˣ) a a
  rw [show form (R := R) k (MonoidHom.inr Rˣ Rˣ) (MonoidHom.inl Rˣ Rˣ) = f₂ R k from
    form_swap k (MonoidHom.inl Rˣ Rˣ) (MonoidHom.inr Rˣ Rˣ)] at h
  refine LineHomology.eq_zero_of_neg k PlaneLines.isUnit_two ?_
  rw [Units.neg_smul, one_smul]
  exact h

omit [DecidableEq R] [Algebra ℚ k] in
theorem pair_prod (a b : Rˣ × Rˣ) : pair k (.ofMul a) (.ofMul b) =
    pair k (.ofMul (a.1, 1)) (.ofMul (b.1, 1)) + pair k (.ofMul (a.1, 1)) (.ofMul (1, b.2)) +
      (pair k (.ofMul (1, a.2)) (.ofMul (b.1, 1)) + pair k (.ofMul (1, a.2)) (.ofMul (1, b.2))) := by
  have h (a : Rˣ × Rˣ) : Additive.ofMul a = .ofMul (a.1, 1) + .ofMul (1, a.2) :=
    congrArg Additive.ofMul (Prod.ext (mul_one _).symm (one_mul _).symm)
  rw [h a, (pair k).map_add, AddMonoidHom.add_apply, h b, map_add, map_add]

omit [DecidableEq R] [Algebra ℚ k] in
theorem apply_pair {M : Type*} [AddCommGroup M] [Module k M] (L : groupHomology (Rep.trivial k (Rˣ × Rˣ) k) 2 →ₗ[k] M)
    (hL : ∀ z, L (homologyMap k (MulEquiv.prodComm (M := Rˣ) (N := Rˣ)).toMonoidHom 2 z) = L z) (a b : Rˣ × Rˣ) :
    L (pair k (.ofMul a) (.ofMul b)) =
      L (pair k (.ofMul (a.1, 1)) (.ofMul (b.1, 1))) + L (pair k (.ofMul (a.1, 1)) (.ofMul (1, b.2))) +
        (L (pair k (.ofMul (a.2, 1)) (.ofMul (1, b.1))) + L (pair k (.ofMul (a.2, 1)) (.ofMul (b.2, 1)))) := by
  have h₁ : L (pair k (.ofMul (1, a.2)) (.ofMul (b.1, 1))) = L (pair k (.ofMul (a.2, 1)) (.ofMul (1, b.1))) := by
    rw [← hL, homologyMap_pair]
    rfl
  have h₂ : L (pair k (.ofMul (1, a.2)) (.ofMul (1, b.2))) = L (pair k (.ofMul (a.2, 1)) (.ofMul (b.2, 1))) := by
    rw [← hL, homologyMap_pair]
    rfl
  rw [pair_prod, map_add, map_add, map_add, h₁, h₂]

omit [Algebra ℚ k] in
theorem cl_pair (a b : Rˣ × Rˣ) : cl R k (pair k (.ofMul a) (.ofMul b)) =
    f₁ R k (.ofMul a.1) (.ofMul b.1) + f₂ R k (.ofMul a.1) (.ofMul b.2) +
      (f₂ R k (.ofMul a.2) (.ofMul b.1) + f₁ R k (.ofMul a.2) (.ofMul b.2)) :=
  apply_pair k (cl R k) (cl_swap k) a b

end Forms

section Universal

variable {R : Type u} [CommRing R] (k : Type u) [CommRing k] [Algebra ℚ k]

theorem apply_eq_zero_of_sq {M : Type*} [AddCommGroup M] [Module k M] (f : Additive Rˣ →+ Additive Rˣ →+ M)
    {c : Rˣ} (hc : c ^ 2 = 1) (b : Additive Rˣ) : f (.ofMul c) b = 0 := by
  have h : (2 : k) • f (.ofMul c) b = 0 := by
    rw [two_smul, ← AddMonoidHom.add_apply, ← map_add, ← ofMul_mul, ← pow_two, hc, ofMul_one, map_zero,
      AddMonoidHom.zero_apply]
  obtain ⟨d, hd⟩ := (PlaneLines.isUnit_two (k := k)).exists_left_inv
  rw [← one_smul k (f (.ofMul c) b), ← hd, mul_smul, h, smul_zero]

/-- The value of an alternating map on the images of two units of the universal ring. -/
theorem exists_int (a b : UniversalUnit.Ring.{u}ˣ) : ∃ c : k, ∀ {M : Type u} [AddCommGroup M] [Module k M]
    (f : Additive Rˣ →+ Additive Rˣ →+ M) (_ : ∀ a, f a a = 0) (v : AdmissibleUnit R),
      f (.ofMul (Units.map (UniversalUnit.toRing v).toMonoidHom a))
        (.ofMul (Units.map (UniversalUnit.toRing v).toMonoidHom b)) = c • f (.ofMul v.u) (.ofMul v.oneSub) := by
  obtain ⟨c, i, j, hc, rfl⟩ := UniversalUnit.exists_eq a
  obtain ⟨d, i', j', hd, rfl⟩ := UniversalUnit.exists_eq b
  refine ⟨((i * j' - j * i' : ℤ) : k), fun {M} _ _ f hf v => ?_⟩
  have hs (a b : Additive Rˣ) : f b a = -f a b := by
    have h := hf (a + b)
    rw [map_add, map_add, AddMonoidHom.add_apply, AddMonoidHom.add_apply, hf, hf, zero_add, add_zero] at h
    exact eq_neg_of_add_eq_zero_left h
  have h₁ {c : UniversalUnit.Ring.{u}ˣ} (hc : c ^ 2 = 1) (b) :
      f (.ofMul (Units.map (UniversalUnit.toRing v).toMonoidHom c)) b = 0 :=
    apply_eq_zero_of_sq k f (by rw [← map_pow, hc, map_one]) b
  have e (c : UniversalUnit.Ring.{u}ˣ) (i j : ℤ) : Units.map (UniversalUnit.toRing v).toMonoidHom
      (c * UniversalUnit.univ.u ^ i * UniversalUnit.univ.oneSub ^ j) =
        Units.map (UniversalUnit.toRing v).toMonoidHom c * v.u ^ i * v.oneSub ^ j := by
    rw [map_mul, map_mul, map_zpow, map_zpow, UniversalUnit.toRing_u, UniversalUnit.toRing_oneSub]
  rw [e, e]
  simp only [ofMul_mul, ofMul_zpow, map_add, AddMonoidHom.add_apply, map_zsmul, AddMonoidHom.zsmul_apply, h₁ hc, hf]
  rw [hs (.ofMul (Units.map _ d)), hs (.ofMul (Units.map _ d)) (.ofMul v.oneSub), h₁ hd, h₁ hd, hs (.ofMul v.u) (.ofMul v.oneSub),
    Int.cast_smul_eq_zsmul]
  simp only [neg_zero, smul_zero, zero_add, add_zero, smul_neg, sub_smul, mul_smul]
  rw [smul_comm j' i, smul_comm i' j]
  abel

variable [DecidableEq R]

omit [DecidableEq R] in
/-- The value of linear maps on the homology of the diagonal matrices of the universal ring. -/
theorem exists_coeff_of {M : Type u} [AddCommGroup M] [Module k M] (F₁ F₂ : Additive Rˣ →+ Additive Rˣ →+ M)
    (h₁ : ∀ a, F₁ a a = 0) (h₂ : ∀ a, F₂ a a = 0) (L : groupHomology (Rep.trivial k (Rˣ × Rˣ) k) 2 →ₗ[k] M)
    (hL : ∀ a b : Rˣ × Rˣ, L (pair k (.ofMul a) (.ofMul b)) = F₁ (.ofMul a.1) (.ofMul b.1) +
      F₂ (.ofMul a.1) (.ofMul b.2) + (F₂ (.ofMul a.2) (.ofMul b.1) + F₁ (.ofMul a.2) (.ofMul b.2)))
    (t : groupHomology (Rep.trivial k (UniversalUnit.Ring.{u}ˣ × UniversalUnit.Ring.{u}ˣ) k) 2) :
    ∃ c₁ c₂ : k, ∀ v : AdmissibleUnit R, L (homologyMap k (unitsMap (UniversalUnit.toRing v)) 2 t) =
      c₁ • F₁ (.ofMul v.u) (.ofMul v.oneSub) + c₂ • F₂ (.ofMul v.u) (.ofMul v.oneSub) := by
  let W : Submodule k (groupHomology (Rep.trivial k (UniversalUnit.Ring.{u}ˣ × UniversalUnit.Ring.{u}ˣ) k) 2) :=
    { carrier := {t | ∃ c₁ c₂ : k, ∀ v : AdmissibleUnit R,
        L (homologyMap k (unitsMap (UniversalUnit.toRing v)) 2 t) =
          c₁ • F₁ (.ofMul v.u) (.ofMul v.oneSub) + c₂ • F₂ (.ofMul v.u) (.ofMul v.oneSub)}
      zero_mem' := ⟨0, 0, fun v => by rw [map_zero, map_zero, zero_smul, zero_smul, add_zero]⟩
      add_mem' := by
        rintro s t ⟨c₁, c₂, h⟩ ⟨d₁, d₂, h'⟩
        exact ⟨c₁ + d₁, c₂ + d₂, fun v => by rw [map_add, map_add, h, h', add_smul, add_smul, add_add_add_comm]⟩
      smul_mem' := by
        rintro c t ⟨c₁, c₂, h⟩
        exact ⟨c * c₁, c * c₂, fun v => by rw [map_smul, map_smul, h, smul_add, mul_smul, mul_smul]⟩ }
  refine mem_of_pair_mem W (fun a b => ?_) t
  obtain ⟨c, hc⟩ := exists_int (R := R) k a.1 b.1
  obtain ⟨c', hc'⟩ := exists_int (R := R) k a.2 b.2
  obtain ⟨d, hd⟩ := exists_int (R := R) k a.1 b.2
  obtain ⟨d', hd'⟩ := exists_int (R := R) k a.2 b.1
  refine ⟨c + c', d + d', fun v => ?_⟩
  rw [homologyMap_pair, hL]
  refine (congrArg₂ (· + ·) (congrArg₂ (· + ·) (hc F₁ h₁ v) (hd F₂ h₂ v))
    (congrArg₂ (· + ·) (hd' F₂ h₂ v) (hc' F₁ h₁ v))).trans ?_
  beta_reduce
  rw [add_smul, add_smul, add_comm (d' • _), add_add_add_comm]

/-- The class of a class on the diagonal matrices of the universal ring. -/
theorem exists_coeff (t : groupHomology (Rep.trivial k (UniversalUnit.Ring.{u}ˣ × UniversalUnit.Ring.{u}ˣ) k) 2) :
    ∃ c₁ c₂ : k, ∀ v : AdmissibleUnit R, cl R k (homologyMap k (unitsMap (UniversalUnit.toRing v)) 2 t) =
      c₁ • f₁ R k (.ofMul v.u) (.ofMul v.oneSub) + c₂ • f₂ R k (.ofMul v.u) (.ofMul v.oneSub) :=
  exists_coeff_of k (f₁ R k) (f₂ R k) (f₁_self k) (f₂_self k) (cl R k) (cl_pair k) t

variable [ManyUnits R]

omit [DecidableEq R] in
variable (R) in
theorem genPos : (lines R (Fin 2 → R) 2).GeneralPosition := generalPosition (by norm_num)

/-- The lift of the class of four lines, over a ring with an admissible unit. -/
theorem exists_lift_of_ring {S : Type u} [CommRing S] [DecidableEq S] (s : AdmissibleUnit S) :
    ∃ t : groupHomology (Rep.trivial k (Sˣ × Sˣ) k) 2, ∀ (φ : S →+* R) (v : AdmissibleUnit R) (_ : φ s.u = v.u),
      ∃ e : groupHomology ((lines R (Fin 2 → R) 2).Z k 1) 2,
        con k (genPos R) 2 0 (con k (genPos R) 1 1 e) = stdClass k v ∧
          hmap ((lines R (Fin 2 → R) 2).incl k 1) 2 e = torusClass k 2 (homologyMap k (unitsMap φ) 2 t) := by
  have hq := lines_mem (R := S) (n := 4) (by norm_num) (pairwise_of_gen (gen_std s))
  obtain ⟨y, e, hy, he⟩ := exists_lift k hq
    (LineHomology.eq_zero_succ k PlaneLines.isUnit_two (PlaneLines.isUnit_natCast (Nat.factorial_ne_zero _))
      (by norm_num) ((lines S (Fin 2 → S) 2).face_mem 0 hq) 0 _)
    (PlaneLines.bd_injective k (LinearEquiv.prodUnique : ((Fin 2 → S) × PUnit.{u + 1}) ≃ₗ[S] (Fin 2 → S))
      (twoLines_mem S) le_rfl 1)
  obtain ⟨t, ht⟩ := exists_torusClass k 2
    (hmap ((lines S (Fin 2 → S) 2).boundIncl k 1 ≫ (lines S (Fin 2 → S) 2).incl k 1) 2 e)
  refine ⟨t, fun φ v hv => ?_⟩
  obtain ⟨e', h₁, h₂⟩ := (linesMap φ 2).exists_of_lift k (genPos R) hq hy he
  refine ⟨e', h₁.trans ?_, h₂.trans (ht φ)⟩
  refine bdClass_congr k (funext fun i => (push_span _ _).trans (congrArg (R ∙ ·) (funext fun j => ?_))) _
  fin_cases i <;> fin_cases j <;> first | exact map_one _ | exact map_zero _ | exact hv

variable (R) in
/-- **The lift of the class of four lines with a given cross-ratio.** -/
theorem exists_lift_std : ∃ c₁ c₂ : k, ∀ v : AdmissibleUnit R, ∃ e : groupHomology ((lines R (Fin 2 → R) 2).Z k 1) 2,
    con k (genPos R) 2 0 (con k (genPos R) 1 1 e) = stdClass k v ∧
      (bounds R k).mkQ (hmap ((lines R (Fin 2 → R) 2).incl k 1) 2 e) =
        c₁ • f₁ R k (.ofMul v.u) (.ofMul v.oneSub) + c₂ • f₂ R k (.ofMul v.u) (.ofMul v.oneSub) := by
  obtain ⟨t, ht⟩ := exists_lift_of_ring (R := R) k UniversalUnit.univ.{u}
  obtain ⟨c₁, c₂, hc⟩ := exists_coeff (R := R) k t
  refine ⟨c₁, c₂, fun v => ?_⟩
  obtain ⟨e, h₁, h₂⟩ := ht (UniversalUnit.toRing v) v (congrArg Units.val (UniversalUnit.toRing_u v))
  exact ⟨e, h₁, (congrArg _ h₂).trans (hc v)⟩

variable (R) in
/-- The map on the exterior square. -/
def obstruction (c₁ c₂ : k) : k ⊗[ℤ] ExteriorSquareZ Rˣ →ₗ[k]
    groupHomology ((lines R (Fin 2 → R) 2).C k 1) 2 ⧸ bounds R k :=
  c₁ • LinearMap.liftBaseChange k (liftAlternating (f₁ R k) (f₁_self k)).toIntLinearMap +
    c₂ • LinearMap.liftBaseChange k (liftAlternating (f₂ R k) (f₂_self k)).toIntLinearMap

variable (R) in
/-- The map `k ⊗ P(R) → k ⊗ Λ² Rˣ`, `[u] ↦ u ∧ (1 - u)`. -/
abbrev dehnSuslin : k ⊗[ℤ] PreBlochGroup₂ R →ₗ[k] k ⊗[ℤ] ExteriorSquareZ Rˣ :=
  (dehnSuslin₂ModPreBloch R).toIntLinearMap.baseChange k

omit [Algebra ℚ k] [DecidableEq R] [ManyUnits R] in
/-- A simultaneous lift through two linear maps exists if it exists for the generators. -/
theorem exists_lift_of {E A Q : Type u} [AddCommGroup E] [Module k E] [AddCommGroup A] [Module k A] [AddCommGroup Q]
    [Module k Q] (L₁ : E →ₗ[k] A) (L₂ : E →ₗ[k] Q) (φ : k ⊗[ℤ] PreBlochGroup₂ R →ₗ[k] A)
    (ψ : k ⊗[ℤ] PreBlochGroup₂ R →ₗ[k] Q)
    (h : ∀ v, ∃ e, L₁ e = φ (1 ⊗ₜ preBlochClass v) ∧ L₂ e = ψ (1 ⊗ₜ preBlochClass v)) (b : k ⊗[ℤ] PreBlochGroup₂ R) :
    ∃ e, L₁ e = φ b ∧ L₂ e = ψ b := by
  let W : Submodule k (k ⊗[ℤ] PreBlochGroup₂ R) := (LinearMap.range (L₁.prod L₂)).comap (φ.prod ψ)
  suffices hb : b ∈ W by
    obtain ⟨e, he⟩ := hb
    exact ⟨e, congrArg Prod.fst he, congrArg Prod.snd he⟩
  have hW (p : PreBlochGroup₂ R) : (1 : k) ⊗ₜ[ℤ] p ∈ W := by
    obtain ⟨a, rfl⟩ := QuotientAddGroup.mk_surjective p
    let A : AddSubgroup (FreeAbelianGroup (AdmissibleUnit R)) := W.toAddSubgroup.comap
      ((TensorProduct.mk ℤ k (PreBlochGroup₂ R) 1).toAddMonoidHom.comp (QuotientAddGroup.mk' _))
    change a ∈ A
    induction a using FreeAbelianGroup.induction_on with
    | C0 => exact A.zero_mem
    | C1 v =>
      obtain ⟨e, h₁, h₂⟩ := h v
      exact ⟨e, Prod.ext h₁ h₂⟩
    | Cn v hv => exact A.neg_mem hv
    | Cp x y hx hy => exact A.add_mem hx hy
  induction b with
  | zero => exact W.zero_mem
  | add x y hx hy => exact W.add_mem hx hy
  | tmul c p =>
    have e : c ⊗ₜ[ℤ] p = c • ((1 : k) ⊗ₜ[ℤ] p) := by rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [e]
    exact W.smul_mem c (hW p)

omit [Algebra ℚ k] in
theorem lift_one_tmul {A Q : Type u} [AddCommGroup A] [AddCommGroup Q] [Module k Q] (g : A →+ Q) (a : A) :
    LinearMap.liftBaseChange k g.toIntLinearMap ((1 : k) ⊗ₜ[ℤ] a) = g a :=
  (LinearMap.liftBaseChange_tmul _ _ _ _).trans (one_smul k _)

omit [Algebra ℚ k] [DecidableEq R] [ManyUnits R] in
theorem lift_dehnSuslin {Q : Type u} [AddCommGroup Q] [Module k Q] (F₁ F₂ : Additive Rˣ →+ Additive Rˣ →+ Q)
    (h₁ : ∀ a, F₁ a a = 0) (h₂ : ∀ a, F₂ a a = 0) (c₁ c₂ : k) (v : AdmissibleUnit R) :
    (c₁ • LinearMap.liftBaseChange k (liftAlternating F₁ h₁).toIntLinearMap +
      c₂ • LinearMap.liftBaseChange k (liftAlternating F₂ h₂).toIntLinearMap)
        (dehnSuslin R k (1 ⊗ₜ preBlochClass v)) =
      c₁ • F₁ (.ofMul v.u) (.ofMul v.oneSub) + c₂ • F₂ (.ofMul v.u) (.ofMul v.oneSub) := by
  have hv : dehnSuslin₂ModPreBloch R (preBlochClass v) = wedgeZ (.ofMul v.u) (.ofMul v.oneSub) := by
    rw [dehnSuslin₂ModPreBloch, preBlochClass, QuotientAddGroup.lift_mk, dehnSuslin₂, suslinSymbol_gen₂]
  have h (F : Additive Rˣ →+ Additive Rˣ →+ Q) (hF : ∀ a, F a a = 0) :
      LinearMap.liftBaseChange k (liftAlternating F hF).toIntLinearMap
        ((1 : k) ⊗ₜ[ℤ] wedgeZ (.ofMul v.u) (.ofMul v.oneSub)) = F (.ofMul v.u) (.ofMul v.oneSub) :=
    lift_one_tmul k (liftAlternating F hF) (wedgeZ (.ofMul v.u) (.ofMul v.oneSub))
  have hd : dehnSuslin R k (1 ⊗ₜ preBlochClass v) = 1 ⊗ₜ[ℤ] wedgeZ (.ofMul v.u) (.ofMul v.oneSub) :=
    (LinearMap.baseChange_tmul _ _ _).trans (congrArg (1 ⊗ₜ[ℤ] ·) hv)
  rw [hd, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, h, h]

/-- **The kernel of `[u] ↦ u ∧ (1 - u)` is in the image of `H_3(GL₂(R); k)`.** -/
theorem exists_of_dehnSuslin_eq_zero {x₀ : Fin 0 → Submodule R (Fin 2 → R)} (hx₀ : x₀ ∈ (lines R (Fin 2 → R) 2).S 0)
    {b : k ⊗[ℤ] PreBlochGroup₂ R} (hb : dehnSuslin R k b = 0) :
    ∃ x : groupHomology (Rep.trivial k (GL R (Fin 2 → R)) k) 3,
      con k (genPos R) 2 0 (con k (genPos R) 1 1 (con k (genPos R) 0 2 (hmap (unit k hx₀) 3 x))) = ofBloch R k b := by
  obtain ⟨c₁, c₂, h⟩ := exists_lift_std R k
  obtain ⟨e, h₁, h₂⟩ := exists_lift_of k (con k (genPos R) 2 0 ∘ₗ con k (genPos R) 1 1)
    ((bounds R k).mkQ ∘ₗ hmap ((lines R (Fin 2 → R) 2).incl k 1) 2) (ofBloch R k)
    (obstruction R k c₁ c₂ ∘ₗ dehnSuslin R k) (fun v => by
      obtain ⟨e, h₁, h₂⟩ := h v
      exact ⟨e, h₁.trans (ofBloch_tmul k v).symm, h₂.trans (lift_dehnSuslin k (f₁ R k) (f₂ R k) (f₁_self k) (f₂_self k) c₁ c₂ v).symm⟩) b
  rw [LinearMap.comp_apply, LinearMap.comp_apply, hb, map_zero] at h₂
  obtain ⟨c, hc⟩ := (Submodule.Quotient.mk_eq_zero _).1 h₂
  have h₃ : hmap ((lines R (Fin 2 → R) 2).incl k 1) 2 (e - hmap ((lines R (Fin 2 → R) 2).toZ k 1) 2 c) = 0 := by
    rw [map_sub, ← hmap_comp, hc, sub_self]
  obtain ⟨y, hy⟩ := exists_of_incl_eq_zero (genPos R) h₃
  obtain ⟨x, rfl⟩ := (unit_bijective k hx₀ 3).2 y
  exact ⟨x, by rw [hy, map_sub, con_toZ, sub_zero]; exact h₁⟩

end Universal

end

end PlaneBlochImage
