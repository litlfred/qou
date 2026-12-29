import MathlibExt.VoltageLift
import Mathlib.Dynamics.PeriodicPts.Lemmas

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `VoltageGraph` — walks, local monodromy and holonomy of a voltage lift

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2 (owner card
2026-12-03 23:09Z, "A. Port hypermap genus to Lean").

For a permutation `p` of base darts `E` and a voltage `ν : E → G`, `liftPerm p ν` moves
`(g, e) ↦ (g · ν e, p e)` (`VoltageLift`). This file proves the algebra the reduction argument
of stage 2 runs on.

## What is proved (sorry-free)

* `liftPerm_mul`: lifts compose, `lift(p, ν) · lift(p', ν') = lift(p p', e ↦ ν' e · ν (p' e))`.
* `liftPerm_pow_apply`: `lift(p, ν)^k (g, e) = (g · walk p ν k e, p^k e)`, where `walk` is the
  ordered product of the voltages along the first `k` steps of the `p`-orbit of `e`.
* `mon` (local monodromy, the walk once round the cycle through `e`) and `mon_apply`:
  `mon p ν (p e) = (ν e)⁻¹ · mon p ν e · ν e`. So the monodromies of the darts of one cycle are
  conjugate in `G`.
* `liftPerm_pow_period`: going once round the cycle multiplies the sheet by `mon`.
* `hol`: the holonomy group at a base dart `e₀` of any group of `G`-equivariant permutations of
  the lifted darts, the set of `g` with `(g, e₀)` reachable from `(1, e₀)`. It is a subgroup
  (`hol`), and the monodromy at `e₀` of every lift in the group lies in it (`mon_mem_hol`).

No `sorry`, no axiom, no `native_decide`.

Ref: J. L. Gross and T. W. Tucker, *Topological Graph Theory*, Wiley 1987, §2.1–§2.3 (voltage
graphs, the net voltage of a walk, local groups) — not held in the library.
-/

set_option autoImplicit false

namespace VoltageGraph

open Equiv VoltageLift CombinatorialMapQuotient

variable {G E : Type*} [Group G]

/-! ## 1. Composition -/

/-- Lifts compose: first `lift(p', ν')`, then `lift(p, ν)`. -/
theorem liftPerm_mul (p p' : Perm E) (ν ν' : E → G) :
    liftPerm p ν * liftPerm p' ν' = liftPerm (p * p') (fun e => ν' e * ν (p' e)) :=
  Equiv.ext fun x => Lift.ext' (by simp [mul_assoc]) rfl

/-- The trivial voltage on the identity lifts to the identity. -/
theorem liftPerm_one : (liftPerm (1 : Perm E) (fun _ => (1 : G))) = 1 :=
  Equiv.ext fun x => Lift.ext' (by simp) rfl

/-- The inverse of a lift is a lift. -/
theorem liftPerm_inv (p : Perm E) (ν : E → G) :
    (liftPerm p ν)⁻¹ = liftPerm p⁻¹ (fun e => (ν (p⁻¹ e))⁻¹) := by
  rw [inv_eq_iff_mul_eq_one, liftPerm_mul, ← liftPerm_one]
  congr 1
  · simp
  · funext e; simp

/-! ## 2. Walks -/

/-- `walk p ν k e`: the ordered product of the voltages on the first `k` darts of the `p`-orbit
of `e`, i.e. `ν e · ν (p e) · ⋯ · ν (p^{k-1} e)`. -/
def walk (p : Perm E) (ν : E → G) : ℕ → E → G
  | 0, _ => 1
  | k + 1, e => walk p ν k e * ν ((p ^ k) e)

@[simp] theorem walk_zero (p : Perm E) (ν : E → G) (e : E) : walk p ν 0 e = 1 := rfl

theorem walk_succ (p : Perm E) (ν : E → G) (k : ℕ) (e : E) :
    walk p ν (k + 1) e = walk p ν k e * ν ((p ^ k) e) := rfl

/-- The other recursion: peel the first step. -/
theorem walk_succ' (p : Perm E) (ν : E → G) (k : ℕ) (e : E) :
    walk p ν (k + 1) e = ν e * walk p ν k (p e) := by
  induction k with
  | zero => simp [walk_succ]
  | succ k ih =>
    rw [walk_succ, ih, walk_succ, mul_assoc, pow_succ, Perm.mul_apply]

/-- Walks add. -/
theorem walk_add (p : Perm E) (ν : E → G) (j k : ℕ) (e : E) :
    walk p ν (j + k) e = walk p ν j e * walk p ν k ((p ^ j) e) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← add_assoc, walk_succ, ih, walk_succ, mul_assoc, ← Perm.mul_apply, ← pow_add,
      add_comm k j]

/-- **Powers of a lift.** `lift(p, ν)^k (g, e) = (g · walk k e, p^k e)`. -/
theorem liftPerm_pow_apply (p : Perm E) (ν : E → G) (k : ℕ) (x : Lift G E) :
    ((liftPerm p ν) ^ k) x = ((x.1 * walk p ν k x.2 : G), (p ^ k) x.2) := by
  induction k with
  | zero => exact Lift.ext' (by simp) rfl
  | succ k ih =>
    rw [pow_succ', Perm.mul_apply, ih]
    exact Lift.ext' (by simp [walk_succ, mul_assoc]) (by simp [pow_succ'])

/-! ## 3. Local monodromy -/

section Mon

variable [Finite E]

