import MathlibExt.QuantumWeightReducibility
import MathlibExt.QuantumWeightTensor
import Mathlib.LinearAlgebra.Trace

/-!
# Tensor products of `U_q(𝔤)`-modules decompose as for `𝔤`

For a weight module `M` let `M_ν^{prim}` be the space of vectors of weight `ν` killed by all `E_i`
(`prim`). If `M` is completely reducible, its dimension is the multiplicity in `M` of the simple
module of highest weight `ν`.

**Theorem** (`finrank_prim_eq`). Let `M` and `N` be finite-dimensional weight modules, for `q` over a
field `K` and for `1` over a field `k`, with the same weight multiplicities. If highest-weight
modules over `K` and over `k` are simple, and those with the same highest weight have the same weight
multiplicities, then `dim M_ν^{prim} = dim N_ν^{prim}` for every `ν`.

*Proof.* Induction on `dim M`. Let `λ` be a weight of maximal height, of `M` and so of `N`. Vectors
`w ∈ M_λ` and `w' ∈ N_λ`, not zero, generate direct summands (`exists_split`) that are simple of
highest weight `λ`. They have the same weight multiplicities, hence so have the complements. ∎

The multiplicity of the weight `μ` in `M₁ ⊗ M₂` is `∑_ν dim (M₁)_ν · dim (M₂)_{μ−ν}`
(`finrank_tensor`), by traces of projections. So for `U_q(𝔰𝔩_{n+1})`, with `q` that specialises to
`1` in characteristic `0`, the simple modules occur in `L_q(λ) ⊗ L_q(λ')` with the same
multiplicities as for `𝔰𝔩_{n+1}` (`tensor_rule_typeA`).

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

open TensorProduct

namespace QuantumWeight

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {K k : Type u} [Field K] [Field k]

section Spaces

variable {A : Type*} [CommRing A] {q : Aˣ} {M : Type*} [AddCommGroup M] [Module A M]

lemma mem_range_P (ρ : QWt q a d (Module.End A M)) {μ : I → ℤ} {x : M} :
    x ∈ LinearMap.range (ρ.P μ) ↔ ρ.P μ x = x := by
  refine ⟨?_, fun h => ⟨x, h⟩⟩
  rintro ⟨y, rfl⟩
  rw [← Module.End.mul_apply, ρ.P_mul, if_pos rfl]

/-- The vectors of weight `μ` killed by all `E_i`. -/
def prim (ρ : QWt q a d (Module.End A M)) (μ : I → ℤ) : Submodule A M :=
  LinearMap.range (ρ.P μ) ⊓ ⨅ i, LinearMap.ker (ρ.E i)

lemma mem_prim (ρ : QWt q a d (Module.End A M)) {μ : I → ℤ} {x : M} :
    x ∈ ρ.prim μ ↔ ρ.P μ x = x ∧ ∀ i, ρ.E i x = 0 := by
  rw [prim, Submodule.mem_inf, mem_range_P, Submodule.mem_iInf]; rfl

end Spaces

/-- The dimension of a subspace adapted to a direct sum. -/
lemma _root_.QuantumWeight.finrank_of_isCompl {M : Type*} [AddCommGroup M]
    [Module K M] [FiniteDimensional K M] {W C X : Submodule K M} (h : IsCompl W C)
    (hX : ∀ a ∈ W, ∀ b ∈ C, a + b ∈ X → a ∈ X ∧ b ∈ X) : Module.finrank K X =
      Module.finrank K (X.comap W.subtype) + Module.finrank K (X.comap C.subtype) := by
  have h1 : ∀ L : Submodule K M,
      Module.finrank K (X.comap L.subtype) = Module.finrank K (L ⊓ X : Submodule K M) := fun L => by
    rw [← Submodule.map_comap_subtype]
    exact (Submodule.equivMapOfInjective _ L.injective_subtype _).finrank_eq
  have h2 : (W ⊓ X) ⊔ (C ⊓ X) = X := by
    refine le_antisymm (sup_le inf_le_right inf_le_right) fun x hx => ?_
    obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp (h.sup_eq_top ▸ Submodule.mem_top (x := x))
    obtain ⟨h3, h4⟩ := hX a ha b hb hx
    exact Submodule.add_mem_sup ⟨ha, h3⟩ ⟨hb, h4⟩
  have h3 : (W ⊓ X) ⊓ (C ⊓ X) = ⊥ := by
    refine eq_bot_iff.mpr fun x hx => ?_
    rw [← h.inf_eq_bot]
    exact ⟨hx.1.1, hx.2.1⟩
  have h4 := Submodule.finrank_sup_add_finrank_inf_eq (W ⊓ X) (C ⊓ X)
  rw [h2, h3, finrank_bot, add_zero] at h4
  rw [h1, h1, h4]

