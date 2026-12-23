import MathlibExt.QuantumCasimir.AllTypes
import MathlibExt.DirectSumCancellation

/-!
# Comparing natural operators on the modules of `U_q(𝔤)` and `U_{q'}(𝔤)`

An `OpSystem` gives, on every finite-dimensional module of `U_q(𝔤)`, a family of operators `t_j` that commutes with the maps of modules. The examples
are the monodromy of the Casimir connection (`q = 1`) and Lusztig's operators.

Let two systems be given, for `q` and for `q'`, each equal to `1` or not a root of unity. Modules `V` and `W` with the same weight multiplicities are *matched* if one
linear isomorphism `V ≅ W` carries the first family to the second (`Conj`).

* `conj_of_prim`: `V` and `W` are matched if this holds for the simple modules whose highest weights occur in `V`.
* `conj_of_big`: let `V` and `W` be matched, let the weight `λ` occur once among the highest weights of `V`, and let the simple modules
  for all other highest weights of `V` be matched. Then so are the simple modules of highest weight `λ`.

*Proof.* Complete reducibility, and for the second part cancellation of a direct summand (`DirectSumCancellation.cancel_ops`). ∎

Base ring: a field of characteristic `0`, because complete reducibility is used.
-/

set_option autoImplicit false

universe u

namespace QuantumWeight.QWt

