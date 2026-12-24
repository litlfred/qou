import HeckeTemperleyLieb.TLPathAlgebra
import HeckeTemperleyLieb.TLPathRank
import HeckeTemperleyLieb.TLGluedModular
import MathlibExt.StablyFreeCancel

/-!
# The closed paths over the Jones–Wenzl objects form free modules

Let `Φ` be the presheaf of closed functions at a vertex `v` of a graph (`pathLin`), over any
commutative ring.

* `segsEquiv`: for a reversal invariant idempotent `x ∈ TL_{n+1}`, `Φ ([n], x)` is the range of
  `x` on the functions of the finite closed paths; so its rank is `rk (cutE … x)`;
* `tower`: for every linear presheaf `F` with `F V_0, …, F V_n` free of finite rank,
  `F [n] ≃ F V_{n+1} ⊕ K^m`. This is the fusion rule `V_i ⊗ V_1 = V_{i+1} ⊕ V_{i-1}`;
* `free_segs_obj`: the same for the paths between two vertices `u₀` and `v`;
* `free_elems_obj`: if the rank of `p_n` on the closed paths is `t (n+1) ≤ 1` for all `n < k`, then
  `Φ V_i` is free on `t i` generators, where `t 0 = 1`.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §6
-/

set_option autoImplicit false

universe u

namespace CategoryTheory.LinPresheaf

open MonoidalCategory MathlibExt.RibbonTrace

variable {K : Type*} [CommRing K] {C : Type*} [Category C] [Preadditive C] [Linear K C]
  (F : LinPresheaf.{u} K C)

/-- `F` turns a decomposition of an object into a product. -/
theorem splitEquiv {W P Q : C} (h : IsSplit W P Q) :
    Nonempty (F.obj W ≃ₗ[K] F.obj P × F.obj Q) := by
  obtain ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩ := h
  have h12 : i₁ ≫ r₂ = 0 := by
    have := congrArg (fun f => i₁ ≫ f ≫ r₂) hW
    simp only [Preadditive.add_comp, Preadditive.comp_add, Category.assoc, h₂, Category.comp_id,
      Category.id_comp] at this
    rw [← Category.assoc, h₁, Category.id_comp] at this
    exact add_eq_left.1 this
  have h21 : i₂ ≫ r₁ = 0 := by
    have := congrArg (fun f => i₂ ≫ f ≫ r₁) hW
    simp only [Preadditive.add_comp, Preadditive.comp_add, Category.assoc, h₁, Category.comp_id,
      Category.id_comp] at this
    rw [← Category.assoc i₂ r₂, h₂, Category.id_comp] at this
    exact add_eq_left.1 this
  refine ⟨LinearEquiv.ofLinear ((F.res i₁).prod (F.res i₂)) ((F.res r₁).coprod (F.res r₂)) ?_ ?_⟩
  · refine LinearMap.ext fun x => Prod.ext ?_ ?_
    · show F.res i₁ (F.res r₁ x.1 + F.res r₂ x.2) = x.1
      rw [map_add, ← F.res_comp, ← F.res_comp, h₁, h12, F.res_id, F.res_zero, add_zero]
    · show F.res i₂ (F.res r₁ x.1 + F.res r₂ x.2) = x.2
      rw [map_add, ← F.res_comp, ← F.res_comp, h₂, h21, F.res_id, F.res_zero, zero_add]
  · refine LinearMap.ext fun x => ?_
    show F.res r₁ (F.res i₁ x) + F.res r₂ (F.res i₂ x) = x
    rw [← F.res_comp, ← F.res_comp, ← F.res_add, hW, F.res_id]

variable [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]

/-- `X ↦ F (X ⊗ S)`. -/
def whisker (S : C) : LinPresheaf.{u} K C where
  obj X := F.obj (X ⊗ S)
  res f := F.res (f ▷ S)
  res_id x := by rw [id_whiskerRight, F.res_id]
  res_comp f g z := by rw [comp_whiskerRight, F.res_comp]
  res_add f g y := by rw [MonoidalPreadditive.add_whiskerRight, F.res_add]
  res_smul c f y := by rw [MonoidalLinear.smul_whiskerRight, F.res_smul]

