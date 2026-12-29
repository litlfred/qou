import Mathlib.LinearAlgebra.Eigenspace.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# An eigenvalue reached from a tensor product is a sum of eigenvalues of the factors

Let `f` and `g` be diagonalisable endomorphisms of `M` and `N`, with eigenvalues in the finite
sets `S` and `T`. Let `φ : M ⊗ N → W` intertwine `f ⊗ 1 + 1 ⊗ g` with an endomorphism `k` of `W`, that is
`φ (f m ⊗ n + m ⊗ g n) = k (φ (m ⊗ n))`.
If a nonzero vector in the range of `φ` is an eigenvector of `k` with eigenvalue `μ`, then
`μ = a + b` for some `a ∈ S` and `b ∈ T` (`exists_eq_add_of_mem_range`).

Why. `M ⊗ N` is spanned by the products `m ⊗ n` of eigenvectors, and `φ (m ⊗ n)` is an
eigenvector of `k` with eigenvalue `a + b`. So the range of `φ` lies in the span of the
eigenspaces of `k` for the eigenvalues in `S + T`. Eigenspaces for distinct eigenvalues are
independent, so if `μ ∉ S + T` the eigenspace for `μ` meets that span only in `0`.

This is the weight argument behind the angular-momentum selection rule: with `f`, `g`, `k` the
Cartan element `h` of `sl₂` acting on `V_k`, `V_j` and `V_{j'}`, a nonzero intertwiner
`V_k ⊗ V_j → V_{j'}` reaches the highest weight `2j'`, so `2j' ≤ 2k + 2j`.

`LieModule.exists_eq_add_of_isIrreducible` is the Lie form: for a Lie algebra `L`, an element `x`
acting diagonalisably on `M` and `N`, an irreducible `W` (its Lie submodules are only `⊥` and `⊤`, which is Mathlib's
`LieModule.IsIrreducible`), and any nonzero map of Lie modules
`M ⊗ N → W`, every eigenvalue of `x` on `W` is a sum of eigenvalues on `M` and `N`.

No field is needed: `R` is a commutative ring and `W` has no zero divisors for its scalars.

-- Ref: [leitner2026] bean qou-t3cf (beta-decay operator row)
-/

open scoped TensorProduct Pointwise

namespace Module.End

variable {R M N W : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N]
  [Module R N] [AddCommGroup W] [Module R W] [NoZeroSMulDivisors R W]

