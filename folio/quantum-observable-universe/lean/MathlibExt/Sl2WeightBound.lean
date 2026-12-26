import Mathlib.Algebra.Lie.Sl2
import MathlibExt.TensorEigenvalueSum

/-!
# Weights of a finite-dimensional irreducible `sl₂`-module

Let `L` be spanned by an `sl₂`-triple `(h, e, f)` over a commutative ring with a
compatible total order, and let `V` be a finitely generated (Noetherian), torsion-free irreducible
`L`-module with a primitive
vector of weight `μ`. Then `μ = n` is a natural number, `V` is the sum of the `h`-eigenspaces for
the eigenvalues `n − 2i`, `0 ≤ i ≤ n`, and each of these has absolute value at most `n`
(`IsSl2Triple.HasPrimitiveVectorWith.weights`).

Together with `LieModule.abs_sub_le_of_isIrreducible` this gives the triangle selection rule for
`sl₂`: nonzero maps `V_a ⊗ V_b → V_c` and `V_a ⊗ V_c → V_b` force `|b − c| ≤ a`
(`IsSl2Triple.abs_sub_le_of_tensor`).
-/

open LieModule TensorProduct

namespace IsSl2Triple

variable {K L V : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  [LieRing L] [LieAlgebra K L] [AddCommGroup V] [Module K V] [LieRingModule L V] [LieModule K L V]
  {h e f : L} {t : IsSl2Triple h e f}

namespace HasPrimitiveVectorWith

/-- The weights `n − 2i`, `0 ≤ i ≤ n`, of the irreducible `sl₂`-module of highest weight `n`. -/
def weightSet (n : ℕ) : Finset K := (Finset.range (n + 1)).image fun i : ℕ => (n : K) - 2 * i

theorem abs_le_of_mem_weightSet {n : ℕ} {s : K} (hs : s ∈ weightSet n) : |s| ≤ n := by
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hs
  have hi' : (i : K) ≤ n := by exact_mod_cast Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
  have h0 : (0 : K) ≤ i := Nat.cast_nonneg i
  rw [abs_le]; constructor <;> linarith

/-- **Weights of an irreducible `sl₂`-module.** If `L` is spanned by the triple and `V` is a
Noetherian, torsion-free irreducible `L`-module with a primitive vector `m` of weight `μ`, then `μ` is a
natural number `n` and `V` is the sum of the `h`-eigenspaces for the weights `n − 2i`. -/
theorem weights [IsNoetherian K V] [NoZeroSMulDivisors K V] [IsSimpleOrder (LieSubmodule K L V)]
    (hspan : Submodule.span K {h, e, f} = ⊤) {m : V} {μ : K}
    (P : t.HasPrimitiveVectorWith m μ) :
    ∃ n : ℕ, μ = n ∧ ⨆ s ∈ weightSet (K := K) n, (toEnd K L V h).eigenspace s = ⊤ := by
  obtain ⟨n, hn⟩ := P.exists_nat
  refine ⟨n, hn, ?_⟩
  set ψ : ℕ → V := fun i => ((toEnd K L V f) ^ i) m with hψ
  let U : Submodule K V := Submodule.span K (ψ '' Set.Iic n)
  have hU : ∀ i ≤ n, ψ i ∈ U := fun i hi => Submodule.subset_span ⟨i, hi, rfl⟩
  -- the generators preserve `U`
  have hgen : ∀ y ∈ ({h, e, f} : Set L), ∀ i ≤ n, ⁅y, ψ i⁆ ∈ U := by
    intro y hy i hi
    rcases hy with hy | hy | hy <;> rw [hy]
    · rw [show ψ i = ((toEnd K L V f) ^ i) m from rfl, P.lie_h_pow_toEnd_f]
      exact U.smul_mem _ (hU i hi)
    · cases i with
      | zero =>
        show ⁅e, ((toEnd K L V f) ^ 0) m⁆ ∈ U
        rw [pow_zero, Module.End.one_apply, P.lie_e]; exact U.zero_mem
      | succ i =>
        rw [show ψ (i + 1) = ((toEnd K L V f) ^ (i + 1)) m from rfl, P.lie_e_pow_succ_toEnd_f]
        exact U.smul_mem _ (hU i (Nat.le_of_succ_le hi))
    · rw [show ψ i = ((toEnd K L V f) ^ i) m from rfl, P.lie_f_pow_toEnd_f]
      rcases Nat.lt_or_ge i n with hlt | hge
      · exact hU (i + 1) hlt
      · have : i = n := le_antisymm hi hge
        subst this
        rw [P.pow_toEnd_f_eq_zero_of_eq_nat hn]
        exact U.zero_mem
  have hlie : ∀ (y : L) (u : V), u ∈ U → ⁅y, u⁆ ∈ U := by
    intro y u hu
    have hy : y ∈ Submodule.span K ({h, e, f} : Set L) := hspan ▸ Submodule.mem_top
    induction hy using Submodule.span_induction with
    | mem y hy =>
      induction hu using Submodule.span_induction with
      | mem u hu =>
        obtain ⟨i, hi, rfl⟩ := hu
        exact hgen y hy i hi
      | zero => simp
      | add a b _ _ ha hb => rw [lie_add]; exact U.add_mem ha hb
      | smul c a _ ha => rw [lie_smul]; exact U.smul_mem c ha
    | zero => simp
    | add a b _ _ ha hb => rw [add_lie]; exact U.add_mem ha hb
    | smul c a _ ha => rw [smul_lie]; exact U.smul_mem c ha
  let UL : LieSubmodule K L V := { U with lie_mem := fun {y u} hu => hlie y u hu }
  have hUL : UL = ⊤ := by
    rcases eq_bot_or_eq_top UL with h0 | h0
    · exfalso
      have : m ∈ UL := by have h := hU 0 (Nat.zero_le n); simp only [hψ] at h; exact h
      rw [h0, LieSubmodule.mem_bot] at this
      exact P.ne_zero this
    · exact h0
  rw [eq_top_iff]
  intro v _
  have hv : v ∈ U := by
    have : v ∈ UL := by rw [hUL]; exact LieSubmodule.mem_top v
    exact this
  refine Submodule.span_le.2 ?_ hv
  rintro _ ⟨i, hi, rfl⟩
  have hs : (n : K) - 2 * i ∈ weightSet (K := K) n :=
    Finset.mem_image.2 ⟨i, Finset.mem_range.2 (Nat.lt_succ_of_le hi), rfl⟩
  refine (le_biSup (fun s => (toEnd K L V h).eigenspace s) hs) ?_
  rw [Module.End.mem_eigenspace_iff, toEnd_apply_apply,
    show ψ i = ((toEnd K L V f) ^ i) m from rfl, P.lie_h_pow_toEnd_f, hn]

end HasPrimitiveVectorWith

/-- **The triangle selection rule for `sl₂`.** Let `L` be spanned by an `sl₂`-triple over an
ordered commutative ring, and let `A`, `B`, `C` be Noetherian, torsion-free irreducible `L`-modules with primitive
vectors of weights `a`, `b`, `c`. If there are nonzero maps of Lie modules `A ⊗ B → C` and
`A ⊗ C → B`, then `a`, `b`, `c` are natural numbers with `|b − c| ≤ a`. With `a = 2k`, `b = 2j`,
`c = 2j'` this is `|j − j'| ≤ k` for a rank-`k` tensor operator between spins `j` and `j'`. -/
theorem abs_sub_le_of_tensor {A B C : Type*}
    [AddCommGroup A] [Module K A] [LieRingModule L A] [LieModule K L A]
    [AddCommGroup B] [Module K B] [LieRingModule L B] [LieModule K L B]
    [AddCommGroup C] [Module K C] [LieRingModule L C] [LieModule K L C]
    [IsNoetherian K A] [IsNoetherian K B] [IsNoetherian K C]
    [NoZeroSMulDivisors K A] [NoZeroSMulDivisors K B] [NoZeroSMulDivisors K C]
    [IsSimpleOrder (LieSubmodule K L A)] [IsSimpleOrder (LieSubmodule K L B)]
    [IsSimpleOrder (LieSubmodule K L C)] (hspan : Submodule.span K {h, e, f} = ⊤)
    {mA : A} {a : K} (PA : t.HasPrimitiveVectorWith mA a)
    {mB : B} {b : K} (PB : t.HasPrimitiveVectorWith mB b)
    {mC : C} {c : K} (PC : t.HasPrimitiveVectorWith mC c)
    (φ : A ⊗[K] B →ₗ⁅K,L⁆ C) (hφ : φ ≠ 0) (ψ : A ⊗[K] C →ₗ⁅K,L⁆ B) (hψ : ψ ≠ 0) :
    ∃ i j k : ℕ, a = i ∧ b = j ∧ c = k ∧ |(j : K) - k| ≤ i := by
  obtain ⟨i, rfl, hA⟩ := PA.weights hspan
  obtain ⟨j, rfl, hB⟩ := PB.weights hspan
  obtain ⟨k, rfl, hC⟩ := PC.weights hspan
  refine ⟨i, j, k, rfl, rfl, rfl, ?_⟩
  exact abs_sub_le_of_isIrreducible h hA (fun s hs => HasPrimitiveVectorWith.abs_le_of_mem_weightSet hs)
    hB (fun s hs => HasPrimitiveVectorWith.abs_le_of_mem_weightSet hs)
    hC (fun s hs => HasPrimitiveVectorWith.abs_le_of_mem_weightSet hs)
    PB.ne_zero PB.lie_h PC.ne_zero PC.lie_h φ hφ ψ hψ

end IsSl2Triple
