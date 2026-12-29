/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.FormFibre.CubeData
import HeckeTemperleyLieb.FormFibre.Existence
import Mathlib.RingTheory.Ideal.Quotient.Basic

/-!
# The summands of the third tensor power under a fibre functor

Let `F` be a monoidal linear functor from the Temperley–Lieb category over a commutative ring `K`, with any loop value, to the
`K`-modules, and let `V` be one strand. For every idempotent `e` of `V ⊗ V ⊗ V` the rank of the image of `F e` at a point of the
spectrum is `r n` or `n³ - r n`, where `r ≤ 2` and `n` is the rank of `F V` (`rank_summand`). So for `n ≥ 2` no summand of
`V ⊗ V ⊗ V` goes to a module of rank one (`no_summand_of_rank_one`).

**Proof.** The planar diagrams on three strands are the identity and four diagrams with a cup and a cap, and those four factor through
one strand.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.FormFibre

open CategoryTheory MonoidalCategory RTL TLRect TensorProduct MathlibExt.FactorIdempotent

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- The two caps on three strands. -/
noncomputable def capT (δ : K) : Fin 2 → (obj δ 3 ⟶ obj δ 1) := ![Uh 3 0 (by omega) ≫ dg (Cap 1), dg (Cap 1)]

/-- The two cups on three strands. -/
noncomputable def cupT (δ : K) : Fin 2 → (obj δ 1 ⟶ obj δ 3) := ![dg (Cup 1) ≫ Uh 3 0 (by omega), dg (Cup 1)]

/-- The scalars of the closed pictures. -/
def gramT (δ : K) : Fin 2 → Fin 2 → K := ![![δ, 1], ![1, δ]]

theorem cap_cup : dg (δ := δ) (Cap 1) ≫ dg (Cup 1) = Uh 3 1 (by omega) := by
  rw [dg_comp Cap_comp_Cup, pow_zero, one_smul]

theorem cupT_capT (i j : Fin 2) : cupT δ j ≫ capT δ i = gramT δ i j • 𝟙 (obj δ 1) := by
  have hz := zigzag (δ := δ) 0
  have hl : dg (δ := δ) (Cup 1) ≫ dg (Cap 1) = δ • 𝟙 _ := cupH_capH 1
  have hs : Uh (δ := δ) 3 0 (by omega) ≫ Uh 3 0 (by omega) = δ • Uh 3 0 (by omega) := Uh_sq (by omega)
  fin_cases i <;> fin_cases j
  · change (dg (Cup 1) ≫ Uh 3 0 _) ≫ Uh 3 0 _ ≫ dg (Cap 1) = δ • 𝟙 _
    rw [Category.assoc, ← Category.assoc (Uh 3 0 _) (Uh 3 0 _), hs, Linear.smul_comp, Linear.comp_smul]
    exact congrArg (δ • ·) hz
  · change dg (Cup 1) ≫ Uh 3 0 _ ≫ dg (Cap 1) = (1 : K) • 𝟙 _
    rw [one_smul]; exact hz
  · change (dg (Cup 1) ≫ Uh 3 0 _) ≫ dg (Cap 1) = (1 : K) • 𝟙 _
    rw [one_smul, Category.assoc]; exact hz
  · exact hl

/-- The diagram of the product of the two generators. -/
def dA : TLDiagram 3 3 := (((U 3 0 (by omega)).comp (U 3 1 (by omega))).getD (TLDiagram.id 3, 0)).1

/-- The diagram of the product in the other order. -/
def dB : TLDiagram 3 3 := (((U 3 1 (by omega)).comp (U 3 0 (by omega))).getD (TLDiagram.id 3, 0)).1

theorem comp_dA : (U 3 0 (by omega)).comp (U 3 1 (by omega)) = some (dA, 0) := by decide +kernel

theorem comp_dB : (U 3 1 (by omega)).comp (U 3 0 (by omega)) = some (dB, 0) := by decide +kernel

theorem diagrams_three : ∀ d : TLDiagram 3 3,
    d = TLDiagram.id 3 ∨ d = U 3 0 (by omega) ∨ d = U 3 1 (by omega) ∨ d = dA ∨ d = dB := by decide +kernel

