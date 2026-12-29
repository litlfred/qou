import HeckeTemperleyLieb.TLPathRepresent
import HeckeTemperleyLieb.TLPathFrobenius
import HeckeTemperleyLieb.TLVertexBraiding
import MathlibExt.CategoryTheory.Monoidal.LinPresheafAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# When the product of closed functions is commutative

* `pathLinAlg`: closed functions on the infinite paths of a graph, as a presheaf algebra with a
  bilinear product;
* `ext_channels`: an element over `V_i ⊗ V_j` is determined by its restrictions to the `V_l` that
  carry a non-zero closed function;
* `com_self`: two elements over the same `V_i` commute when the braiding of `V_i` is trivial on
  every channel that carries a closed function.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §6
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {w : V → V → K} {δ ε : K} {T : MarkovTower δ ε} (H : GraphAction T A w)
  (hε : δ * ε = 1) (v : V)
  {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))

/-- **The linear presheaf algebra of closed functions.** -/
noncomputable def pathLinAlg : LinPresheafAlgebra K (TLMonObj T hε) where
  toLinPresheaf := pathLin H hε v
  mul {X Y} := LinearMap.mk₂ K (fun (l : elems H hε v X) (m : elems H hε v Y) =>
      ((pathAlg H hε v hμ).mul l m : elems H hε v (X ⊗ Y)))
    (fun _ _ _ => Subtype.ext (funext fun _ => add_mul _ _ _))
    (fun _ _ _ => Subtype.ext (prod_smul_left _ _ _ _))
    (fun _ _ _ => Subtype.ext (funext fun _ => mul_add _ _ _))
    (fun _ _ _ => Subtype.ext (prod_smul_right _ _ _ _))
  one := (pathAlg H hε v hμ).one
  res_mul := (pathAlg H hε v hμ).res_mul
  assoc := (pathAlg H hε v hμ).assoc
  one_mul := (pathAlg H hε v hμ).one_mul
  mul_one := (pathAlg H hε v hμ).mul_one

theorem toAlg_pathLinAlg : (pathLinAlg H hε v hμ).toAlg = pathAlg H hε v hμ := rfl

variable {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
  {q ι : K} (hq : IsUnit q) (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1)
  (h0 : qint δ (k + 2) = 0) (hz : (-q ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2)))
  {t : ℕ → ℕ}
  (hF : ∀ i (hi : i ≤ k), Nonempty (elems H hε v (obj T hε hU i (by omega)) ≃ₗ[K] (Fin (t i) → K)))

include hF in
/-- There is no element over a `V_l` with `t l = 0`. -/
theorem elems_eq_zero {l : ℕ} (hl : l ≤ k) (ht : t l = 0)
    (x : elems H hε v (obj T hε hU l (by omega))) : x = 0 := by
  obtain ⟨e⟩ := hF l hl
  haveI : IsEmpty (Fin (t l)) := by rw [ht]; infer_instance
  exact e.injective (Subsingleton.elim _ _)

include hq hδ hι h0 hz hℓ hF in
/-- **Elements are determined on the channels** that carry a non-zero element. -/
theorem ext_channels {X : TLMonObj T hε} {x y : (pathLinAlg H hε v hμ).obj X}
    (h : ∀ l (hl : l ≤ k), t l ≠ 0 → ∀ f : obj T hε hU l (by omega) ⟶ X,
      (pathLinAlg H hε v hμ).res f x = (pathLinAlg H hε v hμ).res f y) : x = y := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  obtain ⟨J, _, a, b, hab⟩ := IsModularFamily.exists_sum_of_mem_factoring (hM.dominates X)
  refine (pathLinAlg H hε v hμ).ext_of_dominated (J := Fin (k + 1) × J)
    (W := fun j => obj T hε hU j.1 (by omega)) (fun j => b j.1 j.2) (fun j => a j.1 j.2)
    (by rw [Fintype.sum_prod_type]; exact hab.symm) fun j => ?_
  by_cases ht : t j.1 = 0
  · exact (elems_eq_zero H hε v hU hF j.1.is_le ht _).trans
      (elems_eq_zero H hε v hU hF j.1.is_le ht _).symm
  · exact h j.1 j.1.is_le ht _

