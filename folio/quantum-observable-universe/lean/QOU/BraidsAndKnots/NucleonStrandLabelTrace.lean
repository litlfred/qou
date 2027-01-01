/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The strand labels separate the neutron from the proton

The Borromean word `(σ₀σ₁⁻¹)³` is one element of `H₃(q)`, the same for the proton `(u, u, d)` and
the neutron `(u, d, d)`. The labels enter through its action on labelled strands. A state assigns
`u` or `d` to each of the three strands, and a crossing acts on two neighbouring strands by the
level-2 Jimbo braiding with ordered basis `d < u` (owner ruling 2026-12-05: `d` is the first
basis vector): equal labels are multiplied by `q`, unequal labels are exchanged, and the state
`ud` keeps an extra `q - q⁻¹` of itself.

The number of `d` labels is preserved, so the states split into the four classes `uuu`,
`{u,u,d}`, `{u,d,d}`, `ddd`, and an operator has a trace on each class. The pivotal element
`K = diag(q, q⁻¹)` on every strand multiplies a state by `q` for each `d` and by `q⁻¹` for each
`u`. The quantum trace on a class is the trace weighted by that factor.

* `sigma₀_hecke`, `sigma₁_hecke`, `sigma_braid`: the crossings satisfy the relations of `H₃(q)`.
* `sigma₀_supported`, `sigma₁_supported`: they preserve each class.
* `neutronTrace_eq`, `protonTrace_eq`: with `y = q² + q⁻²`, the quantum traces of the Borromean
  word are `-q (y³ - 3y² + 1)` on `{u,d,d}` and `-q⁻¹ (y³ - 3y² + 1)` on `{u,u,d}`.
* `neutronTrace_ne_protonTrace`: over an integral domain they differ as soon as `q² ≠ 1` and
  `y³ - 3y² + 1 ≠ 0`.
* `neutronTrace_ne_protonTrace_generic`: they differ over `ℤ[q, q⁻¹]`.

Everything is over a commutative ring with `q * qi = 1`. No numerical value enters.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.NucleonStrandLabelTrace

/-- The label of a strand. -/
inductive Label | d | u
  deriving DecidableEq, Fintype

/-- Labels on the three strands. -/
abbrev State := Label × Label × Label

/-- The number of strands labelled `d`. -/
def numD : State → ℕ := fun s =>
  (if s.1 = .d then 1 else 0) + (if s.2.1 = .d then 1 else 0) + (if s.2.2 = .d then 1 else 0)

variable {R : Type*} [CommRing R]

/-- The crossing of strands 0 and 1. -/
def sigma₀ (q qi : R) (f : State → R) : State → R
  | (.d, .d, c) => q * f (.d, .d, c)
  | (.u, .u, c) => q * f (.u, .u, c)
  | (.d, .u, c) => f (.u, .d, c)
  | (.u, .d, c) => f (.d, .u, c) + (q - qi) * f (.u, .d, c)

/-- The crossing of strands 1 and 2. -/
def sigma₁ (q qi : R) (f : State → R) : State → R
  | (a, .d, .d) => q * f (a, .d, .d)
  | (a, .u, .u) => q * f (a, .u, .u)
  | (a, .d, .u) => f (a, .u, .d)
  | (a, .u, .d) => f (a, .d, .u) + (q - qi) * f (a, .u, .d)

/-- The inverse crossing `σ₁⁻¹ = σ₁ - (q - q⁻¹)`. -/
def sigma₁Inv (q qi : R) (f : State → R) : State → R :=
  fun s => sigma₁ q qi f s - (q - qi) * f s

/-- The product `σ₀σ₁⁻¹` acting on labelled strands. -/
def crossingPair (q qi : R) (f : State → R) : State → R := sigma₀ q qi (sigma₁Inv q qi f)

/-- The Borromean word `(σ₀σ₁⁻¹)³` acting on labelled strands. -/
def borromean (q qi : R) (f : State → R) : State → R :=
  crossingPair q qi (crossingPair q qi (crossingPair q qi f))

