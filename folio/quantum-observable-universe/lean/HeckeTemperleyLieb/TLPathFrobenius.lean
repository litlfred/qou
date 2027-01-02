import HeckeTemperleyLieb.TLPathPairing

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The generators of the closed functions pair to a unit

* `hom_incl`: every morphism `V_{n+1} ⟶ [n]` is a multiple of the inclusion;
* `selfDual`: `V_i` is isomorphic to its dual;
* `exists_pair`: for a generator `u` of the closed functions over `V_{n+1}` there is a morphism
  `c : 1 ⟶ V_{n+1} ⊗ V_{n+1}` along which `u · u` restricts to the unit.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §1 and §6
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided

/-- If all morphisms from a self-dual `W` to `X` are multiples of a split inclusion `i`, then every
morphism `1 ⟶ W ⊗ X` sees only the summand `W` of `X`. -/
theorem comp_retract_eq {K : Type*} [CommRing K] {C : Type*} [Category C] [Preadditive C]
    [Linear K C] [MonoidalCategory C] {W X : C} [ExactPairing W W] (i : W ⟶ X) (r : X ⟶ W)
    (hir : i ≫ r = 𝟙 W) (hh : ∀ h : W ⟶ X, ∃ c : K, h = c • i) (f : 𝟙_ C ⟶ W ⊗ X) :
    f ≫ W ◁ (r ≫ i) = f := by
  obtain ⟨h, rfl⟩ := (tensorLeftHomEquiv (𝟙_ _) W W X).surjective f
  rw [← tensorLeftHomEquiv_naturality]
  congr 1
  obtain ⟨c, hc⟩ := hh ((ρ_ W).inv ≫ h)
  have h1 : h = (ρ_ W).hom ≫ (c • i) := by rw [← hc, Iso.hom_inv_id_assoc]
  rw [h1, Category.assoc, Linear.smul_comp, ← Category.assoc i, hir, Category.id_comp]

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {k : ℕ}
  (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))

theorem mul_jw_scalar {n : ℕ} (hS : JWSpec δ n) (y : TLFin K δ n) :
    ∃ c : K, y * jw δ n = c • jw δ n := by
  induction mem_adjoin_e y using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    exact ⟨0, by rw [hS.2.1, zero_smul]⟩
  | algebraMap r => exact ⟨r, by rw [Algebra.smul_def]⟩
  | add x y _ _ hx hy =>
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    exact ⟨a + b, by rw [add_mul, ha, hb, add_smul]⟩
  | mul x y _ _ hx hy =>
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    exact ⟨b * a, by rw [mul_assoc, hb, mul_smul_comm, ha, smul_smul]⟩

/-- Every morphism `V_{n+1} ⟶ [n]` is a multiple of the inclusion. -/
theorem hom_incl (n : ℕ) (hn : n + 1 ≤ k + 1)
    (h : obj T hε hU (n + 1) hn ⟶ (inclG T hε).obj (GObj.mk n)) :
    ∃ c : K, h = c • toIncl (obj T hε hU (n + 1) hn) := by
  obtain ⟨y, hy⟩ := exists_glE (T := T) (hε := hε) n h.f
  obtain ⟨c, hc⟩ := mul_jw_scalar (jw_spec_of_isUnit δ n fun j hj => hU j (by omega)) y
  refine ⟨c, TLMonHom.ext ?_⟩
  have h1 : (obj T hε hU (n + 1) hn).p ≫ h.f = h.f := h.comm_left
  rw [← h1, hy]
  show glE T hε n (jw δ n) ≫ glE T hε n y = c • glE T hε n (jw δ n)
  rw [glE_comp, hc, glE_smul]

section Dual

variable {q ι : K} (hq : IsUnit q) (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1)
  (h0 : qint δ (k + 2) = 0) (hz : (-q ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2)))
include hq hδ hι h0 hz hℓ

