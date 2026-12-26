import BraidKnotOctonion.HeckeDeltaQ
import BraidKnotOctonion.HeckeSchurInRam
import HeckeTemperleyLieb.HeckeCocenterCycleTypes
import QOU.InformationTheory.CocenterTraceFactor

/-!
# The character table of the Hecke algebra on cycle-type words is invertible

For `μ ⊢ n + 1` let `w_μ` (`cycleWord`) be the product of the generators inside consecutive blocks of
sizes `μ_1, μ_2, …`. Let `q` and the `1 − q^m`, `m ≠ 0`, be units of a commutative ring `R`.

* `table_bijective`: the vectors `(χ_λ(w_μ))_λ`, `μ ⊢ n + 1`, are a basis of `R^{Par(n+1)}`.
* `existsUnique_weights`: for every `b` the linear system `∑_λ y_λ χ_λ(w_μ) = b_μ`, `μ ⊢ n + 1`, has
  exactly one solution.
* `deltaQ_surjective`, `ker_deltaQ`: `δ_q` is onto and its kernel is the span of the commutators, so
  `H/[H, H] ≅ R^{Par(n+1)}`.
* `existsUnique_trace_eq`: each linear `τ` with `τ(xy) = τ(yx)` is `∑_λ c_λ χ_λ` for exactly one `c`.
* `existsUnique_cocenter`, `trace_ext`: the `w_μ` are a basis of `H/[H, H]`, so a trace function is
  determined by its values on the `w_μ`.

Proof: by the Frobenius formula the table expresses the products `∏_i q̃_{μ_i}` in the Schur
polynomials; `bsum_mem_span` goes back; and Schur polynomials in `n + 1` variables are independent.
For the kernel, one block word for each partition spans `H/[H, H]` (`HeckeCocenterCycleTypes`), and
`δ_q` maps this quotient onto a free module of the same rank.

LaTeX label: `def:delta-q-decoration`

Related block: `prop:jones-markov-weights-unique`.

-- Ref: [ram1991-frobenius-formula] Thm. 4.14.
-- Ref: [geckpfeiffer2000] §8.2, minimal length elements span the cocenter.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeDeltaQ

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.SeminormalRep QOU.Information QOU.Mathlib.RSSYTSchur QOU.Mathlib.AlternantDiagram
open QOU.Mathlib.Bialternant
open QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.HeckeTraceReversal
open QOU.IwahoriHecke.HeckeCocenter

/-- The number of generators in each block of `μ`. -/
noncomputable def blockList {m : ℕ} (μ : Nat.Partition m) : List ℕ := μ.parts.toList.map (· - 1)

theorem size_blockList {m : ℕ} (μ : Nat.Partition m) : size (blockList μ) = m := by
  have h : (blockList μ).map (· + 1) = μ.parts.toList := by
    rw [blockList, List.map_map]
    refine (List.map_congr_left fun a ha => ?_).trans (List.map_id _)
    have := μ.parts_pos (Multiset.mem_toList.1 ha)
    simp only [Function.comp_apply, id_eq]
    omega
  rw [size, h, Multiset.sum_toList, μ.parts_sum]

/-- Each list of blocks is a rearrangement of the blocks of a partition. -/
theorem exists_perm_blockList {m : ℕ} (l : List ℕ) (hl : size l = m) :
    ∃ μ : Nat.Partition m, (blockList μ).Perm l := by
  refine ⟨⟨(l.map (· + 1) : List ℕ), fun {i} hi => ?_, by rw [Multiset.sum_coe]; exact hl⟩, ?_⟩
  · obtain ⟨a, _, rfl⟩ := List.mem_map.1 (Multiset.mem_coe.1 hi)
    omega
  · have h : ((l.map (· + 1) : List ℕ) : Multiset ℕ).toList.Perm (l.map (· + 1)) :=
      Multiset.coe_eq_coe.1 (Multiset.coe_toList _)
    have h2 := h.map (· - 1)
    rw [List.map_map] at h2
    simpa [blockList, Function.comp_def] using h2

variable {R : Type*} [CommRing R] {q : R} (qi : R) (hqi : q * qi = 1) (hq : GenericUnits q) (n : ℕ)

/-- The cycle-type word `w_μ`. -/
noncomputable def cycleWord (μ : Nat.Partition (n + 1)) : Hecke R q qi n :=
  word q qi (fun _ => false) (bits (blockList μ)) n

