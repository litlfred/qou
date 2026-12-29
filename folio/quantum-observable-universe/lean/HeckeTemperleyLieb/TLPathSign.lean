import HeckeTemperleyLieb.TLPathCommutative

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# An invertible summand commutes with the others

Let `V_z`, `V_i` and `V_j` carry one closed function each, with `V_z ⊗ V_i ≅ V_j`, and suppose that
among the members that carry a closed function only `V_0`, `V_i` and `V_j` occur in `V_i ⊗ V_i`.

* `com_sign`: if `[i+1] - 1` is a unit, then the elements over `V_z` and `V_i` commute, and every
  element over `V_j` is a restriction of their product;
* `com_all`: then any two elements over `V_0`, `V_i`, `V_j`, `V_z` commute.

The generators `c` over `V_z` and `a` over `V_i` commute up to a scalar `s`. The product `a a` picks
up `s²` when `c` moves past it. On the channel `V_0` this gives `s² = 1`; on `V_i` and on `V_j` it
gives `(s² - s) a a = 0`. So `(s² - s) a a` is a multiple of the cap. Associativity of `a a a` then
says that `(s² - s) ([i+1] - 1) = 0`.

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
  {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
  {q ι : K} (hq : IsUnit q) (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1)
  (h0 : qint δ (k + 2) = 0) (hz : (-q ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2)))
  {t : ℕ → ℕ}
  (hF : ∀ i (hi : i ≤ k), Nonempty (elems H hε v (obj T hε hU i (by omega)) ≃ₗ[K] (Fin (t i) → K)))

include hF in
/-- The elements over a member with `t i = 1` are free of rank one. -/
theorem elems_equiv {i : ℕ} (hi : i ≤ k) (hti : t i = 1) :
    Nonempty ((pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega)) ≃ₗ[K] K) := by
  obtain ⟨e⟩ := hF i hi
  rw [hti] at e
  exact ⟨e.trans (LinearEquiv.funUnique (Fin 1) K K)⟩