/-- **An eigenvalue reached through an intertwiner from a tensor product is a sum of eigenvalues
of the factors.** -/
theorem exists_eq_add_of_mem_range [DecidableEq R] {f : End R M} {g : End R N} {k : End R W}
    {S T : Finset R} (hf : ⨆ a ∈ S, f.eigenspace a = ⊤) (hg : ⨆ b ∈ T, g.eigenspace b = ⊤)
    (φ : M ⊗[R] N →ₗ[R] W)
    (hφ : ∀ m n, φ (f m ⊗ₜ n + m ⊗ₜ g n) = k (φ (m ⊗ₜ n)))
    {w : W} (hw : w ∈ LinearMap.range φ) (hw0 : w ≠ 0) {μ : R} (hμ : k w = μ • w) :
    ∃ a ∈ S, ∃ b ∈ T, μ = a + b := by
  by_contra hne
  push_neg at hne
  set P : Submodule R W := ⨆ c ∈ S + T, k.eigenspace c
  -- products of eigenvectors land in `P`
  have hbase : ∀ a ∈ S, ∀ b ∈ T, ∀ m ∈ f.eigenspace a, ∀ n ∈ g.eigenspace b,
      φ (m ⊗ₜ n) ∈ P := by
    intro a ha b hb m hm n hn
    have hm' : f m = a • m := mem_eigenspace_iff.1 hm
    have hn' : g n = b • n := mem_eigenspace_iff.1 hn
    refine Submodule.mem_iSup_of_mem (a + b) (Submodule.mem_iSup_of_mem
      (Finset.add_mem_add ha hb) (mem_eigenspace_iff.2 ?_))
    rw [← hφ, hm', hn', ← map_smul]
    congr 1
    rw [add_smul, TensorProduct.smul_tmul', TensorProduct.tmul_smul]
  -- hence the whole range lies in `P`
  have hall : ∀ x, φ x ∈ P := by
    have hnn : ∀ b ∈ T, ∀ n ∈ g.eigenspace b, ∀ m, φ (m ⊗ₜ n) ∈ P := by
      intro b hb n hn m
      have : m ∈ ⨆ a ∈ S, f.eigenspace a := hf ▸ Submodule.mem_top
      refine (iSup_le fun a => iSup_le fun ha => ?_ :
        (⨆ a ∈ S, f.eigenspace a) ≤ (P.comap (φ.comp ((TensorProduct.mk R M N).flip n)))) this
      intro m hm
      exact hbase a ha b hb m hm n hn
    have hm : ∀ m n, φ (m ⊗ₜ n) ∈ P := by
      intro m n
      have : n ∈ ⨆ b ∈ T, g.eigenspace b := hg ▸ Submodule.mem_top
      refine (iSup_le fun b => iSup_le fun hb => ?_ :
        (⨆ b ∈ T, g.eigenspace b) ≤ (P.comap (φ.comp (TensorProduct.mk R M N m)))) this
      intro n hn
      exact hnn b hb n hn m
    intro x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul m n => exact hm m n
    | add x y hx hy => rw [map_add]; exact P.add_mem hx hy
  haveI : IsDomain R := by
    have : NoZeroDivisors R := ⟨fun {a b} hab => by
      have h : a • (b • w) = 0 := by rw [← mul_smul, hab, zero_smul]
      rcases eq_zero_or_eq_zero_of_smul_eq_zero h with h | h
      · exact Or.inl h
      · rcases eq_zero_or_eq_zero_of_smul_eq_zero h with h | h
        · exact Or.inr h
        · exact absurd h hw0⟩
    have : Nontrivial R := ⟨⟨0, 1, fun h => hw0 (by rw [← one_smul R w, ← h, zero_smul])⟩⟩
    exact NoZeroDivisors.to_isDomain R
  obtain ⟨x, rfl⟩ := hw
  -- `P` avoids the eigenvalue `μ`, so it meets the `μ`-eigenspace only in `0`
  have hle : P ≤ ⨆ c ∈ ({μ}ᶜ : Set R), k.eigenspace c := by
    refine iSup_le fun c => iSup_le fun hc => ?_
    refine le_trans ?_ (le_iSup₂ (f := fun c (_ : c ∈ ({μ}ᶜ : Set R)) => k.eigenspace c) c ?_)
    · exact le_rfl
    · obtain ⟨a, ha, b, hb, rfl⟩ := Finset.mem_add.1 hc
      exact fun h => hne a ha b hb h.symm
  have hdis := (k.eigenspaces_iSupIndep.disjoint_biSup (x := μ) (y := ({μ}ᶜ : Set R))
    (fun h => h rfl))
  exact hw0 (Submodule.disjoint_def.1 hdis _ (mem_eigenspace_iff.2 hμ) (hle (hall x)))

end Module.End

namespace LieModule

variable {R L M N W : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]
  [AddCommGroup M] [Module R M] [LieRingModule L M] [LieModule R L M]
  [AddCommGroup N] [Module R N] [LieRingModule L N] [LieModule R L N]
  [AddCommGroup W] [Module R W] [LieRingModule L W] [LieModule R L W] [NoZeroSMulDivisors R W]

/-- **Eigenvalues on an irreducible quotient of a tensor product.** If `x` acts diagonalisably on
`M` and `N` with eigenvalues in `S` and `T`, `W` is irreducible and `φ : M ⊗ N → W` is a nonzero
map of Lie modules, then every eigenvalue of `x` on `W` is `a + b` with `a ∈ S` and `b ∈ T`. -/
theorem exists_eq_add_of_isIrreducible [DecidableEq R] [IsSimpleOrder (LieSubmodule R L W)]
    (x : L)
    {S T : Finset R} (hf : ⨆ a ∈ S, (toEnd R L M x).eigenspace a = ⊤)
    (hg : ⨆ b ∈ T, (toEnd R L N x).eigenspace b = ⊤)
    (φ : M ⊗[R] N →ₗ⁅R,L⁆ W) (hφ : φ ≠ 0) {w : W} (hw0 : w ≠ 0) {μ : R} (hμ : ⁅x, w⁆ = μ • w) :
    ∃ a ∈ S, ∃ b ∈ T, μ = a + b := by
  have htop : φ.range = ⊤ := by
    rcases IsSimpleOrder.eq_bot_or_eq_top φ.range with h | h
    · exfalso
      refine hφ (LieModuleHom.ext fun y => ?_)
      have : φ y ∈ φ.range := (φ.mem_range _).2 ⟨y, rfl⟩
      rw [h] at this
      simpa using this
    · exact h
  have hw : w ∈ LinearMap.range (φ : M ⊗[R] N →ₗ[R] W) := by
    have : w ∈ φ.range := htop ▸ LieSubmodule.mem_top w
    obtain ⟨y, hy⟩ := (φ.mem_range w).1 this
    exact ⟨y, hy⟩
  refine Module.End.exists_eq_add_of_mem_range hf hg (k := toEnd R L W x)
    (φ : M ⊗[R] N →ₗ[R] W) (fun m n => ?_) hw hw0 (by simpa using hμ)
  simp only [toEnd_apply_apply, LieModuleHom.coe_toLinearMap]
  rw [← LieModuleHom.map_lie, TensorProduct.LieModule.lie_tmul_right]

/-- **Weight bound.** With weights of `x` on `M` and `N` bounded in absolute value by `a` and `b`,
and `W` irreducible with an `x`-eigenvector of eigenvalue `c`, a nonzero map of Lie modules
`M ⊗ N → W` forces `c ≤ a + b`. -/
theorem le_add_of_isIrreducible [LinearOrder R] [IsStrictOrderedRing R] [DecidableEq R]
    [IsSimpleOrder (LieSubmodule R L W)] (x : L) {S T : Finset R} {a b c : R}
    (hf : ⨆ s ∈ S, (toEnd R L M x).eigenspace s = ⊤) (hS : ∀ s ∈ S, |s| ≤ a)
    (hg : ⨆ t ∈ T, (toEnd R L N x).eigenspace t = ⊤) (hT : ∀ t ∈ T, |t| ≤ b)
    (φ : M ⊗[R] N →ₗ⁅R,L⁆ W) (hφ : φ ≠ 0) {w : W} (hw0 : w ≠ 0) (hc : ⁅x, w⁆ = c • w) :
    c ≤ a + b := by
  obtain ⟨s, hs, t, ht, rfl⟩ := exists_eq_add_of_isIrreducible x hf hg φ hφ hw0 hc
  exact add_le_add ((le_abs_self s).trans (hS s hs)) ((le_abs_self t).trans (hT t ht))

/-- **The triangle selection rule.** Let `x` act diagonalisably on `A`, `B`, `C` with weights
bounded in absolute value by `a`, `b`, `c`, and let `B` and `C` be irreducible with
`x`-eigenvectors of eigenvalues `b` and `c` (their highest weights). If there are nonzero maps of
Lie modules `A ⊗ B → C` and `A ⊗ C → B`, then `|b − c| ≤ a`.

For `sl₂` with `x = h`, `A = V_k`, `B = V_j`, `C = V_{j'}` (weights `2k`, `2j`, `2j'`), the two maps
are a rank-`k` tensor operator and its adjoint, and the conclusion is `|j − j'| ≤ k`: the matrix
elements of a rank-`k` operator between `j` and `j'` vanish unless `|j − j'| ≤ k`. -/
theorem abs_sub_le_of_isIrreducible [LinearOrder R] [IsStrictOrderedRing R] [DecidableEq R]
    {A B C : Type*} [AddCommGroup A] [Module R A] [LieRingModule L A] [LieModule R L A]
    [AddCommGroup B] [Module R B] [LieRingModule L B] [LieModule R L B] [NoZeroSMulDivisors R B]
    [AddCommGroup C] [Module R C] [LieRingModule L C] [LieModule R L C] [NoZeroSMulDivisors R C]
    [IsSimpleOrder (LieSubmodule R L B)] [IsSimpleOrder (LieSubmodule R L C)]
    (x : L) {SA SB SC : Finset R} {a b c : R}
    (hA : ⨆ s ∈ SA, (toEnd R L A x).eigenspace s = ⊤) (hSA : ∀ s ∈ SA, |s| ≤ a)
    (hB : ⨆ s ∈ SB, (toEnd R L B x).eigenspace s = ⊤) (hSB : ∀ s ∈ SB, |s| ≤ b)
    (hC : ⨆ s ∈ SC, (toEnd R L C x).eigenspace s = ⊤) (hSC : ∀ s ∈ SC, |s| ≤ c)
    {u : B} (hu0 : u ≠ 0) (hu : ⁅x, u⁆ = b • u) {v : C} (hv0 : v ≠ 0) (hv : ⁅x, v⁆ = c • v)
    (φ : A ⊗[R] B →ₗ⁅R,L⁆ C) (hφ : φ ≠ 0) (ψ : A ⊗[R] C →ₗ⁅R,L⁆ B) (hψ : ψ ≠ 0) :
    |b - c| ≤ a := by
  have h1 := le_add_of_isIrreducible x hA hSA hB hSB φ hφ hv0 hv
  have h2 := le_add_of_isIrreducible x hA hSA hC hSC ψ hψ hu0 hu
  rw [abs_le]
  constructor <;> linarith

end LieModule