/-- `c ↦ ∑_λ c_λ s_λ(x_0, …, x_n)`. -/
noncomputable def schurMap : (Nat.Partition (n + 1) → R) →ₗ[R] MvPolynomial (Fin (n + 1)) R :=
  Fintype.linearCombination R fun lam => bsum (partitionShape lam) (n + 1) MvPolynomial.X

theorem rowLen_eq_zero (lam : Nat.Partition (n + 1)) : (partitionShape lam).rowLen (n + 1) = 0 := by
  by_contra h
  have h1 : (range (n + 2)).card ≤ (partitionShape lam).cells.card := by
    refine card_le_card_of_injOn (fun i => (i, 0)) (fun i hi => ?_) fun i _ j _ h => by simpa using h
    have h2 : (n + 1, 0) ∈ partitionShape lam :=
      YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h)
    exact (YoungDiagram.mem_cells _).2 ((partitionShape lam).up_left_mem
      (Nat.le_of_lt_succ (mem_range.1 hi)) le_rfl h2)
  rw [card_range, partitionShape_card_succ] at h1
  omega

/-- Schur polynomials in `n + 1` variables are independent in degree `n + 1`. -/
theorem schurMap_injective : Function.Injective (schurMap (R := R) n) := by
  refine LinearMap.ker_eq_bot.1 ((Submodule.eq_bot_iff _).2 fun c hc => funext fun lam => ?_)
  have h : ∑ mu, c mu • altOf (MvPolynomial.X : Fin (n + 1) → MvPolynomial (Fin (n + 1)) R)
      (partitionShape mu) = 0 := by
    have h1 := congrArg (alt MvPolynomial.X (stair (n + 1)) * ·) (LinearMap.mem_ker.1 hc)
    simp only [schurMap, Fintype.linearCombination_apply, mul_sum, mul_zero, mul_smul_comm] at h1
    rw [← h1]
    exact sum_congr rfl fun mu _ => by rw [altOf_eq, ← bsum_eq_ite]
  have h2 := congrArg (fun p : MvPolynomial _ _ => p.coeff
    (Finsupp.equivFunOnFinite.symm (expo (n + 1) (partitionShape lam)))) h
  simp only [MvPolynomial.coeff_sum, MvPolynomial.coeff_smul, MvPolynomial.coeff_zero,
    coeff_altOf (n + 1) _ _ (rowLen_eq_zero n lam)] at h2
  have hinj : ∀ mu, partitionShape mu = partitionShape lam ↔ mu = lam := fun mu =>
    ⟨fun h => (partitionShapeEquiv (n + 1)).injective (Subtype.ext h), fun h => by rw [h]⟩
  simpa [hinj] using h2

/-- The Frobenius formula: `δ_q(w)` for blocks `l`, read through the Schur polynomials. -/
theorem schurMap_deltaQ_word (l : List ℕ) (hl : size l = n + 1) :
    schurMap n (deltaQ qi hqi hq n (word q qi (fun _ => false) (bits l) n)) =
      (l.map (ramX q qi (n + 1))).prod := by
  have h := frobenius_formula_X qi hqi hq (n + 1) (fun _ => false) (bits l) n
  rw [runProd_blocks _ _ _ l n hl, ← Equiv.sum_comp (partitionShapeEquiv (n + 1))] at h
  rw [schurMap, Fintype.linearCombination_apply]
  refine Eq.trans (sum_congr rfl fun lam _ => ?_) h
  rw [MvPolynomial.smul_eq_C_mul]
  rfl

/-- The vectors `(χ_λ(w_μ))_λ` span. -/
theorem span_table : Submodule.span R (Set.range fun μ => deltaQ qi hqi hq n (cycleWord qi n μ)) = ⊤ := by
  set W := Submodule.span R (Set.range fun μ => deltaQ qi hqi hq n (cycleWord qi n μ))
  have h1 : ∀ lam, Pi.single lam (1 : R) ∈ W := fun lam => by
    have h2 : ramSpan q qi (n + 1) ((n + 1 : ℕ) : ℤ) ≤ W.map (schurMap n) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨l, hl, rfl⟩
      obtain ⟨μ, hμ⟩ := exists_perm_blockList l (Int.ofNat.inj hl)
      refine ⟨_, Submodule.subset_span ⟨μ, rfl⟩, ?_⟩
      simp only [cycleWord]
      rw [schurMap_deltaQ_word qi hqi hq n _ (size_blockList μ)]
      exact (hμ.map _).prod_eq
    have h3 := bsum_mem_span (N := n + 1) hqi hq (partitionShape lam)
    rw [partitionShape_card_succ] at h3
    obtain ⟨c, hc, h4⟩ := h2 h3
    have h5 : c = Pi.single lam 1 := by
      refine schurMap_injective n (h4.trans ?_)
      rw [schurMap, Fintype.linearCombination_apply_single, one_smul]
    rwa [h5] at hc
  refine eq_top_iff.2 fun c _ => ?_
  have h6 : c = ∑ lam, c lam • Pi.single lam (1 : R) := by
    funext mu
    rw [Finset.sum_apply]
    simp [Pi.single_apply]
  rw [h6]
  exact Submodule.sum_mem _ fun lam _ => Submodule.smul_mem _ _ (h1 lam)

