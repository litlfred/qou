import MathlibExt.KLR.Homogeneous
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Order.SupIndep
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.Algebra.Tower
import Mathlib.Data.Set.Card

/-!
# Graded modules over the level-one KLR algebra of type `A_∞`

The Khovanov–Lauda grading has `deg e(i) = 0`, `deg y_r = 2` and
`deg ψ_r e(i) = -a(i_r, i_{r+1})`. In `LevelOneKLRAlgebra k α` every generator of nonzero degree is
`0`, so each homogeneous piece of a graded module is a submodule. Consequently

* `IsGradedModule.mem_of_generated`: the degrees that occur in a graded module are degrees of its
  homogeneous generators;
* `IsGradedModule.eq_of_generated`: a module generated in one degree lives in that degree;
* `IsGradedModule.exists_degree_of_indecomposable`: so does a module that is not a sum of two
  submodules in direct sum, in particular a simple one;
* `IsGradedModule.hom_degrees_bound`: the same bounds for the degrees of homomorphisms from a fixed
  module;
* `copies_ne_bot_iff`: with several generators nothing more can be said, since every finite set of
  degrees occurs.
-/

set_option autoImplicit false

namespace MathlibExt.KLR

/-- The degree of the crossing of the letters `x` and `z`. -/
def crossingDegree (x z : ℤ) : ℤ := if x = z then -2 else if Far x z then 0 else 1

namespace LevelOneKLRAlgebra

variable {k : Type*} [CommRing k] {α : Multiset ℤ}

theorem eq_sum_mul_e (a : LevelOneKLRAlgebra k α) :
    a = ∑ i ∈ α.lists.toFinset, a * (system k α).e i := by
  rw [← Finset.mul_sum, (system k α).sum_e, mul_one]

theorem length_of_mem {i : List ℤ} (h : i ∈ α.lists.toFinset) : i.length = Multiset.card α := by
  rw [Multiset.mem_toFinset, Multiset.mem_lists_iff] at h
  rw [h]; rfl

/-- **The dots vanish.** -/
theorem y_eq_zero (r : ℕ) : (system k α).y r = 0 := by
  rcases Nat.lt_or_ge r (Multiset.card α) with h | h
  · rw [eq_sum_mul_e ((system k α).y r)]
    exact Finset.sum_eq_zero fun i hi =>
      (system k α).y_mul_e (by rw [length_of_mem hi]; exact h)
  · exact (system k α).y_out r h

/-- **Crossings of letters at distance less than two vanish.** -/
theorem ψ_mul_e_eq_zero (u v : List ℤ) {x z : ℤ} (h : ¬ Far x z) :
    (system k α).ψ u.length * (system k α).e (u ++ x :: z :: v) = 0 := by
  by_cases h0 : x = z
  · subst h0; rw [(system k α).e_equal, mul_zero]
  · refine (system k α).ψ_mul_e_adjacent u v ?_
    unfold Far at h
    omega

end LevelOneKLRAlgebra

open LevelOneKLRAlgebra

variable {k : Type*} [CommRing k] {α : Multiset ℤ} {M : Type*} [AddCommGroup M] [Module k M]
  [Module (LevelOneKLRAlgebra k α) M] [IsScalarTower k (LevelOneKLRAlgebra k α) M]

/-- `𝒜 d`, for `d : ℤ`, are the homogeneous pieces of a grading of the module `M` for which the
generators have the Khovanov–Lauda degrees. -/
structure IsGradedModule (𝒜 : ℤ → Submodule k M) : Prop where
  indep : iSupIndep 𝒜
  iSup_eq : ⨆ d, 𝒜 d = ⊤
  e_mem : ∀ i d, ∀ m ∈ 𝒜 d, (system k α).e i • m ∈ 𝒜 d
  y_mem : ∀ r d, ∀ m ∈ 𝒜 d, (system k α).y r • m ∈ 𝒜 (d + 2)
  ψ_mem : ∀ u x z v d, ∀ m ∈ 𝒜 d,
    ((system k α).ψ (List.length u) * (system k α).e (u ++ x :: z :: v)) • m
      ∈ 𝒜 (d + crossingDegree x z)

namespace IsGradedModule

variable {𝒜 : ℤ → Submodule k M} (h : IsGradedModule (α := α) 𝒜)

include h

