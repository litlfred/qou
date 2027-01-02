import BraidKnotOctonion.MatrixMinors
import BraidKnotOctonion.MatrixQuantumModule
import MathlibExt.QuantumCasimir.Comparison

/-!
# The highest weights of the polynomials with given row degrees

For `λ : Fin (m+1) → ℕ` put `ν = Σ_p λ_p (1, …, 1, 0, …, 0)` with `p+1` ones (`tot λ`). In the `𝔰𝔩_{m+1}`-module `rows ν` the weight `λ` (`dif ν`) occurs once
among the highest weights (`finrank_prim_top`), and every other highest weight is the weight of a sequence `ν'` with the same sum that is greater in the lexicographic order
(`prim_lt`).

`exists_map`: the maps to the modules `rows ν` separate the vectors of every finite-dimensional module of `𝔰𝔩_{m+1}`.

Base ring: a field of characteristic `0`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt

universe u

variable {K : Type u} [Field K] [CharZero K] {m : ℕ}

/-- The weight of a sequence of column degrees. -/
def dif (c : Fin (m + 1) → ℕ) (i : Fin m) : ℤ := c i.castSucc - c i.succ

/-- `Σ_p λ_p (1, …, 1, 0, …, 0)`. -/
def tot (lam : Fin (m + 1) → ℕ) : Fin (m + 1) → ℕ := ∑ p, lam p • ini p