/-- `c ↦ ∑_μ c_μ (χ_λ(w_μ))_λ`. -/
noncomputable def table : (Nat.Partition (n + 1) → R) →ₗ[R] (Nat.Partition (n + 1) → R) :=
  Fintype.linearCombination R fun μ => deltaQ qi hqi hq n (cycleWord qi n μ)

theorem table_apply (c : Nat.Partition (n + 1) → R) :
    table qi hqi hq n c = deltaQ qi hqi hq n (∑ μ, c μ • cycleWord qi n μ) := by
  rw [table, Fintype.linearCombination_apply, map_sum]
  exact sum_congr rfl fun μ _ => (map_smul _ _ _).symm

/-- **The character table on the cycle-type words is invertible**, for every number of strands. -/
theorem table_bijective : Function.Bijective (table qi hqi hq n) := by
  have hs : Function.Surjective (table qi hqi hq n) := by
    rw [← LinearMap.range_eq_top, table, Fintype.range_linearCombination]
    exact span_table qi hqi hq n
  exact ⟨OrzechProperty.injective_of_surjective_endomorphism _ hs, hs⟩

/-- **The weights of a trace function are determined by its values on the cycle-type words**: the
linear system `∑_λ y_λ χ_λ(w_μ) = b_μ` has exactly one solution. -/
theorem existsUnique_weights (b : Nat.Partition (n + 1) → R) :
    ∃! y : Nat.Partition (n + 1) → R, ∀ μ, ∑ lam, y lam *
      character qi hqi hq n (partitionShape_card_succ lam) (cycleWord qi n μ) = b μ := by
  have hb := table_bijective qi hqi hq n
  have hform : ∀ (y : Nat.Partition (n + 1) → R) (c : Nat.Partition (n + 1) → R),
      ∑ lam, y lam * table qi hqi hq n c lam = ∑ μ, c μ * ∑ lam, y lam *
        character qi hqi hq n (partitionShape_card_succ lam) (cycleWord qi n μ) := fun y c => by
    simp only [table, Fintype.linearCombination_apply, Finset.sum_apply, Pi.smul_apply, mul_sum,
      smul_eq_mul]
    rw [sum_comm]
    exact sum_congr rfl fun μ _ => sum_congr rfl fun lam _ => by rw [deltaQ_apply]; ring
  choose c hc using fun lam : Nat.Partition (n + 1) => hb.2 (Pi.single lam 1)
  have hsolve : ∀ y : Nat.Partition (n + 1) → R, (∀ μ, ∑ lam, y lam *
      character qi hqi hq n (partitionShape_card_succ lam) (cycleWord qi n μ) = b μ) →
      y = fun lam => ∑ μ, c lam μ * b μ := fun y hy => funext fun lam => by
    have h := hform y (c lam)
    rw [hc] at h
    simp only [hy] at h
    rw [← h]
    simp [Pi.single_apply]
  refine ⟨_, fun μ => ?_, hsolve⟩
  have h1 : ∑ lam, (deltaQ qi hqi hq n (cycleWord qi n μ) lam) • c lam = Pi.single μ 1 := by
    refine hb.1 ?_
    rw [map_sum]
    simp only [map_smul, hc]
    funext nu
    rw [Finset.sum_apply, table, Fintype.linearCombination_apply_single, one_smul]
    simp [Pi.single_apply]
  have h2 : ∀ nu, ∑ lam, deltaQ qi hqi hq n (cycleWord qi n μ) lam * c lam nu =
      (Pi.single μ 1 : Nat.Partition (n + 1) → R) nu := fun nu => by
    rw [← h1, Finset.sum_apply]
    rfl
  calc _ = ∑ nu, (∑ lam, deltaQ qi hqi hq n (cycleWord qi n μ) lam * c lam nu) * b nu := by
        simp only [sum_mul]
        rw [sum_comm]
        exact sum_congr rfl fun nu _ => sum_congr rfl fun lam _ => by rw [deltaQ_apply]; ring
    _ = b μ := by simp only [h2]; simp [Pi.single_apply]