/-- **Each homogeneous piece is stable under the whole algebra.** -/
theorem smul_mem (a : LevelOneKLRAlgebra k α) {d : ℤ} {m : M} (hm : m ∈ 𝒜 d) : a • m ∈ 𝒜 d := by
  have ha : a ∈ Algebra.adjoin k (Set.range (system k α).e ∪ Set.range (system k α).y
      ∪ Set.range (system k α).ψ) := by rw [adjoin_eq_top]; trivial
  induction ha using Algebra.adjoin_induction generalizing m with
  | mem a ha =>
    rcases ha with (⟨i, rfl⟩ | ⟨r, rfl⟩) | ⟨r, rfl⟩
    · exact h.e_mem i d m hm
    · rw [y_eq_zero, zero_smul]; exact zero_mem _
    · rcases Nat.lt_or_ge (r + 1) (Multiset.card α) with hr | hr
      · rw [eq_sum_mul_e ((system k α).ψ r), Finset.sum_smul]
        refine Submodule.sum_mem _ fun i hi => ?_
        rw [← length_of_mem hi] at hr
        obtain ⟨u, x, z, v, rfl, rfl⟩ : ∃ u x z v, r = List.length u ∧ i = u ++ x :: z :: v :=
          ⟨i.take r, i[r], i[r + 1], i.drop (r + 2), by simp; omega, by simp⟩
        by_cases hf : Far x z
        · have := h.ψ_mem u x z v d m hm
          rwa [crossingDegree, if_neg hf.1, if_pos hf, add_zero] at this
        · rw [ψ_mul_e_eq_zero u v hf, zero_smul]; exact zero_mem _
      · rw [(system k α).ψ_out r hr, zero_smul]; exact zero_mem _
  | algebraMap c => rw [algebraMap_smul]; exact (𝒜 d).smul_mem c hm
  | add a b _ _ ha hb => rw [add_smul]; exact add_mem (ha hm) (hb hm)
  | mul a b _ _ ha hb => rw [mul_smul]; exact ha (hb hm)

/-- The homogeneous piece of degree `d`, as a submodule over the algebra. -/
def piece (d : ℤ) : Submodule (LevelOneKLRAlgebra k α) M where
  carrier := 𝒜 d
  add_mem' := add_mem
  zero_mem' := zero_mem _
  smul_mem' a _ hm := h.smul_mem a hm

/-- Sums of homogeneous pieces are the same over the algebra and over `k`. -/
theorem mem_iSup_piece (p : ℤ → Prop) (m : M) :
    m ∈ ⨆ (c) (_ : p c), h.piece c ↔ m ∈ ⨆ (c) (_ : p c), 𝒜 c := by
  constructor
  · let N : Submodule (LevelOneKLRAlgebra k α) M :=
      { carrier := (⨆ (c) (_ : p c), 𝒜 c : Submodule k M)
        add_mem' := add_mem
        zero_mem' := zero_mem _
        smul_mem' := fun a m hm => by
          have : (⨆ (c) (_ : p c), 𝒜 c) ≤ (⨆ (c) (_ : p c), 𝒜 c).comap
              (Algebra.lsmul k k M a) :=
            iSup₂_le fun c hc m hm => le_iSup₂ (f := fun c (_ : p c) => 𝒜 c) c hc (h.smul_mem a hm)
          exact this hm }
    exact fun hm => (iSup₂_le fun c hc _ hx => le_iSup₂ (f := fun c (_ : p c) => 𝒜 c) c hc hx :
      (⨆ (c) (_ : p c), h.piece c) ≤ N) hm
  · exact fun hm => (iSup₂_le fun c hc _ hx =>
      le_iSup₂ (f := fun c (_ : p c) => h.piece c) c hc hx :
      (⨆ (c) (_ : p c), 𝒜 c) ≤ (⨆ (c) (_ : p c), h.piece c).restrictScalars k) hm

/-- **The degrees of a graded module are degrees of its generators.** -/
theorem mem_of_generated {S : Set M} {D : Set ℤ} (hS : ∀ s ∈ S, ∃ c ∈ D, s ∈ 𝒜 c)
    (hspan : Submodule.span (LevelOneKLRAlgebra k α) S = ⊤) {d : ℤ} (hd : 𝒜 d ≠ ⊥) : d ∈ D := by
  by_contra hno
  refine hd ((Submodule.eq_bot_iff _).2 fun m hm => ?_)
  have hle : Submodule.span (LevelOneKLRAlgebra k α) S ≤ ⨆ (c) (_ : c ≠ d), h.piece c :=
    Submodule.span_le.2 fun s hs => by
      obtain ⟨c, hc, hsc⟩ := hS s hs
      exact le_iSup₂ (f := fun c (_ : c ≠ d) => h.piece c) c (fun e => hno (e ▸ hc)) hsc
  exact Submodule.disjoint_def.1 (h.indep d) m hm
    ((h.mem_iSup_piece _ m).1 (hle (hspan ▸ Submodule.mem_top)))

/-- **A module generated in one degree lives in that degree.** -/
theorem eq_of_generated {S : Set M} {c : ℤ} (hS : S ⊆ 𝒜 c)
    (hspan : Submodule.span (LevelOneKLRAlgebra k α) S = ⊤) {d : ℤ} (hd : 𝒜 d ≠ ⊥) : d = c :=
  h.mem_of_generated (D := {c}) (fun _ hs => ⟨c, rfl, hS hs⟩) hspan hd

