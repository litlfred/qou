import MathlibExt.DualQuasiBialgebra.Comeasuring
import MathlibExt.DualQuasiBialgebra.Quasitriangular

/-!
# Quotients of the comeasuring dual quasi-bialgebra

* `quasitriangular`: with the relations of quasi-commutativity for a quasi-bicharacter `𝓡`, the
  algebra is dual quasitriangular (Proposition 6.2).
* `diag_assoc`, `diag_comm`, `diagLift`: the quotient by `tᵢⱼ = 0` for `i ≠ j` is associative, and it
  is given by the relations `cᵢⱼᵏ (tₖ - tᵢ tⱼ) = 0` (Proposition 6.4).
* `reduced_relation`, `reducedLift`: the quotient by `t₀₀ = 1`, `tᵢ₀ = t₀ᵢ = 0` (Proposition 6.5).

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 6
(arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

/-! ### Quasi-commutativity -/

section Comm

variable {R ι G : Type*} [CommRing R] [CommMonoid G] (φ : UnitCocycle₃ G R) (deg : ι → G)
  (r : G → G → Rˣ)

/-- The relations of quasi-commutativity, `𝓡(|a|', |b|') b a = 𝓡(|a|, |b|) a b` on words. -/
def commRel : Set (Free R (ι × ι)) :=
  {x | ∃ a b : Word (ι × ι), x = (r (rDeg deg a) (rDeg deg b) : R) • (δ R b * δ R a) -
    (r (lDeg deg a) (lDeg deg b) : R) • (δ R a * δ R b)}

theorem comm_relation {F : Set (Free R (ι × ι))} (h : commRel deg r ⊆ F) (a b : Word (ι × ι)) :
    (r (rDeg deg a) (rDeg deg b) : R) • (Presented.word F b * Presented.word F a) =
      (r (lDeg deg a) (lDeg deg b) : R) • (Presented.word F a * Presented.word F b) := by
  have h1 := Presented.relation (h ⟨a, b, rfl⟩)
  rw [map_sub, map_smul, map_smul, sub_eq_zero] at h1
  exact h1

theorem middle_quasi_comm {F : Set (Free R (ι × ι))} (h : commRel deg r ⊆ F) {g₁ k₁ g₂ k₂ : G}
    {x y : Presented F ⊗[R] Presented F} (hx : x ∈ middle deg F g₁ k₁)
    (hy : y ∈ middle deg F g₂ k₂) :
    (r k₁ k₂ : R) • (y * x) = (r g₁ g₂ : R) • (x * y) := by
  induction hx using Submodule.span_induction with
  | zero => simp
  | add a b _ _ ha hb => simp only [add_mul, mul_add, smul_add, ha, hb]
  | smul s a _ ha => simp only [smul_mul_assoc, mul_smul_comm, smul_comm _ s, ha]
  | mem x hx =>
    induction hy using Submodule.span_induction with
    | zero => simp
    | add a b _ _ ha hb => simp only [add_mul, mul_add, smul_add, ha, hb]
    | smul s a _ ha => simp only [smul_mul_assoc, mul_smul_comm, smul_comm _ s, ha]
    | mem y hy =>
      obtain ⟨u₁, v₁, rfl, rfl, h1, rfl⟩ := hx
      obtain ⟨u₂, v₂, rfl, rfl, h2, rfl⟩ := hy
      simp only [Algebra.TensorProduct.tmul_mul_tmul]
      rw [← TensorProduct.tmul_smul, comm_relation deg r h, ← h1, ← h2, ← TensorProduct.smul_tmul,
        comm_relation deg r h, TensorProduct.smul_tmul']

variable [Fintype ι] [DecidableEq ι]

instance : Admissible φ deg (commRel deg r) where
  comul F _ hE x hx := by
    obtain ⟨a, b, rfl⟩ := hx
    have h := Presented.isAlg_comul₀ F
    rw [map_sub, map_smul, map_smul, h.map_mul, h.map_mul, sub_eq_zero]
    exact middle_quasi_comm deg r hE (comul₀_mem_middle deg F a) (comul₀_mem_middle deg F b)
  toGroup x hx := by
    obtain ⟨a, b, rfl⟩ := hx
    have h := isAlg_toGroup₀ (R := R) deg
    rw [map_sub, map_smul, map_smul, h.map_mul, h.map_mul, sub_eq_zero]
    rcases toGroup₀_δ (R := R) deg a with ha | ⟨ha, -⟩
    · simp [ha]
    rcases toGroup₀_δ (R := R) deg b with hb | ⟨hb, -⟩
    · simp [hb]
    rw [ha, hb, mul_comm]

variable {φ}

/-- **Albuquerque–Majid, Proposition 6.2**: when the relations of quasi-commutativity for a
quasi-bicharacter `𝓡` are among the relations, `𝓡(a, b) = ε(a) ε(b) 𝓡(|a|, |b|)` on words is a dual
quasitriangular structure.

Cited result: arxiv-math-9802116v1#proposition:6.2 -/
noncomputable def quasitriangular (χ : QuasiBicharacter φ) (E : Set (Free R (ι × ι)))
    [Admissible φ deg E] (hE : commRel deg χ.toFun ⊆ E) :
    Quasitriangular (quasiPresented φ deg E) where
  r := pullUnits (tmap (toGroup deg _ (toGroup₀_rel φ deg E)) (toGroup deg _ (toGroup₀_rel φ deg E)))
    (units₂ χ.toFun)
  hexagon_left := (hexagonLeft_group χ).pullback _
    fun a b => (isAlg_toGroup deg _ (toGroup₀_rel φ deg E)).map_mul a b
  hexagon_right := (hexagonRight_group χ).pullback _
    fun a b => (isAlg_toGroup deg _ (toGroup₀_rel φ deg E)).map_mul a b
  quasi_comm := by
    let F := assocRel φ deg ∪ E
    let π := toGroup deg F (toGroup₀_rel φ deg E)
    let u := pullUnits (tmap π π) (units₂ χ.toFun)
    refine LinearMap.congr_fun
      (f := (Presented.mulHom F).toLinearMap ∘ₗ (swap R _ _).toLinearMap ∘ₗ actR u.1)
      (g := (Presented.mulHom F).toLinearMap ∘ₗ actL u.1)
      (Presented.ext_right F fun a => Presented.linear_ext fun b => ?_)
    let t := Presented.word F a ⊗ₜ[R] Presented.word F b
    change Presented.mulHom F (swap R _ _ (actR u.1 t)) = Presented.mulHom F (actL u.1 t)
    have h1 : actR u.1 t = _ := (RightDeg.tmul (map_toGroup_right deg F (toGroup₀_rel φ deg E) a)
      (map_toGroup_right deg F (toGroup₀_rel φ deg E) b)).actR (units₂ χ.toFun).1
    have h2 : actL u.1 t = _ := (LeftDeg.tmul (map_toGroup_left deg F (toGroup₀_rel φ deg E) a)
      (map_toGroup_left deg F (toGroup₀_rel φ deg E) b)).actL (units₂ χ.toFun).1
    rw [h1, h2, units₂_δ, units₂_δ, map_smul, map_smul, map_smul]
    exact comm_relation deg χ.toFun (hE.trans Set.subset_union_right) a b

end Comm

/-! ### The diagonal quotient -/

section Diag

variable {R ι G : Type*} [CommRing R] [Monoid G] (φ : UnitCocycle₃ G R) (deg : ι → G)

/-- The relations `tᵢⱼ = 0` for `i ≠ j`. -/
def diagRel (R ι : Type*) [CommRing R] : Set (Free R (ι × ι)) :=
  {x | ∃ i j, i ≠ j ∧ x = δ R (Word.gen (i, j))}

theorem diag_relation {F : Set (Free R (ι × ι))} (h : diagRel R ι ⊆ F) {i j : ι} (hij : i ≠ j) :
    Presented.gen F (i, j) = 0 := Presented.relation (h ⟨i, j, hij, rfl⟩)

instance [Fintype ι] [DecidableEq ι] : Admissible φ deg (diagRel R ι) where
  comul F _ hE x hx := by
    obtain ⟨i, j, hij, rfl⟩ := hx
    refine (freeLift_δ _ _).trans (Finset.sum_eq_zero fun a _ => ?_)
    by_cases h : i = a
    · change Presented.gen F (i, a) ⊗ₜ[R] Presented.gen F (a, j) = 0
      rw [diag_relation hE fun e => hij (h.trans e), TensorProduct.tmul_zero]
    · change Presented.gen F (i, a) ⊗ₜ[R] Presented.gen F (a, j) = 0
      rw [diag_relation hE h, TensorProduct.zero_tmul]
  toGroup x hx := by
    obtain ⟨i, j, hij, rfl⟩ := hx
    exact (freeLift_δ _ _).trans (if_neg hij)

variable {B : Type*} [NonAssocRing B] [Module R B]

/-- An algebra map that kills the off-diagonal generators kills every word whose left and right
degrees differ. -/
theorem word_eq_zero_or {f : Free R (ι × ι) →ₗ[R] B} (hf : IsAlg f)
    (h : ∀ i j, i ≠ j → f (δ R (Word.gen (i, j))) = 0) (w : Word (ι × ι)) :
    f (δ R w) = 0 ∨ lDeg deg w = rDeg deg w := by
  induction w using Word.induction with
  | one => exact Or.inr (by rw [map_one, map_one])
  | gen x =>
    obtain ⟨i, j⟩ := x
    by_cases e : deg i = deg j
    · exact Or.inr e
    · exact Or.inl (h i j fun e' => e (by rw [e']))
  | mul u v hu hv =>
    rw [← δ_mul, hf.map_mul]
    rcases hu with hu | hu
    · exact Or.inl (by rw [hu, zero_mul])
    rcases hv with hv | hv
    · exact Or.inl (by rw [hv, mul_zero])
    exact Or.inr (by rw [map_mul, map_mul, hu, hv])