theorem hom_unit_tensor {i j : ℕ} (hi : i ≤ k) (hj : j ≤ k) (hij : i ≠ j)
    (f : 𝟙_ (TLMonObj T hε) ⟶ obj T hε hU i (by omega) ⊗ obj T hε hU j (by omega)) : f = 0 := by
  obtain ⟨e⟩ := nonempty_hom_obj_tensor (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ i hi j
    (by omega) 0 (by omega)
  haveI : IsEmpty (Fin (fusionN k i j 0)) := by
    have : fusionN k i j 0 = 0 := by unfold fusionN; rw [if_neg (by omega)]
    rw [this]; infer_instance
  exact e.injective (Subsingleton.elim _ _)

/-- `V_i` is its own dual. -/
theorem selfDual [Nontrivial K] {i : ℕ} (hi : i ≤ k) :
    Nonempty (ExactPairing (obj T hε hU i (by omega)) (obj T hε hU i (by omega))) := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  obtain ⟨j, ⟨e⟩⟩ := hM.dual_mem ⟨i, by omega⟩
  letI P : ExactPairing (obj T hε hU i (by omega)) (obj T hε hU j (by omega)) :=
    exactPairingCongrRight e
  by_cases hij : i = j
  · have : obj T hε hU i (by omega) = obj T hε hU j (by omega) := by congr 1
    exact ⟨exactPairingCongrRight (eqToIso this)⟩
  · exfalso
    have h1 := hom_unit_tensor (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ hi j.is_le hij
      P.coevaluation'
    have h2 := P.evaluation_coevaluation'
    rw [h1, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp] at h2
    have h3 : 𝟙 (obj T hε hU i (by omega)) = 0 := by
      have := congrArg (fun f => (λ_ _).inv ≫ f ≫ (ρ_ _).hom) h2
      simpa using this.symm
    have h4 := (end_obj (T := T) (hε := hε) hU i hi).1 (a₁ := 1) (a₂ := 0) (by
      show (1 : K) • 𝟙 _ = (0 : K) • 𝟙 _
      rw [h3, smul_zero, smul_zero])
    exact one_ne_zero h4

/-- A morphism `1 ⟶ V ⊗ [n]` sees only the summand `V = V_{n+1}` of `[n]`. -/
theorem comp_compl_eq_zero [Nontrivial K] (n : ℕ) (hn : n + 1 ≤ k)
    (f : 𝟙_ (TLMonObj T hε) ⟶
      obj T hε hU (n + 1) (by omega) ⊗ (inclG T hε).obj (GObj.mk n)) :
    f ≫ obj T hε hU (n + 1) (by omega) ◁ (fromIncl (obj T hε hU (n + 1) (by omega)) ≫
      toIncl (obj T hε hU (n + 1) (by omega))) = f := by
  obtain ⟨P⟩ := selfDual (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ hn
  exact comp_retract_eq (K := K) (toIncl _) (fromIncl _) (toIncl_fromIncl _)
    (hom_incl hU n _) f

end Dual

/-! ### The generators pair to the unit -/

variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {w : V → V → K} (H : GraphAction T A w) (v : V)
  {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))
  {q ι : K} (hq : IsUnit q) (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1)
  (h0 : qint δ (k + 2) = 0) (hz : (-q ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2)))

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem ext_apply (hA : ∀ a b, A a b → A b a) {n : ℕ} (h : Path A n) (t : ℕ) (ht : t < n + 2) :
    (ext hA h).1 t = h.1 ⟨t, ht⟩ := dif_pos ht

/-- The indicator function of the paths that start with the finite path `h`. -/
def startInd (K : Type*) [CommRing K] {n : ℕ} (h : Path A n) : IPath A → K :=
  fun p => if tr n p = h then 1 else 0

omit [Fintype V] [DecidableRel A] in
theorem closed_startInd {n : ℕ} (h : {h : Path A n // Ends (· = v) v h}) :
    Closed v (n + 1) (startInd K h.1) := by
  refine ⟨fun p q h1 => ?_, fun p hp => ?_⟩
  · have : tr n p = tr n q := Subtype.ext (funext fun t => h1 t.1 (by omega))
    unfold startInd; rw [this]
  · unfold startInd at hp
    split_ifs at hp with h1
    · have h2 := h.2
      rw [← h1] at h2
      exact h2
    · exact absurd rfl hp

/-- A closed function is the sum of its values on the finite closed paths. -/
theorem eq_sum_startInd (hA : ∀ a b, A a b → A b a) {n : ℕ} {l : IPath A → K}
    (hl : Closed v (n + 1) l) : l = ∑ h : {h : Path A n // Ends (· = v) v h},
      l (ext hA h.1) • startInd K h.1 := by
  funext p
  rw [Finset.sum_apply]
  have e : ∀ h : {h : Path A n // Ends (· = v) v h}, (l (ext hA h.1) • startInd K h.1) p =
      l (ext hA h.1) * if tr n p = h.1 then 1 else 0 := fun h => rfl
  simp_rw [e]
  by_cases hp : Ends (· = v) v (tr n p)
  · rw [sum_eq_single ⟨tr n p, hp⟩]
    · rw [if_pos rfl, mul_one]
      exact hl.1 _ _ fun t ht => (ext_apply hA (tr n p) t (by omega)).symm
    · intro h _ hh
      rw [if_neg fun e => hh (Subtype.ext e.symm), mul_zero]
    · simp
  · rw [sum_eq_zero]
    · by_contra h1; exact hp (hl.2 p h1)
    · intro h _
      rw [if_neg fun e => hp (by rw [e]; exact h.2), mul_zero]

/-- A function on which a functional takes the value `1` has a partner that pairs with it to the
unit. -/
theorem exists_partner (n : ℕ) (W : TLMonObj T hε) (i : W ⟶ (inclG T hε).obj (GObj.mk n))
    (r : (inclG T hε).obj (GObj.mk n) ⟶ W) (hir : i ≫ r = 𝟙 W) (u : elems H hε v W)
    (φ : elems H hε v W →ₗ[K] K) (hφ : φ u = 1) :
    ∃ (c : 𝟙_ (TLMonObj T hε) ⟶
        (inclG T hε).obj (GObj.mk n) ⊗ (inclG T hε).obj (GObj.mk n))
      (m : elems H hε v ((inclG T hε).obj (GObj.mk n))),
      (pathAlg H hε v hμ).res c ((pathAlg H hε v hμ).mul ((pathAlg H hε v hμ).res r u) m) =
        (pathAlg H hε v hμ).one := by
  let F := pathAlg H hε v hμ
  let X := (inclG T hε).obj (GObj.mk n)
  obtain ⟨c₀, hc₀⟩ := nest_pairing (T := T) H hε hμ v n
  let c : 𝟙_ (TLMonObj T hε) ⟶ X ⊗ X := ⟨vacIdem ≫ c₀, by
    show vacIdem ≫ (vacIdem ≫ c₀) ≫ tensHom (𝟙 _) (𝟙 _) = _
    rw [tensHom_id, Category.comp_id, ← Category.assoc, vacIdem_idem]⟩
  -- the values of the functional
  have hd : ∀ h : {h : Path A n // Ends (· = v) v h},
      (startInd K h.1 : IPath A → K) ∈ elems H hε v X := fun h =>
    ⟨closed_startInd v h, gMap_id H hε _ _⟩
  let L := pathLin H hε v
  let l : elems H hε v X := L.res r u
  have hl : l = ∑ h : {h : Path A n // Ends (· = v) v h}, l.1 (ext H.symm h.1) • ⟨_, hd h⟩ :=
    Subtype.ext ((eq_sum_startInd v H.symm l.2.1).trans (by
      rw [AddSubmonoidClass.coe_finset_sum]; rfl))
  have h1 : ∑ h : {h : Path A n // Ends (· = v) v h},
      l.1 (ext H.symm h.1) * φ (L.res i ⟨_, hd h⟩) = 1 := by
    have : φ (L.res i l) = 1 := by
      show φ (L.res i (L.res r u)) = 1
      rw [← L.res_comp, hir, L.res_id, hφ]
    refine Eq.trans ?_ this
    conv_rhs => rw [hl]
    rw [map_sum, map_sum]
    exact sum_congr rfl fun h _ => by rw [map_smul, map_smul, smul_eq_mul]
  have hg : ∀ h : {h : Path A n // Ends (· = v) v h},
      (ext H.symm h.1).1 0 = v ∧ (ext H.symm h.1).1 (n + 1) = v := fun h =>
    ⟨(ext_apply H.symm h.1 0 (by omega)).trans h.2.1,
      (ext_apply H.symm h.1 (n + 1) (by omega)).trans h.2.2⟩
  choose Wt hWt using fun h => hc₀ (ext H.symm h.1) (hg h).1 (hg h).2
  have hr : ∀ h : {h : Path A n // Ends (· = v) v h},
      revInd K (n + 1) (ext H.symm h.1) ∈ elems H hε v X := fun h =>
    ⟨closed_revInd (n := n + 1) (hg h).1 (hg h).2, gMap_id H hε _ _⟩
  -- the partner of `l`
  let m : elems H hε v X := ∑ h : {h : Path A n // Ends (· = v) v h},
    (φ (L.res i ⟨_, hd h⟩) * ((Wt h)⁻¹ : Kˣ)) • ⟨_, hr h⟩
  refine ⟨c, m, Subtype.ext ?_⟩
  show gMap H hε (vacIdem ≫ c₀) (prod (n + 1) l.1 m.1) = eta K A v
  have e1 : prod (n + 1) l.1 m.1 = ∑ h, (φ (L.res i ⟨_, hd h⟩) * ((Wt h)⁻¹ : Kˣ)) •
      prod (n + 1) l.1 (revInd K (n + 1) (ext H.symm h.1)) := by
    funext p
    show l.1 p * m.1 _ = _
    simp only [m]
    rw [AddSubmonoidClass.coe_finset_sum, Finset.sum_apply, Finset.mul_sum, Finset.sum_apply]
    refine sum_congr rfl fun h _ => ?_
    show l.1 p * (_ * _) = _ * (l.1 p * _)
    ring
  rw [e1, map_sum]
  simp_rw [map_smul, hWt _ l.1 l.2.1, smul_smul]
  rw [← Finset.sum_smul]
  conv_rhs => rw [← one_smul K (eta K A v), ← h1]
  congr 1
  refine sum_congr rfl fun h _ => ?_
  have := (Wt h).inv_mul
  linear_combination (φ (L.res i ⟨_, hd h⟩) * l.1 (ext H.symm h.1)) * this

/-- The partner can be replaced by the generator itself. -/
theorem exists_pair_of_partner {W X : TLMonObj T hε} (i : W ⟶ X) (r : X ⟶ W)
    (u : elems H hε v W) (hu : ∀ x : elems H hε v W, ∃ c : K, x = c • u) (m : elems H hε v X)
    (c : 𝟙_ (TLMonObj T hε) ⟶ X ⊗ X)
    (h2 : (pathAlg H hε v hμ).res c ((pathAlg H hε v hμ).mul ((pathAlg H hε v hμ).res r u) m) =
      (pathAlg H hε v hμ).one)
    (h3 : (c ≫ r ▷ X) ≫ W ◁ (r ≫ i) = c ≫ r ▷ X) :
    ∃ c : 𝟙_ (TLMonObj T hε) ⟶ W ⊗ W,
      (pathAlg H hε v hμ).res c ((pathAlg H hε v hμ).mul u u) = (pathAlg H hε v hμ).one := by
  let F := pathAlg H hε v hμ
  let L := pathLin H hε v
  obtain ⟨x, hx⟩ := hu (L.res i m)
  refine ⟨x • (c ≫ (r ⊗ₘ r)), ?_⟩
  let y : elems H hε v (W ⊗ X) := F.mul u (F.res r u)
  have h5 : F.res (W ◁ (r ≫ i)) (F.mul u m) = (x • y : elems H hε v (W ⊗ X)) := by
    rw [← id_tensorHom, F.res_mul, F.res_id, F.res_comp]
    apply Subtype.ext
    show prod _ u.1 (gMap H hε r.f (L.res i m).1) = x • prod _ u.1 (gMap H hε r.f u.1)
    rw [hx]
    show prod _ u.1 (gMap H hε r.f (x • u.1)) = _
    rw [map_smul, prod_smul_right]
  have h4 : F.res (c ≫ r ▷ X) (x • y : elems H hε v (W ⊗ X)) = F.one := by
    rw [← h5, ← F.res_comp, h3, F.res_comp, ← tensorHom_id, F.res_mul, F.res_id]
    exact h2
  refine (L.res_smul x _ _).trans (Eq.trans ?_ (((L.res (c ≫ r ▷ X)).map_smul x y).symm.trans h4))
  congr 1
  show F.res (c ≫ (r ⊗ₘ r)) (F.mul u u) = F.res (c ≫ r ▷ X) (F.mul u (F.res r u))
  rw [F.res_comp, F.res_comp, F.res_mul, ← tensorHom_id, F.res_mul, F.res_id]

theorem exists_pair_of_split (n : ℕ) (W : TLMonObj T hε)
    (i : W ⟶ (inclG T hε).obj (GObj.mk n)) (r : (inclG T hε).obj (GObj.mk n) ⟶ W)
    (hir : i ≫ r = 𝟙 W)
    (h3 : ∀ f : 𝟙_ (TLMonObj T hε) ⟶ W ⊗ (inclG T hε).obj (GObj.mk n), f ≫ W ◁ (r ≫ i) = f)
    (u : elems H hε v W) (hu : ∀ x : elems H hε v W, ∃ c : K, x = c • u)
    (φ : elems H hε v W →ₗ[K] K) (hφ : φ u = 1) :
    ∃ c : 𝟙_ (TLMonObj T hε) ⟶ W ⊗ W,
      (pathAlg H hε v hμ).res c ((pathAlg H hε v hμ).mul u u) = (pathAlg H hε v hμ).one := by
  obtain ⟨c, m, h2⟩ := exists_partner H v hμ n W i r hir u φ hφ
  exact exists_pair_of_partner H v hμ i r u hu m c h2 (h3 _)

include hq hδ hι h0 hz hℓ in
/-- **A generator of the closed functions over `V_{n+1}` pairs with itself to the unit.** -/
theorem exists_pair (n : ℕ) (hn : n + 1 ≤ k)
    (u : elems H hε v (obj T hε hU (n + 1) (by omega)))
    (hu : ∀ x : elems H hε v (obj T hε hU (n + 1) (by omega)), ∃ c : K, x = c • u)
    (φ : elems H hε v (obj T hε hU (n + 1) (by omega)) →ₗ[K] K) (hφ : φ u = 1) :
    ∃ c : 𝟙_ (TLMonObj T hε) ⟶
        obj T hε hU (n + 1) (by omega) ⊗ obj T hε hU (n + 1) (by omega),
      (pathAlg H hε v hμ).res c ((pathAlg H hε v hμ).mul u u) = (pathAlg H hε v hμ).one := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · exact ⟨0, Subtype.ext (funext fun _ => Subsingleton.elim _ _)⟩
  have h3 := comp_compl_eq_zero (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ n hn
  have h1 := toIncl_fromIncl (obj T hε hU (n + 1) (by omega))
  have key := exists_pair_of_split H v hμ n (obj T hε hU (n + 1) (by omega))
    (toIncl (obj T hε hU (n + 1) (by omega))) (fromIncl (obj T hε hU (n + 1) (by omega)))
  have key2 := key h1
  have key3 := key2 h3
  exact key3 u hu φ hφ

end QOU.HeckeTemperleyLieb.TLPathPresheaf