/-! ## The commutator quotient -/

/-- `δ_q` is onto. -/
theorem deltaQ_surjective : Function.Surjective (deltaQ qi hqi hq n) := fun b => by
  obtain ⟨c, hc⟩ := (table_bijective qi hqi hq n).2 b
  exact ⟨_, (table_apply qi hqi hq n c).symm.trans hc⟩

section Span

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- The block words of `HeckeCocenterCycleTypes`, in `H_{n+1}(q)`. -/
noncomputable def cocenterWord (μ : Nat.Partition (n + 1)) : Hecke R q qi n :=
  presEquivHecke q qi n (blockWord (pgen n (q - qi) (q * qi)) μ.parts.toList)

include hqi in
/-- A cyclic linear map that vanishes on one block word for each cycle type is zero. -/
theorem eq_zero_of_cocenterWord (t : Hecke R q qi n →ₗ[R] M) (hcyc : ∀ x y, t (x * y) = t (y * x))
    (h : ∀ μ, t (cocenterWord qi n μ) = 0) : t = 0 := by
  have hφ : ∀ x y, (t ∘ₗ (presEquivHecke q qi n).toLinearMap) (x * y) =
      (t ∘ₗ (presEquivHecke q qi n).toLinearMap) (y * x) := fun x y => by simp [hcyc]
  have key := trace_eq_zero_of_blockWord (N := n) (a := q - qi) (b := q * qi) n le_rfl
    (t ∘ₗ (presEquivHecke q qi n).toLinearMap) (fun x _ y _ => hφ x y) fun L hpos hsum => by
      let μ : Nat.Partition (n + 1) :=
        ⟨(L : Multiset ℕ), fun {i} hi => hpos i (by simpa using hi), by simpa using hsum⟩
      have hperm : L.Perm μ.parts.toList := by rw [← Multiset.coe_eq_coe, Multiset.coe_toList]
      rw [trace_blockWord_perm (b' := 1) (by rw [hqi, one_mul]) hperm n le_rfl hsum.le _
        (fun x _ y _ => hφ x y)]
      exact h μ
  ext x
  simpa using key ((presEquivHecke q qi n).symm x) (mem_Hk_top _ _ _ _)

end Span

include hqi in
/-- The block words span `H/[H, H]`. -/
theorem exists_cocenterWord (x : Hecke R q qi n) : ∃ c : Nat.Partition (n + 1) → R,
    x - ∑ μ, c μ • cocenterWord qi n μ ∈ commutatorSubmodule R (Hecke R q qi n) := by
  set S := commutatorSubmodule R (Hecke R q qi n) ⊔
    Submodule.span R (Set.range (cocenterWord (q := q) qi n))
  have h0 : S.mkQ = 0 := by
    refine eq_zero_of_cocenterWord qi hqi n _ (fun a b => ?_) fun μ => ?_
    · rw [← sub_eq_zero, ← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      exact Submodule.mem_sup_left (Submodule.subset_span ⟨a, b, rfl⟩)
    · rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      exact Submodule.mem_sup_right (Submodule.subset_span ⟨μ, rfl⟩)
  have hx : x ∈ S := by
    rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, h0, LinearMap.zero_apply]
  obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.1 hx
  obtain ⟨c, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun R).1 hz
  exact ⟨c, by rwa [add_sub_cancel_right]⟩