theorem diag_word {F : Set (Free R (ι × ι))} (h : diagRel R ι ⊆ F) (w : Word (ι × ι)) :
    Presented.word F w = 0 ∨ lDeg deg w = rDeg deg w :=
  word_eq_zero_or deg Presented.isAlg_mk (fun _ _ hij => diag_relation h hij) w

/-- **Proposition 6.4**: the diagonal quotient is associative.

Cited result: arxiv-math-9802116v1#proposition:6.4 -/
theorem diag_assoc {F : Set (Free R (ι × ι))} (hq : WordsQuasiAssoc φ deg F) (h : diagRel R ι ⊆ F)
    (x y z : Presented F) : x * y * z = x * (y * z) := by
  have e : ∀ a b c : Word (ι × ι), Presented.word F a * Presented.word F b * Presented.word F c =
      Presented.word F a * (Presented.word F b * Presented.word F c) := fun a b c => by
    rcases diag_word deg h a with ha | ha
    · simp [ha]
    rcases diag_word deg h b with hb | hb
    · simp [hb]
    rcases diag_word deg h c with hc | hc
    · simp [hc]
    have := hq a b c
    rw [ha, hb, hc] at this
    exact ((φ _ _ _).isUnit.smul_left_cancel).1 this
  have e' : LinearMap.mul' R (Presented F) ∘ₗ TensorProduct.map (LinearMap.mul' R (Presented F))
      LinearMap.id ∘ₗ (TensorProduct.assoc R _ _ _).symm.toLinearMap =
      LinearMap.mul' R (Presented F) ∘ₗ TensorProduct.map LinearMap.id
        (LinearMap.mul' R (Presented F)) :=
    Presented.ext_right F fun a => Presented.ext_right F fun b => Presented.linear_ext (e a b)
  exact LinearMap.congr_fun e' (x ⊗ₜ (y ⊗ₜ z))

/-- **Proposition 6.4**: `cᵢⱼᵏ (tₖ - tᵢ tⱼ) = 0` in the diagonal quotient. -/
theorem diag_comeasure [Fintype ι] [DecidableEq ι] {c : ι → ι → ι → R} {F : Set (Free R (ι × ι))}
    (hc : comeasureRel c ⊆ F) (h : diagRel R ι ⊆ F) (i j k : ι) :
    c i j k • (Presented.gen F (k, k) - Presented.gen F (i, i) * Presented.gen F (j, j)) = 0 := by
  have h1 := comeasure_relation hc i j k
  rw [Finset.sum_eq_single k
      (fun a _ ha => by rw [diag_relation h (Ne.symm ha), smul_zero])
      (fun h => absurd (Finset.mem_univ k) h),
    Finset.sum_eq_single i (fun a _ ha => Finset.sum_eq_zero fun b _ => by
      rw [diag_relation h ha, zero_mul, smul_zero]) (fun h => absurd (Finset.mem_univ i) h),
    Finset.sum_eq_single j (fun b _ hb => by rw [diag_relation h hb, mul_zero, smul_zero])
      (fun h => absurd (Finset.mem_univ j) h)] at h1
  rw [smul_sub, h1, sub_self]

/-- **Proposition 6.4**: the diagonal quotient is the associative algebra with generators `tᵢ` and
relations `cᵢⱼᵏ (tₖ - tᵢ tⱼ) = 0`. Elements `sᵢ` of an associative algebra `B` that satisfy them are
the images of the `tᵢ` under exactly one algebra map. -/
theorem existsUnique_diagLift [Fintype ι] [DecidableEq ι] {B : Type*} [Ring B] [Algebra R B]
    (c : ι → ι → ι → R) (s : ι → B) (hs : ∀ i j k, c i j k • (s k - s i * s j) = 0) :
    ∃! f : QuasiPresented φ deg (comeasureRel c ∪ diagRel R ι) →ₗ[R] B,
      IsAlg f ∧ ∀ i, f (Presented.gen _ (i, i)) = s i := by
  let f₀ : Free R (ι × ι) →ₗ[R] B := freeLift fun x => if x.1 = x.2 then s x.1 else 0
  have hf₀ : IsAlg f₀ := isAlg_freeLift _
  have hg : ∀ i j, f₀ (δ R (Word.gen (i, j))) = if i = j then s i else 0 := fun i j => freeLift_δ _ _
  have hd : ∀ i j, i ≠ j → f₀ (δ R (Word.gen (i, j))) = 0 := fun i j h => (hg i j).trans (if_neg h)
  have hrel : ∀ x ∈ assocRel φ deg ∪ (comeasureRel c ∪ diagRel R ι), f₀ x = 0 := by
    rintro x (⟨a, b, d, rfl⟩ | ⟨i, j, k, rfl⟩ | ⟨i, j, hij, rfl⟩)
    · rw [map_sub, map_smul, map_smul, hf₀.map_mul, hf₀.map_mul, hf₀.map_mul, hf₀.map_mul]
      rcases word_eq_zero_or deg hf₀ hd a with ha | ha
      · simp [ha]
      rcases word_eq_zero_or deg hf₀ hd b with hb | hb
      · simp [hb]
      rcases word_eq_zero_or deg hf₀ hd d with hd | hd
      · simp [hd]
      rw [ha, hb, hd, mul_assoc, sub_self]
    · simp only [map_sub, map_sum, map_smul, hf₀.map_mul, hg]
      rw [Finset.sum_eq_single k (fun a _ ha => by rw [if_neg ha.symm, smul_zero])
        (fun h => absurd (Finset.mem_univ k) h), if_pos rfl,
        Finset.sum_eq_single i (fun a _ ha => Finset.sum_eq_zero fun b _ => by
          rw [if_neg ha, zero_mul, smul_zero]) (fun h => absurd (Finset.mem_univ i) h),
        Finset.sum_eq_single j (fun b _ hb => by rw [if_neg hb, mul_zero, smul_zero])
        (fun h => absurd (Finset.mem_univ j) h), if_pos rfl, if_pos rfl, ← smul_sub, hs]
    · exact hd i j hij
  refine ⟨Presented.desc f₀ hf₀ hrel, ⟨Presented.isAlg_desc _ _ _, fun i => (hg i i).trans (if_pos rfl)⟩,
    fun f hf => Presented.alg_ext hf.1 (Presented.isAlg_desc _ _ _) fun x => ?_⟩
  obtain ⟨i, j⟩ := x
  change _ = f₀ (δ R (Word.gen (i, j)))
  rw [hg]
  split_ifs with h
  · subst h; exact hf.2 i
  · rw [diag_relation (Set.subset_union_right.trans Set.subset_union_right) h, map_zero]

/-- **Proposition 6.4**: the diagonal generators are group-like. -/
theorem groupLike_diag [Fintype ι] [DecidableEq ι] {F : Set (Free R (ι × ι))} [Presented.Coideal F]
    (h : diagRel R ι ⊆ F) (i : ι) : GroupLike R (Presented.gen F (i, i)) := by
  refine ⟨?_, (Presented.counit_gen F i i).trans (if_pos rfl)⟩
  rw [Presented.comul_gen]
  exact Finset.sum_eq_single i
    (fun a _ ha => by rw [diag_relation h (Ne.symm ha), TensorProduct.zero_tmul])
    (fun h => absurd (Finset.mem_univ i) h)

/-- **Proposition 6.4**: with the relations of quasi-commutativity the diagonal quotient is
commutative. -/
theorem diag_comm {R ι G : Type*} [CommRing R] [CommMonoid G] (deg : ι → G) (r : G → G → Rˣ) {F : Set (Free R (ι × ι))} (hr : commRel deg r ⊆ F)
    (h : diagRel R ι ⊆ F) (x y : Presented F) : x * y = y * x := by
  have e : ∀ a b : Word (ι × ι), Presented.word F a * Presented.word F b =
      Presented.word F b * Presented.word F a := fun a b => by
    rcases diag_word deg h a with ha | ha
    · simp [ha]
    rcases diag_word deg h b with hb | hb
    · simp [hb]
    have h1 := Presented.relation (hr ⟨a, b, rfl⟩)
    rw [map_sub, map_smul, map_smul, sub_eq_zero, ha, hb] at h1
    exact (((r _ _).isUnit.smul_left_cancel).1 h1).symm
  have e' : LinearMap.mul' R (Presented F) = LinearMap.mul' R (Presented F) ∘ₗ
      (TensorProduct.comm R _ _).toLinearMap :=
    Presented.ext_right F fun a => Presented.linear_ext (e a)
  exact LinearMap.congr_fun e' (x ⊗ₜ y)

end Diag

/-! ### The reduced quotient -/

section Reduced

variable {R ι G : Type*} [CommRing R] [Monoid G] (φ : UnitCocycle₃ G R) (deg : ι → G) (o : ι)

/-- The relations `t₀₀ = 1` and `tᵢ₀ = t₀ᵢ = 0` for `i ≠ 0`. -/
def unitRel (R : Type*) [CommRing R] (o : ι) : Set (Free R (ι × ι)) :=
  {x | x = δ R (Word.gen (o, o)) - 1 ∨
    ∃ i, i ≠ o ∧ (x = δ R (Word.gen (i, o)) ∨ x = δ R (Word.gen (o, i)))}

variable {o} {F : Set (Free R (ι × ι))}

theorem unit_relation (h : unitRel R o ⊆ F) : Presented.gen F (o, o) = 1 := by
  have h1 := Presented.relation (h (Or.inl rfl))
  rw [map_sub, sub_eq_zero] at h1
  exact h1

theorem unit_relation_left (h : unitRel R o ⊆ F) {i : ι} (hi : i ≠ o) :
    Presented.gen F (i, o) = 0 := Presented.relation (h (Or.inr ⟨i, hi, Or.inl rfl⟩))

theorem unit_relation_right (h : unitRel R o ⊆ F) {i : ι} (hi : i ≠ o) :
    Presented.gen F (o, i) = 0 := Presented.relation (h (Or.inr ⟨i, hi, Or.inr rfl⟩))

variable [Fintype ι] [DecidableEq ι]

instance [ho : Fact (deg o = 1)] : Admissible φ deg (unitRel R o) where
  comul F _ hE x hx := by
    have hg : ∀ i j, Presented.comul₀ F (δ R (Word.gen (i, j))) =
        ∑ a, Presented.gen F (i, a) ⊗ₜ Presented.gen F (a, j) := fun i j => freeLift_δ _ _
    rcases hx with rfl | ⟨i, hi, rfl | rfl⟩
    · rw [map_sub, hg, (Presented.isAlg_comul₀ F).map_one, sub_eq_zero, Finset.sum_eq_single o
        (fun a _ ha => by rw [unit_relation_right hE ha, TensorProduct.zero_tmul])
        (fun h => absurd (Finset.mem_univ o) h), unit_relation hE]
      rfl
    · rw [hg]
      refine Finset.sum_eq_zero fun a _ => ?_
      by_cases ha : a = o
      · rw [ha, unit_relation_left hE hi, TensorProduct.zero_tmul]
      · rw [unit_relation_left hE ha, TensorProduct.tmul_zero]
    · rw [hg]
      refine Finset.sum_eq_zero fun a _ => ?_
      by_cases ha : a = o
      · rw [ha, unit_relation_right hE hi, TensorProduct.tmul_zero]
      · rw [unit_relation_right hE ha, TensorProduct.zero_tmul]
  toGroup x hx := by
    have hg : ∀ i j, toGroup₀ R deg (δ R (Word.gen (i, j))) = if i = j then δ R (deg i) else 0 :=
      fun i j => freeLift_δ _ _
    rcases hx with rfl | ⟨i, hi, rfl | rfl⟩
    · rw [map_sub, hg, if_pos rfl, (isAlg_toGroup₀ deg).map_one, ho.out, sub_eq_zero]
      rfl
    · rw [hg, if_neg hi]
    · rw [hg, if_neg hi.symm]

omit [DecidableEq ι] in
/-- **Proposition 6.5**, the second relation: `cᵢⱼ⁰ = ∑ cₐᵦ⁰ tₐᵢ tᵦⱼ`. The bilinear form `cᵢⱼ⁰` is
preserved. The indices `a`, `b` equal to `0` contribute nothing when `i`, `j` are not `0`. -/
theorem reduced_form {c : ι → ι → ι → R} (hc : comeasureRel c ⊆ F) (h : unitRel R o ⊆ F) (i j : ι) :
    c i j o • (1 : Presented F) =
      ∑ a, ∑ b, c a b o • (Presented.gen F (a, i) * Presented.gen F (b, j)) := by
  rw [← comeasure_relation hc, Finset.sum_eq_single o
    (fun a _ ha => by rw [unit_relation_right h ha, smul_zero])
    (fun h => absurd (Finset.mem_univ o) h), unit_relation h]

/-- **Proposition 6.5**: sums over all indices reduce to sums over the indices different from `0`. -/
theorem reduced_sum (h : unitRel R o ⊆ F) (c : ι → ι → R) {i j : ι} (hi : i ≠ o) (hj : j ≠ o) :
    ∑ a, ∑ b, c a b • (Presented.gen F (a, i) * Presented.gen F (b, j)) =
      ∑ a ∈ Finset.univ.erase o, ∑ b ∈ Finset.univ.erase o,
        c a b • (Presented.gen F (a, i) * Presented.gen F (b, j)) := by
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ o),
    Finset.sum_eq_zero (fun b _ => by rw [unit_relation_right h hi, zero_mul, smul_zero]), zero_add]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ o), unit_relation_right h hj, mul_zero, smul_zero,
    zero_add]