section Field

variable {q : Kˣ}

section Sum

variable {M : Type u} [AddCommGroup M] [Module K M] [FiniteDimensional K M]
  {ρ : QWt q a d (Module.End K M)} {W C : Submodule K M}

omit [FiniteDimensional K M] in
/-- Components of an eigenvector in a direct sum. -/
lemma split_apply (h : IsCompl W C) (T : Module.End K M) (hW : ∀ x ∈ W, T x ∈ W)
    (hC : ∀ x ∈ C, T x ∈ C) {x y : M} (hx : x ∈ W) (hy : y ∈ C) (h0 : T (x + y) = 0) :
    T x = 0 ∧ T y = 0 := by
  rw [map_add] at h0
  have h1 : T x ∈ W ⊓ C := ⟨hW x hx, by
    rw [eq_neg_of_add_eq_zero_left h0]; exact C.neg_mem (hC y hy)⟩
  rw [h.inf_eq_bot, Submodule.mem_bot] at h1
  exact ⟨h1, by rwa [h1, zero_add] at h0⟩

omit [FiniteDimensional K M] in
lemma split_P (h : IsCompl W C) (hW : ρ.Stable W) (hC : ρ.Stable C) (μ : I → ℤ) {x y : M}
    (hx : x ∈ W) (hy : y ∈ C) (h0 : ρ.P μ (x + y) = x + y) : ρ.P μ x = x ∧ ρ.P μ y = y := by
  have h1 := split_apply h (ρ.P μ - 1) (fun z hz => W.sub_mem (hW.P μ z hz) hz)
    (fun z hz => C.sub_mem (hC.P μ z hz) hz) hx hy (by
      rw [LinearMap.sub_apply, h0]; exact sub_self _)
  exact ⟨sub_eq_zero.mp h1.1, sub_eq_zero.mp h1.2⟩

lemma finrank_P_split (h : IsCompl W C) (hW : ρ.Stable W) (hC : ρ.Stable C) (μ : I → ℤ) :
    Module.finrank K (LinearMap.range (ρ.P μ)) =
      Module.finrank K (LinearMap.range ((ρ.restrict hW).P μ))
        + Module.finrank K (LinearMap.range ((ρ.restrict hC).P μ)) := by
  have h1 : ∀ {L : Submodule K M} (hL : ρ.Stable L),
      LinearMap.range ((ρ.restrict hL).P μ) = (LinearMap.range (ρ.P μ)).comap L.subtype := by
    intro L hL
    ext x
    rw [mem_range_P, Submodule.mem_comap, mem_range_P]
    exact Subtype.ext_iff
  rw [h1, h1]
  refine finrank_of_isCompl h fun x hx y hy hxy => ?_
  rw [mem_range_P] at hxy
  rw [mem_range_P, mem_range_P]
  exact split_P h hW hC μ hx hy hxy

