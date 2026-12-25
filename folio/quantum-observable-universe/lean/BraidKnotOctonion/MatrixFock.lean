import QOU.BraidsAndKnots.CasimirKZDuality
import Mathlib.Data.Finsupp.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Data.Pi.Interval
import Mathlib.RingTheory.Finiteness.Finsupp
import Mathlib.LinearAlgebra.Finsupp.Supported

/-!
# Polynomials in the entries of a matrix, by their monomials

`MFock R m n` is the free module on the monomials `x^M`, with `M a p` the exponent of the entry in column `a ≤ m` and row
`p ≤ n`.

* `mX p a`, `mD p a`: multiplication by, and differentiation in, the entry `(p, a)`; `matrixWeyl`: their relations.
* `mE a b = Σ_p x_{pa} ∂_{pb}`: the action of `𝔤𝔩_{m+1}` on the columns (`mE_relations`).
* `rows ν`: the polynomials of degree `ν p` in the row `p`, for every `p`: the tensor product of the modules `S^{ν p}(R^{m+1})`.
  It is free of finite rank, and stable under `𝔤𝔩_{m+1}`.

Base ring: any commutative ring.

-- Ref: [toledano-laredo2000] §3.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QOU.BraidsAndKnots.CasimirFlatness

variable {R : Type*} [CommRing R] {m n : ℕ}

/-- Exponents of a monomial: `M a p` belongs to the column `a` and the row `p`. -/
abbrev Exps (m n : ℕ) : Type := Fin (m + 1) → Fin (n + 1) → ℕ

/-- Polynomials in the entries of a matrix with `m+1` columns and `n+1` rows. -/
abbrev MFock (R : Type*) [CommRing R] (m n : ℕ) : Type _ := Exps m n →₀ R

/-- The operator `x^M ↦ c(M) x^{f(M)}`. -/
noncomputable def mop (f : Exps m n → Exps m n) (c : Exps m n → R) : Module.End R (MFock R m n) :=
  Finsupp.linearCombination R fun M => c M • Finsupp.single (f M) 1

theorem mop_mon (f : Exps m n → Exps m n) (c : Exps m n → R) (M : Exps m n) :
    mop f c (Finsupp.single M 1) = c M • Finsupp.single (f M) 1 := by
  rw [mop, Finsupp.linearCombination_single, one_smul]

theorem ext_M {N : Type*} [AddCommGroup N] [Module R N] {f g : MFock R m n →ₗ[R] N}
    (h : ∀ M, f (Finsupp.single M 1) = g (Finsupp.single M 1)) : f = g :=
  Finsupp.lhom_ext' fun M => LinearMap.ext_ring (h M)

/-- One more factor `x_{pa}`. -/
def inc (p : Fin (n + 1)) (a : Fin (m + 1)) (M : Exps m n) : Exps m n := fun b l => if b = a ∧ l = p then M b l + 1 else M b l

/-- One factor `x_{pa}` less. -/
def dec (p : Fin (n + 1)) (a : Fin (m + 1)) (M : Exps m n) : Exps m n := fun b l => if b = a ∧ l = p then M b l - 1 else M b l

/-- Multiplication by the entry `(p, a)`. -/
noncomputable def mX (R : Type*) [CommRing R] (m n : ℕ) (p : Fin (n + 1)) (a : Fin (m + 1)) : Module.End R (MFock R m n) :=
  mop (inc p a) fun _ => 1

/-- Differentiation in the entry `(p, a)`. -/
noncomputable def mD (R : Type*) [CommRing R] (m n : ℕ) (p : Fin (n + 1)) (a : Fin (m + 1)) : Module.End R (MFock R m n) :=
  mop (dec p a) fun M => (M a p : R)

theorem mX_mon (p : Fin (n + 1)) (a : Fin (m + 1)) (M : Exps m n) :
    mX R m n p a (Finsupp.single M 1) = Finsupp.single (inc p a M) 1 := by rw [mX, mop_mon, one_smul]

theorem mD_mon (p : Fin (n + 1)) (a : Fin (m + 1)) (M : Exps m n) :
    mD R m n p a (Finsupp.single M 1) = (M a p : R) • Finsupp.single (dec p a M) 1 := mop_mon _ _ _

