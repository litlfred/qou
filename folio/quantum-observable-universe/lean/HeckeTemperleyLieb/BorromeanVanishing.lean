import HeckeTemperleyLieb.BorromeanMoves
import HeckeTemperleyLieb.RingSpectrum
import HeckeTemperleyLieb.HabiroBorromean
import MathlibExt.RigidTensorDual

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The coloured Borromean rings: closing the third component

`bor p r s` is trilinear, and closing the third component strand by strand turns it into a polynomial in one operator.

* `closure_conj`: closing `n` strands that go once around `Y`, with `f` on `X ⊗ Y` in between, applies `adjT` to `f`
  `n` times.
* `aeval_adjT_eq_zero`: a polynomial divisible by `∏_{i ≤ m} (X - s_{2i})` kills `adjT` on `X ⊗ Y` when `Y` has `m` strands.
  Reason: with `Y` bent down, `adjT` is a ring around `2m` strands.
* `bor_eq_zero_of_lt`: `⟨z^l, z^m, R_n⟩ = 0` for `m < n`.

-- Ref: [habiro2000] §§5, 7.
-/

open CategoryTheory MonoidalCategory Polynomial

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc RingAround

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- `n` strands beside a cup is the cup after `n` strands. -/
theorem cupH_eq (n : ℕ) : cupH (δ := δ) n = (obj δ n ◁ cupH 0 : obj δ n ⟶ obj δ (n + 2)) := by
  have e : tensD (TLDiagram.id n) (Cup 0) = Cup n := by
    refine ext_partner fun p hp => ?_
    rw [partner_tensD _ _ hp]
    have hp' : p < n + (n + 2) := hp
    simp only [Cup]
    rw [partner_mkD hp']
    unfold tensPi
    split_ifs with h1 h2
    · rw [partner_id (by omega)]; unfold tsh sw4; split_ifs <;> omega
    · rw [partner_mkD (by omega)]; unfold sw4; split_ifs <;> omega
    · rw [partner_id (by omega)]; unfold tsh sw4; split_ifs <;> omega
  exact (congrArg dg e.symm).trans (wl_dg n (Cup 0)).symm

theorem capH_eq (n : ℕ) : capH (δ := δ) n = (obj δ n ◁ capH 0 : obj δ (n + 2) ⟶ obj δ n) := by
  have e : tensD (TLDiagram.id n) (Cap 0) = Cap n := by
    refine ext_partner fun p hp => ?_
    rw [partner_tensD _ _ hp]
    have hp' : p < (n + 2) + n := hp
    simp only [Cap]
    rw [partner_mkD hp']
    unfold tensPi
    split_ifs with h1 h2
    · rw [partner_id (by omega)]; unfold tsh sw4; split_ifs <;> omega
    · rw [partner_mkD (by omega)]; unfold sw4; split_ifs <;> omega
    · rw [partner_id (by omega)]; unfold tsh sw4; split_ifs <;> omega
  exact (congrArg dg e.symm).trans (wl_dg n (Cap 0)).symm

/-- Closing the last strand is the closing of the braided category. -/
theorem closeLast_eq (n : ℕ) (f : obj δ (n + 1) ⟶ obj δ (n + 1)) :
    closeLast n f = ptr cupU capU (W := obj δ n) (W' := obj δ n) f := by
  have h : ptr cupU capU (W := obj δ n) (W' := obj δ n) f = (ρ_ (obj δ n)).inv ≫ obj δ n ◁ cupU ≫
      (α_ (obj δ n) (obj δ 1) (obj δ 1)).inv ≫ (f ▷ obj δ 1 : (obj δ n ⊗ obj δ 1) ⊗ obj δ 1 ⟶ (obj δ n ⊗ obj δ 1) ⊗ obj δ 1) ≫
      (α_ (obj δ n) (obj δ 1) (obj δ 1)).hom ≫ obj δ n ◁ capU ≫ (ρ_ (obj δ n)).hom := by
    unfold ptr; monoidal
  rw [h, assoc_inv_comp, assoc_hom_comp, closeLast, cupH_eq, capH_eq, rho_inv, rho_hom]
  refine Eq.symm ((Category.id_comp _).trans ?_)
  exact congrArg _ (congrArg _ (Category.comp_id _))

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

/-- `adj` on endomorphisms of `x + y` strands, as a linear map. -/
noncomputable def adjT (x y : ℕ) : Module.End K (obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y) :=
  letI := kaufBraided A hδ
  { toFun := fun f => adj cupU capU f
    map_add' := fun f g => by
      simp only [adj, ptr, monoidalComp, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp,
        Preadditive.comp_add]
    map_smul' := fun c f => by
      simp only [adj, ptr, monoidalComp, MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul,
        RingHom.id_apply] }

/-- The double crossing of two cables, and its inverse. -/
noncomputable def dblC (x y : ℕ) : obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y :=
  letI := kaufBraided A hδ
  mono (obj δ x) (obj δ y)
noncomputable def dblCInv (x y : ℕ) : obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y :=
  letI := kaufBraided A hδ
  monoInv (obj δ x) (obj δ y)

/-- `f` conjugated by the double crossing of the second cable with `n` further strands. -/
noncomputable def conjT (x y n : ℕ) (f : obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y) :
    (obj δ x ⊗ obj δ y) ⊗ obj δ n ⟶ (obj δ x ⊗ obj δ y) ⊗ obj δ n :=
  letI := kaufBraided A hδ
  conj (obj δ n) f

theorem closeLast_conjT (x y n : ℕ) (g f : obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y) :
    closeLast (x + y + n) (g ▷ obj δ (n + 1) ≫ conjT A hδ x y (n + 1) f : (obj δ x ⊗ obj δ y) ⊗ obj δ (n + 1) ⟶ _) =
      g ▷ obj δ n ≫ conjT A hδ x y n (adjT A hδ x y f) := by
  letI := kaufBraided A hδ
  have h := conj_tensor cupU capU (obj δ n) f
  rw [assoc_hom_comp, comp_assoc_inv] at h
  have h2 := ptr_comp_left cupU capU (g ▷ obj δ n) (conj (obj δ n ⊗ obj δ 1) f : ((obj δ x ⊗ obj δ y) ⊗ obj δ n) ⊗ obj δ 1 ⟶
    ((obj δ x ⊗ obj δ y) ⊗ obj δ n) ⊗ obj δ 1)
  have e : (g ▷ (obj δ n ⊗ obj δ 1) : (obj δ x ⊗ obj δ y) ⊗ (obj δ n ⊗ obj δ 1) ⟶ _) =
      ((g ▷ obj δ n) ▷ obj δ 1 : ((obj δ x ⊗ obj δ y) ⊗ obj δ n) ⊗ obj δ 1 ⟶ ((obj δ x ⊗ obj δ y) ⊗ obj δ n) ⊗ obj δ 1) := by
    rw [MonoidalCategory.whiskerRight_tensor, assoc_inv_comp, comp_assoc_hom]
  rw [closeLast_eq]
  exact (congrArg (fun k => ptr cupU capU (W := (obj δ x ⊗ obj δ y) ⊗ obj δ n) (W' := (obj δ x ⊗ obj δ y) ⊗ obj δ n)
    (k ≫ conj (obj δ n ⊗ obj δ 1) f)) e).trans (h2.trans (congrArg (g ▷ obj δ n ≫ ·) h))

/-- **Closing the third cable.** -/
theorem closure_conj (x y : ℕ) (g : obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y) : ∀ (n : ℕ) (f : obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y),
    closure (x + y + n) (g ▷ obj δ n ≫ conjT A hδ x y n f) = closure (x + y) (g ≫ (adjT A hδ x y ^ n) f)
  | 0, f => by
    letI := kaufBraided A hδ
    have h : g ▷ 𝟙_ _ ≫ conj (𝟙_ (TLCat K δ)) f = (ρ_ _).hom ≫ (g ≫ f) ≫ (ρ_ _).inv := by
      have h1 : mono (obj δ y) (𝟙_ (TLCat K δ)) = 𝟙 _ := by simp [mono]
      have h2 : monoInv (obj δ y) (𝟙_ (TLCat K δ)) = 𝟙 _ := by simp [monoInv]
      unfold conj; rw [h1, h2]; monoidal
    rw [rho_hom, rho_inv] at h
    exact congrArg (closure (x + y)) (h.trans ((Category.id_comp _).trans (Category.comp_id _)))
  | n + 1, f => by
    refine (congrArg (closure (x + y + n)) (closeLast_conjT A hδ x y n g f)).trans ?_
    rw [closure_conj x y g n, pow_succ]; rfl

/-- The Borromean braid is a commutator of double crossings. -/
theorem borBraid_eq (l m n : ℕ) : borBraid A hδ l m n =
    dblC A hδ l m ▷ obj δ n ≫ conjT A hδ l m n (dblCInv A hδ l m) := by
  letI := kaufBraided A hδ
  refine (step_cube (obj δ l) (obj δ m) (obj δ n)).trans ?_
  show _ = mono (obj δ l) (obj δ m) ▷ obj δ n ≫ conj (obj δ n) (monoInv (obj δ l) (obj δ m))
  unfold conj; monoidal

theorem closure_smul : ∀ (n : ℕ) (c : K) (f : obj δ n ⟶ obj δ n), closure n (c • f) = c * closure n f
  | 0, _, _ => rfl
  | n + 1, c, f => by
    show closure n (closeLast n (c • f)) = _
    have : closeLast n (c • f) = c • closeLast n f := by
      rw [closeLast_eq, closeLast_eq]; unfold ptr
      simp only [monoidalComp, MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]
    rw [this, closure_smul n]; rfl

theorem closure_add : ∀ (n : ℕ) (f g : obj δ n ⟶ obj δ n), closure n (f + g) = closure n f + closure n g
  | 0, _, _ => rfl
  | n + 1, f, g => by
    show closure n (closeLast n (f + g)) = _
    have : closeLast n (f + g) = closeLast n f + closeLast n g := by
      rw [closeLast_eq, closeLast_eq, closeLast_eq]; unfold ptr
      simp only [monoidalComp, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, Preadditive.comp_add]
    rw [this, closure_add n]; rfl

/-- `closure` as a linear form. -/
noncomputable def closureL (n : ℕ) : (obj δ n ⟶ obj δ n) →ₗ[K] K where
  toFun := closure n
  map_add' := closure_add n
  map_smul' := closure_smul n

/-- **The third colour is a polynomial in `adjT`.** -/
theorem bor_eq (p r s : K[X]) : bor A hδ p r s = p.sum fun l x => r.sum fun m y =>
    x * y * closure (l + m) (dblC A hδ l m ≫ aeval (adjT A hδ l m) s (dblCInv A hδ l m)) := by
  unfold bor
  refine Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun m _ => ?_
  let L : (obj δ l ⊗ obj δ m ⟶ obj δ l ⊗ obj δ m) →ₗ[K] K :=
    { toFun := fun f => closure (l + m) (dblC A hδ l m ≫ f)
      map_add' := fun f g => by rw [Preadditive.comp_add]; exact closure_add _ _ _
      map_smul' := fun c f => by rw [Linear.comp_smul]; exact closure_smul _ _ _ }
  have h : ∀ n, closure (l + m + n) (borBraid A hδ l m n) = L ((adjT A hδ l m ^ n) (dblCInv A hδ l m)) := fun n => by
    rw [borBraid_eq]; exact closure_conj A hδ l m _ n _
  show (s.sum fun n w => p.coeff l * r.coeff m * w * closure (l + m + n) (borBraid A hδ l m n)) =
    p.coeff l * r.coeff m * L _
  rw [aeval_eq_sum_range' (Nat.lt_succ_self s.natDegree), LinearMap.sum_apply, map_sum, Finset.mul_sum,
    Polynomial.sum_over_range]
  · refine Finset.sum_congr rfl fun n _ => ?_
    rw [h, LinearMap.smul_apply, map_smul, smul_eq_mul]; ring
  · intro n; ring

/-! ## Bending the second cable -/

/-- Every number of strands has a dual with as many strands. -/
theorem exists_dual : ∀ m : ℕ, ∃ m' : ℕ, m' = m ∧ Nonempty (ExactPairing (obj δ m') (obj δ m))
  | 0 => ⟨0, rfl, ⟨(inferInstance : ExactPairing (𝟙_ (TLCat K δ)) (𝟙_ (TLCat K δ)))⟩⟩
  | m + 1 => by
    obtain ⟨m', rfl, ⟨h⟩⟩ := exists_dual m
    letI := h
    exact ⟨1 + m', Nat.add_comm _ _, ⟨MathlibExt.tensorExactPairing (obj δ 1) (obj δ 1) (obj δ m') (obj δ m')⟩⟩

theorem aeval_adjT_bend (x y y' : ℕ) (e : obj δ y ⊗ obj δ y' ⟶ 𝟙_ _) (p : K[X])
    (f : obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y) :
    bend e (aeval (adjT A hδ x y) p f) =
      act (Y := obj δ y) (Y' := obj δ y') (aeval (ringE A hδ (y + y')) p : End (obj δ (y + y'))).asHom ≫ bend e f :=
  letI := kaufBraided A hδ
  aeval_bend e (adjT A hδ x y) (ringE A hδ (y + y')) (fun f => bend_adj cupU capU f e) p f

theorem ann_dvd_habR {m n : ℕ} (h : m < n) : ann A (m + m) ∣ habR A n := by
  have h1 : ∀ m, ann A (m + m) = habR A (m + 1) := by
    intro m
    induction m with
    | zero => simp [ann, habR, sVal, aSum, sub_eq_add_neg]
    | succ m ih =>
      rw [show m + 1 + (m + 1) = m + m + 2 by omega, ann, ih, habR, habR, Finset.prod_range_succ _ (m + 1)]
      congr 1
      rw [sVal, aSum, sub_eq_add_neg, ← C_neg, neg_neg, show 2 * (m + m + 2 + 1) = 2 * (2 * (m + 1) + 1) by ring]
  rw [h1]
  exact Finset.prod_dvd_prod_of_subset _ _ _ (Finset.range_subset_range.mpr h)

/-- **`R_n` kills `adjT` when the second cable has fewer than `n` strands.** -/
theorem aeval_adjT_eq_zero {x m n : ℕ} (h : m < n) (f : obj δ x ⊗ obj δ m ⟶ obj δ x ⊗ obj δ m) :
    aeval (adjT A hδ x m) (habR A n) f = 0 := by
  obtain ⟨m', rfl, ⟨hp⟩⟩ := exists_dual (K := K) (δ := δ) m
  letI := hp
  have h0 : (aeval (ringE A hδ (m' + m')) (habR A n) : End (obj δ (m' + m'))) = 0 := by
    obtain ⟨c, hc⟩ := ann_dvd_habR A h
    rw [hc, map_mul, aeval_ring_eq_zero, zero_mul]
  have h1 := aeval_adjT_bend A hδ x m' m' (ε_ (obj δ m') (obj δ m')) (habR A n) f
  rw [h0] at h1
  have h2 : act (X := obj δ x) (0 : obj δ m' ⊗ obj δ m' ⟶ obj δ m' ⊗ obj δ m') = 0 := by
    unfold act; rw [MonoidalPreadditive.whiskerLeft_zero, Limits.zero_comp, Limits.comp_zero]
  refine bend_injective (Y' := obj δ m') (h1.trans ((congrArg (· ≫ _) h2).trans (Limits.zero_comp.trans ?_)))
  simp only [monoidalComp, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp]

/-- **`⟨p, r, R_n⟩ = 0`** when `r` has degree less than `n`. -/
theorem bor_eq_zero_of_lt (p r : K[X]) {n : ℕ} (h : r.natDegree < n) : bor A hδ p r (habR A n) = 0 := by
  rw [bor_eq]
  refine Finset.sum_eq_zero fun l _ => Finset.sum_eq_zero fun m hm => ?_
  have hm' : m < n := (le_natDegree_of_mem_supp m hm).trans_lt h
  show _ * _ * closure (l + m) _ = 0
  rw [aeval_adjT_eq_zero A hδ hm', Limits.comp_zero, ← zero_smul K (0 : obj δ l ⊗ obj δ m ⟶ obj δ l ⊗ obj δ m)]
  erw [closure_smul]; ring

end QOU.HeckeTemperleyLieb.TLRect
