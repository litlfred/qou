/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.VevDoubletLoopClosure

/-!
# The vev loop sign as a pivotal twist, compatible with hypercharge

`VevDoubletLoopClosure` shows that the ε closure of the doublet loop has value `-[2]`, the pivotal
(ev) closure `+[2]`, and that an ε pairing `V ⊗ V → R` is not invariant under a hypercharge
scalar `u` with `u * u ≠ 1` (`eps_closure_hypercharge`). So if the vev loop is the Higgs field, an
ε closure contradicts `y_H ≠ 0`.

This file moves the sign out of the pairing and into the pivotal structure. Pivotal structures on
`Rep(G)` form a torsor under `Aut_⊗(id) ≅ Z(G)` (Bartlett, *Fusion categories via string diagrams*,
arXiv:1502.02882, §5.2, citing Müger). The centre of the weak doublet group contains `-1`, which
acts on `V` by `ζ = -id`. The ev closure taken with the pivotal element `K ζ` instead of `K`:

* `twisted_loop_eq_eps`: has value `-[2]`, equal to the ε loop;
* `twisted_ev_hypercharge`: is invariant under any scalar `u` on `V` (with `ui` on `V^∨`), because
  it is still an ev closure and `ζ` commutes with scalars;
* `zeta_sq`, `zetaVV_eq_id`: `ζ` has order two and acts on `V ⊗ V` trivially, so it is a grading
  character (the parity `(-1)^{2j}`) and the twisted dimension is multiplicative:
  `twisted_dim_VV` gives `(-[2])^2 = [2]^2` on `V ⊗ V`;
* `twisted_trace_V`, `twisted_trace_VV`: the twist multiplies the trace of any operator on `V` by
  `-1` and on `V ⊗ V` by `+1`. So it is global: every closure of an odd number of `V` strands
  flips sign, including the N13 Markov trace on `V` (the Kauffman `δ = -A² - A⁻²` convention against
  the Jones `+[2]` one).

What this does and does not settle. It removes the hypercharge tension: `σ = -1` no longer needs
an ε pairing on a hypercharged loop. It does not derive `σ = -1`: choosing the twisted pivotal
structure is a premise, as choosing the ε closure was. Its cost is now explicit: the same choice
flips every odd-strand trace in the corpus.

Over a commutative ring, inverses as explicit witnesses, no `sorry`, no empirical input.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VevPivotalTwist

open QOU.StandardModel.VevDoubletLoopClosure

variable {R : Type*} [CommRing R]

/-- The central element `-1` of the doublet group, acting on `V`. -/
def zeta : V R → V R := fun v => -v

/-- The twisted pivotal element `K ζ`. -/
def Ktw (q qi : R) : V R → V R := Kpiv q qi ∘ zeta

/-- Trace of an operator on `V` in the standard basis. -/
def trV (f : V R → V R) : R := ∑ i, entry f i i

/-- `ζ` has order two. -/
theorem zeta_sq : (zeta ∘ zeta : V R → V R) = id := by
  funext v; simp [zeta]

/-- `ζ` commutes with every scalar, in particular with hypercharge. -/
theorem zeta_smul (u : R) (v : V R) : zeta (u • v) = u • zeta v := by
  funext i; simp [zeta]

/-- **The twisted closure of `V` is the ε loop:** `trV (K ζ) = -[2] = loopEps`. -/
theorem twisted_loop_eq_eps (q qi : R) : trV (Ktw q qi) = loopEps q qi := by
  rw [eps_loop]
  simp [trV, entry, Ktw, Kpiv, zeta, Fin.sum_univ_two, Pi.single_apply]
  ring

/-- The twist multiplies the trace of any operator on `V` by `-1`. -/
theorem twisted_trace_V (f : V R → V R) (hf : ∀ v, f (-v) = -f v) :
    trV (f ∘ zeta) = -trV f := by
  simp only [trV, entry, Function.comp, zeta]
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  have : (-(Pi.single i (1 : R)) : V R) = -Pi.single i 1 := rfl
  rw [hf]; rfl

/-- The ev closure of an operator `f` on `V`, taken with a pivotal element `P`, conjugated by a
hypercharge scalar `u` on `V` and its inverse `ui` on `V^∨`. -/
def evClosure (P f : V R → V R) (u ui : R) : R :=
  trV (fun v => u • P (f (ui • v)))

/-- **The twisted ev closure is hypercharge invariant.** For any pivotal element commuting with
scalars, conjugating by `u` and `ui = u⁻¹` leaves the closure unchanged. Applies to `K ζ`. -/
theorem twisted_ev_hypercharge (q qi u ui : R) (hu : u * ui = 1)
    (f : V R → V R) (hf : ∀ (c : R) v, f (c • v) = c • f v) :
    evClosure (Ktw q qi) f u ui = trV (Ktw q qi ∘ f) := by
  simp only [evClosure, trV, entry, Function.comp, hf]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hK : ∀ (c : R) v, Ktw q qi (c • v) = c • Ktw q qi v := by
    intro c v; funext j; fin_cases j <;> simp [Ktw, Kpiv, zeta] <;> ring
  rw [hK]
  simp only [Pi.smul_apply, smul_eq_mul]
  linear_combination (Ktw q qi (f (Pi.single i 1)) i) * hu

/-- `ζ ⊗ ζ` on `V ⊗ V`. -/
def zetaVV : VV R → VV R := fun w ab => (-1 : R) * (-1) * w ab

/-- **`ζ` acts trivially on `V ⊗ V`**, so the twist is a grading character. -/
theorem zetaVV_eq_id : (zetaVV : VV R → VV R) = id := by
  funext w ab; simp [zetaVV]

/-- Trace of an operator on `V ⊗ V` in the basis `11, 12, 21, 22`. -/
def trVV (g : VV R → VV R) : R := ∑ a, ∑ b, g (Pi.single (a, b) 1) (a, b)

/-- The twist leaves the trace of any operator on `V ⊗ V` unchanged. -/
theorem twisted_trace_VV (g : VV R → VV R) : trVV (g ∘ zetaVV) = trVV g := by
  rw [zetaVV_eq_id]; rfl

/-- `K ⊗ K` on `V ⊗ V`. -/
def KK (q qi : R) : VV R → VV R := fun w ab =>
  (if ab.1 = 0 then q else qi) * (if ab.2 = 0 then q else qi) * w ab

/-- **The twisted dimension is multiplicative:** the twisted closure of `V ⊗ V` is
`[2]^2 = (-[2])^2`. -/
theorem twisted_dim_VV (q qi : R) :
    trVV (KK q qi ∘ zetaVV) = (-(q + qi)) ^ 2 := by
  rw [twisted_trace_VV]
  simp [trVV, KK, Fin.sum_univ_two]
  ring

end QOU.StandardModel.VevPivotalTwist
