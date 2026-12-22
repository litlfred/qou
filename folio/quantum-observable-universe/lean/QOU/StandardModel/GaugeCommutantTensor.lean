import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.Ring

/-!
# The joint gauge commutant on a product of two blocks

Kernels `α → α → R` over a commutative ring with the product `kmul`.
If every kernel on `α` commuting with a family `Gf` lies in `span{1, g}`,
and every kernel on `β` commuting with `Gc` lies in `span{1, h}`, then every
kernel on `α × β` commuting with all `X ⊗ 1` (`X ∈ Gf`) and all `1 ⊗ Y`
(`Y ∈ Gc`) lies in `span{1⊗1, g⊗1, 1⊗h, g⊗h}`.

Independence of `1` and `g` is supplied by an off-diagonal unit entry of `g`.
-/

namespace QOU.StandardModel.GaugeCommutantTensor

open Finset

variable {R : Type*} [CommRing R]

/-- Kernel product. -/
def kmul {ι : Type*} [Fintype ι] (A B : ι → ι → R) : ι → ι → R :=
  fun i k => ∑ j, A i j * B j k

/-- Identity kernel. -/
def kone {ι : Type*} [DecidableEq ι] : ι → ι → R := fun i j => if i = j then 1 else 0

/-- `A` commutes with every member of `G`. -/
def Comm {ι : Type*} [Fintype ι] (G : Set (ι → ι → R)) (A : ι → ι → R) : Prop :=
  ∀ X ∈ G, kmul A X = kmul X A

/-- Tensor of kernels on `α × β`. -/
def ktens {α β : Type*} (A : α → α → R) (B : β → β → R) : α × β → α × β → R :=
  fun x y => A x.1 y.1 * B x.2 y.2