include h0 hz hℓ hF in
/-- **Elements over the same `V_i` commute** when the braiding is trivial on every channel `V_{2m}`
of `V_i ⊗ V_i` with `t (2m) ≠ 0`. -/
theorem com_self (hk : 2 ≤ k) (he : ∀ l ≤ k, l % 2 = 1 → t l = 0) {i : ℕ} (hi : 1 ≤ i) (hik : i ≤ k)
    (hρ : ∀ m ≤ i, i + m ≤ k → t (2 * m) ≠ 0 →
      (-1) ^ (i - m) * (ι * q) ^ (2 * m * (m + 1)) = (ι * q) ^ (i * (i + 2)))
    (u : (pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (pathLinAlg H hε v hμ).Com u u := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  refine ext_channels H hε v hμ hU hq hδ hι h0 hz hℓ hF fun l hl htl f => ?_
  obtain ⟨m, rfl⟩ : ∃ m, l = 2 * m := by
    by_contra h
    exact htl (he l hl (by by_contra h'; exact h ⟨l / 2, by omega⟩))
  rw [← LinPresheaf.res_comp]
  by_cases hm : m ≤ i ∧ i + m ≤ k
  · have h1 := braiding_channel (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ hk hi hm.1 hm.2 f
    rw [hρ m hm.1 hm.2 htl] at h1
    have hu := (((curl_mul hq hι).1).pow (i * (i + 2))).smul_left_cancel.1 h1
    rw [hu]
  · obtain ⟨e⟩ := nonempty_hom_obj_tensor (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ i hik i
      (by omega) (2 * m) (by omega)
    have hf : fusionN k i i (2 * m) = 0 := by
      unfold fusionN; rw [if_neg (by omega)]
    haveI : IsEmpty (Fin (fusionN k i i (2 * m))) := by rw [hf]; infer_instance
    have hf0 : f = 0 := e.injective (Subsingleton.elim _ _)
    rw [hf0, Limits.zero_comp]

include h0 hz hℓ hF in
/-- The same for two different elements, when `t i ≤ 1`. -/
theorem com_same (hk : 2 ≤ k) (he : ∀ l ≤ k, l % 2 = 1 → t l = 0) {i : ℕ} (hi : 1 ≤ i) (hik : i ≤ k)
    (hti : t i ≤ 1) (hρ : ∀ m ≤ i, i + m ≤ k → t (2 * m) ≠ 0 →
      (-1) ^ (i - m) * (ι * q) ^ (2 * m * (m + 1)) = (ι * q) ^ (i * (i + 2)))
    (x y : (pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (pathLinAlg H hε v hμ).Com x y := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  obtain ⟨e⟩ := hF i hik
  obtain ⟨g, hg⟩ : ∃ g : elems H hε v (obj T hε hU i (by omega)), ∀ x, ∃ c : K, x = c • g := by
    refine ⟨e.symm fun _ => 1, fun x => ?_⟩
    by_cases h : t i = 0
    · exact ⟨0, (elems_eq_zero H hε v hU hF hik h x).trans (zero_smul K _).symm⟩
    · refine ⟨e x ⟨0, Nat.pos_of_ne_zero h⟩, e.injective (funext fun a => ?_)⟩
      rw [map_smul, LinearEquiv.apply_symm_apply, Pi.smul_apply, smul_eq_mul, mul_one]
      exact congrArg (e x) (Fin.ext (by have := a.2; show a.1 = 0; omega))
  obtain ⟨a, rfl⟩ := hg x
  obtain ⟨b, rfl⟩ := hg y
  exact ((com_self H hε v hμ hU hq hδ hι h0 hz hℓ hF hk he hi hik hρ g).smul_left a).smul_right b

/-- Every element commutes with the elements over the unit object. -/
theorem com_zero {X : TLMonObj T hε} (x : (pathLinAlg H hε v hμ).obj X)
    (y : (pathLinAlg H hε v hμ).obj (𝟙_ (TLMonObj T hε))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (pathLinAlg H hε v hμ).Com x y ∧ (pathLinAlg H hε v hμ).Com y x := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  obtain ⟨e⟩ := elems_unit H hε v
  obtain ⟨a, rfl⟩ := (pathLinAlg H hε v hμ).exists_smul_one
    (e.trans (LinearEquiv.funUnique (Fin 1) K K)) y
  exact ⟨(LinPresheafAlgebra.com_one x).smul_right a, (LinPresheafAlgebra.one_com x).smul_left a⟩

/-! ### Elements over different summands -/

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
include hq hδ hι h0 hz hℓ in
/-- If only one `V_l` occurs in `V_i ⊗ V_j`, and once, then the two are isomorphic. -/
theorem channel_iso {i j l : ℕ} (hi : i ≤ k) (hj : j ≤ k) (hl : l ≤ k)
    (h1 : fusionN k i j l = 1) (h2 : ∀ m ≤ k, m ≠ l → fusionN k i j m = 0) :
    Nonempty (obj T hε hU l (by omega) ≅ obj T hε hU i (by omega) ⊗ obj T hε hU j (by omega)) := by
  obtain ⟨f, r, hfr, hs⟩ := isSumOf_obj_tensor (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
    ⟨i, by omega⟩ ⟨j, by omega⟩
  let a : Fin (fusionN k i j l) := ⟨0, by omega⟩
  refine ⟨⟨f ⟨l, by omega⟩ a, r ⟨l, by omega⟩ a, by rw [hfr, if_pos rfl], ?_⟩⟩
  rw [← hs, Finset.sum_eq_single (⟨l, by omega⟩ : Fin (k + 1))]
  · haveI : Subsingleton (Fin (fusionN k i j l)) := by rw [h1]; infer_instance
    exact (Fintype.sum_subsingleton
      (fun b => r ⟨l, by omega⟩ b ≫ f ⟨l, by omega⟩ b) a).symm
  · intro m _ hm
    have h3 := h2 m m.is_le fun e => hm (Fin.ext e)
    refine Finset.sum_eq_zero fun b _ => absurd b.2 ?_
    show ¬ b.1 < fusionN k i j m
    omega
  · simp

include hq hδ hι h0 hz hℓ hF in
/-- **Commutation is symmetric** when the twists of the summands are trivial. -/
theorem com_symm (he : ∀ l ≤ k, t l ≠ 0 → l % 2 = 0 ∧ (ι * q) ^ (l * (l + 2)) = 1)
    {i j : ℕ} (hi : i ≤ k) (hj : j ≤ k)
    {x : (pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega))}
    {y : (pathLinAlg H hε v hμ).obj (obj T hε hU j (by omega))}
    (h : letI := braidedCategory (T := T) (hε := hε) hq hδ hι
      (pathLinAlg H hε v hμ).Com x y) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (pathLinAlg H hε v hμ).Com y x := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hθ : ∀ l (hl : l ≤ k), t l ≠ 0 →
      BalancedCategory.twist (obj T hε hU l (by omega)) = 𝟙 _ := fun l hl htl => by
    have h3 := twist_obj (T := T) (hε := hε) hq hδ hι hU l hl
    obtain ⟨hl2, hB⟩ := he l hl htl
    have h4 : ι ^ (l * l) * q ^ (l * (l + 2)) = 1 := by
      obtain ⟨j, rfl⟩ : ∃ j, l = 2 * j := ⟨l / 2, by omega⟩
      rw [← hB, mul_pow]
      congr 1
      rw [show 2 * j * (2 * j + 2) = 2 * j * (2 * j) + 2 * (2 * j) by ring, pow_add, pow_mul ι 2,
        hι, Even.neg_one_pow (even_two_mul j), mul_one]
    rwa [h4, one_smul] at h3
  by_cases hti : t i = 0
  · have : x = 0 := elems_eq_zero H hε v hU hF hi hti x
    subst this
    show LinPresheaf.res _ _ _ = _
    simp
  by_cases htj : t j = 0
  · have : y = 0 := elems_eq_zero H hε v hU hF hj htj y
    subst this
    show LinPresheaf.res _ _ _ = _
    simp
  refine ext_channels H hε v hμ hU hq hδ hι h0 hz hℓ hF fun l hl htl f => ?_
  have h1 := BalancedCategory.twist_naturality f
  rw [hθ l hl htl, Category.id_comp, BalancedCategory.twist_tensor, hθ i hi hti, hθ j hj htj] at h1
  have h2 : (pathLinAlg H hε v hμ).res (β_ (obj T hε hU i _) (obj T hε hU j _)).hom _ = _ := h
  rw [← h2, ← LinPresheaf.res_comp, ← LinPresheaf.res_comp]
  exact congrArg (fun g => (pathLinAlg H hε v hμ).res g _) (by simpa using h1.symm)

/-! ### Cups, loops and pairings of the summands -/

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
include hq hδ hι h0 hz hℓ in
/-- When the twist of `V_i` is trivial and `i` is even, every cup of `V_i` is symmetric. -/
theorem cup_symm (hk : 2 ≤ k) {i : ℕ} (hik : i ≤ k) (hi2 : i % 2 = 0)
    (hB : (ι * q) ^ (i * (i + 2)) = 1)
    (f : 𝟙_ (TLMonObj T hε) ⟶ obj T hε hU i (by omega) ⊗ obj T hε hU i (by omega)) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    f ≫ (β_ (obj T hε hU i (by omega)) (obj T hε hU i (by omega))).hom = f := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · obtain ⟨c, hc⟩ := end_unit (f ≫ (λ_ (𝟙_ (TLMonObj T hε))).hom)
    have hf : f = c • (λ_ (𝟙_ (TLMonObj T hε))).inv := by
      rw [← cancel_mono (λ_ (𝟙_ (TLMonObj T hε))).hom, hc, Linear.smul_comp, Iso.inv_hom_id]
    have h1 : (λ_ (𝟙_ (TLMonObj T hε))).inv ≫
        (β_ (𝟙_ (TLMonObj T hε)) (𝟙_ (TLMonObj T hε))).hom = (λ_ (𝟙_ (TLMonObj T hε))).inv := by
      simp [unitors_inv_equal]
    rw [hf, Linear.smul_comp]
    exact congrArg _ h1
  · have h1 := braiding_channel (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ (m := 0) hk hi
      (by omega) (by omega) f
    rw [hB, one_smul, Nat.sub_zero, Even.neg_one_pow (Nat.even_iff.2 hi2)] at h1
    simpa using h1

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
include hq hδ hι h0 hz hℓ in
/-- When the twist of `V_i` is trivial, the loop value of every self-duality is `[i+1]`. -/
theorem loop_obj (hk : 2 ≤ k) {i : ℕ} (hik : i ≤ k) (hi2 : i % 2 = 0)
    (hB : (ι * q) ^ (i * (i + 2)) = 1)
    [ExactPairing (obj T hε hU i (by omega)) (obj T hε hU i (by omega))] :
    η_ (obj T hε hU i _) (obj T hε hU i _) ≫ ε_ (obj T hε hU i _) (obj T hε hU i _) =
        qint δ (i + 1) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have h1 := RibbonTrace.trR_eq_pairing (obj T hε hU i _) (𝟙 (obj T hε hU i _))
  have h2 : RibbonTrace.dimR (obj T hε hU i _) = _ :=
    dimR_obj (T := T) (hε := hε) hU hq hδ hι i (by omega)
  have h3 := twist_obj (T := T) (hε := hε) hq hδ hι hU i hik
  have h4 : ι ^ (i * i) * q ^ (i * (i + 2)) = 1 := by
    obtain ⟨j, rfl⟩ : ∃ j, i = 2 * j := ⟨i / 2, by omega⟩
    rw [← hB, mul_pow]
    congr 1
    rw [show 2 * j * (2 * j + 2) = 2 * j * (2 * j) + 2 * (2 * j) by ring, pow_add, pow_mul ι 2, hι,
      Even.neg_one_pow (even_two_mul j), mul_one]
  rw [h4, one_smul] at h3
  rw [← h2, RibbonTrace.dimR, h1, h3, Category.comp_id, id_whiskerRight, Category.id_comp,
    ← Category.assoc, cup_symm hε hU hq hδ hι h0 hz hℓ hk hik hi2 hB]

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
include hq hδ hι h0 hz hℓ in
/-- There is no pairing between different members. -/
theorem pairing_eq_zero {i j : ℕ} (hi : i ≤ k) (hj : j ≤ k) (hij : i ≠ j)
    [ExactPairing (obj T hε hU i (by omega)) (obj T hε hU i (by omega))]
    (f : obj T hε hU i (by omega) ⊗ obj T hε hU j (by omega) ⟶ 𝟙_ (TLMonObj T hε)) : f = 0 := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  refine (tensorLeftHomEquiv (obj T hε hU j _) (obj T hε hU i _)
    (obj T hε hU i _) (𝟙_ _)).injective ?_
  have h : ∀ g : obj T hε hU j (by omega) ⟶ obj T hε hU i (by omega) ⊗ 𝟙_ (TLMonObj T hε),
      g = 0 := fun g => by
    have h1 := hM.hom_eq_zero (i := ⟨j, by omega⟩) (j := ⟨i, by omega⟩)
      (fun e => hij (Fin.mk.inj_iff.1 e).symm) (g ≫ (ρ_ _).hom)
    rw [← cancel_mono (ρ_ _).hom, h1, Limits.zero_comp]
  rw [h (tensorLeftHomEquiv _ _ _ _ f), h (tensorLeftHomEquiv _ _ _ _ 0)]

include hq hδ hι h0 hz hℓ hF in
/-- Every generator over a summand pairs with itself to the unit. -/
theorem exists_pair_self {i : ℕ} (hi : i ≤ k) (hti : t i ≠ 0)
    (u : elems H hε v (obj T hε hU i (by omega)))
    (hu : ∀ x : elems H hε v (obj T hε hU i (by omega)), ∃ c : K, x = c • u) :
    ∃ c : 𝟙_ (TLMonObj T hε) ⟶ obj T hε hU i (by omega) ⊗ obj T hε hU i (by omega),
      (pathAlg H hε v hμ).res c ((pathAlg H hε v hμ).mul u u) = (pathAlg H hε v hμ).one := by
  rcases i with _ | n
  · let F := pathLinAlg H hε v hμ
    obtain ⟨c, hc⟩ := hu F.one
    let u' : F.obj (𝟙_ (TLMonObj T hε)) := u
    have hc' : F.one = c • u' := hc
    refine ⟨(c * c) • (λ_ (𝟙_ (TLMonObj T hε))).inv, ?_⟩
    show F.res ((c * c) • (λ_ (𝟙_ (TLMonObj T hε))).inv) (F.mul u' u') = F.one
    have h1 : F.res (λ_ (𝟙_ (TLMonObj T hε))).inv (F.mul F.one F.one) = F.one := by
      rw [← F.one_mul, ← F.res_comp, Iso.inv_hom_id, F.res_id]
    conv_rhs => rw [← h1, hc']
    rw [F.res_smul]
    simp only [map_smul, LinearMap.smul_apply, smul_smul]
  · obtain ⟨e⟩ := hF (n + 1) hi
    let o : Fin (t (n + 1)) := ⟨0, Nat.pos_of_ne_zero hti⟩
    let φ₀ : elems H hε v (obj T hε hU (n + 1) (by omega)) →ₗ[K] K :=
      (LinearMap.proj o).comp e.toLinearMap
    obtain ⟨c, hc⟩ := hu (e.symm fun _ => 1)
    refine exists_pair (T := T) (hε := hε) hU H v hμ hq hδ hι h0 hz hℓ n hi u hu (c • φ₀) ?_
    have h1 := congrArg φ₀ hc
    rw [map_smul] at h1
    rw [LinearMap.smul_apply, ← h1]
    show e (e.symm fun _ => 1) o = 1
    rw [LinearEquiv.apply_symm_apply]

/-! ### The direct sum is commutative and separable -/

include h0 hz hℓ hF in
/-- **Commutative and separable.** Let `B` be the direct sum of the `V_l` with `t l = 1`, with the
product of closed functions. If elements over any two summands commute, then `B` is commutative.
If moreover the twists of the summands are trivial and the sum of the dimensions `[l+1]` is a unit,
then `B` is separable. -/
theorem comm_and_separable (hk : 2 ≤ k) (ht0 : t 0 = 1) (ht : ∀ i ≤ k, t i ≤ 1)
    (he : ∀ l ≤ k, t l ≠ 0 → l % 2 = 0 ∧ (ι * q) ^ (l * (l + 2)) = 1)
    (hc : letI := braidedCategory (T := T) (hε := hε) hq hδ hι
      ∀ i (hi : i ≤ k) j (hj : j ≤ k), t i ≠ 0 → t j ≠ 0 →
        ∀ (x : (pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega)))
          (y : (pathLinAlg H hε v hμ).obj (obj T hε hU j (by omega))),
          (pathLinAlg H hε v hμ).Com x y)
    {d : K} (hd : d * ∑ l : Fin (k + 1), (t l : K) * qint δ (l + 1) = 1)
    {B : TLMonObj T hε}
    (hB : IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B fun l => t l)
    (R : (pathAlg H hε v hμ).Rep B) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    letI := R.monObj
    IsCommMonObj B ∧ SeparableAlgebra.Separable B := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  letI := R.monObj
  obtain ⟨i, r, hir, hs⟩ := hB
  have hs' : ∑ j : Σ l : Fin (k + 1), Fin (t l), r j.1 j.2 ≫ i j.1 j.2 = 𝟙 B := by
    rw [Fintype.sum_sigma]; exact hs
  have htne : ∀ j : Σ l : Fin (k + 1), Fin (t l), t j.1 ≠ 0 := fun j h => by
    have := j.2.2; omega
  refine ⟨(pathLinAlg H hε v hμ).isCommMonObj (J := Σ l : Fin (k + 1), Fin (t l))
    (W := fun j => obj T hε hU j.1 (by omega)) R (fun j => i j.1 j.2) (fun j => r j.1 j.2) hs'
    fun j j' => hc _ j.1.is_le _ j'.1.is_le (htne j) (htne j') _ _, ?_⟩
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  rcases subsingleton_or_nontrivial K with hK | hK
  · have hz : ∀ {X Y : TLMonObj T hε} (f g : X ⟶ Y), f = g := fun f g => by
      rw [← one_smul K f, ← one_smul K g, Subsingleton.elim (1 : K) 0, zero_smul, zero_smul]
    exact ⟨0, hz _ _, hz _ _, hz _ _⟩
  let W : (Σ l : Fin (k + 1), Fin (t l)) → TLMonObj T hε := fun j => obj T hε hU j.1 (by omega)
  letI P : ∀ j, ExactPairing (W j) (W j) := fun j =>
    (selfDual (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ j.1.is_le).some
  have hone : ∀ (l : Fin (k + 1)) (a b : Fin (t l)), a = b := fun l a b => Fin.ext (by
    have := ht l l.is_le; have := a.2; have := b.2; omega)
  obtain ⟨e⟩ := elems_unit H hε v
  refine (pathLinAlg H hε v hμ).separable (J := Σ l : Fin (k + 1), Fin (t l))
    (W := W) R (fun j => i j.1 j.2) (fun j => r j.1 j.2)
    (fun j => by rw [hir, if_pos rfl]) hs' (fun j g => ?_) (fun j j' h f => ?_)
    (fun a b h => (end_obj (T := T) (hε := hε) hU 0 (by omega)).1 h) ⟨0, ⟨0, by
      show 0 < t 0; omega⟩⟩ (Iso.refl _)
    (e.trans (LinearEquiv.funUnique (Fin 1) K K)) (fun j => ?_) (fun j => qint δ (j.1 + 1))
    (fun j => loop_obj hε hU hq hδ hι h0 hz hℓ hk j.1.is_le (he _ j.1.is_le (htne j)).1
      (he _ j.1.is_le (htne j)).2) (d := d) ?_
  · obtain ⟨a, ha⟩ := (hM.simple j.1).2 g
    exact ⟨a, ha.symm⟩
  · refine pairing_eq_zero hε hU hq hδ hι h0 hz hℓ j.1.is_le j'.1.is_le (fun e => h ?_) f
    obtain ⟨l, a⟩ := j
    obtain ⟨l', a'⟩ := j'
    obtain rfl : l = l' := Fin.ext e
    rw [hone l a a']
  · refine exists_pair_self H hε v hμ hU hq hδ hι h0 hz hℓ hF j.1.is_le (htne j) _ fun x => ?_
    obtain ⟨f, hf⟩ := (R.bij (obj T hε hU j.1 (by omega))).2 x
    obtain ⟨a, ha⟩ := (hM.simple j.1).2 (f ≫ r j.1 j.2)
    have h1 : f = a • i j.1 j.2 := by
      conv_lhs => rw [← Category.comp_id f, ← hs', Preadditive.comp_sum]
      rw [Finset.sum_eq_single j]
      · rw [← Category.assoc, ← ha, Linear.smul_comp, Category.id_comp]
      · intro j' _ hj'
        rw [← Category.assoc, hM.hom_eq_zero (i := j.1) (j := j'.1) (fun e => hj' ?_) (f ≫ _),
          Limits.zero_comp]
        obtain ⟨l, a⟩ := j
        obtain ⟨l', a'⟩ := j'
        obtain rfl : l = l' := e
        rw [hone l a a']
      · simp
    refine ⟨a, ?_⟩
    rw [← hf, h1]
    exact (pathLin H hε v).res_smul a _ R.u
  · rw [← hd, Fintype.sum_sigma]
    congr 1
    refine Finset.sum_congr rfl fun l _ => ?_
    simp

end QOU.HeckeTemperleyLieb.TLPathPresheaf