theorem sigma₀_hecke (q qi : R) (h : q * qi = 1) (f : State → R) (s : State) :
    sigma₀ q qi (sigma₀ q qi f) s = (q - qi) * sigma₀ q qi f s + f s := by
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> simp only [sigma₀] <;> grind

theorem sigma₁_hecke (q qi : R) (h : q * qi = 1) (f : State → R) (s : State) :
    sigma₁ q qi (sigma₁ q qi f) s = (q - qi) * sigma₁ q qi f s + f s := by
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> simp only [sigma₁] <;> grind

theorem sigma_braid (q qi : R) (h : q * qi = 1) (f : State → R) (s : State) :
    sigma₀ q qi (sigma₁ q qi (sigma₀ q qi f)) s = sigma₁ q qi (sigma₀ q qi (sigma₁ q qi f)) s := by
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> simp only [sigma₀, sigma₁] <;> grind

theorem sigma₁_mul_inv (q qi : R) (h : q * qi = 1) (f : State → R) (s : State) :
    sigma₁ q qi (sigma₁Inv q qi f) s = f s ∧ sigma₁Inv q qi (sigma₁ q qi f) s = f s := by
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> simp only [sigma₁, sigma₁Inv] <;> constructor <;> grind

/-- `f` is a combination of states with exactly `n` labels `d`. -/
def Supported (n : ℕ) (f : State → R) : Prop := ∀ s, numD s ≠ n → f s = 0

theorem sigma₀_supported (q qi : R) {n : ℕ} {f : State → R} (hf : Supported n f) :
    Supported n (sigma₀ q qi f) := by
  rintro ⟨_ | _, _ | _, _ | _⟩ hs <;> simp only [sigma₀] <;>
    simp_all [Supported, numD]

theorem sigma₁_supported (q qi : R) {n : ℕ} {f : State → R} (hf : Supported n f) :
    Supported n (sigma₁ q qi f) := by
  rintro ⟨_ | _, _ | _, _ | _⟩ hs <;> simp only [sigma₁] <;>
    simp_all [Supported, numD]

/-- The basis vector of a state. -/
def single (s : State) : State → R := fun t => if t = s then 1 else 0

/-- The factor by which `K = diag(q, q⁻¹)` on every strand multiplies a state. -/
def pivot (q qi : R) (s : State) : R := q ^ numD s * qi ^ (3 - numD s)

/-- The quantum trace of `T` on the states with exactly `n` labels `d`. -/
def qtrace (q qi : R) (n : ℕ) (T : (State → R) → State → R) : R :=
  ∑ s : State, if numD s = n then pivot q qi s * T (single s) s else 0

/-- The quantum trace of the Borromean word on the neutron's labels `{u, d, d}`. -/
def neutronTrace (q qi : R) : R := qtrace q qi 2 (borromean q qi)

/-- The quantum trace of the Borromean word on the proton's labels `{u, u, d}`. -/
def protonTrace (q qi : R) : R := qtrace q qi 1 (borromean q qi)

/-- The common factor `y³ - 3y² + 1`, `y = q² + q⁻²`. -/
def labelFactor (q qi : R) : R := (q ^ 2 + qi ^ 2) ^ 3 - 3 * (q ^ 2 + qi ^ 2) ^ 2 + 1

theorem sum_state (g : State → R) : ∑ s, g s =
    g (.d, .d, .d) + g (.d, .d, .u) + (g (.d, .u, .d) + g (.d, .u, .u)) +
      (g (.u, .d, .d) + g (.u, .d, .u) + (g (.u, .u, .d) + g (.u, .u, .u))) := by
  have h (k : Label → R) : ∑ a, k a = k .d + k .u := by
    rw [show (Finset.univ : Finset Label) = {.d, .u} from rfl]; simp
  simp only [Fintype.sum_prod_type, h]