/-- The number of degrees that occur is at most the number of degrees of generators. -/
theorem ncard_support_le {S : Set M} {D : Finset ℤ} (hS : ∀ s ∈ S, ∃ c ∈ D, s ∈ 𝒜 c)
    (hspan : Submodule.span (LevelOneKLRAlgebra k α) S = ⊤) :
    Set.ncard {d | 𝒜 d ≠ ⊥} ≤ D.card := by
  rw [← Set.ncard_coe_finset]
  exact Set.ncard_le_ncard (fun d hd => h.mem_of_generated (D := D) hS hspan hd) D.finite_toSet

/-- A module that is not the direct sum of two nonzero submodules lives in one degree. -/
theorem exists_degree_of_indecomposable
    (hM : ∀ N N' : Submodule (LevelOneKLRAlgebra k α) M, IsCompl N N' → N = ⊥ ∨ N' = ⊥)
    {c d : ℤ} (hc : 𝒜 c ≠ ⊥) (hd : 𝒜 d ≠ ⊥) : c = d := by
  by_contra hcd
  have key : IsCompl (h.piece c) (⨆ (b) (_ : b ≠ c), h.piece b) := by
    refine ⟨Submodule.disjoint_def.2 fun m hm hm' => Submodule.disjoint_def.1 (h.indep c) m hm
      ((h.mem_iSup_piece _ m).1 hm'), codisjoint_iff.2 (eq_top_iff.2 fun m _ => ?_)⟩
    have hm : m ∈ ⨆ (b) (_ : True), h.piece b := (h.mem_iSup_piece _ m).2 (by
      simp only [iSup_true, h.iSup_eq]; trivial)
    refine (iSup₂_le fun b _ => ?_ : (⨆ (b) (_ : True), h.piece b) ≤ _) hm
    by_cases hb : b = c
    · exact hb ▸ le_sup_left
    · exact le_sup_of_le_right (le_iSup₂ (f := fun b (_ : b ≠ c) => h.piece b) b hb)
  have hbot : ∀ b, h.piece b = ⊥ → 𝒜 b = ⊥ := fun b hb =>
    (Submodule.eq_bot_iff _).2 fun m hm => (Submodule.eq_bot_iff _).1 hb m hm
  rcases hM _ _ key with h1 | h1
  · exact hc (hbot c h1)
  · refine hd (hbot d (eq_bot_iff.2 (h1 ▸ ?_)))
    exact le_iSup₂_of_le d (Ne.symm hcd) le_rfl

omit [IsScalarTower k (LevelOneKLRAlgebra k α) M] h in
/-- Homomorphisms that send generators of the source to degree `d` are `0` when that piece is. -/
theorem hom_eq_zero {P : Type*} [AddCommGroup P] [Module (LevelOneKLRAlgebra k α) P] {S : Set P}
    (hspan : Submodule.span (LevelOneKLRAlgebra k α) S = ⊤) {d : ℤ} (hd : 𝒜 d = ⊥)
    (f : P →ₗ[LevelOneKLRAlgebra k α] M) (hf : ∀ s ∈ S, f s ∈ 𝒜 d) : f = 0 :=
  LinearMap.ext_on hspan fun s hs => by simpa [hd] using hf s hs

/-- **The truncation bound.** Let `P` be a module with generators `S`, and count the degrees `d` for
which there is a nonzero homomorphism `P → M` that sends `S` to degree `d` (a homomorphism of degree
`0` from the shift `P⟨d⟩`, when `P` is generated in degree `0`). There are at most as many as there
are degrees of generators of `M`, and at most one when `M` is indecomposable. -/
theorem hom_degrees_bound {P : Type*} [AddCommGroup P] [Module (LevelOneKLRAlgebra k α) P]
    {S : Set P} (hspan : Submodule.span (LevelOneKLRAlgebra k α) S = ⊤) :
    (∀ (G : Set M) (D : Finset ℤ), (∀ s ∈ G, ∃ c ∈ D, s ∈ 𝒜 c) →
      Submodule.span (LevelOneKLRAlgebra k α) G = ⊤ →
      Set.ncard {d | ∃ f : P →ₗ[LevelOneKLRAlgebra k α] M, f ≠ 0 ∧ ∀ s ∈ S, f s ∈ 𝒜 d} ≤ D.card) ∧
    ((∀ N N' : Submodule (LevelOneKLRAlgebra k α) M, IsCompl N N' → N = ⊥ ∨ N' = ⊥) →
      Set.ncard {d | ∃ f : P →ₗ[LevelOneKLRAlgebra k α] M, f ≠ 0 ∧ ∀ s ∈ S, f s ∈ 𝒜 d} ≤ 1) := by
  have hsub : ∀ d, (∃ f : P →ₗ[LevelOneKLRAlgebra k α] M, f ≠ 0 ∧ ∀ s ∈ S, f s ∈ 𝒜 d) → 𝒜 d ≠ ⊥ :=
    fun d ⟨f, hf, hfs⟩ hd => hf (hom_eq_zero hspan hd f hfs)
  constructor
  · intro G D hG hGspan
    rw [← Set.ncard_coe_finset]
    exact Set.ncard_le_ncard
      (fun d hd => h.mem_of_generated (D := D) hG hGspan (hsub d hd)) D.finite_toSet
  · intro hM
    have hone : Set.Subsingleton
        {d | ∃ f : P →ₗ[LevelOneKLRAlgebra k α] M, f ≠ 0 ∧ ∀ s ∈ S, f s ∈ 𝒜 d} :=
      fun c hc d hd => h.exists_degree_of_indecomposable hM (hsub c hc) (hsub d hd)
    exact (Set.ncard_le_one hone.finite).2 fun _ hc _ hd => hone hc hd

end IsGradedModule

/-! ## Every finite set of degrees occurs -/

/-- The algebra is nonzero when the letters `α` can be arranged into an admissible word. -/
theorem LevelOneKLRAlgebra.nontrivial [Nontrivial k] {i : List ℤ} (hi : Admissible i) :
    Nontrivial (LevelOneKLRAlgebra k (i : Multiset ℤ)) :=
  ⟨_, 0, (e_ne_zero_iff i).2 hi⟩

variable (k α) in
/-- One copy of the algebra in each degree of `D`. -/
def copies (D : Finset ℤ) (d : ℤ) : Submodule k (D → LevelOneKLRAlgebra k α) where
  carrier := {f | ∀ c : D, (c : ℤ) ≠ d → f c = 0}
  add_mem' hf hg c hc := by simp [hf c hc, hg c hc]
  zero_mem' _ _ := rfl
  smul_mem' a f hf c hc := by simp [hf c hc]

theorem copies_smul_mem (D : Finset ℤ) (a : LevelOneKLRAlgebra k α) {d : ℤ}
    {f : D → LevelOneKLRAlgebra k α} (hf : f ∈ copies k α D d) : a • f ∈ copies k α D d :=
  fun c hc => by simp [hf c hc]

theorem isGradedModule_copies (D : Finset ℤ) : IsGradedModule (α := α) (copies k α D) where
  indep d := Submodule.disjoint_def.2 fun f hf hf' => funext fun c => by
    by_cases hc : (c : ℤ) = d
    · have hle : (⨆ (b) (_ : b ≠ d), copies k α D b) ≤ LinearMap.ker
          (LinearMap.proj (R := k) (φ := fun _ : D => LevelOneKLRAlgebra k α) c) :=
        iSup₂_le fun b hb g hg => hg c (by rw [hc]; exact hb.symm)
      exact hle hf'
    · exact hf c hc
  iSup_eq := eq_top_iff.2 fun f _ => by
    rw [← Finset.univ_sum_single f]
    refine Submodule.sum_mem _ fun c _ => Submodule.mem_iSup_of_mem (c : ℤ) fun b hb => ?_
    exact Pi.single_eq_of_ne (fun e => hb (by rw [e])) _
  e_mem _ _ _ hm := copies_smul_mem D _ hm
  y_mem r d m _ := by rw [y_eq_zero, zero_smul]; exact zero_mem _
  ψ_mem u x z v d m hm := by
    by_cases hf : Far x z
    · rw [crossingDegree, if_neg hf.1, if_pos hf, add_zero]; exact copies_smul_mem D _ hm
    · rw [ψ_mul_e_eq_zero u v hf, zero_smul]; exact zero_mem _

/-- **Every finite set of degrees is the set of degrees of a graded module.** -/
theorem copies_ne_bot_iff [Nontrivial (LevelOneKLRAlgebra k α)] (D : Finset ℤ) (d : ℤ) :
    copies k α D d ≠ ⊥ ↔ d ∈ D := by
  constructor
  · refine fun h => of_not_not fun hd => h ((Submodule.eq_bot_iff _).2 fun f hf => funext fun c =>
      hf c fun e => hd (e ▸ c.2))
  · intro hd h
    have : (Pi.single (⟨d, hd⟩ : D) (1 : LevelOneKLRAlgebra k α)) ∈ copies k α D d := fun c hc =>
      Pi.single_eq_of_ne (fun e => hc (by rw [e])) _
    rw [h, Submodule.mem_bot, Pi.single_eq_zero_iff] at this
    exact one_ne_zero this

end MathlibExt.KLR