variable {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

/-- Slice of a kernel on `α × β` along a fixed pair of `β` indices. -/
def sliceA (S : α × β → α × β → R) (b b' : β) : α → α → R := fun a a' => S (a, b) (a', b')

/-- Slice along a fixed pair of `α` indices. -/
def sliceB (S : α × β → α × β → R) (a a' : α) : β → β → R := fun b b' => S (a, b) (a', b')

omit [DecidableEq α] in
theorem kmul_ktens_one_left (S : α × β → α × β → R) (X : α → α → R) (b b' : β) :
    sliceA (kmul S (ktens X kone)) b b' = kmul (sliceA S b b') X := by
  funext a a'
  simp [sliceA, sliceB, kmul, ktens, kone, Fintype.sum_prod_type, Finset.sum_ite_eq,
    Finset.sum_ite_eq', ite_mul, mul_ite]

omit [DecidableEq α] in
theorem kmul_ktens_one_right (S : α × β → α × β → R) (X : α → α → R) (b b' : β) :
    sliceA (kmul (ktens X kone) S) b b' = kmul X (sliceA S b b') := by
  funext a a'
  simp [sliceA, sliceB, kmul, ktens, kone, Fintype.sum_prod_type, Finset.sum_ite_eq,
    Finset.sum_ite_eq', ite_mul, mul_ite]

omit [DecidableEq β] in
theorem kmul_one_ktens_left (S : α × β → α × β → R) (Y : β → β → R) (a a' : α) :
    sliceB (kmul S (ktens kone Y)) a a' = kmul (sliceB S a a') Y := by
  funext b b'
  simp [sliceA, sliceB, kmul, ktens, kone, Fintype.sum_prod_type, Finset.sum_ite_eq,
    Finset.sum_ite_eq', ite_mul, mul_ite]

omit [DecidableEq β] in
theorem kmul_one_ktens_right (S : α × β → α × β → R) (Y : β → β → R) (a a' : α) :
    sliceB (kmul (ktens kone Y) S) a a' = kmul Y (sliceB S a a') := by
  funext b b'
  simp [sliceA, sliceB, kmul, ktens, kone, Fintype.sum_prod_type, Finset.sum_ite_eq,
    Finset.sum_ite_eq', ite_mul, mul_ite]

omit [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β] in
theorem comm_sub {ι : Type*} [Fintype ι] {G : Set (ι → ι → R)} {A B : ι → ι → R}
    (hA : Comm G A) (hB : Comm G B) : Comm G (A - B) := by
  intro X hX
  have h1 := hA X hX
  have h2 := hB X hX
  funext i k
  have e1 := congrFun (congrFun h1 i) k
  have e2 := congrFun (congrFun h2 i) k
  simp only [kmul, Pi.sub_apply, sub_mul, mul_sub, Finset.sum_sub_distrib] at *
  rw [e1, e2]

omit [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β] in
theorem comm_smul {ι : Type*} [Fintype ι] {G : Set (ι → ι → R)} {A : ι → ι → R}
    (c : R) (hA : Comm G A) : Comm G (c • A) := by
  intro X hX
  have h1 := hA X hX
  funext i k
  have e1 := congrFun (congrFun h1 i) k
  simp only [kmul, Pi.smul_apply, smul_eq_mul] at *
  simp only [mul_assoc, mul_left_comm _ c, ← Finset.mul_sum, e1]

/-- **Joint gauge commutant.** If the commutant of `Gf` on `α` is `span{1, g}`,
the commutant of `Gc` on `β` is `span{1, h}`, and `g` has an off-diagonal entry
equal to `1`, then every kernel on `α × β` commuting with all `X ⊗ 1`
(`X ∈ Gf`) and all `1 ⊗ Y` (`Y ∈ Gc`) is a combination of
`1⊗1, 1⊗h, g⊗1, g⊗h`. -/
theorem joint_commutant (Gf : Set (α → α → R)) (Gc : Set (β → β → R))
    (g : α → α → R) (h : β → β → R)
    (hg : ∀ M, Comm Gf M → ∃ u v : R, M = u • kone + v • g)
    (hh : ∀ M, Comm Gc M → ∃ u v : R, M = u • kone + v • h)
    {a₀ a₁ : α} (h01 : a₀ ≠ a₁) (hg01 : g a₀ a₁ = 1)
    (S : α × β → α × β → R)
    (hSf : ∀ X ∈ Gf, kmul S (ktens X kone) = kmul (ktens X kone) S)
    (hSc : ∀ Y ∈ Gc, kmul S (ktens kone Y) = kmul (ktens kone Y) S) :
    ∃ c₁ c₂ c₃ c₄ : R, S = c₁ • ktens kone kone + c₂ • ktens kone h +
      c₃ • ktens g kone + c₄ • ktens g h := by
  -- each `α`-slice commutes with `Gf`
  have hA : ∀ b b', Comm Gf (sliceA S b b') := by
    intro b b' X hX
    rw [← kmul_ktens_one_left, ← kmul_ktens_one_right, hSf X hX]
  -- each `β`-slice commutes with `Gc`
  have hB : ∀ a a', Comm Gc (sliceB S a a') := by
    intro a a' Y hY
    rw [← kmul_one_ktens_left, ← kmul_one_ktens_right, hSc Y hY]
  choose u v huv using fun b b' => hg _ (hA b b')
  have hent : ∀ a a' b b', S (a, b) (a', b') = u b b' * kone a a' + v b b' * g a a' := by
    intro a a' b b'
    have := congrFun (congrFun (huv b b') a) a'
    simpa [sliceA] using this
  have hv : v = sliceB S a₀ a₁ := by
    funext b b'
    rw [sliceB, hent]; simp [kone, h01, hg01]
  have hu : u = sliceB S a₀ a₀ - (g a₀ a₀) • sliceB S a₀ a₁ := by
    funext b b'
    simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sliceB]
    rw [hent, hent]; simp [kone, h01, hg01]; ring
  obtain ⟨c₃, c₄, hv'⟩ := hh v (hv ▸ hB a₀ a₁)
  obtain ⟨c₁, c₂, hu'⟩ := hh u (hu ▸ comm_sub (hB a₀ a₀) (comm_smul _ (hB a₀ a₁)))
  refine ⟨c₁, c₂, c₃, c₄, ?_⟩
  funext x y
  obtain ⟨a, b⟩ := x
  obtain ⟨a', b'⟩ := y
  rw [hent]
  have eu := congrFun (congrFun hu' b) b'
  have ev := congrFun (congrFun hv' b) b'
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at eu ev
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, ktens, eu, ev]
  ring

end QOU.StandardModel.GaugeCommutantTensor