/-- `σ₀σ₁⁻¹` on the three states of the neutron. -/
theorem crossingPair_neutron (q qi : R) (f : State → R) :
    crossingPair q qi f (.d, .d, .u) = q * (f (.d, .u, .d) - (q - qi) * f (.d, .d, .u)) ∧
      crossingPair q qi f (.d, .u, .d) = qi * f (.u, .d, .d) ∧
      crossingPair q qi f (.u, .d, .d) = f (.d, .d, .u) + (q - qi) * qi * f (.u, .d, .d) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [crossingPair, sigma₀, sigma₁Inv, sigma₁] <;> ring

/-- `σ₀σ₁⁻¹` on the three states of the proton. -/
theorem crossingPair_proton (q qi : R) (f : State → R) :
    crossingPair q qi f (.d, .u, .u) = f (.u, .u, .d) - (q - qi) * f (.u, .d, .u) ∧
      crossingPair q qi f (.u, .d, .u) =
        qi * f (.d, .u, .u) + (q - qi) * (f (.u, .u, .d) - (q - qi) * f (.u, .d, .u)) ∧
      crossingPair q qi f (.u, .u, .d) = q * f (.u, .d, .u) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [crossingPair, sigma₀, sigma₁Inv, sigma₁] <;> ring

theorem neutronTrace_eq (q qi : R) (h : q * qi = 1) :
    neutronTrace q qi = -(q * labelFactor q qi) := by
  have hs (f : State → R) := crossingPair_neutron q qi f
  simp only [neutronTrace, qtrace, sum_state, numD, pivot, borromean, (hs _).1, (hs _).2.1,
    (hs _).2.2, single]
  simp [labelFactor]
  grind

theorem protonTrace_eq (q qi : R) (h : q * qi = 1) :
    protonTrace q qi = -(qi * labelFactor q qi) := by
  have hs (f : State → R) := crossingPair_proton q qi f
  simp only [protonTrace, qtrace, sum_state, numD, pivot, borromean, (hs _).1, (hs _).2.1,
    (hs _).2.2, single]
  simp [labelFactor]
  grind

/-- **The labels separate the two nucleons.** -/
theorem neutronTrace_ne_protonTrace [IsDomain R] (q qi : R) (h : q * qi = 1) (hq : q ^ 2 ≠ 1)
    (hy : labelFactor q qi ≠ 0) : neutronTrace q qi ≠ protonTrace q qi := by
  rw [neutronTrace_eq q qi h, protonTrace_eq q qi h]
  intro e
  have e' : q = qi := mul_right_cancel₀ hy (neg_injective e)
  exact hq (by rw [sq]; nth_rewrite 2 [e']; exact h)

open LaurentPolynomial in
/-- For the indeterminate `q` of `ℤ[q, q⁻¹]` the two quantum traces are different. -/
theorem neutronTrace_ne_protonTrace_generic :
    neutronTrace (T 1 : ℤ[T;T⁻¹]) (T (-1)) ≠ protonTrace (T 1) (T (-1)) := by
  have hT : (T 1 : ℤ[T;T⁻¹]) * T (-1) = 1 := by rw [← T_add]; simp
  have hev (n : ℤ) : eval₂ (Int.castRingHom ℚ) (Units.mk0 2 two_ne_zero) (T n) = (2 : ℚ) ^ n := by
    simp
  refine neutronTrace_ne_protonTrace _ _ hT (fun e => ?_) (fun e => ?_)
  · have := congrArg (eval₂ (Int.castRingHom ℚ) (Units.mk0 2 two_ne_zero)) e
    rw [map_pow, hev, map_one] at this
    norm_num at this
  · have := congrArg (eval₂ (Int.castRingHom ℚ) (Units.mk0 2 two_ne_zero)) e
    simp only [labelFactor, map_add, map_sub, map_mul, map_pow, map_one, map_zero, map_ofNat,
      hev] at this
    norm_num at this

end QOU.BraidsAndKnots.NucleonStrandLabelTrace
