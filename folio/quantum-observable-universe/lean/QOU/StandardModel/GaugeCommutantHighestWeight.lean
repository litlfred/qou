import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The two-strand `U_q(gl₂)` commutant by highest weights, basis-free

`V ⊗ V` is described by module axioms only: an `R`-module `A` with a weight operator `K`, a
raising operator `E` (`K E = q E K`), and a crossing `g` that satisfies the Hecke relation and
commutes with `K` and `E`. The weight spaces of `K` for `q²`, `q`, `1` are given by generators:
`R s` (the top), `R b` (the bottom) and `R (E b) + R n` (the middle). There is no index set and
no kernel.

From these axioms:

* **the symmetric part is simple:** an endomorphism `T` commuting with `K` and `E` acts on the
  top vector `s` and on the bottom vector `b` by one and the same scalar
  (`sym_scalar`), because `E² b = [2] s`;
* **the antisymmetric part is simple:** `T` acts on the middle highest-weight vector
  `a = (g - qi) n` by a scalar (`alt_scalar`);
* **the two parts are distinct:** the crossing has eigenvalue `qi` on the symmetric part and `-q`
  on the antisymmetric part (`g_alt`), and `qi ≠ -q` because `q + qi ≠ 0`;
* **the commutant is `span{1, g}`** (`commutant_eq_span`).

The axioms are satisfiable: `GaugeCommutantHighestWeightModel.lean` realises them on
`(Fin 2 × Fin 2 → R)`.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.GaugeCommutantHighestWeight

/-- Module axioms for the two-strand `U_q(gl₂)` module `V ⊗ V` with its crossing `g`. -/
structure TwoStrand (R A : Type*) [CommRing R] [AddCommGroup A] [Module R A] where
  q : R
  qi : R
  K : Module.End R A
  E : Module.End R A
  g : Module.End R A
  s : A
  b : A
  n : A
  hq : q * qi = 1
  /-- `E` raises the weight by `q`. -/
  KE : ∀ x, K (E x) = q • E (K x)
  Ks : K s = (q * q) • s
  Kb : K b = b
  Kn : K n = q • n
  /-- Every vector is a sum of weight vectors for the weights `q²`, `q`, `1`. -/
  decomp : ∀ x, ∃ x₂ x₁ x₀ : A, x = x₂ + x₁ + x₀ ∧ K x₂ = (q * q) • x₂ ∧ K x₁ = q • x₁ ∧
    K x₀ = x₀
  /-- The top weight space is `R s`. -/
  top : ∀ y, K y = (q * q) • y → ∃ r : R, y = r • s
  /-- The bottom weight space is `R b`. -/
  bot : ∀ y, K y = y → ∃ r : R, y = r • b
  /-- The middle weight space is `R (E b) + R n`. -/
  mid : ∀ y, K y = q • y → ∃ r t : R, y = r • E b + t • n
  /-- `E² b = [2] s`. -/
  EEb : E (E b) = (q + qi) • s
  /-- The middle highest-weight vectors are `R (g n - qi n)`. -/
  prim : ∀ y, K y = q • y → E y = 0 → ∃ r : R, y = r • (g n - qi • n)
  /-- `s` is torsion-free. -/
  s_free : ∀ r : R, r • s = 0 → r = 0
  /-- The crossing satisfies the Hecke relation `g² = (qi - q) g + 1`. -/
  hecke : ∀ x, g (g x) = (qi - q) • g x + x
  gK : ∀ x, g (K x) = K (g x)
  gE : ∀ x, g (E x) = E (g x)
  gs : g s = qi • s
  gb : g b = qi • b

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] (V : TwoStrand R A)

namespace TwoStrand

/-- The highest-weight vector of the antisymmetric part. -/
def a : A := V.g V.n - V.qi • V.n

theorem E_top (x : A) (hx : V.K x = V.q • x) : V.K (V.E x) = (V.q * V.q) • V.E x := by
  rw [V.KE, hx, map_smul, smul_smul]

/-- `g` has eigenvalue `-q` on the antisymmetric part. -/
theorem g_alt : V.g V.a = (-V.q) • V.a := by
  simp only [a, map_sub, map_smul, V.hecke]
  have hn : (1 - V.q * V.qi) • V.n = 0 := by rw [V.hq, sub_self, zero_smul]
  linear_combination (norm := module) hn

/-- The crossing kills the symmetric middle vector up to `qi`. -/
theorem g_Eb : V.g (V.E V.b) = V.qi • V.E V.b := by rw [V.gE, V.gb, map_smul]