theorem matrixWeyl : MatrixWeyl (mX R m n) (mD R m n) where
  XX p i q j := ext_M fun M => by
    rw [Module.End.mul_apply, Module.End.mul_apply, mX_mon, mX_mon, mX_mon, mX_mon]
    refine congrArg (Finsupp.single · 1) (funext fun b => funext fun l => ?_)
    simp only [inc]; split_ifs <;> rfl
  DD p i q j := ext_M fun M => by
    rw [Module.End.mul_apply, Module.End.mul_apply, mD_mon, mD_mon, map_smul, map_smul, mD_mon, mD_mon, smul_smul, smul_smul]
    have h1 : dec p i (dec q j M) = dec q j (dec p i M) := funext fun b => funext fun l => by
      simp only [dec]; split_ifs <;> rfl
    rw [h1]
    refine congrArg (· • _) ?_
    by_cases h : i = j ∧ p = q
    · obtain ⟨rfl, rfl⟩ := h; rfl
    · rw [dec, dec, if_neg h, if_neg fun h' => h ⟨h'.1.symm, h'.2.symm⟩, mul_comm]
  DX p i q j := ext_M fun M => by
    rw [Module.End.mul_apply, LinearMap.add_apply, Module.End.mul_apply, mD_mon, map_smul, mX_mon, mX_mon, mD_mon]
    by_cases h : p = q ∧ i = j
    · obtain ⟨rfl, rfl⟩ := h
      rw [if_pos ⟨rfl, rfl⟩, inc, if_pos ⟨rfl, rfl⟩]
      have h1 : dec p i (inc p i M) = M := funext fun b => funext fun l => by
        simp only [dec, inc]; split_ifs <;> omega
      rw [h1]
      by_cases h0 : M i p = 0
      · rw [h0, zero_add, Nat.cast_one, Nat.cast_zero, zero_smul, one_smul, zero_add]; rfl
      · have h2 : inc p i (dec p i M) = M := funext fun b => funext fun l => by
          simp only [dec, inc]; split_ifs with h
          · obtain ⟨rfl, rfl⟩ := h; omega
          · rfl
        rw [h2, Nat.cast_add, Nat.cast_one, add_smul, one_smul]; rfl
    · have h' : ¬ (i = j ∧ p = q) := fun h' => h ⟨h'.2, h'.1⟩
      rw [if_neg h, LinearMap.zero_apply, add_zero, inc, if_neg h']
      refine congrArg (fun N => _ • Finsupp.single N 1) (funext fun b => funext fun l => ?_)
      simp only [dec, inc]
      split_ifs with h1 h2 h2
      · exact absurd ⟨h1.1.symm.trans h2.1, h1.2.symm.trans h2.2⟩ h'
      all_goals rfl

/-- The action of `𝔤𝔩_{m+1}` on the columns: `Σ_p x_{pa} ∂_{pb}`. -/
noncomputable def mE (R : Type*) [CommRing R] (m n : ℕ) (a b : Fin (m + 1)) : Module.End R (MFock R m n) :=
  columnOp (mX R m n) (mD R m n) a b

theorem mE_relations : GLRelations (mE R m n) := matrixWeyl.columnOp_relations

theorem mE_mon (a b : Fin (m + 1)) (M : Exps m n) :
    mE R m n a b (Finsupp.single M 1) = ∑ p, (M b p : R) • Finsupp.single (inc p a (dec p b M)) 1 := by
  rw [mE, columnOp, LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun p _ => by rw [Module.End.mul_apply, mD_mon, map_smul, mX_mon]

theorem inc_dec_self {p : Fin (n + 1)} {a : Fin (m + 1)} {M : Exps m n} (h : M a p ≠ 0) : inc p a (dec p a M) = M :=
  funext fun b => funext fun l => by
    simp only [dec, inc]; split_ifs with h
    · obtain ⟨rfl, rfl⟩ := h; omega
    · rfl

/-- `x_{aa}` is the degree of the column `a`. -/
theorem mE_self (a : Fin (m + 1)) (M : Exps m n) :
    mE R m n a a (Finsupp.single M 1) = ((∑ p, M a p : ℕ) : R) • Finsupp.single M 1 := by
  rw [mE_mon, Nat.cast_sum, Finset.sum_smul]
  refine Finset.sum_congr rfl fun p _ => ?_
  by_cases h : M a p = 0
  · rw [h, Nat.cast_zero, zero_smul, zero_smul]
  · rw [inc_dec_self h]

/-! ### Fixed degrees of the rows -/

/-- The exponents with row degrees `ν`. -/
def rowSet (m : ℕ) (ν : Fin (n + 1) → ℕ) : Set (Exps m n) := {M | ∀ p, ∑ a, M a p = ν p}

/-- **The polynomials of degree `ν p` in the row `p`.** -/
noncomputable abbrev rows (R : Type*) [CommRing R] (m : ℕ) (ν : Fin (n + 1) → ℕ) : Submodule R (MFock R m n) :=
  Finsupp.supported R R (rowSet m ν)

theorem finite_rowSet (ν : Fin (n + 1) → ℕ) : (rowSet m ν).Finite :=
  (Set.finite_Iic (fun (_ : Fin (m + 1)) p => ν p)).subset fun M hM a p =>
    (Finset.single_le_sum (f := fun a => M a p) (fun _ _ => Nat.zero_le _) (Finset.mem_univ a)).trans_eq (hM p)

noncomputable instance (ν : Fin (n + 1) → ℕ) : Fintype (rowSet m ν) := (finite_rowSet ν).fintype

instance (ν : Fin (n + 1) → ℕ) : Module.Finite R (rows R m ν) :=
  Module.Finite.equiv (Finsupp.supportedEquivFinsupp (rowSet m ν)).symm

theorem mon_mem_rows {ν : Fin (n + 1) → ℕ} {M : Exps m n} (h : M ∈ rowSet m ν) : (Finsupp.single M 1 : MFock R m n) ∈ rows R m ν :=
  Finsupp.single_mem_supported R 1 h

/-- An operator that keeps the row degrees of the monomials acts on `rows ν`. -/
theorem rows_stable {ν : Fin (n + 1) → ℕ} {X : Module.End R (MFock R m n)}
    (h : ∀ M ∈ rowSet m ν, X (Finsupp.single M 1) ∈ rows R m ν) : ∀ f ∈ rows R m ν, X f ∈ rows R m ν := fun f hf => by
  rw [← Finsupp.sum_single f, Finsupp.sum, map_sum]
  refine Submodule.sum_mem _ fun M hM => ?_
  rw [← mul_one (f M), ← smul_eq_mul, ← Finsupp.smul_single, map_smul]
  exact Submodule.smul_mem _ _ (h M (hf hM))

theorem sum_inc_dec {p : Fin (n + 1)} {a b : Fin (m + 1)} {M : Exps m n} (h : M b p ≠ 0) (l : Fin (n + 1)) :
    ∑ c, inc p a (dec p b M) c l = ∑ c, M c l := by
  have h1 : ∀ c, dec p b M c l + (if c = b then if l = p then 1 else 0 else 0) = M c l := fun c => by
    simp only [dec]
    by_cases h2 : c = b
    · subst h2
      by_cases h3 : l = p
      · subst h3; rw [if_pos ⟨rfl, rfl⟩, if_pos rfl, if_pos rfl]; omega
      · rw [if_neg fun h => h3 h.2, if_pos rfl, if_neg h3, add_zero]
    · rw [if_neg fun h => h2 h.1, if_neg h2, add_zero]
  have h4 : ∀ (N : Exps m n) c, inc p a N c l = N c l + (if c = a then if l = p then 1 else 0 else 0) := fun N c => by
    simp only [inc]
    by_cases h2 : c = a
    · by_cases h3 : l = p
      · rw [if_pos ⟨h2, h3⟩, if_pos h2, if_pos h3]
      · rw [if_neg fun h => h3 h.2, if_pos h2, if_neg h3, add_zero]
    · rw [if_neg fun h => h2 h.1, if_neg h2, add_zero]
  rw [Finset.sum_congr rfl fun c _ => h4 _ c, Finset.sum_add_distrib, ← Finset.sum_congr rfl fun c _ => h1 c,
    Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ a, Finset.sum_ite_eq' Finset.univ b, if_pos (Finset.mem_univ _),
    if_pos (Finset.mem_univ _)]

theorem mE_stable (ν : Fin (n + 1) → ℕ) (a b : Fin (m + 1)) : ∀ f ∈ rows R m ν, mE R m n a b f ∈ rows R m ν :=
  rows_stable fun M hM => by
    rw [mE_mon]
    refine Submodule.sum_mem _ fun p _ => ?_
    by_cases h : M b p = 0
    · rw [h, Nat.cast_zero, zero_smul]; exact Submodule.zero_mem _
    · exact Submodule.smul_mem _ _ (mon_mem_rows fun l => (sum_inc_dec h l).trans (hM l))

/-- The additive group of `rows ν`, named so that `Module.End` on it finds its ring. -/
noncomputable instance rowsAddCommGroup (R : Type*) [CommRing R] (m : ℕ) (ν : Fin (n + 1) → ℕ) :
    AddCommGroup (rows R m ν) :=
  Submodule.addCommGroup _

/-- The action of `𝔤𝔩_{m+1}` on `rows ν`. -/
noncomputable def rE (R : Type*) [CommRing R] (m : ℕ) (ν : Fin (n + 1) → ℕ) (a b : Fin (m + 1)) : Module.End R (rows R m ν) :=
  (mE R m n a b).restrict (mE_stable ν a b)

theorem rE_relations (ν : Fin (n + 1) → ℕ) : GLRelations (rE R m ν) := fun i j k l => LinearMap.ext fun f => Subtype.ext (by
  have h := LinearMap.congr_fun (mE_relations (R := R) (m := m) (n := n) i j k l) f
  by_cases h1 : j = k <;> by_cases h2 : l = i <;> simp only [h1, h2, if_true, if_false] at h ⊢ <;> exact h)

end QOU.SchurWeyl.MatrixFock
