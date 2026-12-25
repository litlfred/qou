import MathlibExt.QuantumTensorRule
import MathlibExt.QuantumWeightReducibility

/-!
# Counting simple summands of a weight module

`U_q(𝔤)`-modules over a field `K`, as weight modules (`QWt`). No assumption that every
highest-weight module is simple is made here; that is known for generic `q` only.

* `iso_of_simple`: two simple modules with the same highest weight are isomorphic.
* `Reducible`: every stable submodule has a stable complement.
* `finrank_P_eq_sum`: in such a module of finite dimension,
  `dim M_μ = ∑_ν dim prim_ν(M) · f(ν, μ)`, where `f(ν, μ)` is the dimension of the weight space `μ`
  in the simple module of highest weight `ν`, and `prim_ν(M)` is the space of vectors of weight `ν`
  killed by all `E_i`.
* `exists_simple_le`: for a highest-weight module `V` there is a simple module with the same highest
  weight, and its weight multiplicities are at most those of `V`. It is the submodule of the dual of
  `V` that the functional `v ↦ 1` generates.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

namespace QuantumWeight

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {K : Type u} [Field K] {q : Kˣ} {ht : (I → ℤ) →+ ℤ}

/-- The vectors of highest weight are the multiples of `v`. -/
lemma smul_of_highest (hht : ∀ i, 0 < ht (root a i)) {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {lam : I → ℤ} {v : M} (hv : ρ.IsHighest lam v) {x : M}
    (hx : ρ.P lam x = x) : ∃ c : K, x = c • v := by
  have h1 : x ∈ Submodule.span K {v} := by
    refine Submodule.span_mono ?_ (mem_span_weight hv hx)
    rintro _ ⟨l, hl, rfl⟩
    have h1 := ht_wtOf (lam := lam) hht l
    have hl : lam = wtOf a lam l := hl
    rw [← hl] at h1
    have h2 : l = [] := List.eq_nil_of_length_eq_zero (by omega)
    rw [h2]; rfl
  obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp h1
  exact ⟨c, hc.symm⟩

/-- A stable submodule that contains the generator is everything. -/
lemma eq_top_of_generator {M : Type*} [AddCommGroup M] [Module K M] {ρ : QWt q a d (Module.End K M)}
    {lam : I → ℤ} {v : M} (hv : ρ.IsHighest lam v) {L : Submodule K M} (hL : ρ.Stable L)
    (h : v ∈ L) : L = ⊤ := by
  rw [eq_top_iff, ← hv.span, Submodule.span_le]
  rintro _ ⟨l, rfl⟩
  induction l with
  | nil => exact h
  | cons i l ih => exact hL.F i _ ih

/-- **Two simple modules with the same highest weight are isomorphic.** -/
theorem iso_of_simple (hht : ∀ i, 0 < ht (root a i)) {M N : Type*} [AddCommGroup M] [Module K M]
    [AddCommGroup N] [Module K N] {lam : I → ℤ} {ρ : QWt q a d (Module.End K M)}
    {σ : QWt q a d (Module.End K N)} {v : M} {w : N} (hv : ρ.IsHighest lam v)
    (hw : σ.IsHighest lam w) (hv0 : v ≠ 0) (hw0 : w ≠ 0) (hρ : ρ.IsSimple) (hσ : σ.IsSimple) :
    ∃ e : ρ.Iso σ, e.toEquiv v = w := by
  obtain ⟨hP, hE⟩ := prod_primitive hv hw
  refine exists_iso_of_prod_simple hv hw hv0 hw0 ?_
  have hx := restrict_isHighest hP hE
  set W := Submodule.span K (Set.range ((ρ.prod σ).word (v, w)))
  set τ := (ρ.prod σ).restrict (stable_span (ρ.prod σ) hP hE)
  let x : W := ⟨(v, w), Submodule.subset_span ⟨[], rfl⟩⟩
  change τ.IsSimple
  intro L hL
  -- a vector of `L` with a component `v` or `w` gives the generator
  have key : ∀ y ∈ L, (y : M × N).1 = v ∨ (y : M × N).2 = w → L = ⊤ := by
    intro y hy h
    obtain ⟨c, hc⟩ := smul_of_highest hht hx (x := τ.P lam y) (by
      rw [← Module.End.mul_apply, τ.P_mul, if_pos rfl])
    have h1 : ((ρ.P lam (y : M × N).1, σ.P lam (y : M × N).2) : M × N) = (c • v, c • w) :=
      congrArg Subtype.val hc
    have h2 := congrArg Prod.fst h1
    have h3 := congrArg Prod.snd h1
    dsimp only at h2 h3
    have hc1 : c = 1 := by
      rcases h with h | h
      · rw [h, hv.P_v] at h2
        by_contra h4
        exact (sub_ne_zero.mpr h4) ((eq_zero_or_eq_zero_of_smul_eq_zero (by
          rw [sub_smul, one_smul, ← h2, sub_self] : (c - 1) • v = 0)).resolve_right hv0)
      · rw [h, hw.P_v] at h3
        by_contra h4
        exact (sub_ne_zero.mpr h4) ((eq_zero_or_eq_zero_of_smul_eq_zero (by
          rw [sub_smul, one_smul, ← h3, sub_self] : (c - 1) • w = 0)).resolve_right hw0)
    rw [hc1, one_smul] at hc
    exact eq_top_of_generator hx hL (hc ▸ hL.P lam y hy)
  have s1 : ρ.Stable (L.map ((LinearMap.fst K M N) ∘ₗ W.subtype)) := by
    refine ⟨?_, ?_, ?_⟩ <;> rintro i _ ⟨y, hy, rfl⟩
    · exact ⟨τ.E i y, hL.E i y hy, rfl⟩
    · exact ⟨τ.F i y, hL.F i y hy, rfl⟩
    · exact ⟨τ.P i y, hL.P i y hy, rfl⟩
  have s2 : σ.Stable (L.map ((LinearMap.snd K M N) ∘ₗ W.subtype)) := by
    refine ⟨?_, ?_, ?_⟩ <;> rintro i _ ⟨y, hy, rfl⟩
    · exact ⟨τ.E i y, hL.E i y hy, rfl⟩
    · exact ⟨τ.F i y, hL.F i y hy, rfl⟩
    · exact ⟨τ.P i y, hL.P i y hy, rfl⟩
  rcases hρ _ s1 with h1 | h1
  · rcases hσ _ s2 with h2 | h2
    · refine Or.inl (eq_bot_iff.mpr fun y hy => (Submodule.mem_bot K).mpr (Subtype.ext ?_))
      exact Prod.ext ((Submodule.mem_bot K).mp (h1 ▸ ⟨y, hy, rfl⟩))
        ((Submodule.mem_bot K).mp (h2 ▸ ⟨y, hy, rfl⟩))
    · obtain ⟨y, hy, h⟩ := h2 ▸ Submodule.mem_top (x := w)
      exact Or.inr (key y hy (Or.inr h))
  · obtain ⟨y, hy, h⟩ := h1 ▸ Submodule.mem_top (x := v)
    exact Or.inr (key y hy (Or.inl h))

/-- There is a function `f` that gives the weight multiplicities of the simple highest-weight
modules. -/
lemma exists_char (hht : ∀ i, 0 < ht (root a i)) (q : Kˣ) :
    ∃ f : (I → ℤ) → (I → ℤ) → ℕ, ∀ (ν : I → ℤ) (M : Type u) [AddCommGroup M] [Module K M]
      (τ : QWt q a d (Module.End K M)) (x : M), τ.IsHighest ν x → x ≠ 0 → τ.IsSimple →
      ∀ μ, Module.finrank K (LinearMap.range (τ.P μ)) = f ν μ := by
  have h : ∀ ν : I → ℤ, ∃ g : (I → ℤ) → ℕ, ∀ (M : Type u) [AddCommGroup M] [Module K M]
      (τ : QWt q a d (Module.End K M)) (x : M), τ.IsHighest ν x → x ≠ 0 → τ.IsSimple →
      ∀ μ, Module.finrank K (LinearMap.range (τ.P μ)) = g μ := by
    intro ν
    by_cases h : ∃ (M : Type u) (_ : AddCommGroup M) (_ : Module K M)
        (τ : QWt q a d (Module.End K M)) (x : M), τ.IsHighest ν x ∧ x ≠ 0 ∧ τ.IsSimple
    · obtain ⟨M, _, _, τ, x, hx, hx0, hs⟩ := h
      refine ⟨fun μ => Module.finrank K (LinearMap.range (τ.P μ)), ?_⟩
      intro M' _ _ τ' x' hx' hx0' hs' μ
      obtain ⟨e, -⟩ := iso_of_simple hht hx' hx hx0' hx0 hs' hs
      exact e.finrank_eq μ
    · refine ⟨0, fun M _ _ τ x hx hx0 hs => ?_⟩
      exact absurd ⟨M, inferInstance, inferInstance, τ, x, hx, hx0, hs⟩ h
  choose f hf using h
  exact ⟨f, hf⟩

/-- Every stable submodule has a stable complement. -/
def Reducible {A : Type*} [CommRing A] {q : Aˣ} {M : Type*} [AddCommGroup M] [Module A M]
    (ρ : QWt q a d (Module.End A M)) : Prop :=
  ∀ N, ρ.Stable N → ∃ C, ρ.Stable C ∧ IsCompl N C

lemma Stable.map_subtype {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {N : Submodule K M} (hN : ρ.Stable N) {L : Submodule K N}
    (hL : (ρ.restrict hN).Stable L) : ρ.Stable (L.map N.subtype) := by
  refine ⟨?_, ?_, ?_⟩ <;> rintro i _ ⟨y, hy, rfl⟩
  · exact ⟨_, hL.E i y hy, rfl⟩
  · exact ⟨_, hL.F i y hy, rfl⟩
  · exact ⟨_, hL.P i y hy, rfl⟩

lemma Reducible.restrict {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} (h : ρ.Reducible) {N : Submodule K M} (hN : ρ.Stable N) :
    (ρ.restrict hN).Reducible := by
  intro L hL
  obtain ⟨C, hC, hc⟩ := h _ (Stable.map_subtype hN hL)
  refine ⟨C.comap N.subtype, hN.comap hC, ?_⟩
  constructor
  · rw [disjoint_iff, eq_bot_iff]
    rintro y ⟨h1, h2⟩
    have h3 : (y : M) ∈ L.map N.subtype ⊓ C := ⟨⟨y, h1, rfl⟩, h2⟩
    rw [hc.inf_eq_bot, Submodule.mem_bot] at h3
    exact (Submodule.mem_bot K).mpr (Subtype.ext h3)
  · rw [codisjoint_iff, eq_top_iff]
    intro y _
    obtain ⟨_, ⟨l, hl, rfl⟩, c, hcC, h3⟩ := Submodule.mem_sup.mp
      (hc.sup_eq_top ▸ Submodule.mem_top (x := (y : M)))
    have h4 : c = ((y - l : N) : M) := by
      rw [Submodule.coe_sub, ← h3]; simp
    refine Submodule.mem_sup.mpr ⟨l, hl, y - l, ?_, by abel⟩
    rw [Submodule.mem_comap, Submodule.subtype_apply, ← h4]
    exact hcC

/-- A highest-weight module in which submodules have complements is simple. -/
lemma Reducible.isSimple (hht : ∀ i, 0 < ht (root a i)) {M : Type u} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} (h : ρ.Reducible) {lam : I → ℤ} {v : M}
    (hv : ρ.IsHighest lam v) : ρ.IsSimple := by
  intro L hL
  obtain ⟨C, hC, hc⟩ := h L hL
  obtain ⟨x, hx, y, hy, hxy⟩ := Submodule.mem_sup.mp
    (hc.sup_eq_top ▸ Submodule.mem_top (x := v))
  have hxy' : ρ.P lam (x + y) = x + y := by rw [hxy, hv.P_v]
  obtain ⟨h1, h2⟩ := split_P hc hL hC lam hx hy hxy'
  obtain ⟨c, hcv⟩ := smul_of_highest hht hv h1
  by_cases hc0 : c = 0
  · rw [hc0, zero_smul] at hcv
    rw [hcv, zero_add] at hxy
    have hCt := eq_top_of_generator hv hC (hxy ▸ hy)
    have := hc.inf_eq_bot
    rw [hCt, inf_top_eq] at this
    exact Or.inl this
  · refine Or.inr (eq_top_of_generator hv hL ?_)
    have : v = c⁻¹ • x := by rw [hcv, smul_smul, inv_mul_cancel₀ hc0, one_smul]
    rw [this]; exact L.smul_mem _ hx

/-- **The count.** Let `f ν μ` be the dimension of the weight space `μ` in every simple module of
highest weight `ν`. If stable submodules of `M` have stable complements, then
`dim M_μ = ∑_ν dim prim_ν(M) · f ν μ`. -/
theorem finrank_P_eq_sum (hht : ∀ i, 0 < ht (root a i)) {f : (I → ℤ) → (I → ℤ) → ℕ}
    (hf : ∀ (ν : I → ℤ) (L : Type u) [AddCommGroup L] [Module K L] (τ : QWt q a d (Module.End K L))
      (x : L), τ.IsHighest ν x → x ≠ 0 → τ.IsSimple →
      ∀ μ, Module.finrank K (LinearMap.range (τ.P μ)) = f ν μ) (n : ℕ) :
    ∀ {M : Type u} [AddCommGroup M] [Module K M] [FiniteDimensional K M]
      (ρ : QWt q a d (Module.End K M)), Module.finrank K M = n → ρ.Reducible →
      ∀ {T : Finset (I → ℤ)}, ρ.S ⊆ T → ∀ μ, Module.finrank K (LinearMap.range (ρ.P μ))
        = ∑ ν ∈ T, Module.finrank K (ρ.prim ν) * f ν μ := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro M _ _ _ ρ hn hρ T hT μ
    by_cases h0 : ∀ x : M, x = 0
    · have h1 : ∀ L : Submodule K M, Module.finrank K L = 0 := fun L => by
        rw [(eq_bot_iff.mpr fun x _ => (Submodule.mem_bot K).mpr (h0 x) : L = ⊥), finrank_bot]
      rw [h1]
      exact (Finset.sum_eq_zero fun ν _ => by rw [h1, zero_mul]).symm
    push_neg at h0
    obtain ⟨x, hx0⟩ := h0
    have htop : (⊤ : Submodule K M) ≠ ⊥ := fun h =>
      hx0 ((Submodule.mem_bot K).mp (h ▸ Submodule.mem_top))
    obtain ⟨κ, w, -, hw0, hw, hE⟩ := exists_primitive (ρ := ρ) (L := ⊤) hht
      ⟨fun _ _ _ => Submodule.mem_top, fun _ _ _ => Submodule.mem_top,
        fun _ _ _ => Submodule.mem_top⟩ htop
    have hN := stable_span ρ hw hE
    have hhw := restrict_isHighest hw hE
    have hw0' : (⟨w, Submodule.subset_span ⟨[], rfl⟩⟩ :
        Submodule.span K (Set.range (ρ.word w))) ≠ 0 := fun h => hw0 (congrArg Subtype.val h)
    have hs := (hρ.restrict hN).isSimple hht hhw
    obtain ⟨C, hC, hc⟩ := hρ _ hN
    have hlt : Module.finrank K C < n := by
      rw [← hn]
      refine Submodule.finrank_lt fun h => hw0 ?_
      have h1 := hc.inf_eq_bot
      rw [h, inf_top_eq] at h1
      exact (Submodule.mem_bot K).mp (h1 ▸ Submodule.subset_span ⟨[], rfl⟩)
    have h1 := ih _ hlt (ρ.restrict hC) rfl (hρ.restrict hC) (T := T) hT μ
    rw [finrank_P_split hc hN hC, h1, hf κ _ _ _ hhw hw0' hs]
    have h2 : ∀ ν ∈ T, Module.finrank K (ρ.prim ν) * f ν μ
        = (if ν = κ then f κ μ else 0) + Module.finrank K ((ρ.restrict hC).prim ν) * f ν μ := by
      intro ν _
      rw [finrank_prim_split hc hN hC, finrank_prim_highest hht hhw hw0' hs, add_mul]
      split_ifs with h
      · rw [h, one_mul]
      · rw [zero_mul]
    rw [Finset.sum_congr rfl h2, Finset.sum_add_distrib, Finset.sum_ite_eq',
      if_pos (hT (mem_S hw hw0))]

/-- **A simple module below a highest-weight module.** -/
theorem exists_simple_le (hht : ∀ i, 0 < ht (root a i)) {V : Type u} [AddCommGroup V] [Module K V]
    {ρ : QWt q a d (Module.End K V)} {lam : I → ℤ} {v : V} (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) :
    ∃ (L : Type u) (_ : AddCommGroup L) (_ : Module K L) (_ : FiniteDimensional K L)
      (τ : QWt q a d (Module.End K L)) (x : L), x ≠ 0 ∧ τ.IsHighest lam x ∧ τ.IsSimple ∧
      ∀ μ, Module.finrank K (LinearMap.range (τ.P μ))
        ≤ Module.finrank K (LinearMap.range (ρ.P μ)) := by
  haveI := hv.finiteDimensional hht
  obtain ⟨ψ, hψ⟩ : ∃ ψ : Module.Dual K V, ψ v ≠ 0 := by
    by_contra h
    push_neg at h
    exact hv0 ((Module.forall_dual_apply_eq_zero_iff K v).mp h)
  let φ : Module.Dual K V := ψ ∘ₗ ρ.P lam
  have hφv : φ v ≠ 0 := by change ψ (ρ.P lam v) ≠ 0; rwa [hv.P_v]
  have hφP : ρ.contra.P lam φ = φ := LinearMap.ext fun z => by
    change ψ (ρ.P lam (ρ.P lam z)) = ψ (ρ.P lam z)
    rw [← Module.End.mul_apply, ρ.P_mul, if_pos rfl]
  -- a functional of weight `lam` is a multiple of `φ`
  have hmult : ∀ χ : Module.Dual K V, ρ.contra.P lam χ = χ → χ v • φ = φ v • χ := by
    intro χ hχ
    refine LinearMap.ext fun z => ?_
    obtain ⟨c, hc⟩ := smul_of_highest hht hv (x := ρ.P lam z) (by
      rw [← Module.End.mul_apply, ρ.P_mul, if_pos rfl])
    have h1 : χ z = c * χ v := by
      rw [← hχ]
      change χ (ρ.P lam z) = c * χ (ρ.P lam v)
      rw [hc, hv.P_v, map_smul, smul_eq_mul]
    have h2 : φ z = c * φ v := by
      change ψ (ρ.P lam z) = c * ψ (ρ.P lam v)
      rw [hc, hv.P_v, map_smul, smul_eq_mul]
    rw [LinearMap.smul_apply, LinearMap.smul_apply, h1, h2, smul_eq_mul, smul_eq_mul]
    ring
  have hup : ∀ i, ρ.P (lam + root a i) = 0 := fun i => by
    refine LinearMap.ext fun z => ?_
    by_contra h0
    obtain ⟨l, hl⟩ := exists_word hv (w := ρ.P (lam + root a i) z) (by
      rw [← Module.End.mul_apply, ρ.P_mul, if_pos rfl]) h0
    have h1 := ht_wtOf (lam := lam) hht l
    rw [← hl, map_add] at h1
    have := hht i
    omega
  have hφE : ∀ i, ρ.contra.E i φ = 0 := fun i => LinearMap.ext fun z => by
    change ψ (ρ.P lam (ρ.F i z)) = 0
    have h := LinearMap.congr_fun (ρ.F_P i (lam + root a i)) z
    rw [add_sub_cancel_right, hup, mul_zero] at h
    rw [← Module.End.mul_apply, ← h]
    exact map_zero ψ
  have hφ0 : φ ≠ 0 := fun h => hφv (by rw [h]; rfl)
  have hD := stable_span ρ.contra hφP hφE
  have hDh := restrict_isHighest hφP hφE
  -- every nonzero stable submodule of the dual contains `φ`
  have hsoc : ∀ L : Submodule K (Module.Dual K V), ρ.contra.Stable L → L ≠ ⊥ → φ ∈ L := by
    intro L hL hL0
    obtain ⟨χ, hχ, hχ0⟩ := (Submodule.ne_bot_iff L).mp hL0
    obtain ⟨χ', hχ', h1⟩ : ∃ χ' ∈ L, χ' v ≠ 0 := by
      by_contra hno
      push_neg at hno
      have h2 : ∀ l : List I, ∀ χ ∈ L, χ (ρ.word v l) = 0 := by
        intro l
        induction l with
        | nil => exact hno
        | cons i l ih => exact fun χ hχ => ih _ (hL.E i χ hχ)
      refine hχ0 (LinearMap.ext fun z => ?_)
      have h3 : (⊤ : Submodule K V) ≤ LinearMap.ker χ := by
        rw [← hv.span, Submodule.span_le]
        rintro _ ⟨l, rfl⟩
        exact h2 l χ hχ
      exact h3 Submodule.mem_top
    have h2 := hmult (ρ.contra.P lam χ') (by
      rw [← Module.End.mul_apply, ρ.contra.P_mul, if_pos rfl])
    have h3 : (ρ.contra.P lam χ') v = χ' v := by
      change χ' (ρ.P lam v) = _
      rw [hv.P_v]
    rw [h3] at h2
    have h4 : φ = (χ' v)⁻¹ • φ v • ρ.contra.P lam χ' := by
      rw [← h2, smul_smul, inv_mul_cancel₀ h1, one_smul]
    rw [h4]
    exact L.smul_mem _ (L.smul_mem _ (hL.P lam χ' hχ'))
  refine ⟨Submodule.span K (Set.range (ρ.contra.word φ)), inferInstance, inferInstance,
    inferInstance, ρ.contra.restrict hD, ⟨φ, Submodule.subset_span ⟨[], rfl⟩⟩,
    fun h => hφ0 (congrArg Subtype.val h), hDh, fun L hL => ?_, fun μ => ?_⟩
  · refine or_iff_not_imp_left.mpr fun hL0 => ?_
    have h1 := hsoc _ (Stable.map_subtype hD hL) fun h => hL0 (by
      
      refine eq_bot_iff.mpr fun y hy => (Submodule.mem_bot K).mpr (Subtype.ext ?_)
      exact (Submodule.mem_bot K).mp (h ▸ ⟨y, hy, rfl⟩))
    obtain ⟨y, hy, h2⟩ := h1
    exact eq_top_of_generator hDh hL (by
      have h3 : y = ⟨φ, Submodule.subset_span ⟨[], rfl⟩⟩ := Subtype.ext h2
      rw [← h3]; exact hy)
  · have h1 : Module.finrank K (LinearMap.range (ρ.contra.P μ))
        = Module.finrank K (LinearMap.range (ρ.P μ)) :=
      LinearMap.finrank_range_dualMap_eq_finrank_range (ρ.P μ)
    rw [← h1]
    refine LinearMap.finrank_le_finrank_of_injective
      (f := (Submodule.subtype _ ∘ₗ Submodule.subtype _).codRestrict _ ?_) ?_
    · rintro ⟨_, y, rfl⟩
      exact ⟨y, rfl⟩
    · intro y z h
      exact Subtype.ext (Subtype.ext (congrArg (fun t : LinearMap.range (ρ.contra.P μ) =>
        (t : Module.Dual K V)) h))

end QWt

end QuantumWeight