/-- **The kernel of `δ_q` is the span of the commutators.** The block words, one for each partition,
span `H/[H, H]`, and `δ_q` maps `H/[H, H]` onto `R^{Par(n+1)}`; a surjective endomorphism of
`R^{Par(n+1)}` is injective. -/
theorem ker_deltaQ :
    LinearMap.ker (deltaQ qi hqi hq n) = commutatorSubmodule R (Hecke R q qi n) := by
  have hle : commutatorSubmodule R (Hecke R q qi n) ≤ LinearMap.ker (deltaQ qi hqi hq n) := by
    rw [commutatorSubmodule, Submodule.span_le]
    rintro x ⟨a, b, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, deltaQ_mul_comm, sub_self]
  refine le_antisymm (fun x hx => ?_) hle
  let f : (Nat.Partition (n + 1) → R) →ₗ[R] (Nat.Partition (n + 1) → R) :=
    Fintype.linearCombination R fun μ => deltaQ qi hqi hq n (cocenterWord qi n μ)
  have hf : ∀ y c, y - ∑ μ, c μ • cocenterWord qi n μ ∈ commutatorSubmodule R (Hecke R q qi n) →
      f c = deltaQ qi hqi hq n y := fun y c h => by
    have h1 := hle h
    rw [LinearMap.mem_ker, map_sub, sub_eq_zero, map_sum] at h1
    rw [h1, Fintype.linearCombination_apply]
    exact sum_congr rfl fun μ _ => (map_smul _ _ _).symm
  have hs : Function.Surjective f := fun b => by
    obtain ⟨y, rfl⟩ := deltaQ_surjective qi hqi hq n b
    obtain ⟨c, hc⟩ := exists_cocenterWord qi hqi n y
    exact ⟨c, hf y c hc⟩
  obtain ⟨c, hc⟩ := exists_cocenterWord qi hqi n x
  have h0 : c = 0 := OrzechProperty.injective_of_surjective_endomorphism f hs <| by
    rw [hf x c hc, LinearMap.mem_ker.1 hx, map_zero]
  simpa [h0] using hc

/-- **Each trace function factors through `δ_q`**, with unique coefficients. -/
theorem existsUnique_trace_eq (τ : Hecke R q qi n →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) :
    ∃! c : Nat.Partition (n + 1) → R, ∀ x, τ x = ∑ lam, c lam * deltaQ qi hqi hq n x lam := by
  have hs := deltaQ_surjective qi hqi hq n
  have hker : ∀ x y, deltaQ qi hqi hq n x = deltaQ qi hqi hq n y → τ x = τ y := by
    intro x y h
    have h1 : x - y ∈ commutatorSubmodule R (Hecke R q qi n) := by
      rw [← ker_deltaQ qi hqi hq n, LinearMap.mem_ker, map_sub, h, sub_self]
    exact trace_eq_of_sub_mem_commutator τ hτ h1
  choose b hb using fun lam : Nat.Partition (n + 1) => hs (Pi.single lam 1)
  refine ⟨fun lam => τ (b lam), fun x => ?_, fun c hc => funext fun lam => ?_⟩
  · have h : deltaQ qi hqi hq n x =
        deltaQ qi hqi hq n (∑ lam, deltaQ qi hqi hq n x lam • b lam) := by
      rw [map_sum]
      simp only [map_smul, hb]
      funext mu
      rw [Finset.sum_apply]
      simp [Pi.single_apply]
    rw [hker _ _ h, map_sum]
    exact sum_congr rfl fun lam _ => by rw [map_smul, smul_eq_mul, mul_comm]
  · rw [hc (b lam), hb]
    simp [Pi.single_apply]

include hqi hq

/-- **The cycle-type words are a basis of `H/[H, H]`.** -/
theorem existsUnique_cocenter (x : Hecke R q qi n) :
    ∃! c : Nat.Partition (n + 1) → R,
      x - ∑ μ, c μ • cycleWord qi n μ ∈ commutatorSubmodule R (Hecke R q qi n) := by
  have h : ∀ c : Nat.Partition (n + 1) → R,
      x - ∑ μ, c μ • cycleWord qi n μ ∈ commutatorSubmodule R (Hecke R q qi n) ↔
        table qi hqi hq n c = deltaQ qi hqi hq n x := fun c => by
    rw [← ker_deltaQ qi hqi hq n, LinearMap.mem_ker, map_sub, table_apply, sub_eq_zero, eq_comm]
  simp only [h]
  exact (table_bijective qi hqi hq n).existsUnique _

/-- Trace functions that agree on the cycle-type words are equal. -/
theorem trace_ext {τ τ' : Hecke R q qi n →ₗ[R] R} (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (hτ' : ∀ x y, τ' (x * y) = τ' (y * x))
    (h : ∀ μ, τ (cycleWord qi n μ) = τ' (cycleWord qi n μ)) : τ = τ' := by
  refine LinearMap.ext fun x => ?_
  obtain ⟨c, hc, _⟩ := existsUnique_cocenter qi hqi hq n x
  rw [trace_eq_of_sub_mem_commutator τ hτ hc, trace_eq_of_sub_mem_commutator τ' hτ' hc, map_sum,
    map_sum]
  exact sum_congr rfl fun μ _ => by rw [map_smul, map_smul, h]

end QOU.SchurWeyl.HeckeDeltaQ
