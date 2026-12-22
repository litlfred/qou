import MathlibExt.QuantumClassification
import MathlibExt.QuantumWeightSplitting

/-!
# Every simple module with a zero weight acts between two copies of a deep simple module

Let `K` be a field of characteristic `0` in which `[m]_{q_i} ≠ 0` for `m ≠ 0`, and write `L(ν)` for the simple module of
dominant highest weight `ν`. Suppose that the tensor product of two simple modules is completely
reducible (`H1`), and that `L(ν)` exists for every dominant `ν`.

**Theorem** (`exists_acting`). Let `S` be a simple module that has a simple root as a weight. For
`Λ` deep enough in the dominant chamber there is a nonzero map of weight modules
`L(Λ) ⊗ S → L(Λ)`. In fact `L(Λ)` occurs in `L(Λ) ⊗ S` with multiplicity `dim S_0`.

*Proof.* Three facts on multiplicities.

1. (`finrank_le_cartan`) `dim L(ν)_{ν−β} ≤ dim L(ν+κ)_{ν+κ−β}`: the product of the highest-weight
   vectors generates `L(ν+κ)` in `L(ν) ⊗ L(κ)`, and the coefficient of the highest-weight vector of
   `L(κ)` maps it onto `L(ν)`.
2. (`exists_bound`) `dim L(ν)_{ν−β}` is at most the number of words in the `F_i` of a length that
   depends on `β` only. With 1 it follows that `dim L(ν)_{ν−β}` does not depend on `ν` when `ν` is
   deep; call it `D(β)`.
3. (`finrank_prim_tensor_le`) `L(Λ+β)` occurs in `L(Λ) ⊗ S` at most `dim S_β` times: a
   highest-weight vector is determined by its coefficient at the highest-weight vector of `L(Λ)`.

Now count the vectors of weight `Λ` in `L(Λ) ⊗ S` twice. As a tensor product it is
`∑_β D(β) dim S_β`. As a sum of simple modules it is `∑_β m_β D(β)` with `m_β ≤ dim S_β`. So
`m_β = dim S_β` where `D(β) ≠ 0`, and `D(0) = 1`. Last, `S_0 ≠ 0`: from a vector of the highest
weight `k α_i`, `k ≥ 1`, that `S` has on the line of `α_i`, the operator `F_i^k` leads to a nonzero
vector of weight `0` (`zero_weight`). ∎

No character formula is used, and no restriction on the Cartan matrix beyond the hypotheses.
-/

universe u

open TensorProduct

namespace QuantumWeight

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {K : Type u} [Field K] {q : Kˣ} {ht : (I → ℤ) →+ ℤ}

/-- A module with a simple root as a weight has the weight `0`. -/
lemma zero_weight (hht : ∀ i, 0 < ht (root a i)) (hd : ∀ i, a i i = 2)
    (hgen : ∀ (i : I) (m : ℤ), m ≠ 0 → qIntZ (q ^ d i) m ≠ 0) {S : Type*} [AddCommGroup S]
    [Module K S] {τ : QWt q a d (Module.End K S)} {i : I} {x : S} (hx0 : x ≠ 0)
    (hx : τ.P (root a i) x = x) : ∃ y, y ≠ 0 ∧ τ.P 0 y = y := by
  have hinj : ∀ k l : ℕ, k • root a i = l • root a i → k = l := fun k l h => by
    have h1 := congrArg ht h
    rw [map_nsmul, map_nsmul, nsmul_eq_mul, nsmul_eq_mul] at h1
    exact_mod_cast mul_right_cancel₀ (hht i).ne' h1
  let T : Set ℕ := {k | ∃ z, z ≠ 0 ∧ τ.P (k • root a i) z = z}
  have hT : T.Finite := by
    refine (τ.S.finite_toSet.preimage (f := fun k : ℕ => k • root a i)
      fun k _ l _ h => hinj k l h).subset ?_
    rintro k ⟨z, hz0, hz⟩
    exact mem_S hz hz0
  have h1 : 1 ∈ T := ⟨x, hx0, by rw [one_smul, hx]⟩
  obtain ⟨k, ⟨z, hz0, hz⟩, hmax⟩ := hT.exists_maximal ⟨1, h1⟩
  have hE : τ.E i z = 0 := by
    by_contra h
    have h2 := LinearMap.congr_fun (τ.E_P i (k • root a i)) z
    rw [Module.End.mul_apply, Module.End.mul_apply, hz, ← succ_nsmul] at h2
    have := hmax (y := k + 1) ⟨_, h, h2.symm⟩ (Nat.le_succ k)
    omega
  have hki : (k • root a i) i = 2 * k := by
    rw [Pi.smul_apply, root, hd, nsmul_eq_mul]; ring
  refine ⟨_, word_replicate_ne_zero hd hgen hz hE hz0 k fun m hm => by rw [hki]; omega, ?_⟩
  have hw : ∀ n : ℕ, wtOf a (k • root a i) (List.replicate n i)
      = k • root a i - n • root a i := fun n => by
    induction n with
    | zero => rw [zero_smul, sub_zero]; rfl
    | succ n ih => rw [List.replicate_succ, wtOf, ih, succ_nsmul]; abel
  have h2 := P_word hz (List.replicate k i)
  rwa [hw, sub_self] at h2