/-- The local monodromy at `e`: the walk once round the `p`-cycle through `e`. -/
noncomputable def mon (p : Perm E) (ν : E → G) (e : E) : G :=
  walk p ν (Function.minimalPeriod p e) e

omit [Finite E] in
theorem pow_period_apply (p : Perm E) (e : E) : (p ^ Function.minimalPeriod p e) e = e := by
  rw [← Perm.iterate_eq_pow]
  exact Function.iterate_minimalPeriod

omit [Finite E] in
/-- Going once round the cycle multiplies the sheet by the local monodromy. -/
theorem liftPerm_pow_period (p : Perm E) (ν : E → G) (g : G) (e : E) :
    ((liftPerm p ν) ^ Function.minimalPeriod p e) ((g, e) : Lift G E) = ((g * mon p ν e : G), e) := by
  rw [liftPerm_pow_apply]
  exact Lift.ext' rfl (pow_period_apply p e)

theorem minimalPeriod_apply' (p : Perm E) (e : E) :
    Function.minimalPeriod p (p e) = Function.minimalPeriod p e :=
  Function.minimalPeriod_apply (p.injective.mem_periodicPts e)

/-- **Monodromies along a cycle are conjugate.** -/
theorem mon_apply (p : Perm E) (ν : E → G) (e : E) :
    mon p ν (p e) = (ν e)⁻¹ * mon p ν e * ν e := by
  unfold mon
  rw [minimalPeriod_apply']
  have h1 := walk_succ p ν (Function.minimalPeriod p e) e
  have h2 := walk_succ' p ν (Function.minimalPeriod p e) e
  rw [pow_period_apply] at h1
  rw [h1] at h2
  rw [mul_assoc, eq_inv_mul_iff_mul_eq]
  exact h2.symm

end Mon

/-! ## 4. Holonomy -/

section Hol

/-- The lifted dart on sheet `g` over `e`. -/
def sheet (g : G) (e : E) : Lift G E := (g, e)

/-- The subgroup of permutations of the lifted darts that commute with the sheet action. -/
def eqv (G E : Type*) [Group G] : Subgroup (Perm (Lift G E)) where
  carrier := {γ | Equivariant γ G}
  mul_mem' {a b} ha hb h x := by
    change a (b (h • x)) = h • a (b x)
    rw [hb, ha]
  one_mem' h x := rfl
  inv_mem' {a} ha h x := by
    change a⁻¹ (h • x) = h • a⁻¹ x
    apply a.injective
    rw [Equiv.Perm.coe_inv, Equiv.apply_symm_apply, ha, Equiv.apply_symm_apply]

theorem liftPerm_mem_eqv (p : Perm E) (ν : E → G) : liftPerm p ν ∈ eqv G E :=
  liftPerm_equivariant p ν

/-- **Holonomy group** at `e₀` of a group `H` of equivariant permutations of the lifted darts:
the sheets `g` with `(g, e₀)` in the `H`-orbit of `(1, e₀)`. -/
def hol (H : Subgroup (Perm (Lift G E))) (hH : H ≤ eqv G E) (e₀ : E) : Subgroup G where
  carrier := {g | ∃ γ ∈ H, γ ((1, e₀) : Lift G E) = ((g, e₀) : Lift G E)}
  mul_mem' {a b} := by
    rintro ⟨γ, hγ, ha⟩ ⟨δ, hδ, hb⟩
    refine ⟨δ * γ, H.mul_mem hδ hγ, ?_⟩
    have hd : δ ((a, e₀) : Lift G E) = a • δ ((1, e₀) : Lift G E) := by
      rw [← hH hδ a]; exact congrArg δ (Lift.ext' (mul_one a).symm rfl)
    rw [Perm.mul_apply, ha, hd, hb]
    rfl
  one_mem' := ⟨1, H.one_mem, rfl⟩
  inv_mem' {a} := by
    rintro ⟨γ, hγ, ha⟩
    refine ⟨γ⁻¹, H.inv_mem hγ, ?_⟩
    have hinv := (eqv G E).inv_mem (hH hγ)
    have hinv' : Equivariant (γ⁻¹ : Perm (Lift G E)) G := hinv
    change γ (sheet 1 e₀) = sheet a e₀ at ha
    change γ⁻¹ (sheet 1 e₀) = sheet a⁻¹ e₀
    have h1 : sheet (1 : G) e₀ = a⁻¹ • sheet a e₀ := Lift.ext' (by simp [sheet]) rfl
    have h2 : (γ⁻¹ : Perm (Lift G E)) (sheet a e₀) = sheet 1 e₀ := by
      rw [← ha, Equiv.Perm.coe_inv, Equiv.symm_apply_apply]
    rw [h1, hinv', h2]
    exact Lift.ext' (by simp [sheet]) rfl

theorem mem_hol {H : Subgroup (Perm (Lift G E))} {hH : H ≤ eqv G E} {e₀ : E} {g : G} :
    g ∈ hol H hH e₀ ↔ ∃ γ ∈ H, γ ((1, e₀) : Lift G E) = ((g, e₀) : Lift G E) := Iff.rfl

/-- The local monodromy at `e₀` of every lift in `H` lies in the holonomy group at `e₀`. -/
theorem mon_mem_hol [Finite E] {H : Subgroup (Perm (Lift G E))} (hH : H ≤ eqv G E) (e₀ : E)
    (p : Perm E) (ν : E → G) (hp : liftPerm p ν ∈ H) : mon p ν e₀ ∈ hol H hH e₀ :=
  ⟨_, H.pow_mem hp _, by rw [liftPerm_pow_period, one_mul]⟩

end Hol

end VoltageGraph
