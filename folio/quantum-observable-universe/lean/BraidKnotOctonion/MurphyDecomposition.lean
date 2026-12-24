import BraidKnotOctonion.MurphyCharacter
import BraidKnotOctonion.MurphyRestricted
import Mathlib.RingTheory.Artinian.Module

/-!
# Multiplicity functions of the simple modules and of the cell modules

Over a field, the multiplicity function of every finite-dimensional module of the Hecke algebra is a
combination of the ones of the simple modules `D^ν`, and `D^ν` occurs only when `x_ν` acts on the
module (`exists_decomposition`). For the cell module `S^λ` only the `ν` that are not larger than `λ`
occur, and `D^λ` occurs once when `λ` is restricted (`cell_decomposition`).

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Theorem 2.16
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyContents

open ModularBranching ModularBranching.IsHecke
open QOU.BraidKnot.CompositionMurphy
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.MurphyCellular QOU.BraidKnot.MurphyGram QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.MurphySandwich QOU.BraidKnot.MurphyRestricted
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.MurphySpanning (idealAbove idealAbove_mul_mem)

variable {n : ℕ} {k : Type*} [Field k] [DecidableEq k] {q : k} [Invertible q] {S : Finset k} {N : ℕ}

omit [DecidableEq k] in
/-- Over a field different elements differ by units. -/
instance instSeparated (S : Finset k) : Separated S := ⟨fun a _ => sep_of_field
    (Field.toIsField k) S a⟩

omit [DecidableEq k] in
theorem len_field : len (⊤ : Submodule k k) = 1 := by
  rw [len, Module.length_top, Module.length_eq_one]; rfl

/-- The multiplicity function of a module of the Hecke algebra. -/
noncomputable def chM (S : Finset k) (N : ℕ) (q : k) [Invertible q] (n : ℕ) (M : Type*)
    [AddCommGroup M] [Module k M] [Module (QOU.Hecke.IwahoriHecke k q n) M]
    [IsScalarTower k (QOU.Hecke.IwahoriHecke k q n) M] (w : ℕ → k) : ℕ :=
  chS S N (LL k q n M) (n + 1) w ⊤

section Modules