theorem ne_id : U 3 0 (by omega) ≠ TLDiagram.id 3 ∧ U 3 1 (by omega) ≠ TLDiagram.id 3 ∧ dA ≠ TLDiagram.id 3 ∧ dB ≠ TLDiagram.id 3 := by
  decide +kernel

/-- The combination `∑ m i j (capT j ≫ cupT i)`. -/
noncomputable def combT (m : Fin 2 → Fin 2 → K) : obj δ 3 ⟶ obj δ 3 := ∑ i, ∑ j, m i j • (capT δ j ≫ cupT δ i)

theorem capT_cupT : capT δ 0 ≫ cupT δ 0 = dg (U 3 0 (by omega)) ∧ capT δ 0 ≫ cupT δ 1 = dg dA ∧
    capT δ 1 ≫ cupT δ 0 = dg dB ∧ capT δ 1 ≫ cupT δ 1 = dg (U 3 1 (by omega)) := by
  have hA : Uh (δ := δ) 3 0 (by omega) ≫ Uh 3 1 (by omega) = dg dA := by rw [dg_comp comp_dA, pow_zero, one_smul]
  have hB : Uh (δ := δ) 3 1 (by omega) ≫ Uh 3 0 (by omega) = dg dB := by rw [dg_comp comp_dB, pow_zero, one_smul]
  refine ⟨?_, ?_, ?_, ?_⟩
  · change (Uh 3 0 _ ≫ dg (Cap 1)) ≫ dg (Cup 1) ≫ Uh 3 0 _ = _
    rw [Category.assoc, ← Category.assoc (dg (Cap 1)), cap_cup]
    exact Uh_adj (by omega)
  · change (Uh 3 0 _ ≫ dg (Cap 1)) ≫ dg (Cup 1) = _
    rw [Category.assoc, cap_cup, hA]
  · change dg (Cap 1) ≫ dg (Cup 1) ≫ Uh 3 0 _ = _
    rw [← Category.assoc, cap_cup, hB]
  · exact cap_cup

/-- Every endomorphism of three strands is a scalar plus a combination. -/
theorem exists_combT (f : obj δ 3 ⟶ obj δ 3) : ∃ (c : K) (m : Fin 2 → Fin 2 → K), f = c • 𝟙 _ + combT m := by
  obtain ⟨h00, h01, h10, h11⟩ := capT_cupT (δ := δ)
  rw [eq_sum_dg δ f]
  refine Finset.sum_induction _ (fun f => ∃ (c : K) (m : Fin 2 → Fin 2 → K), f = c • 𝟙 (obj δ 3) + combT m) ?_ ?_ ?_
  · rintro _ _ ⟨c, m, rfl⟩ ⟨c', m', rfl⟩
    refine ⟨c + c', m + m', ?_⟩
    simp only [combT, Fin.sum_univ_two, Pi.add_apply]
    module
  · exact ⟨0, 0, by simp [combT]⟩
  · intro d _
    generalize f d = r
    simp only [combT, Fin.sum_univ_two, h00, h01, h10, h11]
    rcases diagrams_three d with rfl | rfl | rfl | rfl | rfl
    · exact ⟨r, 0, by rw [id_eq_dg]; simp⟩
    · exact ⟨0, ![![r, 0], ![0, 0]], by simp⟩
    · exact ⟨0, ![![0, 0], ![0, r]], by simp⟩
    · exact ⟨0, ![![0, 0], ![r, 0]], by simp⟩
    · exact ⟨0, ![![0, r], ![0, 0]], by simp⟩

/-- The coefficient of the identity diagram. -/
def coeffId (f : obj δ 3 ⟶ obj δ 3) : K := (f : TLDiagram 3 3 → K) (TLDiagram.id 3)