/-- **Proposition 6.5**, the first relation, with sums over the indices different from `0`. -/
theorem reduced_relation {c : ι → ι → ι → R} (hc : comeasureRel c ⊆ F) (h : unitRel R o ⊆ F)
    {i j k : ι} (hi : i ≠ o) (hj : j ≠ o) (hk : k ≠ o) :
    ∑ a ∈ Finset.univ.erase o, c i j a • Presented.gen F (k, a) =
      ∑ a ∈ Finset.univ.erase o, ∑ b ∈ Finset.univ.erase o,
        c a b k • (Presented.gen F (a, i) * Presented.gen F (b, j)) := by
  rw [← reduced_sum h _ hi hj, ← comeasure_relation hc,
    ← Finset.add_sum_erase _ _ (Finset.mem_univ o), unit_relation_left h hk, smul_zero, zero_add]

omit [DecidableEq ι] in
/-- The trilinear form `∑ₐ cᵢⱼᵃ cₐₖ⁰` is preserved. -/
theorem reduced_trilinear {c : ι → ι → ι → R} (hc : comeasureRel c ⊆ F) (h : unitRel R o ⊆ F)
    (i j k : ι) :
    ∑ d, ∑ e, c d e o • ((∑ a, ∑ b, c a b d • (Presented.gen F (a, i) * Presented.gen F (b, j))) *
        Presented.gen F (e, k)) = (∑ a, c i j a * c a k o) • (1 : Presented F) := by
  simp only [← comeasure_relation hc]
  calc _ = ∑ a, c i j a • ∑ d, ∑ e, c d e o • (Presented.gen F (d, a) * Presented.gen F (e, k)) := by
        simp only [Finset.sum_mul, Finset.smul_sum, smul_mul_assoc]
        rw [Finset.sum_comm]
        refine (Finset.sum_congr rfl fun e _ => Finset.sum_comm).trans ?_
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun e _ => smul_comm _ _ _
    _ = _ := by simp only [← reduced_form hc h, smul_smul, Finset.sum_smul]

end Reduced

end DualQuasiBialgebra