/-- The functional that takes the coefficient of a highest-weight vector. -/
lemma exists_coeff {W : Type*} [AddCommGroup W] [Module K W] (σ : QWt q a d (Module.End K W))
    {κ : I → ℤ} {w : W} (hw : σ.P κ w = w) (hw0 : w ≠ 0) :
    ∃ ω : W →ₗ[K] K, ω w = 1 ∧ ∀ y, ω (σ.P κ y) = ω y := by
  obtain ⟨f, hf, -⟩ := Submodule.exists_dual_map_eq_bot_of_notMem (p := (⊥ : Submodule K W))
    (fun h => hw0 ((Submodule.mem_bot K).mp h)) inferInstance
  refine ⟨(f w)⁻¹ • f ∘ₗ σ.P κ, ?_, fun y => ?_⟩
  · rw [LinearMap.smul_apply, LinearMap.comp_apply, hw]; exact inv_mul_cancel₀ hf
  · rw [LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.comp_apply,
      ← Module.End.mul_apply, σ.P_mul, if_pos rfl]

section Multiplicities

variable (hht : ∀ i, 0 < ht (root a i))
  (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
  (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1)
include hht

/-- `dim L(ν)_μ ≤ dim L(ν+κ)_{μ+κ}`. -/
lemma finrank_le_cartan {V W X : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    [AddCommGroup X] [Module K X] {ρ : QWt q a d (Module.End K V)} {σ : QWt q a d (Module.End K W)}
    {υ : QWt q a d (Module.End K X)} {ν κ : I → ℤ} {v : V} {w : W} {x : X}
    (hv : ρ.IsHighest ν v) (hw : σ.IsHighest κ w) (hx : υ.IsHighest (ν + κ) x) (hv0 : v ≠ 0)
    (hw0 : w ≠ 0) (hx0 : x ≠ 0) (hυ : υ.IsSimple) (hR : (ρ.tensor σ hs hd hl).Reducible)
    (μ : I → ℤ) : Module.finrank K (LinearMap.range (ρ.P μ))
      ≤ Module.finrank K (LinearMap.range (υ.P (μ + κ))) := by
  haveI := hv.finiteDimensional hht
  haveI := hw.finiteDimensional hht
  obtain ⟨ω, hω1, hω⟩ := exists_coeff σ hw.P_v hw0
  set θ := ρ.tensor σ hs hd hl
  have htP : θ.P (ν + κ) (v ⊗ₜ w) = v ⊗ₜ w := tensor_P_self hs hd hl hv.P_v hw.P_v
  have htE : ∀ i, θ.E i (v ⊗ₜ w) = 0 := fun i => by
    rw [tensor_E, hv.E_v, hw.E_v, zero_tmul, tmul_zero, add_zero]
  let T : V ⊗[K] W →ₗ[K] V := (TensorProduct.rid K V).toLinearMap ∘ₗ ω.lTensor V
  have hT : ∀ y z, T (y ⊗ₜ z) = ω z • y := fun y z => by
    change TensorProduct.rid K V (ω.lTensor V (y ⊗ₜ z)) = _
    rw [LinearMap.lTensor_tmul, TensorProduct.rid_tmul]
  have hTv : T (v ⊗ₜ w) = v := by rw [hT, hω1, one_smul]
  have hωF : ∀ i z, ω (σ.F i z) = 0 := fun i z => by
    have h1 := LinearMap.congr_fun (σ.F_P i (κ + root a i)) z
    rw [Module.End.mul_apply, Module.End.mul_apply, add_sub_cancel_right,
      eq_zero_of_above (x := σ.P (κ + root a i) z) hht hw i (by
        rw [← Module.End.mul_apply, σ.P_mul, if_pos rfl]), map_zero] at h1
    rw [← hω, ← h1, map_zero]
  have hTF : ∀ i t, T (θ.F i t) = ρ.F i (T t) := fun i t => by
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add y z hy hz => rw [map_add, map_add, map_add, map_add, hy, hz]
    | tmul y z => rw [tensor_F, map_add, hT, hT, hT, hωF, zero_smul, add_zero, map_smul]
  have hTP : ∀ t, T (θ.P (μ + κ) t) = ρ.P μ (T t) := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add y z hy hz => rw [map_add, map_add, map_add, map_add, hy, hz]
    | tmul y z =>
      induction y using weight_induction (ρ := ρ) with
      | h0 => simp
      | hadd y y' hy hy' => rw [add_tmul, map_add, map_add, map_add, map_add, hy, hy']
      | hP ν' y hy =>
        induction z using weight_induction (ρ := σ) with
        | h0 => simp
        | hadd z z' hz hz' => rw [tmul_add, map_add, map_add, map_add, map_add, hz, hz']
        | hP κ' z hz =>
          rw [tensor_P hs hd hl _ hy hz, hT, map_smul]
          by_cases hκ : κ' = κ
          · subst hκ
            by_cases hμ : μ = ν'
            · rw [if_pos (by rw [hμ]), hT, hμ, hy]
            · rw [if_neg fun h => hμ (add_right_cancel h), map_zero, ← hy, ← Module.End.mul_apply,
                ρ.P_mul, if_neg hμ, LinearMap.zero_apply, smul_zero]
          · have h1 : ω z = 0 := by
              rw [← hω, ← hz, ← Module.End.mul_apply, σ.P_mul, if_neg (Ne.symm hκ),
                LinearMap.zero_apply, map_zero]
            rw [h1, zero_smul]
            split_ifs
            · rw [hT, h1, zero_smul]
            · rw [map_zero]
  have hU := stable_span θ htP htE
  have hh := restrict_isHighest htP htE
  set U := Submodule.span K (Set.range (θ.word (v ⊗ₜ w)))
  have hh0 : (⟨v ⊗ₜ w, Submodule.subset_span ⟨[], rfl⟩⟩ : U) ≠ 0 := fun h => hv0 (by
    rw [← hTv, show v ⊗ₜ[K] w = 0 from congrArg Subtype.val h, map_zero])
  obtain ⟨e, -⟩ := iso_of_simple hht hh hx hh0 hx0 ((hR.restrict hU).isSimple hht hh) hυ
  rw [← e.finrank_eq (μ + κ)]
  have hword : ∀ l, T (θ.word (v ⊗ₜ w) l) = ρ.word v l := fun l => by
    induction l with
    | nil => exact hTv
    | cons i l ih => rw [word, word, hTF, ih]
  have hsur : U.map T = ⊤ := by
    rw [Submodule.map_span, ← hv.span]
    congr 1
    rw [← Set.range_comp]; exact congrArg Set.range (funext hword)
  have hle : LinearMap.range (ρ.P μ)
      ≤ (LinearMap.range ((θ.restrict hU).P (μ + κ))).map (T ∘ₗ U.subtype) := by
    rintro _ ⟨y, rfl⟩
    obtain ⟨t, ht, rfl⟩ : y ∈ U.map T := hsur ▸ Submodule.mem_top
    exact ⟨_, ⟨⟨t, ht⟩, rfl⟩, hTP t⟩
  exact (Submodule.finrank_mono hle).trans (Submodule.finrank_map_le _ _)

/-- `dim L(ν)_{ν−β}` is bounded by a number that depends on `β` only. -/
lemma exists_bound (β : I → ℤ) : ∃ B : ℕ, ∀ {V : Type u} [AddCommGroup V] [Module K V]
    {ρ : QWt q a d (Module.End K V)} {ν : I → ℤ} {v : V}, ρ.IsHighest ν v →
      Module.finrank K (LinearMap.range (ρ.P (ν - β))) ≤ B := by
  have hfin : {l : List I | l.length ≤ (ht β).toNat}.Finite :=
    (Set.finite_range fun x : Σ n : Fin ((ht β).toNat + 1), (Fin n → I) => List.ofFn x.2).subset
      fun l hl => ⟨⟨⟨l.length, Nat.lt_succ_of_le hl⟩, l.get⟩, List.ofFn_get l⟩
  refine ⟨{l : List I | l.length ≤ (ht β).toNat}.ncard, fun {V} _ _ ρ ν v hv => ?_⟩
  have himg := hfin.image (ρ.word v)
  have hle : LinearMap.range (ρ.P (ν - β))
      ≤ Submodule.span K (himg.toFinset : Set V) := by
    rintro _ ⟨y, rfl⟩
    refine Submodule.span_mono ?_ (mem_span_weight hv (w := ρ.P (ν - β) y) (by
      rw [← Module.End.mul_apply, ρ.P_mul, if_pos rfl]))
    rintro _ ⟨l, hl, rfl⟩
    refine himg.mem_toFinset.mpr (Set.mem_image_of_mem _ ?_)
    have h1 := ht_wtOf (lam := ν) hht l
    rw [← (hl : ν - β = _), map_sub] at h1
    change l.length ≤ _
    omega
  refine ((Submodule.finrank_mono hle).trans (finrank_span_finset_le_card _)).trans ?_
  rw [← Set.ncard_eq_toFinset_card _ himg]
  exact Set.ncard_image_le hfin

/-- `L(ν+β)` occurs in `L(ν) ⊗ S` at most `dim S_β` times. -/
lemma finrank_prim_tensor_le {N S : Type u} [AddCommGroup N] [Module K N] [AddCommGroup S]
    [Module K S] [FiniteDimensional K S] {σ : QWt q a d (Module.End K N)}
    {τ : QWt q a d (Module.End K S)} {ν : I → ℤ} {v : N} (hv : σ.IsHighest ν v) (hv0 : v ≠ 0)
    (hσ : σ.IsSimple) (β : I → ℤ) : Module.finrank K ((σ.tensor τ hs hd hl).prim (ν + β))
      ≤ Module.finrank K (LinearMap.range (τ.P β)) := by
  haveI := hv.finiteDimensional hht
  obtain ⟨ω, hω1, hω⟩ := exists_coeff σ hv.P_v hv0
  set θ := σ.tensor τ hs hd hl
  let T : N ⊗[K] S →ₗ[K] S := (TensorProduct.lid K S).toLinearMap ∘ₗ ω.rTensor S
  have hT : ∀ y z, T (y ⊗ₜ z) = ω y • z := fun y z => by
    change TensorProduct.lid K S (ω.rTensor S (y ⊗ₜ z)) = _
    rw [LinearMap.rTensor_tmul, TensorProduct.lid_tmul]
  have hTP : ∀ t, T (θ.P (ν + β) t) = τ.P β (T t) := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add y z hy hz => rw [map_add, map_add, map_add, map_add, hy, hz]
    | tmul y z =>
      induction y using weight_induction (ρ := σ) with
      | h0 => simp
      | hadd y y' hy hy' => rw [add_tmul, map_add, map_add, map_add, map_add, hy, hy']
      | hP ν' y hy =>
        induction z using weight_induction (ρ := τ) with
        | h0 => simp
        | hadd z z' hz hz' => rw [tmul_add, map_add, map_add, map_add, map_add, hz, hz']
        | hP β' z hz =>
          rw [tensor_P hs hd hl _ hy hz, hT, map_smul]
          by_cases hν : ν' = ν
          · subst hν
            by_cases hβ : β = β'
            · rw [if_pos (by rw [hβ]), hT, hβ, hz]
            · rw [if_neg fun h => hβ (add_left_cancel h), map_zero, ← hz, ← Module.End.mul_apply,
                τ.P_mul, if_neg hβ, LinearMap.zero_apply, smul_zero]
          · have h1 : ω y = 0 := by
              rw [← hω, ← hy, ← Module.End.mul_apply, σ.P_mul, if_neg (Ne.symm hν),
                LinearMap.zero_apply, map_zero]
            rw [h1, zero_smul]
            split_ifs
            · rw [hT, h1, zero_smul]
            · rw [map_zero]
  -- the coefficient at `v` determines a highest-weight vector
  have hinj : ∀ t, (∀ i, θ.E i t = 0) → T t = 0 → t = 0 := by
    intro t htE hTt
    refine eq_zero_of_coefR fun φ => ?_
    have hωE : ∀ i, σ.contra.E i ω = 0 := fun i => LinearMap.ext fun z => by
      change ω (σ.F i z) = 0
      have h1 := LinearMap.congr_fun (σ.F_P i (ν + root a i)) z
      rw [Module.End.mul_apply, Module.End.mul_apply, add_sub_cancel_right,
        eq_zero_of_above (x := σ.P (ν + root a i) z) hht hv i (by
          rw [← Module.End.mul_apply, σ.P_mul, if_pos rfl]), map_zero] at h1
      rw [← hω, ← h1, map_zero]
    have hωP : σ.contra.P ν ω = ω := LinearMap.ext hω
    have hst := stable_span σ.contra hωP hωE
    have htop : Submodule.span K (Set.range (σ.contra.word ω)) = ⊤ := by
      set L := Submodule.span K (Set.range (σ.contra.word ω))
      have hann : σ.Stable L.dualCoannihilator := by
        refine ⟨fun i x hx => ?_, fun i x hx => ?_, fun μ x hx => ?_⟩ <;>
          rw [Submodule.mem_dualCoannihilator] at hx ⊢ <;> intro ψ hψ
        · exact hx _ (hst.F i ψ hψ)
        · exact hx _ (hst.E i ψ hψ)
        · exact hx _ (hst.P μ ψ hψ)
      have h1 : L.dualCoannihilator = ⊥ := (hσ _ hann).resolve_right fun h => by
        have h2 : v ∈ L.dualCoannihilator := h ▸ Submodule.mem_top
        rw [Submodule.mem_dualCoannihilator] at h2
        have h3 := h2 ω (Submodule.subset_span ⟨[], rfl⟩)
        rw [hω1] at h3
        exact one_ne_zero h3
      rw [← Subspace.dualCoannihilator_dualAnnihilator_eq (W := L), h1,
        Submodule.dualAnnihilator_bot]
    have hφ : φ ∈ Submodule.span K (Set.range (σ.contra.word ω)) := htop ▸ Submodule.mem_top
    have hslide : ∀ i ψ, coefR t ψ = 0 → coefR t (ψ ∘ₗ σ.E i) = 0 := fun i ψ h => by
      rw [← coefR_rTensor, slide_E_of_E hs hd hl (htE i), coefR_neg, ← coefR_map, h, map_zero,
        neg_zero]
    induction hφ using Submodule.span_induction with
    | mem φ h =>
      obtain ⟨l, rfl⟩ := h
      induction l with
      | nil => exact hTt
      | cons i l ih => exact hslide i _ ih
    | zero => exact map_zero _
    | add φ ψ _ _ h1 h2 => rw [map_add, h1, h2, add_zero]
    | smul k φ _ h => rw [map_smul, h, smul_zero]
  let g : θ.prim (ν + β) →ₗ[K] LinearMap.range (τ.P β) :=
    (T ∘ₗ (θ.prim (ν + β)).subtype).codRestrict _ fun t =>
      ⟨T t, by rw [← hTP, ((mem_prim θ).mp t.2).1]; rfl⟩
  refine LinearMap.finrank_le_finrank_of_injective (f := g)
    ((injective_iff_map_eq_zero g).mpr fun t h => Subtype.ext ?_)
  exact hinj _ ((mem_prim θ).mp t.2).2 (congrArg Subtype.val h)

end Multiplicities

/-- The projection to a stable summand is a map of weight modules. -/
lemma exists_proj {M : Type*} [AddCommGroup M] [Module K M] {ρ : QWt q a d (Module.End K M)}
    {U C : Submodule K M} (hU : ρ.Stable U) (hC : ρ.Stable C) (h : IsCompl U C) :
    ∃ p : M →ₗ[K] U, Intertwines ρ (ρ.restrict hU) p ∧ ∀ x : U, p x = x := by
  have key : ∀ (T : Module.End K M) (hT : ∀ x ∈ U, T x ∈ U), (∀ x ∈ C, T x ∈ C) → ∀ x,
      U.linearProjOfIsCompl C h (T x) = T.restrict hT (U.linearProjOfIsCompl C h x) := by
    intro T hT hT' x
    obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.mp (h.sup_eq_top ▸ Submodule.mem_top (x := x))
    rw [map_add, map_add, map_add, Submodule.linearProjOfIsCompl_apply_right' h _ hz,
      Submodule.linearProjOfIsCompl_apply_right' h _ (hT' z hz), add_zero, add_zero,
      Submodule.linearProjOfIsCompl_apply_left h ⟨y, hy⟩,
      Submodule.linearProjOfIsCompl_apply_left h ⟨T y, hT y hy⟩]
    rfl
  exact ⟨U.linearProjOfIsCompl C h, ⟨fun i => key _ (hU.E i) (hC.E i),
    fun i => key _ (hU.F i) (hC.F i), fun μ => key _ (hU.P μ) (hC.P μ)⟩,
    Submodule.linearProjOfIsCompl_apply_left h⟩

section Main

variable (hht : ∀ i, 0 < ht (root a i))
  (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
  (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1)
  (H1 : ∀ {M N : Type u} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    {ρ : QWt q a d (Module.End K M)} {σ : QWt q a d (Module.End K N)}, ρ.Irr → σ.Irr →
    (ρ.tensor σ hs hd hl).Reducible)
  (Hex : ∀ ν : I → ℕ, ∃ (N : Type u) (_ : AddCommGroup N) (_ : Module K N)
    (σ : QWt q a d (Module.End K N)) (v : N), v ≠ 0 ∧ σ.IsHighest (fun i => (ν i : ℤ)) v ∧
      σ.IsSimple)
include hht hs hd hl H1 Hex

/-- `dim L(ν)_{ν−β}` does not depend on `ν` when `ν` is deep in the dominant chamber. -/
lemma exists_stable {f : (I → ℤ) → (I → ℤ) → ℕ}
    (hf : ∀ (ν : I → ℤ) (L : Type u) [AddCommGroup L] [Module K L] (τ : QWt q a d (Module.End K L))
      (x : L), τ.IsHighest ν x → x ≠ 0 → τ.IsSimple →
      ∀ μ, Module.finrank K (LinearMap.range (τ.P μ)) = f ν μ) (β : I → ℤ) :
    ∃ ν₀ : I → ℕ, ∃ D : ℕ, ∀ ν : I → ℕ, ν₀ ≤ ν →
      f (fun i => (ν i : ℤ)) ((fun i => (ν i : ℤ)) - β) = D := by
  obtain ⟨B, hB⟩ := exists_bound (K := K) (q := q) (d := d) hht β
  let g : (I → ℕ) → ℕ := fun ν => f (fun i => (ν i : ℤ)) ((fun i => (ν i : ℤ)) - β)
  have hgB : BddAbove (Set.range g) := by
    refine ⟨B, ?_⟩
    rintro _ ⟨ν, rfl⟩
    obtain ⟨N, _, _, σ, v, hv0, hv, hσ⟩ := Hex ν
    change f _ _ ≤ B
    rw [← hf _ N σ v hv hv0 hσ]
    exact hB hv
  have hmono : ∀ ν κ : I → ℕ, g ν ≤ g (ν + κ) := by
    intro ν κ
    obtain ⟨V, _, _, ρ, v, hv0, hv, hρ⟩ := Hex ν
    obtain ⟨W, _, _, σ, w, hw0, hw, hσ⟩ := Hex κ
    obtain ⟨X, _, _, υ, x, hx0, hx, hυ⟩ := Hex (ν + κ)
    have hadd : (fun i => ((ν + κ) i : ℤ)) = (fun i => (ν i : ℤ)) + fun i => (κ i : ℤ) :=
      funext fun i => by simp
    have h1 : g (ν + κ) = f (fun i => ((ν + κ) i : ℤ)) (((fun i => (ν i : ℤ)) - β)
        + fun i => (κ i : ℤ)) := by
      change f _ _ = _
      congr 1
      rw [hadd]; abel
    rw [h1]
    change f _ _ ≤ _
    rw [← hf _ V ρ v hv hv0 hρ, ← hf _ X υ x hx hx0 hυ]
    exact finrank_le_cartan hht hs hd hl hv hw (hadd ▸ hx) hv0 hw0 hx0 hυ
      (H1 ⟨hρ, _, v, hv0, hv⟩ ⟨hσ, _, w, hw0, hw⟩) _
  obtain ⟨ν₀, hν₀⟩ := Nat.sSup_mem (Set.range_nonempty g) hgB
  refine ⟨ν₀, g ν₀, fun ν h => le_antisymm ?_ ?_⟩
  · rw [hν₀]; exact le_csSup hgB ⟨ν, rfl⟩
  · have h1 := hmono ν₀ (ν - ν₀)
    rwa [show ν₀ + (ν - ν₀) = ν from funext fun i => Nat.add_sub_cancel' (h i)] at h1

/-- **Every simple module with a root weight acts between two copies of a deep simple module.** -/
theorem exists_acting [CharZero K] (hgen : ∀ (i : I) (m : ℤ), m ≠ 0 → qIntZ (q ^ d i) m ≠ 0) {S : Type u}
    [AddCommGroup S] [Module K S] {τ : QWt q a d (Module.End K S)} (hS : τ.Irr)
    (hα : ∃ i x, x ≠ 0 ∧ τ.P (root a i) x = x) :
    ∃ (N : Type u) (_ : AddCommGroup N) (_ : Module K N) (σ : QWt q a d (Module.End K N))
      (π : N ⊗[K] S →ₗ[K] N), σ.Irr ∧ Intertwines (σ.tensor τ hs hd hl) σ π ∧ π ≠ 0 := by
  haveI : FiniteDimensional K S := by
    obtain ⟨-, _, _, -, h⟩ := hS
    exact h.finiteDimensional hht
  obtain ⟨f, hf⟩ := exists_char (d := d) hht q
  choose ν₀ D hD using exists_stable hht hs hd hl H1 Hex hf
  -- a deep weight
  let Λ : I → ℕ := fun i => ∑ β ∈ τ.S, (ν₀ β i + (β i).natAbs)
  have hΛ : ∀ β ∈ τ.S, ∀ i, ν₀ β i + (β i).natAbs ≤ Λ i := fun β hβ i =>
    Finset.single_le_sum (f := fun β : I → ℤ => ν₀ β i + (β i).natAbs) (fun _ _ => Nat.zero_le _) hβ
  obtain ⟨N, _, _, σ, v, hv0, hv, hσ⟩ := Hex Λ
  haveI := hv.finiteDimensional hht
  have hN : σ.Irr := ⟨hσ, _, v, hv0, hv⟩
  set L : I → ℤ := fun i => (Λ i : ℤ)
  have hR := H1 hN hS
  set θ := σ.tensor τ hs hd hl
  -- count the vectors of weight `Λ`
  set B : Finset (I → ℤ) := τ.S ∪ σ.S.image (fun ν => L - ν) ∪ θ.S.image fun ν => ν - L
  have e1 := finrank_P_eq_sum hht hf _ θ rfl hR (T := B.image fun β => L + β) (fun ν hν =>
    Finset.mem_image.mpr ⟨ν - L, Finset.mem_union_right _ (Finset.mem_image_of_mem _ hν),
      add_sub_cancel L ν⟩) L
  have e2 := finrank_tensor σ τ hs hd hl L (S := B.image fun β => L - β) fun ν hν =>
    Finset.mem_image.mpr ⟨L - ν, Finset.mem_union_left _ (Finset.mem_union_right _
      (Finset.mem_image_of_mem _ hν)), sub_sub_cancel L ν⟩
  rw [Finset.sum_image fun _ _ _ _ h => add_left_cancel h] at e1
  rw [Finset.sum_image fun _ _ _ _ h => sub_right_injective h] at e2
  rw [e1] at e2
  have hle : ∀ β ∈ B, Module.finrank K (θ.prim (L + β)) * f (L + β) L
      ≤ Module.finrank K (LinearMap.range (σ.P (L - β)))
        * Module.finrank K (LinearMap.range (τ.P (L - (L - β)))) := by
    intro β _
    have h1 := finrank_prim_tensor_le (τ := τ) hht hs hd hl hv hv0 hσ β
    rw [sub_sub_cancel, hf _ N σ v hv hv0 hσ, mul_comm (f _ _)]
    by_cases hβ : β ∈ τ.S
    · refine Nat.mul_le_mul h1 (le_of_eq ?_)
      let ν : I → ℕ := fun i => ((Λ i : ℤ) + β i).toNat
      have hν : (fun i => (ν i : ℤ)) = L + β := funext fun i => by
        have := hΛ β hβ i
        change (((Λ i : ℤ) + β i).toNat : ℤ) = (Λ i : ℤ) + β i
        omega
      have h2 := hD β ν fun i => by
        have := hΛ β hβ i
        change ν₀ β i ≤ ((Λ i : ℤ) + β i).toNat
        omega
      have h3 := hD β Λ fun i => (Nat.le_add_right _ _).trans (hΛ β hβ i)
      rw [hν, add_sub_cancel_right] at h2
      exact h2.trans h3.symm
    · rw [τ.P_eq_zero hβ, LinearMap.range_zero, finrank_bot] at h1
      rw [Nat.le_zero.mp h1, zero_mul]
      exact Nat.zero_le _
  obtain ⟨i, x, hx0, hx⟩ := hα
  obtain ⟨y, hy0, hy⟩ := zero_weight hht hd hgen hx0 hx
  have h0 := (Finset.sum_eq_sum_iff_of_le hle).mp e2 0
    (Finset.mem_union_left _ (Finset.mem_union_left _ (mem_S hy hy0)))
  have hpos : 0 < Module.finrank K (LinearMap.range (τ.P 0)) := by
    haveI : Nontrivial (LinearMap.range (τ.P 0)) :=
      ⟨⟨y, y, hy⟩, 0, fun h => hy0 (congrArg Subtype.val h)⟩
    exact Module.finrank_pos
  rw [add_zero, sub_zero, sub_self, (finrank_highest hht hv hv0).1, one_mul] at h0
  have hprim : θ.prim L ≠ ⊥ := fun h => by
    rw [h, finrank_bot, zero_mul] at h0
    omega
  -- the copy of `L(Λ)`
  obtain ⟨t, htm, ht0⟩ := (Submodule.ne_bot_iff _).mp hprim
  rw [mem_prim] at htm
  have hU := stable_span θ htm.1 htm.2
  have hh := restrict_isHighest htm.1 htm.2
  obtain ⟨C, hC, hc⟩ := hR _ hU
  obtain ⟨p, hp, hpU⟩ := exists_proj hU hC hc
  obtain ⟨e, he⟩ := iso_of_simple hht hh hv (fun h => ht0 (congrArg Subtype.val h)) hv0
    ((hR.restrict hU).isSimple hht hh) hσ
  refine ⟨N, _, _, σ, _, hN, hp.comp e.intertwines, fun h => hv0 ?_⟩
  have h1 := LinearMap.congr_fun h t
  rw [LinearMap.comp_apply, hpU ⟨t, Submodule.subset_span ⟨[], rfl⟩⟩] at h1
  exact he.symm.trans h1

end Main

end QWt

end QuantumWeight