theorem coeffId_combT (m : Fin 2 → Fin 2 → K) : coeffId (combT (δ := δ) m) = 0 := by
  obtain ⟨h00, h01, h10, h11⟩ := capT_cupT (δ := δ)
  obtain ⟨n1, n2, n3, n4⟩ := ne_id
  unfold coeffId combT
  simp only [Fin.sum_univ_two, h00, h01, h10, h11, hom_add_apply, hom_smul_apply, dg_apply]
  simp [n1.symm, n2.symm, n3.symm, n4.symm]

theorem combT_comp (m m' : Fin 2 → Fin 2 → K) : ∃ m'', combT (δ := δ) m ≫ combT m' = combT m'' := by
  refine ⟨fun i j => ∑ k, ∑ l, m' i k * gramT δ k l * m l j, ?_⟩
  have h : ∀ i j k l, (capT δ j ≫ cupT δ i) ≫ capT δ l ≫ cupT δ k = gramT δ l i • (capT δ j ≫ cupT δ k) := fun i j k l => by
    rw [Category.assoc, ← Category.assoc (cupT δ i), cupT_capT, Linear.smul_comp, Category.id_comp, Linear.comp_smul]
  simp only [combT, Fin.sum_univ_two, Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, h]
  module

/-- The scalar of an idempotent is idempotent. -/
theorem scalar_idem {c : K} {m : Fin 2 → Fin 2 → K} (h : (c • 𝟙 (obj δ 3) + combT m) ≫ (c • 𝟙 _ + combT m) = c • 𝟙 _ + combT m) :
    c * c = c := by
  obtain ⟨m'', hm⟩ := combT_comp (δ := δ) m m
  have h1 : (c • 𝟙 (obj δ 3) + combT m) ≫ (c • 𝟙 _ + combT m) = (c * c) • 𝟙 _ + combT (c • m + c • m + m'') := by
    simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id, hm]
    simp only [combT, Fin.sum_univ_two, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    module
  have h2 : ∀ (r : K) (m : Fin 2 → Fin 2 → K), coeffId (r • 𝟙 (obj δ 3) + combT m) = r := fun r m => by
    have h3 := coeffId_combT (δ := δ) m
    unfold coeffId at h3 ⊢
    rw [hom_add_apply, h3, hom_smul_apply, id_eq_dg, dg_apply, if_pos rfl, mul_one, add_zero]
  rw [h1] at h
  have h4 := congrArg coeffId h
  rwa [h2, h2] at h4

variable (F : TLCat K δ ⥤ ModuleCat.{u} K) [F.Monoidal] [F.Additive] [F.Linear K]

/-- **The rank of a summand of the third tensor power.** -/
theorem rank_summand [Module.Finite K (F.obj (obj δ 1))] {e : obj δ 3 ⟶ obj δ 3} (he : e ≫ e = e) (L : Type*) [CommRing L]
    (hL : IsField L) [Algebra K L] :
    ∃ r ≤ 2, Module.finrank L (L ⊗[K] LinearMap.range (F.map e).hom) = r * Module.finrank L (L ⊗[K] F.obj (obj δ 1)) ∨
      Module.finrank L (L ⊗[K] LinearMap.range (F.map e).hom) + r * Module.finrank L (L ⊗[K] F.obj (obj δ 1)) =
        Module.finrank L (L ⊗[K] F.obj (obj δ 1)) ^ 3 := by
  letI := hL.toField
  let φ : (F.obj (obj δ 1) ⊗[K] F.obj (obj δ 1)) ⊗[K] F.obj (obj δ 1) ≃ₗ[K] F.obj (obj δ 3) :=
    (whiskerRightIso (Functor.Monoidal.μIso F (obj δ 1) (obj δ 1)) (F.obj (obj δ 1)) ≪≫
      Functor.Monoidal.μIso F (obj δ 1 ⊗ obj δ 1) (obj δ 1)).toLinearEquiv
  haveI : Module.Finite K (F.obj (obj δ 3)) := Module.Finite.equiv φ
  have hd : Module.finrank L (L ⊗[K] F.obj (obj δ 3)) = Module.finrank L (L ⊗[K] F.obj (obj δ 1)) ^ 3 := by
    rw [← (φ.baseChange K L _ _).finrank_eq, (AlgebraTensorModule.distribBaseChange K L _ _).finrank_eq,
      Module.finrank_tensorProduct, (AlgebraTensorModule.distribBaseChange K L _ _).finrank_eq, Module.finrank_tensorProduct]
    ring
  obtain ⟨c, m, rfl⟩ := exists_combT e
  have hc := scalar_idem he
  rw [← hd]
  refine finrank_baseChange L hL (a := fun i => (F.map (capT δ i)).hom) (b := fun i => (F.map (cupT δ i)).hom) (G := gramT δ)
    (fun i j w => ?_) m hc ?_ ?_
  · have h := congrArg (fun f => (F.map f).hom w) (cupT_capT (δ := δ) i j)
    simpa [Functor.map_smul] using h
  · simp [combT, comb, Fin.sum_univ_two]
  · have h := congrArg (fun f => (F.map f).hom) he
    simpa only [F.map_comp, ModuleCat.hom_comp] using h

/-- **No summand of rank one.** If one strand goes to a free module of rank `n ≥ 2`, no direct summand of the third tensor power goes to
a free module of rank one. -/
theorem no_summand_of_rank_one [Nontrivial K] {n : ℕ} (hn : 2 ≤ n) (B : Module.Basis (Fin n) K (F.obj (obj δ 1)))
    {e : obj δ 3 ⟶ obj δ 3} (he : e ≫ e = e) (b : Module.Basis (Fin 1) K (LinearMap.range (F.map e).hom)) : False := by
  obtain ⟨I, hI⟩ := Ideal.exists_maximal K
  have hF := (Ideal.Quotient.maximal_ideal_iff_isField_quotient I).1 hI
  haveI : Nontrivial (K ⧸ I) := hF.nontrivial
  haveI := Module.Finite.of_basis B
  obtain ⟨r, hr, h⟩ := rank_summand F he (K ⧸ I) hF
  rw [Module.finrank_eq_card_basis (b.baseChange (K ⧸ I)), Module.finrank_eq_card_basis (B.baseChange (K ⧸ I)), Fintype.card_fin,
    Fintype.card_fin] at h
  have hd : n ∣ 1 := by
    rcases h with h | h
    · exact ⟨r, by rw [h, mul_comm]⟩
    · exact (Nat.dvd_add_iff_left (Dvd.intro_left r rfl)).2 (h ▸ dvd_pow_self n (by norm_num))
  have := Nat.le_of_dvd one_pos hd
  omega

/-- **The summands of three strands under a fibre functor**, every item of `prop:fibre-functor-cube-no-singlet`, for every
monoidal linear functor `F` from the Temperley–Lieb category over a nonzero commutative ring and any loop value: (1) the rank of
a summand at a field over `K`, (2) no summand is free of rank one when one strand is free of rank `n ≥ 2`. -/
theorem fibre_functor_cube_no_singlet [Nontrivial K] {L : Type*} [CommRing L] (hL : IsField L) [Algebra K L] :
    (Module.Finite K (F.obj (obj δ 1)) → ∀ e : obj δ 3 ⟶ obj δ 3, e ≫ e = e →
      ∃ r ≤ 2, Module.finrank L (L ⊗[K] LinearMap.range (F.map e).hom) = r * Module.finrank L (L ⊗[K] F.obj (obj δ 1)) ∨
        Module.finrank L (L ⊗[K] LinearMap.range (F.map e).hom) + r * Module.finrank L (L ⊗[K] F.obj (obj δ 1)) =
          Module.finrank L (L ⊗[K] F.obj (obj δ 1)) ^ 3) ∧
    ∀ n : ℕ, 2 ≤ n → Nonempty (Module.Basis (Fin n) K (F.obj (obj δ 1))) → ∀ e : obj δ 3 ⟶ obj δ 3, e ≫ e = e →
      IsEmpty (Module.Basis (Fin 1) K (LinearMap.range (F.map e).hom)) :=
  ⟨fun _ _ he => rank_summand F he L hL, fun _ hn ⟨B⟩ _ he => ⟨no_summand_of_rank_one F hn B he⟩⟩

end QOU.HeckeTemperleyLieb.FormFibre