variable {V} (T : Module.End R A)

/-- **The symmetric part is simple.** `T` acts on `s` and on `b` by the same scalar. -/
theorem sym_scalar [IsDomain R] (h2 : V.q + V.qi ≠ 0) (hK : ∀ x, T (V.K x) = V.K (T x))
    (hE : ∀ x, T (V.E x) = V.E (T x)) :
    ∃ c : R, T V.s = c • V.s ∧ T V.b = c • V.b := by
  obtain ⟨c, hc⟩ := V.top (T V.s) (by rw [← hK, V.Ks, map_smul])
  obtain ⟨d, hd⟩ := V.bot (T V.b) (by rw [← hK, V.Kb])
  refine ⟨c, hc, ?_⟩
  have h1 : T (V.E (V.E V.b)) = V.E (V.E (T V.b)) := by rw [hE, hE]
  rw [V.EEb, map_smul, hc, hd, map_smul, map_smul, V.EEb, smul_smul, smul_smul] at h1
  have h3 : ((V.q + V.qi) * (c - d)) • V.s = 0 := by
    rw [mul_sub, sub_smul, h1, mul_comm]; simp
  have := V.s_free _ h3
  have hcd : c - d = 0 := (mul_eq_zero.mp this).resolve_left h2
  rw [hd, sub_eq_zero.mp hcd]

/-- **The antisymmetric part is simple.** `T` acts on `a` by a scalar. -/
theorem alt_scalar (hK : ∀ x, T (V.K x) = V.K (T x)) (hE : ∀ x, T (V.E x) = V.E (T x)) :
    ∃ c : R, T V.a = c • V.a := by
  have Ka : V.K V.a = V.q • V.a := by
    simp only [a, map_sub, map_smul, ← V.gK, V.Kn]; module
  have Ea : V.E V.a = 0 := by
    obtain ⟨r, hr⟩ := V.top (V.E V.n) (V.E_top _ V.Kn)
    simp only [a, map_sub, map_smul, ← V.gE, hr, V.gs, smul_smul, mul_comm]
    simp
  exact V.prim (T V.a) (by rw [← hK, Ka, map_smul]) (by rw [← hE, Ea, map_zero])

/-- **The commutant is `span{1, g}`.** -/
theorem commutant_eq_span [IsDomain R] (h2 : V.q + V.qi ≠ 0)
    (hK : ∀ x, T (V.K x) = V.K (T x)) (hE : ∀ x, T (V.E x) = V.E (T x)) :
    ∃ u v : R, T = u • (1 : Module.End R A) + v • V.g := by
  obtain ⟨c, hs, hb⟩ := sym_scalar T h2 hK hE
  -- `T' = T - c` and `G' = g - qi` kill the symmetric generators
  set T' : Module.End R A := T - c • 1 with hT'
  have T's : T' V.s = 0 := by simp [hT', hs]
  have T'b : T' V.b = 0 := by simp [hT', hb]
  have T'K : ∀ x, T' (V.K x) = V.K (T' x) := by intro x; simp [hT', hK]
  have T'E : ∀ x, T' (V.E x) = V.E (T' x) := by intro x; simp [hT', hE]
  have T'Eb : T' (V.E V.b) = 0 := by rw [T'E, T'b, map_zero]
  -- `T' n` is a middle highest-weight vector
  obtain ⟨t, ht⟩ : ∃ t : R, T' V.n = t • V.a := by
    obtain ⟨r, hr⟩ := V.top (V.E V.n) (V.E_top _ V.Kn)
    exact V.prim (T' V.n) (by rw [← T'K, V.Kn, map_smul])
      (by rw [← T'E, hr, map_smul, T's, smul_zero])
  refine ⟨c - t * V.qi, t, ?_⟩
  ext x
  obtain ⟨x₂, x₁, x₀, rfl, h₂, h₁, h₀⟩ := V.decomp x
  obtain ⟨r₂, rfl⟩ := V.top x₂ h₂
  obtain ⟨r₁, t₁, rfl⟩ := V.mid x₁ h₁
  obtain ⟨r₀, rfl⟩ := V.bot x₀ h₀
  have hT : ∀ y, T y = T' y + c • y := by intro y; simp [hT']
  simp only [hT, map_add, map_smul, T's, T'b, T'Eb, ht, smul_zero, zero_add, add_zero,
    LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply, V.gs, V.gb, V.g_Eb, a]
  module

end TwoStrand

end QOU.StandardModel.GaugeCommutantHighestWeight