end CategoryTheory.LinPresheaf

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset MulOpposite Module IdempotentRankAtStalk
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag

/-! ### The fusion rule on presheaves -/

section Tower

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {k : ℕ}
  (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))

/-- A module that is free on finitely many generators. -/
def FinFree (K M : Type*) [CommRing K] [AddCommGroup M] [Module K M] : Prop :=
  ∃ m : ℕ, Nonempty (M ≃ₗ[K] (Fin m → K))

theorem FinFree.congr {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    (h : FinFree K M) (e : N ≃ₗ[K] M) : FinFree K N :=
  let ⟨m, ⟨f⟩⟩ := h; ⟨m, ⟨e ≪≫ₗ f⟩⟩

theorem FinFree.prod {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    (h : FinFree K M) (h' : FinFree K N) : FinFree K (M × N) :=
  let ⟨m, ⟨f⟩⟩ := h
  let ⟨n, ⟨g⟩⟩ := h'
  ⟨m + n, ⟨(LinearEquiv.prodCongr f g) ≪≫ₗ
    (LinearEquiv.sumArrowLequivProdArrow (Fin m) (Fin n) K K).symm ≪≫ₗ
      LinearEquiv.funCongrLeft K K finSumFinEquiv.symm⟩⟩

/-- **The strand power `[n]` is `V_{n+1}` plus lower members**, seen by a presheaf. -/
theorem tower (n : ℕ) (hn : n + 1 ≤ k + 1) : ∀ F : LinPresheaf.{u} K (TLMonObj T hε),
    (∀ l (hl : l ≤ n), FinFree K (F.obj (obj T hε hU l (by omega)))) →
    ∃ m : ℕ, Nonempty (F.obj (Vpow T hε n) ≃ₗ[K]
      F.obj (obj T hε hU (n + 1) hn) × (Fin m → K)) := by
  induction n with
  | zero =>
    intro F _
    refine ⟨0, ⟨F.isoEquiv (eqToIso (obj_one hU hn)) ≪≫ₗ ?_⟩⟩
    exact (LinearEquiv.prodUnique (R := K)).symm
  | succ n ih =>
    intro F hF
    have h1 : ∀ l (hl : l ≤ n),
        FinFree K ((F.whisker (strand T hε)).obj (obj T hε hU l (by omega))) := by
      intro l hl
      rcases l with _ | m
      · refine (hF 1 (by omega)).congr ?_
        exact F.isoEquiv (eqToIso (obj_one hU (by omega)) ≪≫ (λ_ (strand T hε)).symm)
      · obtain ⟨e⟩ := F.splitEquiv (isSplit_obj (T := T) (hε := hε) hU m (by omega))
        exact ((hF (m + 2) (by omega)).prod (hF m (by omega))).congr e
    obtain ⟨m, ⟨e⟩⟩ := ih (by omega) (F.whisker (strand T hε)) h1
    obtain ⟨e'⟩ := F.splitEquiv (isSplit_obj (T := T) (hε := hε) hU n (by omega))
    obtain ⟨m', ⟨f⟩⟩ := hF n (by omega)
    obtain ⟨m'', ⟨g⟩⟩ := (FinFree.prod ⟨m', ⟨LinearEquiv.refl K _⟩⟩ ⟨m, ⟨LinearEquiv.refl K _⟩⟩ :
      FinFree K ((Fin m' → K) × (Fin m → K)))
    exact ⟨m'', ⟨e ≪≫ₗ LinearEquiv.prodCongr (e' ≪≫ₗ
      LinearEquiv.prodCongr (LinearEquiv.refl K _) f) (LinearEquiv.refl K _) ≪≫ₗ
      LinearEquiv.prodAssoc K _ _ _ ≪≫ₗ LinearEquiv.prodCongr (LinearEquiv.refl K _) g⟩⟩

end Tower

/-! ### Closed functions of finite paths -/

variable {K : Type*} [CommRing K] {V : Type*} {A : V → V → Prop} {n : ℕ}

/-- Continue a finite path to infinity along its last edge. -/
def ext (hA : ∀ a b, A a b → A b a) (h : Path A n) : IPath A :=
  ⟨fun t => if ht : t < n + 2 then h.1 ⟨t, ht⟩ else
    if t % 2 = (n + 1) % 2 then h.1 (Fin.last _) else h.1 ⟨n, by omega⟩, fun t => by
    dsimp only
    split_ifs with h1 h2 h3 h4 h5 h6
    all_goals first
      | exact h.2 _ _ rfl
      | omega
      | exact hA _ _ (h.2 ⟨n, by omega⟩ (Fin.last _) rfl)
      | (obtain rfl : t = n + 1 := by omega
         exact hA _ _ (h.2 ⟨n, by omega⟩ (Fin.last _) rfl))⟩

theorem tr_ext (hA : ∀ a b, A a b → A b a) (h : Path A n) : tr n (ext hA h) = h :=
  Subtype.ext (funext fun t => dif_pos t.2)

/-- A function of the first `n + 2` vertices, as a function of infinite paths. -/
def pull (n : ℕ) : (Path A n → K) →ₗ[K] (IPath A → K) where
  toFun u p := u (tr n p)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem pull_injective (hA : ∀ a b, A a b → A b a) :
    Function.Injective (pull (K := K) (A := A) n) := fun u u' h => funext fun q => by
  have := congrFun h (ext hA q)
  change u (tr n _) = u' (tr n _) at this
  rwa [tr_ext] at this

variable [Fintype V] [DecidableEq V] [DecidableRel A] {w : V → V → K} {δ ε : K}
  {T : MarkovTower δ ε} (H : GraphAction T A w) (hε : δ * ε = 1) (u₀ v : V)

theorem act_pull (x : TLFin K δ n) (hx : revOp δ n x = op x) (u : Path A n → K) :
    act H.symm H.inv H.sum n x (pull n u) = pull n (wRepE H.symm H.inv H.sum n x u) := by
  funext p
  rw [act_eq, hx, unop_op]
  refine wRepE_loc H.symm H.inv H.sum _ _ _ _ fun h hh => ?_
  have hl : h.1 (Fin.last _) = p.1 (n + 1) := hh
  unfold tail
  rw [dif_pos hl]
  exact congrArg u (tr_glue h p hl)

omit [Fintype V] [DecidableRel A] in
theorem closed_iff_pull (hA : ∀ a b, A a b → A b a) (l : IPath A → K) :
    Seg u₀ v (n + 1) l ↔ ∃ u : Path A n → K, cut K A n (· = u₀) v u = u ∧ pull n u = l := by
  constructor
  · intro hl
    refine ⟨fun h => l (ext hA h), ?_, ?_⟩
    · funext h
      rw [mask_apply]
      split_ifs with h1
      · rfl
      · by_contra h0
        have := hl.2 _ (Ne.symm h0)
        have e : ∀ t : Fin (n + 2), (ext hA h).1 t = h.1 t := fun t => dif_pos t.2
        exact h1 ⟨(e 0).symm.trans this.1, (e (Fin.last _)).symm.trans this.2⟩
    · funext p
      refine hl.1 _ _ fun t ht => ?_
      exact dif_pos (by omega : t < n + 2)
  · rintro ⟨u, hu, rfl⟩
    refine ⟨fun p q h => congrArg u (Subtype.ext (funext fun t => h t.1 (by omega))),
      fun p hp => ?_⟩
    have h1 : u (tr n p) ≠ 0 := hp
    rw [← hu, mask_apply] at h1
    by_cases h2 : Ends (· = u₀) v (tr n p)
    · exact h2
    · rw [if_neg h2] at h1; exact absurd rfl h1

/-- **The functions on paths fixed by `x` are the range of `x` on finite paths.** -/
theorem segsEquiv (x : TLFin K δ n) (hi : x * x = x) (hx : revOp δ n x = op x)
    (p : (GObj.mk n : GObj T hε) ⟶ GObj.mk n) (hp : p ≫ p = p) (hpx : p = glE T hε n x) :
    Nonempty (segs H hε u₀ v ⟨GObj.mk n, p, hp⟩ ≃ₗ[K]
      LinearMap.range (cutE H.symm (· = u₀) v H.inv H.sum n x)) := by
  subst hpx
  have hg : ∀ l, gMap H hε (glE T hε n x) l = act H.symm H.inv H.sum n x l := fun l =>
    gMap_base H hε n _ l
  have hcu : ∀ u, cutE H.symm (· = u₀) v H.inv H.sum n x u = u →
      cut K A n (· = u₀) v u = u ∧ wRepE H.symm H.inv H.sum n x u = u := fun u hu => by
    have h1 : cut K A n (· = u₀) v u = u := by
      conv_lhs => rw [← hu]
      exact (LinearMap.congr_fun (cut_cutE H.symm (· = u₀) v H.inv H.sum x) u).trans hu
    refine ⟨h1, ?_⟩
    conv_rhs => rw [← hu]
    show _ = wRepE H.symm H.inv H.sum n x (cut K A n (· = u₀) v u)
    rw [h1]
  have hid : ∀ y, cutE H.symm (· = u₀) v H.inv H.sum n x
      (cutE H.symm (· = u₀) v H.inv H.sum n x y) = cutE H.symm (· = u₀) v H.inv H.sum n x y :=
    fun y => LinearMap.congr_fun ((cutE_mul H.symm (· = u₀) v H.inv H.sum x x).symm.trans
      (by rw [hi])) y
  let f : LinearMap.range (cutE H.symm (· = u₀) v H.inv H.sum n x) →ₗ[K]
      segs H hε u₀ v ⟨GObj.mk n, glE T hε n x, hp⟩ :=
    (pull n).restrict fun u hu => by
      obtain ⟨y, rfl⟩ := hu
      obtain ⟨h1, h2⟩ := hcu _ (hid y)
      exact ⟨(closed_iff_pull u₀ v H.symm _).2 ⟨_, h1, rfl⟩, by
        show gMap H hε (glE T hε n x) _ = _
        rw [hg, act_pull H x hx, h2]⟩
  refine ⟨(LinearEquiv.ofBijective f ⟨fun a b h => ?_, fun l => ?_⟩).symm⟩
  · exact Subtype.ext (pull_injective H.symm (congrArg Subtype.val h))
  · obtain ⟨u, hu, hl⟩ := (closed_iff_pull u₀ v H.symm _).1 l.2.1
    have h1 : wRepE H.symm H.inv H.sum n x u = u := pull_injective H.symm (by
      rw [← act_pull H x hx, hl, ← hg]; exact l.2.2)
    refine ⟨⟨u, u, ?_⟩, Subtype.ext hl⟩
    show wRepE H.symm H.inv H.sum n x (cut K A n (· = u₀) v u) = u
    rw [hu, h1]

/-- The functions over `[n]` are the functions of the finite paths. -/
theorem segsInclEquiv (n : ℕ) : Nonempty (segs H hε u₀ v ((inclG T hε).obj (GObj.mk n)) ≃ₗ[K]
    ({h : Path A n // Ends (· = u₀) v h} → K)) := by
  obtain ⟨e⟩ := segsEquiv H hε u₀ v (1 : TLFin K δ n) (one_mul 1) (by rw [map_one, op_one])
    (𝟙 (GObj.mk n)) (Category.id_comp _) (glE_one n).symm
  have hc : ∀ u : Path A n → K, cutE H.symm (· = u₀) v H.inv H.sum n 1 u =
      cut K A n (· = u₀) v u := fun u => by
    show wRepE H.symm H.inv H.sum n 1 _ = _
    rw [map_one]; rfl
  let f : LinearMap.range (cutE H.symm (· = u₀) v H.inv H.sum n 1) →ₗ[K]
      ({h : Path A n // Ends (· = u₀) v h} → K) :=
    { toFun := fun u h => u.1 h.1, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  refine ⟨e ≪≫ₗ LinearEquiv.ofBijective f ⟨?_, fun y => ?_⟩⟩
  · rintro ⟨_, a, rfl⟩ ⟨_, b, rfl⟩ h
    apply Subtype.ext; funext q
    show cutE H.symm (· = u₀) v H.inv H.sum n 1 a q = cutE H.symm (· = u₀) v H.inv H.sum n 1 b q
    by_cases hq : Ends (· = u₀) v q
    · exact congrFun h ⟨q, hq⟩
    · rw [hc, hc, mask_apply, mask_apply, if_neg hq, if_neg hq]
  · let u : Path A n → K := fun q => if hq : Ends (· = u₀) v q then y ⟨q, hq⟩ else 0
    refine ⟨⟨_, u, rfl⟩, ?_⟩
    funext q
    show cutE H.symm (· = u₀) v H.inv H.sum n 1 u q.1 = y q
    rw [hc, mask_apply, if_pos q.2]
    exact dif_pos q.2

/-- `Φ` of the unit object is free on the unit function. -/
theorem elems_unit : Nonempty (elems H hε v (𝟙_ (TLMonObj T hε)) ≃ₗ[K] (Fin 1 → K)) := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · haveI := Module.subsingleton K (elems H hε v (𝟙_ (TLMonObj T hε)))
    exact ⟨LinearEquiv.ofSubsingleton _ _⟩
  let o : elems H hε v (𝟙_ (TLMonObj T hε)) := ⟨eta K A v, closed_eta v, gMap_vacIdem H hε v⟩
  let f := LinearMap.toSpanSingleton K _ o
  -- there is a path from `v` to a neighbour and back
  obtain ⟨x, hx⟩ : ∃ x, A v x := by
    by_contra h
    push_neg at h
    have h1 := H.sum v
    rw [Finset.filter_false_of_mem fun x _ => h x, Finset.sum_empty] at h1
    rw [← h1, zero_mul] at hε
    exact zero_ne_one hε
  let q : IPath A := ⟨fun t => if t % 2 = 0 then v else x, fun t => by
    dsimp only
    split_ifs <;> first | omega | exact hx | exact H.symm _ _ hx⟩
  have hq0 : q.1 0 = v := rfl
  have hoq : eta K A v q = 1 := by
    unfold eta
    rw [cup_apply, dif_pos (show q.1 0 = q.1 (0 + 2) from rfl), if_pos]
    exact (del_le _ le_rfl).trans hq0
  refine ⟨(LinearEquiv.ofBijective f ⟨?_, fun l => ?_⟩).symm ≪≫ₗ
    (LinearEquiv.funUnique (Fin 1) K K).symm⟩
  · refine (injective_iff_map_eq_zero _).2 fun c hc => ?_
    have h1 : c * eta K A v q = 0 := congrFun (congrArg Subtype.val hc) q
    rwa [hoq, mul_one] at h1
  · have h1 : l.1 = ε • cup K A 0 (cap H.symm w 0 l.1) := by
      conv_lhs => rw [← l.2.2]
      refine (gMap_base H hε 1 (vacQ (T := T)) l.1).trans ?_
      rw [vacQ, actQ_coe, vacTL, act_smul, gen_of_lt (by omega), act_e, ring_inverse_eq hε]; rfl
    have h2 := closed_cap (w := w) H.symm (i := 0) (n := 0) le_rfl l.2.1
    refine ⟨ε * cap H.symm w 0 l.1 q, Subtype.ext ?_⟩
    show (ε * cap H.symm w 0 l.1 q) • eta K A v = l.1
    conv_rhs => rw [h1]
    rw [mul_smul]
    congr 1
    unfold eta
    rw [← map_smul]
    congr 1
    funext p
    show cap H.symm w 0 l.1 q * (if p.1 0 = v then 1 else 0) = cap H.symm w 0 l.1 p
    split_ifs with h
    · rw [mul_one]
      exact h2.1 _ _ fun t ht => by obtain rfl : t = 0 := by omega
                                    rw [hq0, h]
    · rw [mul_zero]
      by_contra h3
      exact h (h2.2 p (Ne.symm h3)).1

variable {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))

/-- There are no elements over the unit object when the two end vertices differ. -/
theorem segs_unit_eq_zero (h : u₀ ≠ v) (l : segs H hε u₀ v (𝟙_ (TLMonObj T hε))) : l = 0 := by
  have h1 : l.1 = ε • cup K A 0 (cap H.symm w 0 l.1) := by
    conv_lhs => rw [← l.2.2]
    refine (gMap_base H hε 1 (vacQ (T := T)) l.1).trans ?_
    rw [vacQ, actQ_coe, vacTL, act_smul, gen_of_lt (by omega), act_e, ring_inverse_eq hε]; rfl
  have h2 := closed_cap (w := w) H.symm (i := 0) (n := 0) le_rfl l.2.1
  have h3 : cap H.symm w 0 l.1 = 0 := funext fun p => by
    by_contra hp
    exact h ((h2.2 p hp).1.symm.trans (h2.2 p hp).2)
  exact Subtype.ext (h1.trans (by rw [h3, map_zero, smul_zero]; rfl))

/-- **The functions over `V_i` on the paths from `u₀` to `v` form a free module**, of rank
`t i ≤ 1` when that is the rank of the Jones–Wenzl projector on the finite paths. The
hypotheses are needed only up to a bound `m`. -/
theorem free_segs_obj {m : ℕ} (hm : m ≤ k) (t : ℕ → ℕ) (ht0 : t 0 = if u₀ = v then 1 else 0)
    (ht : ∀ i ≤ m, t i ≤ 1)
    (hr : ∀ n < m, rk (cutE H.symm (· = u₀) v H.inv H.sum n (jw δ n)) = fun _ => t (n + 1)) :
    ∀ i (hi : i ≤ m), Nonempty (segs H hε u₀ v (obj T hε hU i (by omega)) ≃ₗ[K]
      (Fin (t i) → K)) := by
  intro i
  induction i using Nat.strong_induction_on with
  | _ i ih =>
  intro hi
  rcases i with _ | n
  · by_cases h : u₀ = v
    · subst h
      rw [ht0, if_pos rfl]
      exact elems_unit H hε _
    · rw [ht0, if_neg h]
      exact ⟨{ toFun := fun _ => 0
               map_add' := fun _ _ => (add_zero _).symm
               map_smul' := fun _ _ => (smul_zero _).symm
               invFun := fun _ => 0
               left_inv := fun l => (segs_unit_eq_zero H hε u₀ v h l).symm
               right_inv := fun _ => Subsingleton.elim _ _ }⟩
  · obtain ⟨m, ⟨e⟩⟩ := tower (hε := hε) hU n (by omega) (segLin H hε u₀ v)
      fun l hl => ⟨t l, ih l (by omega) (by omega)⟩
    obtain ⟨e1⟩ := segsInclEquiv H hε u₀ v n
    obtain ⟨e2⟩ := segsEquiv H hε u₀ v (jw δ n)
      (KaroubiTLJW.jw_idem n fun j hj => hU j (by omega)) (revOp_jw n)
      (obj T hε hU (n + 1) (by omega)).p (obj T hε hU (n + 1) (by omega)).idem rfl
    exact StablyFreeCancel.nonempty_equiv_fin
      (e.symm ≪≫ₗ (segLin H hε u₀ v).isoEquiv (vpowIso T hε n) ≪≫ₗ e1) (ht _ hi)
      ((rankAtStalk_eq_of_equiv e2).trans (hr n (by omega)))

/-- The case of closed paths. -/
theorem free_elems_obj (t : ℕ → ℕ) (ht0 : t 0 = 1) (ht : ∀ i ≤ k, t i ≤ 1)
    (hr : ∀ n < k, rk (cutE H.symm (· = v) v H.inv H.sum n (jw δ n)) = fun _ => t (n + 1)) :
    ∀ i (hi : i ≤ k), Nonempty (elems H hε v (obj T hε hU i (by omega)) ≃ₗ[K] (Fin (t i) → K)) :=
  free_segs_obj H hε v v hU le_rfl t (by rw [ht0, if_pos rfl]) ht hr

end QOU.HeckeTemperleyLieb.TLPathPresheaf
