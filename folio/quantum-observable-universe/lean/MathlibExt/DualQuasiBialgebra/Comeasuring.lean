import MathlibExt.DualQuasiBialgebra.MatrixCoalgebra
import MathlibExt.DualQuasiBialgebra.ComoduleAlgebra

/-!
# The comeasuring dual quasi-bialgebra of a graded quasialgebra

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 6,
Propositions 6.1 and 6.3 (arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

section Eigen

variable {R C D K L : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup K] [Module R K] [Coalgebra R K]
  [AddCommGroup L] [Module R L] [Coalgebra R L]

/-- `x` is homogeneous on the right, of degree `k`: `x₁ ⊗ p(x₂) = x ⊗ k`. -/
def RightDeg (p : C →ₗc[R] K) (x : C) (k : K) : Prop :=
  TensorProduct.map LinearMap.id p.toLinearMap (comul (R := R) x) = x ⊗ₜ k

/-- `x` is homogeneous on the left, of degree `k`: `p(x₁) ⊗ x₂ = k ⊗ x`. -/
def LeftDeg (p : C →ₗc[R] K) (x : C) (k : K) : Prop :=
  TensorProduct.map p.toLinearMap LinearMap.id (comul (R := R) x) = k ⊗ₜ x

theorem RightDeg.actR {p : C →ₗc[R] K} {x : C} {k : K} (h : RightDeg p x k) (u : Functional R K) :
    actR (pull p u) x = u k • x := by
  have e : TensorProduct.map (LinearMap.id : C →ₗ[R] C) (pull p u).lin =
      TensorProduct.map LinearMap.id u.lin ∘ₗ TensorProduct.map LinearMap.id p.toLinearMap := by
    rw [← TensorProduct.map_comp]; rfl
  rw [actR_apply, e, LinearMap.comp_apply, h]
  rfl

theorem LeftDeg.actL {p : C →ₗc[R] K} {x : C} {k : K} (h : LeftDeg p x k) (u : Functional R K) :
    actL (pull p u) x = u k • x := by
  have e : TensorProduct.map (pull p u).lin (LinearMap.id : C →ₗ[R] C) =
      TensorProduct.map u.lin LinearMap.id ∘ₗ TensorProduct.map p.toLinearMap LinearMap.id := by
    rw [← TensorProduct.map_comp]; rfl
  rw [actL_apply, e, LinearMap.comp_apply, h]
  rfl

theorem RightDeg.tmul {p : C →ₗc[R] K} {p' : D →ₗc[R] L} {x : C} {y : D} {k : K} {l : L}
    (h : RightDeg p x k) (h' : RightDeg p' y l) : RightDeg (tmap p p') (x ⊗ₜ y) (k ⊗ₜ l) := by
  have e : TensorProduct.map LinearMap.id (tmap p p').toLinearMap ∘ₗ
      (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R C C D D).toLinearMap =
      (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R C K D L).toLinearMap ∘ₗ
        TensorProduct.map (TensorProduct.map LinearMap.id p.toLinearMap)
          (TensorProduct.map LinearMap.id p'.toLinearMap) := by
    ext; rfl
  rw [RightDeg, TensorProduct.comul_tmul]
  refine (LinearMap.congr_fun e (comul x ⊗ₜ comul y)).trans ?_
  rw [LinearMap.comp_apply, TensorProduct.map_tmul, h, h']
  rfl

theorem LeftDeg.tmul {p : C →ₗc[R] K} {p' : D →ₗc[R] L} {x : C} {y : D} {k : K} {l : L}
    (h : LeftDeg p x k) (h' : LeftDeg p' y l) : LeftDeg (tmap p p') (x ⊗ₜ y) (k ⊗ₜ l) := by
  have e : TensorProduct.map (tmap p p').toLinearMap LinearMap.id ∘ₗ
      (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R C C D D).toLinearMap =
      (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R K C L D).toLinearMap ∘ₗ
        TensorProduct.map (TensorProduct.map p.toLinearMap LinearMap.id)
          (TensorProduct.map p'.toLinearMap LinearMap.id) := by
    ext; rfl
  rw [LeftDeg, TensorProduct.comul_tmul]
  refine (LinearMap.congr_fun e (comul x ⊗ₜ comul y)).trans ?_
  rw [LinearMap.comp_apply, TensorProduct.map_tmul, h, h']
  rfl

end Eigen

variable {R ι G : Type*} [CommRing R] [Monoid G] (φ : UnitCocycle₃ G R) (deg : ι → G)

/-- Words associate up to the ratio of `φ` on right and left degrees. -/
def WordsQuasiAssoc (F : Set (Free R (ι × ι))) : Prop :=
  ∀ a b c : Word (ι × ι),
    (φ (lDeg deg a) (lDeg deg b) (lDeg deg c) : R) •
        (Presented.word F a * Presented.word F b * Presented.word F c) =
      (φ (rDeg deg a) (rDeg deg b) (rDeg deg c) : R) •
        (Presented.word F a * (Presented.word F b * Presented.word F c))

/-- The relations of quasi-associativity in the free algebra. -/
def assocRel : Set (Free R (ι × ι)) :=
  {x | ∃ a b c : Word (ι × ι), x =
    (φ (lDeg deg a) (lDeg deg b) (lDeg deg c) : R) • (δ R a * δ R b * δ R c) -
      (φ (rDeg deg a) (rDeg deg b) (rDeg deg c) : R) • (δ R a * (δ R b * δ R c))}

theorem wordsQuasiAssoc_of_subset {F : Set (Free R (ι × ι))} (h : assocRel φ deg ⊆ F) :
    WordsQuasiAssoc φ deg F := fun a b c => by
  have h1 := Presented.relation (h ⟨a, b, c, rfl⟩)
  rw [map_sub, map_smul, map_smul, sub_eq_zero] at h1
  exact h1

variable [Fintype ι] [DecidableEq ι]

/-- A presented algebra whose relations respect `Δ`, `ε` and the degree, and whose words are
quasi-associative, is a dual quasi-bialgebra, with
`φ(a, b, c) = ε(a) ε(b) ε(c) φ(|a|, |b|, |c|)` on words. -/
noncomputable def ofRelations (F : Set (Free R (ι × ι))) [Presented.Coideal F]
    (hF : ∀ x ∈ F, toGroup₀ R deg x = 0) (hq : WordsQuasiAssoc φ deg F) :
    DualQuasiBialgebra R (Presented F) :=
  pullback (ofGroupCocycle φ) (toGroup deg F hF) (Presented.mulHom F) 1
    (Presented.isAlg_counit F).map_one (Presented.isAlg_comul F).map_one
    (fun a => _root_.one_mul a) (fun a => _root_.mul_one a)
    (fun a b => (isAlg_toGroup deg F hF).map_mul a b) (isAlg_toGroup deg F hF).map_one (by
      let u := pullUnits (cube (toGroup deg F hF)) (ofGroupCocycle φ).φ
      refine LinearMap.congr_fun
        (f := (Presented.mulHom F).toLinearMap ∘ₗ (right₃ (Presented.mulHom F)).toLinearMap ∘ₗ
          actR u.1)
        (g := (Presented.mulHom F).toLinearMap ∘ₗ (left₃ (Presented.mulHom F)).toLinearMap ∘ₗ
          actL u.1)
        (Presented.ext_right F fun a => Presented.ext_right F fun b => Presented.linear_ext fun c => ?_)
      let t := Presented.word F a ⊗ₜ[R] (Presented.word F b ⊗ₜ[R] Presented.word F c)
      have hr : RightDeg (cube (toGroup deg F hF)) t
          (δ R (rDeg deg a) ⊗ₜ (δ R (rDeg deg b) ⊗ₜ δ R (rDeg deg c))) :=
        RightDeg.tmul (map_toGroup_right deg F hF a)
          (RightDeg.tmul (map_toGroup_right deg F hF b) (map_toGroup_right deg F hF c))
      have hl : LeftDeg (cube (toGroup deg F hF)) t
          (δ R (lDeg deg a) ⊗ₜ (δ R (lDeg deg b) ⊗ₜ δ R (lDeg deg c))) :=
        LeftDeg.tmul (map_toGroup_left deg F hF a)
          (LeftDeg.tmul (map_toGroup_left deg F hF b) (map_toGroup_left deg F hF c))
      change Presented.mulHom F (right₃ (Presented.mulHom F) (actR u.1 t)) =
        Presented.mulHom F (left₃ (Presented.mulHom F) (actL u.1 t))
      have h1 : actR u.1 t = _ := hr.actR (units₃ φ).1
      have h2 : actL u.1 t = _ := hl.actL (units₃ φ).1
      rw [h1, h2, units₃_δ, units₃_δ, map_smul, map_smul, map_smul, map_smul]
      exact (hq a b c).symm)

/-! ### The relations of quasi-associativity respect the coproduct -/

section Middle

variable (F : Set (Free R (ι × ι)))

/-- Sums of `u ⊗ v` for words `u`, `v` where the left degree of `u` is `g`, the right degree of `v` is
`k` and the inner degrees agree. -/
noncomputable def middle (g k : G) : Submodule R (Presented F ⊗[R] Presented F) :=
  Submodule.span R {x | ∃ u v : Word (ι × ι), lDeg deg u = g ∧ rDeg deg v = k ∧
    rDeg deg u = lDeg deg v ∧ x = Presented.word F u ⊗ₜ Presented.word F v}

omit [Fintype ι] [DecidableEq ι] in
theorem middle_mul {g k g' k' : G} {x y : Presented F ⊗[R] Presented F}
    (hx : x ∈ middle deg F g k) (hy : y ∈ middle deg F g' k') :
    x * y ∈ middle deg F (g * g') (k * k') := by
  induction hx, hy using Submodule.span_induction₂ with
  | mem_mem x y hx hy =>
    obtain ⟨u, v, h1, h2, h3, rfl⟩ := hx
    obtain ⟨u', v', h1', h2', h3', rfl⟩ := hy
    refine Submodule.subset_span ⟨u * u', v * v', ?_, ?_, ?_, ?_⟩
    · rw [map_mul, h1, h1']
    · rw [map_mul, h2, h2']
    · rw [map_mul, map_mul, h3, h3']
    · rw [Algebra.TensorProduct.tmul_mul_tmul, Presented.word_mul, Presented.word_mul]
  | zero_left => rw [zero_mul]; exact zero_mem _
  | zero_right => rw [mul_zero]; exact zero_mem _
  | add_left _ _ _ _ _ _ h1 h2 => rw [add_mul]; exact add_mem h1 h2
  | add_right _ _ _ _ _ _ h1 h2 => rw [mul_add]; exact add_mem h1 h2
  | smul_left r _ _ _ _ h => rw [smul_mul_assoc]; exact Submodule.smul_mem _ r h
  | smul_right r _ _ _ _ h => rw [mul_smul_comm]; exact Submodule.smul_mem _ r h

omit [DecidableEq ι] in
theorem comul₀_mem_middle (w : Word (ι × ι)) :
    Presented.comul₀ F (δ R w) ∈ middle deg F (lDeg deg w) (rDeg deg w) := by
  induction w using Word.induction with
  | one =>
    refine Submodule.subset_span ⟨1, 1, rfl, rfl, ?_, (Presented.isAlg_comul₀ F).map_one⟩
    rw [map_one, map_one]
  | gen x =>
    rw [Presented.comul₀, freeLift_δ, Word.eval_gen]
    exact sum_mem fun a _ => Submodule.subset_span
      ⟨Word.gen (x.1, a), Word.gen (a, x.2), rfl, rfl, rfl, rfl⟩
  | mul u v hu hv =>
    rw [← δ_mul, (Presented.isAlg_comul₀ F).map_mul, map_mul, map_mul]
    exact middle_mul deg F hu hv

variable {F}

omit [Fintype ι] [DecidableEq ι] in
theorem middle_quasi_assoc (hq : WordsQuasiAssoc φ deg F) {g₁ k₁ g₂ k₂ g₃ k₃ : G}
    {x y z : Presented F ⊗[R] Presented F} (hx : x ∈ middle deg F g₁ k₁)
    (hy : y ∈ middle deg F g₂ k₂) (hz : z ∈ middle deg F g₃ k₃) :
    (φ g₁ g₂ g₃ : R) • (x * y * z) = (φ k₁ k₂ k₃ : R) • (x * (y * z)) := by
  induction hx using Submodule.span_induction with
  | zero => simp
  | add a b _ _ ha hb => simp only [add_mul, smul_add, ha, hb]
  | smul r a _ ha => simp only [smul_mul_assoc, smul_comm _ r, ha]
  | mem x hx =>
    induction hy using Submodule.span_induction with
    | zero => simp
    | add a b _ _ ha hb => simp only [add_mul, mul_add, smul_add, ha, hb]
    | smul r a _ ha => simp only [smul_mul_assoc, mul_smul_comm, smul_comm _ r, ha]
    | mem y hy =>
      induction hz using Submodule.span_induction with
      | zero => simp
      | add a b _ _ ha hb => simp only [mul_add, smul_add, ha, hb]
      | smul r a _ ha => simp only [mul_smul_comm, smul_comm _ r, ha]
      | mem z hz =>
        obtain ⟨u₁, v₁, rfl, rfl, h1, rfl⟩ := hx
        obtain ⟨u₂, v₂, rfl, rfl, h2, rfl⟩ := hy
        obtain ⟨u₃, v₃, rfl, rfl, h3, rfl⟩ := hz
        simp only [Algebra.TensorProduct.tmul_mul_tmul]
        rw [TensorProduct.smul_tmul', hq, h1, h2, h3, TensorProduct.smul_tmul, hq,
          TensorProduct.tmul_smul]

omit [DecidableEq ι] in
/-- The coproduct respects the relations of quasi-associativity. -/
theorem comul₀_assocRel (hq : WordsQuasiAssoc φ deg F) {x : Free R (ι × ι)}
    (hx : x ∈ assocRel φ deg) : Presented.comul₀ F x = 0 := by
  obtain ⟨a, b, c, rfl⟩ := hx
  have h := Presented.isAlg_comul₀ F
  rw [map_sub, map_smul, map_smul, h.map_mul, h.map_mul, h.map_mul, h.map_mul, sub_eq_zero]
  exact middle_quasi_assoc φ deg hq (comul₀_mem_middle deg F a) (comul₀_mem_middle deg F b)
    (comul₀_mem_middle deg F c)

omit [Fintype ι] in
/-- On words, `tᵢⱼ ↦ δᵢⱼ |i|` is zero, or the left and right degrees agree and it is that degree. -/
theorem toGroup₀_δ (w : Word (ι × ι)) : toGroup₀ R deg (δ R w) = 0 ∨
    (lDeg deg w = rDeg deg w ∧ toGroup₀ R deg (δ R w) = δ R (lDeg deg w)) := by
  induction w using Word.induction with
  | one => exact Or.inr ⟨by rw [map_one, map_one], (isAlg_toGroup₀ deg).map_one⟩
  | gen x =>
    obtain ⟨i, j⟩ := x
    rw [toGroup₀, freeLift_δ, Word.eval_gen]
    by_cases h : i = j
    · subst h; exact Or.inr ⟨rfl, if_pos rfl⟩
    · exact Or.inl (if_neg h)
  | mul u v hu hv =>
    rw [← δ_mul, (isAlg_toGroup₀ deg).map_mul]
    rcases hu with hu | ⟨hu, hu'⟩
    · exact Or.inl (by rw [hu, zero_mul])
    rcases hv with hv | ⟨hv, hv'⟩
    · exact Or.inl (by rw [hv, mul_zero])
    refine Or.inr ⟨by rw [map_mul, map_mul, hu, hv], ?_⟩
    rw [hu', hv', map_mul]
    exact groupMul_δ _ _

omit [Fintype ι] in
theorem toGroup₀_assocRel {x : Free R (ι × ι)} (hx : x ∈ assocRel φ deg) :
    toGroup₀ R deg x = 0 := by
  obtain ⟨a, b, c, rfl⟩ := hx
  have h := isAlg_toGroup₀ (R := R) deg
  rw [map_sub, map_smul, map_smul, h.map_mul, h.map_mul, h.map_mul, h.map_mul, sub_eq_zero]
  rcases toGroup₀_δ (R := R) deg a with ha | ⟨ha, -⟩
  · simp [ha]
  rcases toGroup₀_δ (R := R) deg b with hb | ⟨hb, -⟩
  · simp [hb]
  rcases toGroup₀_δ (R := R) deg c with hc | ⟨hc, -⟩
  · simp [hc]
  rw [ha, hb, hc, mul_assoc]

end Middle

/-! ### Admissible relations -/

/-- Relations that are respected by the coproduct and by `tᵢⱼ ↦ δᵢⱼ |i|`, in every quotient where they
hold together with quasi-associativity. -/
class Admissible (E : Set (Free R (ι × ι))) : Prop where
  comul : ∀ F : Set (Free R (ι × ι)), assocRel φ deg ⊆ F → E ⊆ F → ∀ x ∈ E,
    Presented.comul₀ F x = 0
  toGroup : ∀ x ∈ E, toGroup₀ R deg x = 0

instance Admissible.union (E E' : Set (Free R (ι × ι))) [Admissible φ deg E]
    [Admissible φ deg E'] : Admissible φ deg (E ∪ E') where
  comul F h h' x hx := hx.elim
    (comul (φ := φ) (deg := deg) F h (Set.subset_union_left.trans h') x)
    (comul (φ := φ) (deg := deg) F h (Set.subset_union_right.trans h') x)
  toGroup x hx := hx.elim (toGroup (φ := φ) x) (toGroup (φ := φ) x)

variable (E : Set (Free R (ι × ι)))

/-- The free quasi-associative algebra on the `tᵢⱼ`, modulo `E`. -/
abbrev QuasiPresented := Presented (assocRel φ deg ∪ E)

theorem toGroup₀_rel [Admissible φ deg E] (x : Free R (ι × ι)) (hx : x ∈ assocRel φ deg ∪ E) :
    toGroup₀ R deg x = 0 :=
  hx.elim (toGroup₀_assocRel φ deg) (Admissible.toGroup (φ := φ) x)

omit [Fintype ι] [DecidableEq ι] in
theorem wordsQuasiAssoc : WordsQuasiAssoc φ deg (assocRel φ deg ∪ E) :=
  wordsQuasiAssoc_of_subset φ deg Set.subset_union_left

instance [Admissible φ deg E] : Presented.Coideal (assocRel φ deg ∪ E) where
  comul x hx := hx.elim (comul₀_assocRel φ deg (wordsQuasiAssoc φ deg E))
    (Admissible.comul (φ := φ) (deg := deg) _ Set.subset_union_left Set.subset_union_right x)
  counit x hx := by
    rw [← counit_toGroup₀ deg, toGroup₀_rel φ deg E x hx, map_zero]

/-- The dual quasi-bialgebra with generators `tᵢⱼ`, the relations of quasi-associativity, and
admissible relations `E`. -/
noncomputable def quasiPresented [Admissible φ deg E] :
    DualQuasiBialgebra R (QuasiPresented φ deg E) :=
  ofRelations φ deg _ (toGroup₀_rel φ deg E) (wordsQuasiAssoc φ deg E)

/-! ### The comeasuring relations -/

/-- The relations `∑ₐ cᵢⱼᵃ tₖₐ = ∑ₐᵦ cₐᵦᵏ tₐᵢ tᵦⱼ` of the algebra with structure constants `c`. -/
def comeasureRel (c : ι → ι → ι → R) : Set (Free R (ι × ι)) :=
  {x | ∃ i j k, x = ∑ a, c i j a • δ R (Word.gen (k, a)) -
    ∑ a, ∑ b, c a b k • (δ R (Word.gen (a, i)) * δ R (Word.gen (b, j)))}

omit [DecidableEq ι] in
theorem comeasure_relation {c : ι → ι → ι → R} {F : Set (Free R (ι × ι))} (h : comeasureRel c ⊆ F)
    (i j k : ι) : ∑ a, c i j a • Presented.gen F (k, a) =
      ∑ a, ∑ b, c a b k • (Presented.gen F (a, i) * Presented.gen F (b, j)) := by
  have h1 := Presented.relation (h ⟨i, j, k, rfl⟩)
  rw [map_sub, sub_eq_zero] at h1
  simp only [map_sum, map_smul, Presented.mk_mul] at h1
  exact h1

omit [DecidableEq ι] in
private theorem sum_comm₄ {M : Type*} [AddCommMonoid M] (f : ι → ι → ι → ι → M) :
    ∑ a, ∑ b, ∑ p, ∑ q, f a b p q = ∑ p, ∑ q, ∑ a, ∑ b, f a b p q := by
  calc _ = ∑ a, ∑ p, ∑ b, ∑ q, f a b p q := Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ p, ∑ a, ∑ q, ∑ b, f a b p q := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = _ := Finset.sum_congr rfl fun _ _ => Finset.sum_comm

instance (c : ι → ι → ι → R) [hc : Fact (∀ i j k, deg i * deg j ≠ deg k → c i j k = 0)] :
    Admissible φ deg (comeasureRel c) where
  comul F _ hE x hx := by
    obtain ⟨i, j, k, rfl⟩ := hx
    have h := Presented.isAlg_comul₀ F
    have hg : ∀ x : ι × ι, Presented.comul₀ F (δ R (Word.gen x)) =
        ∑ a, Presented.gen F (x.1, a) ⊗ₜ Presented.gen F (a, x.2) := fun x => freeLift_δ _ _
    have r := comeasure_relation hE
    rw [map_sub, sub_eq_zero]
    simp only [map_sum, map_smul, h.map_mul, hg]
    have h1 : ∀ p q : ι, ∑ a, ∑ b, c a b k • ((Presented.gen F (a, p) * Presented.gen F (b, q)) ⊗ₜ[R]
        (Presented.gen F (p, i) * Presented.gen F (q, j))) =
        ∑ e, Presented.gen F (k, e) ⊗ₜ[R]
          (c p q e • (Presented.gen F (p, i) * Presented.gen F (q, j))) := fun p q => by
      simp only [TensorProduct.smul_tmul', ← TensorProduct.sum_tmul, ← r p q k]
      simp only [TensorProduct.sum_tmul, TensorProduct.smul_tmul]
    have h2 : ∑ a, ∑ b, c a b k • ((∑ p, Presented.gen F (a, p) ⊗ₜ[R] Presented.gen F (p, i)) *
        ∑ q, Presented.gen F (b, q) ⊗ₜ[R] Presented.gen F (q, j)) =
        ∑ p, ∑ q, ∑ a, ∑ b, c a b k • ((Presented.gen F (a, p) * Presented.gen F (b, q)) ⊗ₜ[R]
          (Presented.gen F (p, i) * Presented.gen F (q, j))) := by
      simp only [Finset.sum_mul_sum, Algebra.TensorProduct.tmul_mul_tmul, Finset.smul_sum]
      exact sum_comm₄ _
    rw [h2]
    simp only [h1]
    calc _ = ∑ x, ∑ a, Presented.gen F (k, x) ⊗ₜ[R] (c i j a • Presented.gen F (x, a)) := by
          simp only [Finset.smul_sum, TensorProduct.tmul_smul]
          exact Finset.sum_comm
      _ = ∑ x, Presented.gen F (k, x) ⊗ₜ[R]
          ∑ p, ∑ q, c p q x • (Presented.gen F (p, i) * Presented.gen F (q, j)) := by
          simp only [← TensorProduct.tmul_sum, r]
      _ = _ := by
          simp only [TensorProduct.tmul_sum]
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun p _ => Finset.sum_comm
  toGroup x hx := by
    obtain ⟨i, j, k, rfl⟩ := hx
    have h := isAlg_toGroup₀ (R := R) deg
    have hg : ∀ x : ι × ι, toGroup₀ R deg (δ R (Word.gen x)) =
        if x.1 = x.2 then δ R (deg x.1) else 0 := fun x => freeLift_δ _ _
    rw [map_sub, sub_eq_zero]
    simp only [map_sum, map_smul, h.map_mul, hg]
    rw [Finset.sum_eq_single k (fun a _ ha => by rw [if_neg ha.symm, smul_zero])
      (fun h => absurd (Finset.mem_univ k) h), if_pos rfl,
      Finset.sum_eq_single i (fun a _ ha => Finset.sum_eq_zero fun b _ => by
        rw [if_neg ha, zero_mul, smul_zero]) (fun h => absurd (Finset.mem_univ i) h),
      Finset.sum_eq_single j (fun b _ hb => by rw [if_neg hb, mul_zero, smul_zero])
      (fun h => absurd (Finset.mem_univ j) h), if_pos rfl, if_pos rfl]
    by_cases e : deg i * deg j = deg k
    · rw [← e]; exact congrArg _ (groupMul_δ _ _).symm
    · rw [hc.out i j k e, zero_smul, zero_smul]

end DualQuasiBialgebra