include h0 hz hℓ hF in
/-- **An invertible summand commutes with the others.** -/
theorem com_sign {z i j : ℕ} (hzk : z ≤ k) (hik : i ≤ k) (hjk : j ≤ k)
    (htz : t z = 1) (hti : t i = 1) (htj : t j = 1)
    (hf : fusionN k z i j = 1) (hf' : ∀ m ≤ k, m ≠ j → fusionN k z i m = 0)
    (hsup : ∀ l ≤ k, t l ≠ 0 → fusionN k i i l ≠ 0 → l = 0 ∨ l = i ∨ l = j)
    (hcc : letI := braidedCategory (T := T) (hε := hε) hq hδ hι
      ∀ c : (pathLinAlg H hε v hμ).obj (obj T hε hU z (by omega)), (pathLinAlg H hε v hμ).Com c c)
    (hD : IsUnit (qint δ (i + 1) - 1))
    (hloop : ∀ [ExactPairing (obj T hε hU i (by omega)) (obj T hε hU i (by omega))],
      η_ (obj T hε hU i _) (obj T hε hU i _) ≫ ε_ (obj T hε hU i _) (obj T hε hU i _) =
        qint δ (i + 1) • 𝟙 (𝟙_ (TLMonObj T hε))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (∀ (x : (pathLinAlg H hε v hμ).obj (obj T hε hU z (by omega)))
      (y : (pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega))),
      (pathLinAlg H hε v hμ).Com x y) ∧
    ∀ y : (pathLinAlg H hε v hμ).obj (obj T hε hU j (by omega)),
      ∃ (c : (pathLinAlg H hε v hμ).obj (obj T hε hU z (by omega)))
        (a : (pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega)))
        (g : obj T hε hU j (by omega) ⟶ obj T hε hU z (by omega) ⊗ obj T hε hU i (by omega)),
        y = (pathLinAlg H hε v hμ).res g ((pathLinAlg H hε v hμ).mul c a) := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  let F := pathLinAlg H hε v hμ
  rcases subsingleton_or_nontrivial K with hK | hK
  · have hs : ∀ (X : TLMonObj T hε) (x y : F.obj X), x = y := fun X x y => by
      rw [← one_smul K x, ← one_smul K y, Subsingleton.elim (1 : K) 0, zero_smul, zero_smul]
    exact ⟨fun _ _ => hs _ _ _, fun y => ⟨0, 0, 0, hs _ _ _⟩⟩
  obtain ⟨ez⟩ := elems_equiv H hε v hμ hU hF hzk htz
  obtain ⟨ei⟩ := elems_equiv H hε v hμ hU hF hik hti
  obtain ⟨ej⟩ := elems_equiv H hε v hμ hU hF hjk htj
  let c : F.obj (obj T hε hU z (by omega)) := ez.symm 1
  let a : F.obj (obj T hε hU i (by omega)) := ei.symm 1
  have hc : ∀ x, x = ez x • c := fun x => ez.injective (by simp [c])
  have ha : ∀ x, x = ei x • a := fun x => ei.injective (by simp [a])
  obtain ⟨κ, hκ⟩ : ∃ κ, F.res κ (F.mul c c) = F.one := exists_pair_self H hε v hμ hU hq hδ hι h0 hz
    hℓ hF hzk (by omega) c fun x => ⟨_, hc x⟩
  obtain ⟨κ', hκ'⟩ : ∃ κ, F.res κ (F.mul a a) = F.one := exists_pair_self H hε v hμ hU hq hδ hι h0
    hz hℓ hF hik (by omega) a fun x => ⟨_, ha x⟩
  obtain ⟨g⟩ := channel_iso (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ hzk hik hjk hf hf'
  have hgen := F.mul_generates hκ g ei ej
  obtain ⟨s, hs⟩ := hgen (F.res (β_ (obj T hε hU z _) (obj T hε hU i _)).hom (F.mul a c))
  have hs1 : F.ComS s c a := hs
  have hi' : ∀ x : F.obj (obj T hε hU i (by omega)), F.ComS s c x := fun x => by
    rw [ha x]; exact hs1.smul _
  have hrep : ∀ x : F.obj (obj T hε hU j (by omega)), ∃ r : K, x = F.res g.hom (r • F.mul c a) :=
    fun x => by
      obtain ⟨r, hr⟩ := hgen (F.res g.inv x)
      exact ⟨r, by rw [← hr, ← F.res_comp, Iso.hom_inv_id, F.res_id]⟩
  have hj' : ∀ x : F.obj (obj T hε hU j (by omega)), F.ComS s c x := fun x => by
    obtain ⟨r, rfl⟩ := hrep x
    have h1 := (LinPresheafAlgebra.Com.comS (hcc c)).mul hs1
    rw [one_mul] at h1
    exact (h1.smul r).res_right g.hom
  have h2 : F.ComS (s * s) c (F.mul a a) := hs1.mul hs1
  -- `c` can be cancelled
  have hcan : ∀ {X : TLMonObj T hε} {x : F.obj X} {s₁ s₂ : K}, F.ComS s₁ c x → F.ComS s₂ c x →
      s₁ • x = s₂ • x := fun {X x s₁ s₂} h1 h2 => by
    obtain ⟨Φ, hΦ⟩ := F.exists_cancel hκ X
    have h3 := congrArg Φ (h1.symm.trans h2)
    rwa [map_smul, map_smul, hΦ] at h3
  have h3 : (s * s) • F.one = F.one := by
    have h4 := hcan (hκ' ▸ h2.res_right κ') (LinPresheafAlgebra.com_one c).comS
    rwa [one_smul] at h4
  -- the square of `a` is a multiple of the cap, up to `s² - s`
  obtain ⟨P⟩ := selfDual (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ hik
  obtain ⟨e₁⟩ := elems_unit H hε v
  obtain ⟨l, hl⟩ := F.exists_smul_one (e₁.trans (LinearEquiv.funUnique (Fin 1) K K))
    (F.res (η_ (obj T hε hU i _) (obj T hε hU i _)) (F.mul a a))
  have hcup : ∀ f : 𝟙_ (TLMonObj T hε) ⟶ obj T hε hU i (by omega) ⊗ obj T hε hU i (by omega),
      ∃ x : K, f = x • η_ (obj T hε hU i _) (obj T hε hU i _) := LinPresheafAlgebra.exists_smul_coev
    fun g => ((hM.simple ⟨i, by omega⟩).2 g).imp fun _ h => h.symm
  have key : (qint δ (i + 1) * (s * s - s)) • F.mul a a =
      ((s * s - s) * l) • F.res (ε_ (obj T hε hU i _) (obj T hε hU i _)) F.one := by
    refine ext_channels H hε v hμ hU hq hδ hι h0 hz hℓ hF fun m hm htm f => ?_
    show F.res f _ = F.res f _
    rw [map_smul, map_smul, ← F.res_comp]
    by_cases hf0 : fusionN k i i m = 0
    · obtain ⟨e⟩ := nonempty_hom_obj_tensor (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ i hik i
        (by omega) m (by omega)
      haveI : IsEmpty (Fin (fusionN k i i m)) := by rw [hf0]; infer_instance
      have hf0 : f = 0 := e.injective (Subsingleton.elim _ _)
      rw [hf0, Limits.zero_comp, F.res_zero, F.res_zero, smul_zero, smul_zero]
    have hm3 := hsup m hm htm hf0
    by_cases hm0 : m = 0
    · subst hm0
      obtain ⟨x, hx⟩ := hcup f
      rw [hx, Linear.smul_comp, F.res_smul, F.res_smul]
      erw [hloop, hl, F.res_smul, F.res_id]
      simp only [smul_smul]
      congr 1; ring
    · have h5 : f ≫ ε_ (obj T hε hU i _) (obj T hε hU i _) = 0 :=
        hM.hom_eq_zero (i := ⟨m, by omega⟩) (j := ⟨0, by omega⟩)
          (fun e => hm0 (Fin.mk.inj_iff.1 e)) _
      have h6 : F.ComS s c (F.res f (F.mul a a)) := by
        obtain h | rfl | rfl := hm3
        · exact absurd h hm0
        · exact hi' _
        · exact hj' _
      have h7 := hcan (h2.res_right f) h6
      rw [h5, F.res_zero, smul_zero, mul_smul, sub_smul, h7, sub_self, smul_zero]
  have h8 := congrArg ei (F.loop_smul hl key)
  rw [map_smul, map_zero, show ei a = 1 from ei.apply_symm_apply 1, smul_eq_mul, mul_one,
    mul_assoc] at h8
  have h9 : (s * s - s) * l = 0 := hD.mul_right_eq_zero.1 h8
  have h10 : s • F.one = F.one := by
    obtain ⟨x, hx⟩ := hcup κ'
    have h11 : F.one = (x * l) • F.one := by
      conv_lhs => rw [← hκ', hx, F.res_smul, hl, smul_smul]
    have h12 : (s * s - s) • F.one = 0 := by
      rw [h11, smul_smul, show (s * s - s) * (x * l) = x * ((s * s - s) * l) by ring, h9, mul_zero,
        zero_smul]
    rw [sub_smul, h3, sub_eq_zero] at h12
    exact h12.symm
  have h13 : ∀ {X : TLMonObj T hε} (x : F.obj X), s • x = x := fun {X} x => by
    have h14 : F.res (λ_ X).inv (F.mul F.one x) = x := by
      rw [← F.one_mul, ← F.res_comp, Iso.inv_hom_id, F.res_id]
    conv_lhs => rw [← h14]
    rw [← map_smul, ← LinearMap.smul_apply, ← map_smul, h10, h14]
  have hca : F.Com c a := by
    show F.res _ _ = _
    exact hs.trans (h13 _)
  refine ⟨fun x y => ?_, fun y => ?_⟩
  · have hx := hc x
    have hy := ha y
    rw [hx, hy]
    exact (hca.smul_left _).smul_right _
  · obtain ⟨r, hr⟩ := hrep y
    refine ⟨c, r • a, g.hom, hr.trans ?_⟩
    exact congrArg (F.res g.hom) ((F.mul c).map_smul r a).symm

include h0 hz hℓ hF in
/-- **All pairs commute.** If elements over the same summand commute and the conclusion of
`com_sign` holds for `V_z`, `V_i` and `V_j`, then any two elements over `V_0`, `V_i`, `V_j`, `V_z`
commute. -/
theorem com_all (hθ : ∀ l ≤ k, t l ≠ 0 → l % 2 = 0 ∧ (ι * q) ^ (l * (l + 2)) = 1)
    {z i j : ℕ} (hzk : z ≤ k) (hik : i ≤ k) (hjk : j ≤ k)
    (hself : letI := braidedCategory (T := T) (hε := hε) hq hδ hι
      ∀ l (hl : l ≤ k), l = i ∨ l = j ∨ l = z →
        ∀ x y : (pathLinAlg H hε v hμ).obj (obj T hε hU l (by omega)),
          (pathLinAlg H hε v hμ).Com x y)
    (hca : letI := braidedCategory (T := T) (hε := hε) hq hδ hι
      ∀ (x : (pathLinAlg H hε v hμ).obj (obj T hε hU z (by omega)))
        (y : (pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega))),
        (pathLinAlg H hε v hμ).Com x y)
    (hgen : ∀ y : (pathLinAlg H hε v hμ).obj (obj T hε hU j (by omega)),
      ∃ (c : (pathLinAlg H hε v hμ).obj (obj T hε hU z (by omega)))
        (a : (pathLinAlg H hε v hμ).obj (obj T hε hU i (by omega)))
        (g : obj T hε hU j (by omega) ⟶ obj T hε hU z (by omega) ⊗ obj T hε hU i (by omega)),
        y = (pathLinAlg H hε v hμ).res g ((pathLinAlg H hε v hμ).mul c a)) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∀ l (hl : l ≤ k) m (hm : m ≤ k), (l = 0 ∨ l = i ∨ l = j ∨ l = z) →
      (m = 0 ∨ m = i ∨ m = j ∨ m = z) →
      ∀ (x : (pathLinAlg H hε v hμ).obj (obj T hε hU l (by omega)))
        (y : (pathLinAlg H hε v hμ).obj (obj T hε hU m (by omega))),
        (pathLinAlg H hε v hμ).Com x y := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  let F := pathLinAlg H hε v hμ
  have hac := fun x y => com_symm H hε v hμ hU hq hδ hι h0 hz hℓ hF hθ hzk hik (hca x y)
  have hmul : ∀ {X Y Z : TLMonObj T hε} {x : F.obj X} {y : F.obj Y} {z : F.obj Z},
      F.Com x y → F.Com x z → F.Com x (F.mul y z) := fun h h' => by
    have := h.comS.mul h'.comS
    rw [one_mul] at this
    exact this.com
  have hab : ∀ (x : F.obj (obj T hε hU i (by omega))) (y : F.obj (obj T hε hU j (by omega))),
      F.Com x y := fun x y => by
    obtain ⟨c, a, g, rfl⟩ := hgen y
    exact ((hmul (hac c x) (hself i hik (Or.inl rfl) x a)).comS.res_right g).com
  have hcb : ∀ (x : F.obj (obj T hε hU z (by omega))) (y : F.obj (obj T hε hU j (by omega))),
      F.Com x y := fun x y => by
    obtain ⟨c, a, g, rfl⟩ := hgen y
    exact ((hmul (hself z hzk (Or.inr (Or.inr rfl)) x c) (hca x a)).comS.res_right g).com
  have hba := fun x y => com_symm H hε v hμ hU hq hδ hι h0 hz hℓ hF hθ hik hjk (hab x y)
  have hbc := fun x y => com_symm H hε v hμ hU hq hδ hι h0 hz hℓ hF hθ hzk hjk (hcb x y)
  intro l hl m hm hl' hm' x y
  by_cases hl0 : l = 0
  · subst hl0; exact (com_zero H hε v hμ hq hδ hι y x).2
  by_cases hm0 : m = 0
  · subst hm0; exact (com_zero H hε v hμ hq hδ hι x y).1
  obtain rfl | rfl | rfl := hl'.resolve_left hl0 <;>
    obtain rfl | rfl | rfl := hm'.resolve_left hm0
  · exact hself _ hl (Or.inl rfl) x y
  · exact hab x y
  · exact hac y x
  · exact hba y x
  · exact hself _ hl (Or.inr (Or.inl rfl)) x y
  · exact hbc y x
  · exact hca x y
  · exact hcb x y
  · exact hself _ hl (Or.inr (Or.inr rfl)) x y

end QOU.HeckeTemperleyLieb.TLPathPresheaf