variable {M M' : Type*} [AddCommGroup M] [Module k M] [Module (QOU.Hecke.IwahoriHecke k q n) M]
  [IsScalarTower k (QOU.Hecke.IwahoriHecke k q n) M] [AddCommGroup M'] [Module k M']
  [Module (QOU.Hecke.IwahoriHecke k q n) M'] [IsScalarTower k (QOU.Hecke.IwahoriHecke k q n) M']

theorem chM_equiv (e : M ≃ₗ[QOU.Hecke.IwahoriHecke k q n] M') (w : ℕ → k) :
    chM S N q n M w = chM S N q n M' w := by
  have h := chS_map (S := S) (N := N) (x := LL k q n M) (y := LL k q n M') (n := n + 1)
    (f := (e.toLinearMap.restrictScalars k)) e.injective (fun l _ v => e.map_smul _ v) w ⊤
  rw [chM, chM, ← h]
  congr 1
  rw [Submodule.map_top]
  exact LinearMap.range_eq_top.2 e.surjective

/-- Multiplicities add up in a submodule and its quotient. -/
theorem chM_add [FiniteDimensional k M] (h : Good S N (LL k q n M) (n + 1))
    (L : Submodule (QOU.Hecke.IwahoriHecke k q n) M) (w : ℕ → k) :
    chM S N q n M w = chM S N q n L w + chM S N q n (M ⧸ L) w := by
  have h1 := chS_ker_add h (g := (L.mkQ.restrictScalars k)) (y := LL k q n (M ⧸ L))
    (fun l _ v => L.mkQ.map_smul _ v) w (V := ⊤) (fun _ _ _ _ => Submodule.mem_top)
  have h2 := chS_map (S := S) (N := N) (x := LL k q n L) (y := LL k q n M) (n := n + 1)
    (f := (L.subtype.restrictScalars k)) L.injective_subtype (fun l _ v => rfl) w ⊤
  rw [chM, chM, chM, h1, ← h2]
  congr 2
  · ext v; simp
  · rw [Submodule.map_top]
    exact LinearMap.range_eq_top.2 L.mkQ_surjective

omit [DecidableEq k] in
theorem good_quotient (h : Good S N (LL k q n M) (n + 1))
    (L : Submodule (QOU.Hecke.IwahoriHecke k q n) M) :
    Good S N (LL k q n (M ⧸ L)) (n + 1) :=
  h.of_surjective (f := (L.mkQ.restrictScalars k)) L.mkQ_surjective
    fun _ _ v => L.mkQ.map_smul _ v

omit [DecidableEq k] in
theorem good_submodule (h : Good S N (LL k q n M) (n + 1))
    (L : Submodule (QOU.Hecke.IwahoriHecke k q n) M) :
    Good S N (LL k q n L) (n + 1) :=
  h.of_injective (f := (L.subtype.restrictScalars k)) L.injective_subtype fun _ _ _ => rfl

end Modules

theorem sum_add_single {ι : Type*} [Fintype ι] [DecidableEq ι] (d c : ι → ℕ) (i : ι) :
    ∑ j, (d + Pi.single i 1 : ι → ℕ) j * c j = ∑ j, d j * c j + c i := by
  simp [add_mul, Finset.sum_add_distrib, Pi.single_apply]

theorem chM_eq_of_quotient {M : Type*} [AddCommGroup M] [Module k M]
    [Module (QOU.Hecke.IwahoriHecke k q n) M] [IsScalarTower k (QOU.Hecke.IwahoriHecke k q n) M]
    [FiniteDimensional k M] (hG : Good S N (LL k q n M) (n + 1))
    (L : Submodule (QOU.Hecke.IwahoriHecke k q n) M) (w : ℕ → k) (p : Nat.Partition (n + 1))
    (d c : Nat.Partition (n + 1) → ℕ) (h : chM S N q n L w = ∑ ν, d ν * c ν)
    (hc : chM S N q n (M ⧸ L) w = c p) :
    chM S N q n M w = ∑ ν, (d + Pi.single p 1 : Nat.Partition (n + 1) → ℕ) ν * c ν := by
  rw [chM_add hG L, h, hc, sum_add_single]

theorem eq_of_add_single {ι : Type*} [DecidableEq ι] {d : ι → ℕ} {i j : ι}
    (h : (d + Pi.single i 1 : ι → ℕ) j ≠ 0) (h0 : d j = 0) : j = i := by
  by_contra hne
  exact h (by simp [h0, hne])

omit [DecidableEq k] in
/-- `x_ν` acts on every copy of `D^ν`. -/
theorem exists_xl_smul_ne_zero {L : Type*} [AddCommGroup L]
    [Module (QOU.Hecke.IwahoriHecke k q n) L] {ν : Nat.Partition (n + 1)} (hν : Restricted q ν)
    (e : simpleHead k q ν ≃ₗ[QOU.Hecke.IwahoriHecke k q n] L) : ∃ v : L, xl k q ν • v ≠ 0 := by
  have hr : radical k q ν ≠ ⊤ := (radical_ne_top_iff_restricted (n := n) (fun m _ _ =>
    (eq_or_ne (QOU.BraidKnot.RowWords.qn q m) 0).imp id fun h => IsUnit.mk0 _ h) ν).2 hν
  obtain ⟨a, b, z, hz, hfix⟩ := exists_fixed k q ν (gramUnits_of_isField k q
    (Field.toIsField k) ν) hr
  by_contra hcon
  push_neg at hcon
  have h1 : e z = (a * xl k q ν * b) • e z := (congrArg e hfix.symm).trans (e.map_smul _ z)
  rw [mul_assoc, mul_smul, mul_smul, hcon, smul_zero] at h1
  exact hz (e.map_eq_zero_iff.1 h1)

/-- **Every multiplicity function is a combination of the ones of the simple modules.** -/
theorem exists_decomposition (m : ℕ) : ∀ (M : Type*) [AddCommGroup M] [Module k M]
    [Module (QOU.Hecke.IwahoriHecke k q n) M] [IsScalarTower k (QOU.Hecke.IwahoriHecke k q n) M]
    [FiniteDimensional k M], Module.finrank k M = m → Good S N (LL k q n M) (n + 1) →
    ∃ d : Nat.Partition (n + 1) → ℕ,
      (∀ w, chM S N q n M w = ∑ ν, d ν * chM S N q n (simpleHead k q ν) w) ∧
      ∀ ν, d ν ≠ 0 → Restricted q ν ∧ ∃ v : M, xl k q ν • v ≠ 0 := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro M _ _ _ _ _ hm hG
  rcases subsingleton_or_nontrivial M with hs | hn
  · refine ⟨0, fun w => ?_, fun ν h => absurd rfl h⟩
    have : (⊤ : Submodule k M) = ⊥ := Subsingleton.elim _ _
    simp [chM, chS, this, len_bot]
  · haveI : IsArtinian (QOU.Hecke.IwahoriHecke k q n) M := isArtinian_of_tower k inferInstance
    obtain ⟨L, hL⟩ := IsAtomic.exists_atom (Submodule (QOU.Hecke.IwahoriHecke k q n) M)
    haveI := isSimpleModule_iff_isAtom.2 hL
    obtain ⟨ν, hν, ⟨e⟩⟩ := (simple_classification (n := n) (q := q) (Field.toIsField k)).2.2 L
      inferInstance
    have hlt : Module.finrank k (M ⧸ L) < m := by
      have h1 := Submodule.finrank_quotient_add_finrank (L.restrictScalars k)
      have h2 : 0 < Module.finrank k (L.restrictScalars k) :=
        Module.finrank_pos_iff.2 (IsSimpleModule.nontrivial (QOU.Hecke.IwahoriHecke k q n) L)
      have h3 : Module.finrank k (M ⧸ L) = Module.finrank k (M ⧸ L.restrictScalars k) :=
        (Submodule.Quotient.restrictScalarsEquiv k L).finrank_eq.symm
      omega
    obtain ⟨d, h1, h2⟩ := ih _ hlt (M ⧸ L) rfl (good_quotient hG L)
    refine ⟨d + Pi.single ν 1, fun w => ?_, fun ν' h' => ?_⟩
    · rw [chM_add hG L, h1, ← chM_equiv e, sum_add_single, add_comm]
    · by_cases h0 : d ν' = 0
      · obtain rfl := eq_of_add_single h' h0
        obtain ⟨v, hv⟩ := exists_xl_smul_ne_zero hν e
        exact ⟨hν, v.1, fun h => hv (Subtype.ext h)⟩
      · obtain ⟨h3, v, hv⟩ := h2 ν' h0
        refine ⟨h3, ?_⟩
        obtain ⟨u, rfl⟩ := L.mkQ_surjective v
        exact ⟨u, fun h0 => hv (by rw [← map_smul, h0, map_zero])⟩

/-! ### Cell modules -/

omit [DecidableEq k] [Invertible q] in
theorem xl_smul_cellModule {ν p : Nat.Partition (n + 1)}
    (h : lexGtOn (n + 1) (shape ν) (shape p)) (v : cellModule k q p) : xl k q ν • v = 0 := by
  obtain ⟨a, ha⟩ := exists_mul_xl k q p v
  refine Subtype.ext ?_
  show xl k q ν • v.1 = 0
  rw [ha, ← Submodule.Quotient.mk_smul]
  refine (Submodule.Quotient.mk_eq_zero _).2 ?_
  have := xl_mem_idealAbove k q h 1 (a * xl k q p)
  rwa [one_mul] at this

omit [DecidableEq k] in
theorem xl_smul_radical (p : Nat.Partition (n + 1)) {v : cellModule k q p}
    (hv : v ∈ radical k q p) : xl k q p • v = 0 := by
  obtain ⟨a, ha⟩ := exists_mul_xl k q p v
  have h1 := (mem_radical k q p v).1 hv (cellGen k q p)
  rw [gram_symm, gram_apply k q p _ _ (x' := xl k q p) (y' := a * xl k q p) rfl ha,
    QOU.BraidKnot.MurphySpanning.hstar_xComp, ← mul_assoc] at h1
  have h2 := sandwich k q p a
  rw [h1, zero_smul, sub_zero, mul_assoc] at h2
  refine Subtype.ext ?_
  show xl k q p • v.1 = 0
  rw [ha, ← Submodule.Quotient.mk_smul]
  exact (Submodule.Quotient.mk_eq_zero _).2 h2

instance instFiniteCellModule (p : Nat.Partition (n + 1)) :
    FiniteDimensional k (cellModule k q p) := Module.Finite.of_basis (cellBasis k q p)

instance instFiniteRadical (p : Nat.Partition (n + 1)) : FiniteDimensional k (radical k q p) :=
  Module.Finite.of_injective ((radical k q p).subtype.restrictScalars k)
    (radical k q p).injective_subtype

/-- The multiplicity function of the radical of a cell module. -/
theorem radical_decomposition (p : Nat.Partition (n + 1))
    (hG : Good S N (LL k q n (cellModule k q p)) (n + 1)) :
    ∃ d : Nat.Partition (n + 1) → ℕ,
      (∀ w, chM S N q n (radical k q p) w = ∑ ν, d ν * chM S N q n (simpleHead k q ν) w) ∧
      d p = 0 ∧ ∀ ν, d ν ≠ 0 → Restricted q ν ∧ ¬ lexGtOn (n + 1) (shape ν) (shape p) := by
  obtain ⟨d, h1, h2⟩ := exists_decomposition _ (radical k q p) rfl (good_submodule hG _)
  refine ⟨d, h1, ?_, fun ν h3 => ?_⟩
  · by_contra h
    obtain ⟨-, v, hv⟩ := h2 p h
    exact hv (Subtype.ext (xl_smul_radical p v.2))
  · obtain ⟨h4, v, hv⟩ := h2 ν h3
    exact ⟨h4, fun h5 => hv (Subtype.ext (xl_smul_cellModule h5 v.1))⟩

/-- **The multiplicity function of a cell module.** `D^ν` occurs in `S^λ` only when `ν` is
restricted and not larger than `λ`, and `D^λ` occurs once. -/
theorem cell_decomposition (p : Nat.Partition (n + 1))
    (hG : Good S N (LL k q n (cellModule k q p)) (n + 1)) :
    ∃ d : Nat.Partition (n + 1) → ℕ,
      (∀ w, chM S N q n (cellModule k q p) w = ∑ ν, d ν * chM S N q n (simpleHead k q ν) w) ∧
      (∀ ν, d ν ≠ 0 → Restricted q ν ∧ ¬ lexGtOn (n + 1) (shape ν) (shape p)) ∧
      (Restricted q p → d p = 1) := by
  by_cases hp : Restricted q p
  · obtain ⟨d, h1, h0, h2⟩ := radical_decomposition p hG
    refine ⟨d + Pi.single p 1, fun w => ?_, fun ν hν => ?_, fun _ => ?_⟩
    · exact chM_eq_of_quotient hG (radical k q p) w p d
        (fun ν => chM S N q n (simpleHead k q ν) w) (h1 w) rfl
    · by_cases h3 : d ν = 0
      · obtain rfl := eq_of_add_single hν h3
        exact ⟨hp, (QOU.BraidKnot.PartitionLexWellFounded.instIsIrreflLexGtOn (n + 1)).irrefl _⟩
      · exact h2 ν h3
    · rw [Pi.add_apply, h0, Pi.single_eq_same]
  · obtain ⟨d, h1, h2⟩ := exists_decomposition _ (cellModule k q p) rfl hG
    refine ⟨d, h1, fun ν hν => ?_, fun h => absurd h hp⟩
    obtain ⟨h4, v, hv⟩ := h2 ν hν
    exact ⟨h4, fun h5 => hv (xl_smul_cellModule h5 v)⟩

end QOU.BraidKnot.MurphyContents