theorem dif_tot (lam : Fin (m + 1) → ℕ) (i : Fin m) : dif (tot lam) i = lam i.castSucc := by
  have h : ∀ p, ((lam p • ini p : Fin (m + 1) → ℕ) i.castSucc : ℤ) - ((lam p • ini p : Fin (m + 1) → ℕ) i.succ : ℤ) =
      if p = i.castSucc then (lam i.castSucc : ℤ) else 0 := fun p => by
    simp only [Pi.smul_apply, smul_eq_mul, ini]
    by_cases h1 : p = i.castSucc
    · subst h1
      rw [if_pos le_rfl, if_neg (not_le.2 (Fin.castSucc_lt_succ (i := i))), if_pos rfl]; simp
    · rw [if_neg h1]
      by_cases h2 : i.succ ≤ p
      · rw [if_pos h2, if_pos ((Fin.castSucc_lt_succ (i := i)).le.trans h2)]; simp
      · rw [if_neg h2, if_neg fun h3 => h2 (Fin.castSucc_lt_iff_succ_le.1 (lt_of_le_of_ne h3 (Ne.symm h1)))]; simp
  rw [dif, tot, Finset.sum_apply, Finset.sum_apply]
  push_cast
  rw [← Finset.sum_sub_distrib]
  refine (Finset.sum_congr rfl fun p _ => ?_).trans
    ((Finset.sum_ite_eq' Finset.univ i.castSucc fun _ => (lam i.castSucc : ℤ)).trans (if_pos (Finset.mem_univ _)))
  exact_mod_cast h p

/-- A sequence is determined by its weight and its sum. -/
theorem dif_injective {c c' : Fin (m + 1) → ℕ} (h : dif c = dif c') (hs : ∑ a, c a = ∑ a, c' a) : c = c' := by
  have h1 : ∀ a, (c a : ℤ) - c' a = c 0 - c' 0 := fun a => by
    induction a using Fin.induction with
    | zero => rfl
    | succ i ih => have := congrFun h i; simp only [dif] at this; omega
  have h2 : ((m : ℤ) + 1) * ((c 0 : ℤ) - c' 0) = 0 := by
    have h3 : ∑ a, ((c a : ℤ) - c' a) = 0 := by rw [Finset.sum_sub_distrib]; exact_mod_cast sub_eq_zero.2 (congrArg (Nat.cast (R := ℤ)) hs)
    rw [Finset.sum_congr rfl fun a _ => h1 a, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h3
    exact_mod_cast h3
  have h4 : (c 0 : ℤ) - c' 0 = 0 := (mul_eq_zero.1 h2).resolve_left (by omega)
  funext a; have := h1 a; omega

theorem sum_cdeg {ν : Fin (m + 1) → ℕ} {M : Exps m m} (h : M ∈ rowSet m ν) : ∑ a, cdeg M a = ∑ p, ν p := by
  simp only [cdeg]; rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun p _ => h p

omit [CharZero K] in
theorem wt_of_prim {ν : Fin (m + 1) → ℕ} {μ : Fin m → ℤ} {f : rows K m ν} (h : (rowsClassical K m ν).P μ f = f) {M : Exps m m}
    (hM : (f : MFock K m m) M ≠ 0) : wt M = μ := by
  have h1 : wtP K m m μ f = f := congrArg Subtype.val h
  have h2 : ∀ g : MFock K m m, (wtP K m m μ g) M = if wt M = μ then g M else 0 := fun g => by
    induction g using Finsupp.induction_linear with
    | zero => rw [map_zero]; split_ifs <;> rfl
    | add g g' h h' => rw [map_add, Finsupp.add_apply, h, h', Finsupp.add_apply]; split_ifs <;> simp
    | single N c =>
      rw [← mul_one c, ← smul_eq_mul, ← Finsupp.smul_single, map_smul, wtP_mon]
      by_cases h3 : N = M
      · subst h3; split_ifs <;> simp
      · split_ifs <;> simp [h3]
  by_contra h3
  have h4 := h2 f
  rw [h1, if_neg h3] at h4
  exact hM h4

theorem leading_of_prim {ν : Fin (m + 1) → ℕ} {μ : Fin m → ℤ} {f : rows K m ν} (hf : f ∈ (rowsClassical K m ν).prim μ) (h0 : f ≠ 0) :
    ∃ M, (f : MFock K m m) M ≠ 0 ∧ M ∈ rowSet m ν ∧ wt M = μ ∧ (M = dgM ν ∨ toLex ν < toLex (cdeg M)) := by
  rw [mem_prim] at hf
  obtain ⟨M, h1, h2, h3⟩ := exists_leading f.2 (fun h => h0 (Subtype.ext h)) fun i => congrArg Subtype.val (hf.2 i)
  exact ⟨M, h1, h2, wt_of_prim hf.1 h1, h3⟩

theorem cdeg_dgM (ν : Fin (m + 1) → ℕ) : cdeg (dgM ν) = ν := funext fun a =>
  (Finset.sum_ite_eq Finset.univ a ν).trans (if_pos (Finset.mem_univ _))

/-- **The other highest weights are greater.** -/
theorem prim_lt {ν : Fin (m + 1) → ℕ} {μ : Fin m → ℤ} (hμ : μ ≠ dif ν) (h : (rowsClassical K m ν).prim μ ≠ ⊥) :
    ∃ ν' : Fin (m + 1) → ℕ, ∑ p, ν' p = ∑ p, ν p ∧ toLex ν < toLex ν' ∧ dif ν' = μ := by
  obtain ⟨f, hf, h0⟩ := (Submodule.ne_bot_iff _).1 h
  obtain ⟨M, -, h2, h3, h4⟩ := leading_of_prim hf h0
  refine ⟨cdeg M, sum_cdeg h2, h4.resolve_left fun h => hμ ?_, h3⟩
  rw [← h3, h]; exact congrArg dif (cdeg_dgM ν)

omit [CharZero K] in
/-- The vector `∏ Δ_p^{λ_p}`. -/
theorem exists_top (lam : Fin (m + 1) → ℕ) : ∃ f ∈ (rowsClassical K m (tot lam)).prim (dif (tot lam)), f ≠ 0 := by
  obtain ⟨f, h0, h1, h2, h3⟩ := exists_highest (R := K) lam
  refine ⟨⟨f, h1⟩, (mem_prim _).2 ⟨Subtype.ext ?_, fun i => Subtype.ext (h3 _ _ (Fin.castSucc_lt_succ (i := i)))⟩, fun h => h0 (congrArg Subtype.val h)⟩
  change wtP K m m _ f = f
  conv_lhs => rw [← Finsupp.sum_single f, Finsupp.sum, map_sum]
  conv_rhs => rw [← Finsupp.sum_single f, Finsupp.sum]
  refine Finset.sum_congr rfl fun M hM => ?_
  rw [← mul_one (f M), ← smul_eq_mul, ← Finsupp.smul_single, map_smul, wtP_mon, if_pos]
  exact congrArg dif (h2 M (Finsupp.mem_support_iff.1 hM))

/-- **The weight `λ` occurs once.** -/
theorem finrank_prim_top (lam : Fin (m + 1) → ℕ) : Module.finrank K ((rowsClassical K m (tot lam)).prim (dif (tot lam))) = 1 := by
  obtain ⟨f, hf, h0⟩ := exists_top (K := K) lam
  have key : ∀ g ∈ (rowsClassical K m (tot lam)).prim (dif (tot lam)), g ≠ 0 → (g : MFock K m m) (dgM (tot lam)) ≠ 0 := fun g hg hg0 => by
    obtain ⟨M, h1, h2, h3, h4⟩ := leading_of_prim hg hg0
    rcases h4 with rfl | h4
    · exact h1
    · have : cdeg M = tot lam := dif_injective h3 (sum_cdeg h2)
      rw [this] at h4; exact absurd h4 (lt_irrefl _)
  let F : (rowsClassical K m (tot lam)).prim (dif (tot lam)) := ⟨f, hf⟩
  have hF : F ≠ 0 := fun h => h0 (congrArg (fun x : (rowsClassical K m (tot lam)).prim (dif (tot lam)) => (x : rows K m (tot lam))) h)
  refine finrank_eq_one (R := K) F hF fun g => ?_
  let c := (g.1 : MFock K m m) (dgM (tot lam)) / (f : MFock K m m) (dgM (tot lam))
  refine ⟨c, Subtype.ext ?_⟩
  by_contra h
  refine key (c • f - g.1) (Submodule.sub_mem _ (Submodule.smul_mem _ _ hf) g.2) (sub_ne_zero.2 h) ?_
  change c * (f : MFock K m m) (dgM (tot lam)) - (g.1 : MFock K m m) (dgM (tot lam)) = 0
  rw [div_mul_cancel₀ _ (key f hf h0), sub_self]

/-- A dominant weight is the weight of `tot λ`. -/
theorem exists_tot {μ : Fin m → ℤ} (h : ∀ i, 0 ≤ μ i) : ∃ lam : Fin (m + 1) → ℕ, dif (tot lam) = μ :=
  ⟨Fin.snoc (fun i => (μ i).toNat) 0, funext fun i => by rw [dif_tot, Fin.snoc_castSucc]; exact Int.toNat_of_nonneg (h i)⟩

/-- **Maps to the modules `rows ν` separate the vectors of a finite-dimensional module.** -/
theorem exists_map {V : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V] (ρ : QWt (1 : Kˣ) (cartanA m) (fun _ => 1) (Module.End K V))
    {x : V} (hx : x ≠ 0) : ∃ (ν : Fin (m + 1) → ℕ) (f : V →ₗ[K] rows K m ν), Intertwines ρ (rowsClassical K m ν) f ∧ f x ≠ 0 := by
  have hT := finType_cartanA m
  have hreg : Regular (1 : Kˣ) := Or.inl rfl
  obtain ⟨ht, hht⟩ := hT.exists_ht
  by_contra hno
  push_neg at hno
  let N : Submodule K V := ⨅ (ν : Fin (m + 1) → ℕ) (f : {f : V →ₗ[K] rows K m ν // Intertwines ρ (rowsClassical K m ν) f}), LinearMap.ker f.1
  have hmem : ∀ y, y ∈ N ↔ ∀ (ν : Fin (m + 1) → ℕ) (f : V →ₗ[K] rows K m ν), Intertwines ρ (rowsClassical K m ν) f → f y = 0 := fun y => by
    simp only [N, Submodule.mem_iInf, LinearMap.mem_ker, Subtype.forall]
  have hN : ρ.Stable N := ⟨fun i y hy => (hmem _).2 fun ν f hf => by rw [hf.E, (hmem y).1 hy ν f hf, map_zero],
    fun i y hy => (hmem _).2 fun ν f hf => by rw [hf.F, (hmem y).1 hy ν f hf, map_zero],
    fun i y hy => (hmem _).2 fun ν f hf => by rw [hf.P, (hmem y).1 hy ν f hf, map_zero]⟩
  -- a highest-weight vector in the common kernel
  obtain ⟨μ, v, hv0, hv, hmax⟩ := (ρ.restrict hN).exists_max_weight ht (x := (⟨x, (hmem x).2 hno⟩ : N)) fun h => hx (congrArg Subtype.val h)
  have hvE : ∀ i, (ρ.restrict hN).E i v = 0 := fun i => by
    have h1 := LinearMap.congr_fun ((ρ.restrict hN).E_P i μ) v
    rw [Module.End.mul_apply, hv, hmax _ (by rw [map_add]; have := hht i; omega)] at h1
    exact h1
  have hv' : ρ.P μ v = v := congrArg Subtype.val hv
  have hE' : ∀ i, ρ.E i v = 0 := fun i => congrArg Subtype.val (hvE i)
  have hv0' : (v : V) ≠ 0 := fun h => hv0 (Subtype.ext h)
  obtain ⟨lam, hlam⟩ := exists_tot (dominant_of_generic hht hT.diag (fun i _ hm => (qIntZ_ne_zero_all hT hreg i hm).isUnit) hv' hE' hv0')
  obtain ⟨w, hw, hw0⟩ := exists_top (K := K) lam
  rw [mem_prim, hlam] at hw
  -- the summand generated by `v` is isomorphic to the submodule generated by the vector of minors
  have hL := stable_span ρ hv' hE'
  obtain ⟨C, hC, hcompl⟩ := reducible_all hT hreg ρ _ hL
  have h0 : (⟨v, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span K (Set.range (ρ.word (v : V)))) ≠ 0 := fun h => hv0' (congrArg Subtype.val h)
  have h0' : (⟨w, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span K (Set.range ((rowsClassical K m (tot lam)).word w))) ≠ 0 :=
    fun h => hw0 (congrArg Subtype.val h)
  obtain ⟨e, he⟩ := iso_all hT hreg (restrict_isHighest hv' hE') (restrict_isHighest hw.1 hw.2) h0 h0'
  have hp := proj_intertwines hL hC hcompl
  have hi := e.intertwines
  let f : V →ₗ[K] rows K m (tot lam) := Submodule.subtype _ ∘ₗ e.toEquiv.toLinearMap ∘ₗ Submodule.projectionOnto _ C hcompl
  have hf : Intertwines ρ (rowsClassical K m (tot lam)) f :=
    ⟨fun i y => congrArg Subtype.val ((congrArg _ (hp.E i y)).trans (hi.E i _)), fun i y => congrArg Subtype.val ((congrArg _ (hp.F i y)).trans (hi.F i _)),
      fun i y => congrArg Subtype.val ((congrArg _ (hp.P i y)).trans (hi.P i _))⟩
  have h1 := (hmem _).1 v.2 _ f hf
  have h2 : f v = w := by
    change ((e.toEquiv (Submodule.projectionOnto _ C hcompl (v : V)) : _) : rows K m (tot lam)) = w
    rw [Submodule.linearProjOfIsCompl_apply_left hcompl ⟨(v : V), Submodule.subset_span ⟨[], rfl⟩⟩, he]
  exact hw0 (h2.symm.trans h1)

end QOU.SchurWeyl.MatrixFock