lemma finrank_prim_split (h : IsCompl W C) (hW : ρ.Stable W) (hC : ρ.Stable C) (μ : I → ℤ) :
    Module.finrank K (ρ.prim μ) =
      Module.finrank K ((ρ.restrict hW).prim μ) + Module.finrank K ((ρ.restrict hC).prim μ) := by
  have h1 : ∀ {L : Submodule K M} (hL : ρ.Stable L),
      (ρ.restrict hL).prim μ = (ρ.prim μ).comap L.subtype := by
    intro L hL
    ext x
    rw [mem_prim, Submodule.mem_comap, mem_prim]
    exact and_congr Subtype.ext_iff (forall_congr' fun i => Subtype.ext_iff)
  rw [h1, h1]
  refine finrank_of_isCompl h fun x hx y hy hxy => ?_
  rw [mem_prim] at hxy
  have h2 := split_P h hW hC μ hx hy hxy.1
  have h3 := fun i => split_apply h (ρ.E i) (hW.E i) (hC.E i) hx hy (hxy.2 i)
  rw [mem_prim, mem_prim]
  exact ⟨⟨h2.1, fun i => (h3 i).1⟩, ⟨h2.2, fun i => (h3 i).2⟩⟩

end Sum

variable {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
include hht

/-- In a simple highest-weight module only multiples of the highest-weight vector are killed by all
`E_i`. -/
lemma finrank_prim_highest {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {lam : I → ℤ} {v : M} (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0)
    (hs : ρ.IsSimple) (μ : I → ℤ) :
    Module.finrank K (ρ.prim μ) = if μ = lam then 1 else 0 := by
  have key : ∀ w ∈ ρ.prim μ, w ≠ 0 → μ = lam := by
    intro w hw hw0
    rw [mem_prim] at hw
    have h1 : Submodule.span K (Set.range (ρ.word w)) = ⊤ :=
      (hs _ (stable_span ρ hw.1 hw.2)).resolve_left fun h =>
        hw0 ((Submodule.mem_bot K).mp (h ▸ Submodule.subset_span ⟨[], rfl⟩))
    obtain ⟨l, hl⟩ := exists_word (ρ := ρ) ⟨hw.1, hw.2, h1⟩ hv.P_v hv0
    obtain ⟨l', hl'⟩ := exists_word hv hw.1 hw0
    have h2 := ht_wtOf (lam := μ) hht l
    have h3 := ht_wtOf (lam := lam) hht l'
    rw [← hl] at h2
    rw [← hl'] at h3
    have h4 : l' = [] := List.eq_nil_of_length_eq_zero (by omega)
    rw [hl', h4]; rfl
  split_ifs with h
  · subst h
    have h1 : ρ.prim μ = Submodule.span K {v} := by
      refine le_antisymm (fun w hw => ?_) ?_
      · rw [mem_prim] at hw
        refine Submodule.span_mono ?_ (mem_span_weight hv hw.1)
        rintro _ ⟨l, hl, rfl⟩
        have h1 := ht_wtOf (lam := μ) hht l
        have hl : μ = wtOf a μ l := hl
        rw [← hl] at h1
        have h2 : l = [] := List.eq_nil_of_length_eq_zero (by omega)
        rw [h2]; rfl
      · rw [Submodule.span_singleton_le_iff_mem, mem_prim]
        exact ⟨hv.P_v, hv.E_v⟩
    rw [h1, finrank_span_singleton hv0]
  · have h1 : ρ.prim μ = ⊥ := by
      refine eq_bot_iff.mpr fun w hw => ?_
      by_contra hw0
      exact h (key w hw hw0)
    rw [h1, finrank_bot]

omit [DecidableEq I] in
/-- Highest-weight modules are finite-dimensional. -/
lemma IsHighest.finiteDimensional [DecidableEq I] {M : Type*} [AddCommGroup M] [Module K M]
    {ρ : QWt q a d (Module.End K M)} {lam : I → ℤ} {v : M} (hv : ρ.IsHighest lam v) :
    FiniteDimensional K M :=
  Module.finite_def.mpr (hv.span ▸ Submodule.fg_span (finite_words hv.P_v ht hht))

variable
  (hS : ∀ (lam : I → ℤ) (L : Type u) [AddCommGroup L] [Module K L]
    (τ : QWt q a d (Module.End K L)) (x : L), τ.IsHighest lam x → τ.IsSimple)
  (hS' : ∀ (lam : I → ℤ) (L : Type u) [AddCommGroup L] [Module k L]
    (τ : QWt (1 : kˣ) a d (Module.End k L)) (x : L), τ.IsHighest lam x → τ.IsSimple)
  (hch : ∀ (lam : I → ℤ) (L L' : Type u) [AddCommGroup L] [Module K L] [AddCommGroup L']
    [Module k L'] (τ : QWt q a d (Module.End K L)) (τ' : QWt (1 : kˣ) a d (Module.End k L'))
    (x : L) (x' : L'), τ.IsHighest lam x → x ≠ 0 → τ'.IsHighest lam x' → x' ≠ 0 →
    ∀ μ, Module.finrank K (LinearMap.range (τ.P μ)) = Module.finrank k (LinearMap.range (τ'.P μ)))
include hS hS' hch

/-- **Weight multiplicities determine the multiplicities of the simple modules**, in the same way
for `U_q(𝔤)` and for `𝔤`. -/
theorem finrank_prim_eq (n : ℕ) : ∀ {M N : Type u} [AddCommGroup M] [Module K M]
    [FiniteDimensional K M] [AddCommGroup N] [Module k N] [FiniteDimensional k N]
    (ρ : QWt q a d (Module.End K M)) (σ : QWt (1 : kˣ) a d (Module.End k N)),
    Module.finrank K M = n →
    (∀ μ, Module.finrank K (LinearMap.range (ρ.P μ))
      = Module.finrank k (LinearMap.range (σ.P μ))) →
    ∀ μ, Module.finrank K (ρ.prim μ) = Module.finrank k (σ.prim μ) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro M N _ _ _ _ _ _ ρ σ hn hwt μ
    have hzero : ∀ ν, ρ.P ν = 0 ↔ σ.P ν = 0 := fun ν => by
      rw [← LinearMap.range_eq_bot, ← LinearMap.range_eq_bot, ← Submodule.finrank_eq_zero,
        ← Submodule.finrank_eq_zero (R := k), hwt]
    by_cases hM : ∃ x : M, x ≠ 0
    · obtain ⟨x, hx⟩ := hM
      obtain ⟨lam, w, hw0, hw, hmax⟩ := ρ.exists_max_weight ht hx
      obtain ⟨w', hw0', hw'⟩ : ∃ w', w' ≠ 0 ∧ σ.P lam w' = w' := by
        have h1 : σ.P lam ≠ 0 := fun h => hw0 (by rw [← hw, (hzero lam).mpr h]; rfl)
        obtain ⟨y, hy⟩ : ∃ y, σ.P lam y ≠ 0 := by
          by_contra h
          push_neg at h
          exact h1 (LinearMap.ext h)
        exact ⟨_, hy, σ.mem_range_P.mp ⟨y, rfl⟩⟩
      obtain ⟨hE, C, hC, hcompl⟩ := exists_split hht hS ρ hw0 hw hmax
      obtain ⟨hE', C', hC', hcompl'⟩ := exists_split hht hS' σ hw0' hw'
        fun ν hν => (hzero ν).mp (hmax ν hν)
      have hWst := stable_span ρ hw hE
      have hWst' := stable_span σ hw' hE'
      have hh := restrict_isHighest hw hE
      have hh' := restrict_isHighest hw' hE'
      have h0 : (⟨w, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span K (Set.range (ρ.word w))) ≠ 0 :=
        fun h => hw0 (congrArg Subtype.val h)
      have h0' : (⟨w', Submodule.subset_span ⟨[], rfl⟩⟩ :
          Submodule.span k (Set.range (σ.word w'))) ≠ 0 := fun h => hw0' (congrArg Subtype.val h)
      have hlt : Module.finrank K C < n := by
        rw [← hn]
        refine Submodule.finrank_lt fun h => hw0 ?_
        have h1 := hcompl.inf_eq_bot
        rw [h, inf_top_eq] at h1
        exact (Submodule.mem_bot K).mp (h1 ▸ Submodule.subset_span ⟨[], rfl⟩)
      have h1 := ih _ hlt (ρ.restrict hC) (σ.restrict hC') rfl (fun ν => by
        have e1 := finrank_P_split hcompl hWst hC ν
        have e2 := finrank_P_split hcompl' hWst' hC' ν
        have e3 := hch lam _ _ _ _ _ _ hh h0 hh' h0' ν
        have e4 := hwt ν
        omega) μ
      rw [finrank_prim_split hcompl hWst hC, finrank_prim_split hcompl' hWst' hC', h1,
        finrank_prim_highest hht hh h0 (hS _ _ _ _ hh),
        finrank_prim_highest hht hh' h0' (hS' _ _ _ _ hh')]
    · push_neg at hM
      have h1 : ∀ ν, ρ.P ν = 0 := fun ν => LinearMap.ext fun x => hM _
      have h2 : ρ.prim μ = ⊥ := eq_bot_iff.mpr fun x _ => hM x
      have h3 : σ.prim μ = ⊥ := eq_bot_iff.mpr fun x hx => by
        rw [mem_prim, (hzero μ).mp (h1 μ)] at hx
        exact hx.1.symm
      rw [h2, h3, finrank_bot, finrank_bot]

end Field

section TensorDim

variable [CharZero K] {q : Kˣ} {M N : Type*} [AddCommGroup M] [Module K M]
  [FiniteDimensional K M] [AddCommGroup N] [Module K N] [FiniteDimensional K N]
  (ρ : QWt q a d (Module.End K M)) (σ : QWt q a d (Module.End K N))

omit [CharZero K] in
lemma trace_P (μ : I → ℤ) : LinearMap.trace K M (ρ.P μ)
    = (Module.finrank K (LinearMap.range (ρ.P μ)) : K) :=
  LinearMap.IsProj.trace ((LinearMap.isProj_range_iff_isIdempotentElem _).mpr (by
    change ρ.P μ * ρ.P μ = _
    rw [ρ.P_mul, if_pos rfl]))

/-- `dim (M ⊗ N)_μ = ∑_ν dim M_ν · dim N_{μ−ν}`. -/
theorem finrank_tensor (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
    (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1) (μ : I → ℤ) {S : Finset (I → ℤ)} (hS : ρ.S ⊆ S) :
    Module.finrank K (LinearMap.range ((ρ.tensor σ hs hd hl).P μ)) =
      ∑ ν ∈ S, Module.finrank K (LinearMap.range (ρ.P ν))
        * Module.finrank K (LinearMap.range (σ.P (μ - ν))) := by
  have h1 : (ρ.tensor σ hs hd hl).P μ
      = ∑ ν ∈ ρ.S, TensorProduct.map (ρ.P ν) (σ.P (μ - ν)) := by
    change Module.endTensorEndAlgHom (R := K) (S := K) (A := K) (tP ρ σ μ) = _
    rw [tP, map_sum]
    rfl
  have h2 := trace_P (ρ.tensor σ hs hd hl) μ
  rw [h1, map_sum, Finset.sum_congr rfl fun ν _ => by
    rw [LinearMap.trace_tensorProduct', trace_P, trace_P]] at h2
  rw [← Finset.sum_subset hS fun ν _ hν => by
    rw [ρ.P_eq_zero hν, LinearMap.range_zero, finrank_bot, zero_mul]]
  rw [← h1] at h2
  exact_mod_cast h2.symm

end TensorDim

section TypeA

lemma cartanA_symm {n : ℕ} (i j : Fin n) :
    (((fun _ => 1 : Fin n → ℕ) i : ℕ) : ℤ) * cartanA n i j
      = (((fun _ => 1 : Fin n → ℕ) j : ℕ) : ℤ) * cartanA n j i := by
  simp only [cartanA]
  split_ifs <;> first | rfl | omega

lemma cartanA_diag {n : ℕ} (i : Fin n) : cartanA n i i = 2 := if_pos rfl

lemma cartanA_off {n : ℕ} (i j : Fin n) (h : i ≠ j) : cartanA n i j = 0 ∨ cartanA n i j = -1 := by
  have h : (i : ℕ) ≠ j := fun h' => h (Fin.ext h')
  rw [cartanA, if_neg h]
  split_ifs
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- **The tensor product rule for `U_q(𝔰𝔩_{n+1})`.** Let `K` be the field of fractions of a principal
ideal domain `A` in which `q` is a unit, and `k` a field of characteristic `0` that is an `A`-algebra
in which `q` becomes `1`. Let `V₁, V₂` be highest-weight modules of `U_q(𝔰𝔩_{n+1})` over `K`, and
`N₁, N₂` highest-weight modules of `𝔰𝔩_{n+1}` over `k`, with the same highest weights. For every `ν`
the vectors of weight `ν` killed by all `E_i` have the same dimension in `V₁ ⊗ V₂` as in `N₁ ⊗ N₂`:
the simple module of highest weight `ν` has the same multiplicity in both. -/
theorem tensor_rule_typeA {n : ℕ} {A V₁ V₂ N₁ N₂ : Type u} [CommRing A] [IsDomain A]
    [IsPrincipalIdealRing A] {q : Aˣ} [Algebra A K] [IsFractionRing A K]
    [CharZero k] [Algebra A k] (hq : Units.map (algebraMap A k).toMonoidHom q = 1)
    [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂] [Module K V₂]
    [AddCommGroup N₁] [Module k N₁] [AddCommGroup N₂] [Module k N₂] {lam₁ lam₂ : Fin n → ℤ}
    {ρ₁ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1)
      (Module.End K V₁)}
    {ρ₂ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1)
      (Module.End K V₂)}
    {σ₁ : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k N₁)}
    {σ₂ : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k N₂)}
    {v₁ : V₁} {v₂ : V₂} {w₁ : N₁} {w₂ : N₂} (hv₁ : ρ₁.IsHighest lam₁ v₁)
    (hv₂ : ρ₂.IsHighest lam₂ v₂) (hw₁ : σ₁.IsHighest lam₁ w₁) (hw₂ : σ₂.IsHighest lam₂ w₂)
    (hv₁0 : v₁ ≠ 0) (hv₂0 : v₂ ≠ 0) (hw₁0 : w₁ ≠ 0) (hw₂0 : w₂ ≠ 0) (ν : Fin n → ℤ) :
    Module.finrank K ((ρ₁.tensor ρ₂ cartanA_symm cartanA_diag cartanA_off).prim ν)
      = Module.finrank k ((σ₁.tensor σ₂ cartanA_symm cartanA_diag cartanA_off).prim ν) := by
  haveI : CharZero A := (algebraMap A k).charZero
  haveI : CharZero K := ⟨fun m n h => Nat.cast_injective (R := A)
    (IsFractionRing.injective A K (by rwa [map_natCast, map_natCast]))⟩
  have hht : ∀ i, 0 < htA n (root (cartanA n) i) := fun i => by rw [htA_root]; norm_num
  have hch : ∀ (lam : Fin n → ℤ) (L L' : Type u) [AddCommGroup L] [Module K L] [AddCommGroup L']
      [Module k L'] (τ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1)
        (Module.End K L)) (τ' : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k L'))
      (x : L) (x' : L'), τ.IsHighest lam x → x ≠ 0 → τ'.IsHighest lam x' → x' ≠ 0 →
      ∀ μ, Module.finrank K (LinearMap.range (τ.P μ))
        = Module.finrank k (LinearMap.range (τ'.P μ)) := by
    intro lam L L' _ _ _ _ τ τ' x x' hx hx0 hx' hx0' μ
    letI : Module A L := Module.compHom L (algebraMap A K)
    haveI : IsScalarTower A K L := ⟨fun c x y => by rw [Algebra.smul_def, mul_smul]; rfl⟩
    exact weight_multiplicity_typeA hq hx hx0 hx' hx0' μ
  haveI := hv₁.finiteDimensional hht
  haveI := hv₂.finiteDimensional hht
  haveI := hw₁.finiteDimensional hht
  haveI := hw₂.finiteDimensional hht
  refine finrank_prim_eq hht (fun _ _ _ _ _ _ h => isSimple_quantum_typeA k hq h)
    (fun _ _ _ _ _ _ h => isSimple_typeA h) hch _ _ _ rfl (fun μ => ?_) ν
  rw [finrank_tensor ρ₁ ρ₂ _ _ _ μ (S := ρ₁.S ∪ σ₁.S) Finset.subset_union_left,
    finrank_tensor σ₁ σ₂ _ _ _ μ (S := ρ₁.S ∪ σ₁.S) Finset.subset_union_right]
  exact Finset.sum_congr rfl fun κ _ => by
    rw [hch lam₁ _ _ _ _ _ _ hv₁ hv₁0 hw₁ hw₁0, hch lam₂ _ _ _ _ _ _ hv₂ hv₂0 hw₂ hw₂0]

end TypeA

end QWt

end QuantumWeight
