import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Defs

/-!
# The deep-block trace `τ(E_{≥4} x)` (`def:deep-block-trace-mass`)

The high-tower mass part of `def:deep-block-trace-mass` is
`m^{≥4}_τ(x) = log |τ(E_{≥4} x)|`, with `E_{≥4} = Σ_{k ≥ 4} E_k` and `E_k = Σ_{a(λ) = k} e_λ` the
cell-depth idempotents of `prop:cell-depth-truncation`. Only the last step, the logarithm, is
archimedean. This file states everything before it over a commutative ring: the ring-valued
deep-block trace `τ(E_{≥4} x)`.

It is written for an arbitrary ring `A` with a family of elements `e : ι → A` indexed by a finite
type, a grading `depth : ι → ℕ` and an additive map `τ : A →+ R`. On `A = H_n(q)` one takes
`e = blockIdem` (the central idempotents `e_λ`), `depth = aFun` (`a(λ) = Σ_i C(λ_i, 2)`) and `τ`
a trace; then `depthIdem e aFun k` is literally `CellDepthTruncationHecke.depthIdem k` (the same
sum over `{λ : a(λ) = k}`), and `trace_blockIdem_mul` there turns each summand `τ(e_λ x)` of
`deepTrace_eq_sum_blocks` into `y_λ χ_λ(x)`. No idempotence or centrality of the `e_λ` is used
here: the three facts below are linearity facts.

The file imports only Mathlib: the Hecke-algebra cone behind `CellDepthTruncationHecke` is not
restated, only the grading bookkeeping on top of it.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/deep-block-trace-mass.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.DeepBlockTraceMass

open Finset

variable {R A ι : Type*} [CommRing R] [Ring A] [Fintype ι]

/-- `E_k = Σ_{depth λ = k} e_λ`. -/
def depthIdem (e : ι → A) (depth : ι → ℕ) (k : ℕ) : A :=
  ∑ i ∈ univ.filter (fun i => depth i = k), e i

/-- `E_{≥4} = Σ_{depth λ ≥ 4} e_λ`, the deep-block idempotent. -/
def deepIdem (e : ι → A) (depth : ι → ℕ) : A :=
  ∑ i ∈ univ.filter (fun i => 4 ≤ depth i), e i

/-- The ring-valued deep-block trace `τ(E_{≥4} x)`; the high-tower mass part is
`log |deepTrace τ e depth x|`. -/
def deepTrace (τ : A →+ R) (e : ι → A) (depth : ι → ℕ) (x : A) : R :=
  τ (deepIdem e depth * x)

/-- `E_{≥4}` is the sum of the `E_k` with `4 ≤ k ≤ K`, for any bound `K` of the grading. -/
theorem deepIdem_eq_sum_depthIdem (e : ι → A) (depth : ι → ℕ) (K : ℕ)
    (hK : ∀ i, depth i ≤ K) :
    deepIdem e depth = ∑ k ∈ (range (K + 1)).filter (fun k => 4 ≤ k), depthIdem e depth k := by
  unfold deepIdem depthIdem
  rw [← Finset.sum_fiberwise_of_maps_to (s := univ.filter (fun i => 4 ≤ depth i))
    (t := (range (K + 1)).filter (fun k => 4 ≤ k)) (g := depth)
    (fun i hi => by
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
      exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hK i)), hi⟩)]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk4 : 4 ≤ k := (Finset.mem_filter.mp hk).2
  refine Finset.sum_congr ?_ fun _ _ => rfl
  ext i
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨-, h⟩; exact h
  · intro h; exact ⟨h ▸ hk4, h⟩

/-- **`def:deep-block-trace-mass`, the ring-valued part.** For every additive `τ : A →+ R`, every
family `e` with a grading bounded by `K`, and every `x`:

1. `τ(E_{≥4} x) = Σ_{depth λ ≥ 4} τ(e_λ x)` (the deep blocks contribute one term each);
2. `τ(E_{≥4} x) = Σ_{4 ≤ k ≤ K} τ(E_k x)` (the same number read stratum by stratum);
3. if `τ` is `R`-linear, `τ(E_{≥4}(c • x)) = c · τ(E_{≥4} x)` (the rescaling used to fix the
   constant of the high-tower residue identity in `prop:plancherel-term-7-rescaling`). -/
theorem deepTrace_spec [Algebra R A] (τ : A →+ R) (hsmul : ∀ (c : R) (y : A), τ (c • y) = c * τ y)
    (e : ι → A) (depth : ι → ℕ) (K : ℕ) (hK : ∀ i, depth i ≤ K) (x : A) :
    deepTrace τ e depth x = ∑ i ∈ univ.filter (fun i => 4 ≤ depth i), τ (e i * x) ∧
    deepTrace τ e depth x =
      ∑ k ∈ (range (K + 1)).filter (fun k => 4 ≤ k), τ (depthIdem e depth k * x) ∧
    ∀ c : R, deepTrace τ e depth (c • x) = c * deepTrace τ e depth x := by
  refine ⟨?_, ?_, fun c => ?_⟩
  · rw [deepTrace, deepIdem, Finset.sum_mul, map_sum]
  · rw [deepTrace, deepIdem_eq_sum_depthIdem e depth K hK, Finset.sum_mul, map_sum]
  · rw [deepTrace, deepTrace, Algebra.mul_smul_comm, hsmul]

end QOU.MassTheory.DeepBlockTraceMass