variable {I J : Type} [DecidableEq I] [Fintype I] {K : Type u} [Field K] [CharZero K] {q q' : Kˣ} {a : I → I → ℤ} {d : I → ℕ}

/-- A natural family of operators on the finite-dimensional modules. -/
structure OpSystem (J : Type) (q : Kˣ) (a : I → I → ℤ) (d : I → ℕ) where
  T : ∀ {V : Type u} [AddCommGroup V] [Module K V], QWt q a d (Module.End K V) → (J → Module.End K V) → Prop
  nat : ∀ {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] [FiniteDimensional K V] [FiniteDimensional K W]
    {ρ : QWt q a d (Module.End K V)} {σ : QWt q a d (Module.End K W)} {t s}, T ρ t → T σ s → ∀ {f : V →ₗ[K] W}, Intertwines ρ σ f →
      ∀ j x, f (t j x) = s j (f x)
  summand : ∀ {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    {ρ : QWt q a d (Module.End K V)} {σ : QWt q a d (Module.End K W)} {t}, T ρ t → ∀ {i : W →ₗ[K] V} {p : V →ₗ[K] W}, Intertwines σ ρ i →
      Intertwines ρ σ p → p ∘ₗ i = LinearMap.id → T σ fun j => p ∘ₗ t j ∘ₗ i

/-- One isomorphism carries the family `t` to the family `s`. -/
def Conj {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] (t : J → Module.End K V) (s : J → Module.End K W) : Prop :=
  ∃ U : V ≃ₗ[K] W, ∀ j x, U (t j x) = s j (U x)

section Split

variable {V : Type u} [AddCommGroup V] [Module K V] {ρ : QWt q a d (Module.End K V)} {W C : Submodule K V}

omit [CharZero K] in
theorem proj_intertwines (hW : ρ.Stable W) (hC : ρ.Stable C) (h : IsCompl W C) :
    Intertwines ρ (ρ.restrict hW) (Submodule.linearProjOfIsCompl W C h) := by
  have key : ∀ (T : Module.End K V) (h1 : ∀ x ∈ W, T x ∈ W) (_ : ∀ x ∈ C, T x ∈ C) (x : V),
      Submodule.linearProjOfIsCompl W C h (T x) = T.restrict h1 (Submodule.linearProjOfIsCompl W C h x) := fun T h1 h2 x => by
    obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.mp (h.sup_eq_top ▸ Submodule.mem_top (x := x))
    rw [map_add, map_add, map_add, Submodule.linearProjOfIsCompl_apply_left h ⟨y, hy⟩, Submodule.linearProjOfIsCompl_apply_right' h z hz,
      Submodule.linearProjOfIsCompl_apply_right' h _ (h2 z hz), add_zero, add_zero]
    exact Submodule.linearProjOfIsCompl_apply_left h ⟨T y, h1 y hy⟩
  exact ⟨fun i => key _ (hW.E i) (hC.E i), fun i => key _ (hW.F i) (hC.F i), fun μ => key _ (hW.P μ) (hC.P μ)⟩

/-- The operators of a direct summand. -/
noncomputable def cut (t : J → Module.End K V) (h : IsCompl W C) (j : J) : Module.End K W :=
  Submodule.linearProjOfIsCompl W C h ∘ₗ t j ∘ₗ W.subtype

variable (𝒮 : OpSystem J q a d)

omit [CharZero K] in
theorem OpSystem.cut_mem {t : J → Module.End K V} (ht : 𝒮.T ρ t) (hW : ρ.Stable W) (hC : ρ.Stable C) (h : IsCompl W C) :
    𝒮.T (ρ.restrict hW) (cut t h) :=
  𝒮.summand ht ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩ (proj_intertwines hW hC h)
    (LinearMap.ext fun x => Submodule.linearProjOfIsCompl_apply_left h x)

omit [CharZero K] in
theorem OpSystem.split [FiniteDimensional K V] {t : J → Module.End K V} (ht : 𝒮.T ρ t) (hW : ρ.Stable W) (hC : ρ.Stable C) (h : IsCompl W C)
    (j : J) (x : W × C) : t j (Submodule.prodEquivOfIsCompl W C h x) =
      Submodule.prodEquivOfIsCompl W C h (cut t h j x.1, cut t h.symm j x.2) := by
  have h1 := 𝒮.nat (𝒮.cut_mem ht hW hC h) ht (f := W.subtype) ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩ j x.1
  have h2 := 𝒮.nat (𝒮.cut_mem ht hC hW h.symm) ht (f := C.subtype) ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩ j x.2
  rw [Submodule.coe_prodEquivOfIsCompl', Submodule.coe_prodEquivOfIsCompl', map_add]
  exact (congrArg₂ (· + ·) h1 h2).symm

end Split

section Compare

variable (h : FinType a d) (hoff : ∀ i j, i ≠ j → a i j ≤ 0) (hq : Regular q) (hq' : Regular q') (𝒮 : OpSystem J q a d) (𝒮' : OpSystem J q' a d)

/-- The simple modules of highest weight `λ` are matched. -/
structure Match (lam : I → ℤ) : Prop where
  conj : ∀ {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    {ρ : QWt q a d (Module.End K V)} {σ : QWt q' a d (Module.End K W)} {v : V} {w : W} {t s}, ρ.IsHighest lam v → v ≠ 0 → σ.IsHighest lam w → w ≠ 0 →
      𝒮.T ρ t → 𝒮'.T σ s → Conj t s

include h hoff hq hq'

theorem finrank_highest_pair {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] {ρ : QWt q a d (Module.End K V)}
    {σ : QWt q' a d (Module.End K W)} {lam : I → ℤ} {v : V} {w : W} (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) (hw : σ.IsHighest lam w) (hw0 : w ≠ 0)
    (μ : I → ℤ) : Module.finrank K (LinearMap.range (ρ.P μ)) = Module.finrank K (LinearMap.range (σ.P μ)) := by
  rw [finrank_eq_genMult h hoff hq hv hv0, finrank_eq_genMult h hoff hq' hw hw0]

/-- **Matched simple summands give matched modules.** -/
theorem conj_of_prim (n : ℕ) : ∀ {V W : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V] [AddCommGroup W] [Module K W]
    [FiniteDimensional K W] {ρ : QWt q a d (Module.End K V)} {σ : QWt q' a d (Module.End K W)} {t s}, Module.finrank K V = n →
    (∀ μ, Module.finrank K (LinearMap.range (ρ.P μ)) = Module.finrank K (LinearMap.range (σ.P μ))) → 𝒮.T ρ t → 𝒮'.T σ s →
    (∀ μ, ρ.prim μ ≠ ⊥ → Match 𝒮 𝒮' μ) → Conj t s := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  have hS := fun (lam : I → ℤ) (L : Type u) [AddCommGroup L] [Module K L] (τ : QWt q a d (Module.End K L)) (x : L) (hx : τ.IsHighest lam x) =>
    isSimple_all h hq hx
  have hS' := fun (lam : I → ℤ) (L : Type u) [AddCommGroup L] [Module K L] (τ : QWt q' a d (Module.End K L)) (x : L) (hx : τ.IsHighest lam x) =>
    isSimple_all h hq' hx
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro V W _ _ _ _ _ _ ρ σ t s hn hwt hT hT' hM
    have hzero : ∀ ν, ρ.P ν = 0 ↔ σ.P ν = 0 := fun ν => by
      rw [← LinearMap.range_eq_bot, ← LinearMap.range_eq_bot, ← Submodule.finrank_eq_zero, ← Submodule.finrank_eq_zero (R := K), hwt]
    by_cases hV : ∃ x : V, x ≠ 0
    · obtain ⟨x, hx⟩ := hV
      obtain ⟨lam, v, hv0, hv, hmax⟩ := ρ.exists_max_weight ht hx
      obtain ⟨w, hw0, hw⟩ : ∃ w, w ≠ 0 ∧ σ.P lam w = w := by
        have h1 : σ.P lam ≠ 0 := fun h => hv0 (by rw [← hv, (hzero lam).mpr h]; rfl)
        obtain ⟨y, hy⟩ : ∃ y, σ.P lam y ≠ 0 := by
          by_contra h
          push_neg at h
          exact h1 (LinearMap.ext h)
        exact ⟨_, hy, σ.mem_range_P.mp ⟨y, rfl⟩⟩
      obtain ⟨hE, C, hC, hcompl⟩ := exists_split hht hS ρ hv0 hv hmax
      obtain ⟨hE', C', hC', hcompl'⟩ := exists_split hht hS' σ hw0 hw fun ν hν => (hzero ν).mp (hmax ν hν)
      have hV1 := stable_span ρ hv hE
      have hW1 := stable_span σ hw hE'
      have hh := restrict_isHighest hv hE
      have hh' := restrict_isHighest hw hE'
      have h0 : (⟨v, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span K (Set.range (ρ.word v))) ≠ 0 := fun h => hv0 (congrArg Subtype.val h)
      have h0' : (⟨w, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span K (Set.range (σ.word w))) ≠ 0 := fun h => hw0 (congrArg Subtype.val h)
      have hlt : Module.finrank K C < n := by
        rw [← hn]
        refine Submodule.finrank_lt fun h => hv0 ?_
        have h1 := hcompl.inf_eq_bot
        rw [h, inf_top_eq] at h1
        exact (Submodule.mem_bot K).mp (h1 ▸ Submodule.subset_span ⟨[], rfl⟩)
      obtain ⟨U1, hU1⟩ := (hM lam ((Submodule.ne_bot_iff _).2 ⟨v, (mem_prim ρ).mpr ⟨hv, hE⟩, hv0⟩)).conj hh h0 hh' h0' (𝒮.cut_mem hT hV1 hC hcompl)
        (𝒮'.cut_mem hT' hW1 hC' hcompl')
      obtain ⟨U2, hU2⟩ := ih _ hlt (ρ := ρ.restrict hC) (σ := σ.restrict hC') rfl (fun ν => by
        have e1 := finrank_P_split hcompl hV1 hC ν
        have e2 := finrank_P_split hcompl' hW1 hC' ν
        have e3 := finrank_highest_pair h hoff hq hq' hh h0 hh' h0' ν
        have e4 := hwt ν
        omega) (𝒮.cut_mem hT hC hV1 hcompl.symm) (𝒮'.cut_mem hT' hC' hW1 hcompl'.symm) fun μ hμ => hM μ fun h => hμ (by
          have e1 := finrank_prim_split hcompl hV1 hC μ
          rw [h, finrank_bot] at e1
          exact Submodule.finrank_eq_zero.1 (by omega))
      let e := Submodule.prodEquivOfIsCompl _ _ hcompl
      let e' := Submodule.prodEquivOfIsCompl _ _ hcompl'
      refine ⟨(e.symm.trans (U1.prodCongr U2)).trans e', fun j x => ?_⟩
      obtain ⟨y, rfl⟩ := e.surjective x
      have h1 : t j (e y) = e _ := 𝒮.split hT hV1 hC hcompl j y
      have h2 : ∀ z, s j (e' z) = e' _ := 𝒮'.split hT' hW1 hC' hcompl' j
      rw [h1]
      simp only [LinearEquiv.trans_apply, LinearEquiv.symm_apply_apply]
      rw [h2]
      exact congrArg e' (Prod.ext (hU1 j y.1) (hU2 j y.2))
    · push_neg at hV
      have hW : ∀ w : W, w = 0 := fun w => by
        have h1 := LinearMap.congr_fun σ.P_sum w
        rw [LinearMap.sum_apply] at h1
        refine Eq.trans (show w = (1 : Module.End K W) w from rfl) (h1.symm.trans ?_)
        exact Finset.sum_eq_zero fun ν _ => by rw [(hzero ν).1 (LinearMap.ext fun x => hV _)]; rfl
      exact ⟨{ (0 : V →ₗ[K] W) with invFun := 0, left_inv := fun x => (hV x).symm, right_inv := fun x => (hW x).symm }, fun j x =>
        (hW _).trans (hW _).symm⟩

/-- **From a big module to a simple summand.** -/
theorem conj_of_big {V W : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V] [AddCommGroup W] [Module K W]
    [FiniteDimensional K W] {ρ : QWt q a d (Module.End K V)} {σ : QWt q' a d (Module.End K W)} {t s}
    (hwt : ∀ μ, Module.finrank K (LinearMap.range (ρ.P μ)) = Module.finrank K (LinearMap.range (σ.P μ)))
    (hprim : ∀ μ, Module.finrank K (ρ.prim μ) = Module.finrank K (σ.prim μ)) (hT : 𝒮.T ρ t) (hT' : 𝒮'.T σ s) (hU : Conj t s)
    {lam : I → ℤ} (h1 : Module.finrank K (ρ.prim lam) = 1) (hM : ∀ μ, μ ≠ lam → ρ.prim μ ≠ ⊥ → Match 𝒮 𝒮' μ) : Match 𝒮 𝒮' lam := by
  refine ⟨fun {X Y} _ _ _ _ {τ υ x y r r'} hx hx0 hy hy0 hr hr' => ?_⟩
  obtain ⟨ht, hht⟩ := h.exists_ht
  haveI := hx.finiteDimensional hht
  haveI := hy.finiteDimensional hht
  obtain ⟨v, hv, hv0⟩ := (Submodule.ne_bot_iff (ρ.prim lam)).1 fun h => by rw [h, finrank_bot] at h1; exact zero_ne_one h1
  obtain ⟨w, hw, hw0⟩ := (Submodule.ne_bot_iff (σ.prim lam)).1 fun h => by rw [hprim, h, finrank_bot] at h1; exact zero_ne_one h1
  rw [mem_prim] at hv hw
  have hV1 := stable_span ρ hv.1 hv.2
  have hW1 := stable_span σ hw.1 hw.2
  obtain ⟨C, hC, hcompl⟩ := reducible_all h hq ρ _ hV1
  obtain ⟨C', hC', hcompl'⟩ := reducible_all h hq' σ _ hW1
  have hh := restrict_isHighest hv.1 hv.2
  have hh' := restrict_isHighest hw.1 hw.2
  have h0 : (⟨v, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span K (Set.range (ρ.word v))) ≠ 0 := fun h => hv0 (congrArg Subtype.val h)
  have h0' : (⟨w, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span K (Set.range (σ.word w))) ≠ 0 := fun h => hw0 (congrArg Subtype.val h)
  have hsplit := finrank_prim_split hcompl hV1 hC
  obtain ⟨U2, hU2⟩ := conj_of_prim h hoff hq hq' 𝒮 𝒮' _ (ρ := ρ.restrict hC) (σ := σ.restrict hC') rfl (fun ν => by
    have e1 := finrank_P_split hcompl hV1 hC ν
    have e2 := finrank_P_split hcompl' hW1 hC' ν
    have e3 := finrank_highest_pair h hoff hq hq' hh h0 hh' h0' ν
    have e4 := hwt ν
    omega) (𝒮.cut_mem hT hC hV1 hcompl.symm) (𝒮'.cut_mem hT' hC' hW1 hcompl'.symm) fun μ hμ => by
      have e1 := hsplit μ
      have k1 : μ ≠ lam := fun e => by
        subst e
        rw [h1, finrank_prim_highest hht hh h0 (isSimple_all h hq hh), if_pos rfl] at e1
        exact hμ (Submodule.finrank_eq_zero.1 (by omega))
      have k2 : ρ.prim μ ≠ ⊥ := fun e => by
        rw [e, finrank_bot] at e1
        exact hμ (Submodule.finrank_eq_zero.1 (by omega))
      exact hM μ k1 k2
  obtain ⟨U, hU⟩ := hU
  let e := Submodule.prodEquivOfIsCompl _ _ hcompl
  let e' := Submodule.prodEquivOfIsCompl _ _ hcompl'
  have s1 : ∀ j y, t j (e y) = e _ := 𝒮.split hT hV1 hC hcompl
  have s2 : ∀ j z, s j (e' z) = e' _ := 𝒮'.split hT' hW1 hC' hcompl'
  let φ := ((e.trans U).trans e'.symm).trans ((LinearEquiv.refl K _).prodCongr U2.symm)
  obtain ⟨ψ, hψ⟩ := DirectSumCancellation.cancel_ops (f := cut t hcompl) (g := cut s hcompl') (h := cut t hcompl.symm) φ fun j y m => by
    have e1 : (e.symm (t j (e (y, m)))) = (cut t hcompl j y, cut t hcompl.symm j m) := by rw [s1, e.symm_apply_apply]
    have e2 : ∀ z, e'.symm (s j z) = (cut s hcompl' j (e'.symm z).1, cut s hcompl'.symm j (e'.symm z).2) := fun z => by
      obtain ⟨z, rfl⟩ := e'.surjective z
      rw [s2, e'.symm_apply_apply, e'.symm_apply_apply]
    rw [← e1]
    change ((e'.symm (U (e (e.symm _)))).1, U2.symm (e'.symm (U (e (e.symm _)))).2) = _
    rw [e.apply_symm_apply, hU, e2]
    refine Prod.ext rfl ?_
    change U2.symm _ = cut t hcompl.symm j (U2.symm _)
    rw [U2.symm_apply_eq, hU2, U2.apply_symm_apply]
    rfl
  obtain ⟨i, -⟩ := iso_all h hq hx hh hx0 h0
  obtain ⟨i', -⟩ := iso_all h hq' hh' hy h0' hy0
  refine ⟨(i.toEquiv.trans ψ).trans i'.toEquiv, fun j z => ?_⟩
  have e1 := 𝒮.nat hr (𝒮.cut_mem hT hV1 hC hcompl) i.intertwines j z
  have e2 := 𝒮'.nat (𝒮'.cut_mem hT' hW1 hC' hcompl') hr' i'.intertwines j (ψ (i.toEquiv z))
  exact (congrArg (fun z => i'.toEquiv (ψ z)) e1).trans ((congrArg i'.toEquiv (hψ j _)).trans e2)

end Compare

end QuantumWeight.QWt
