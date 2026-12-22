import QOU.FluidDynamics.DiscreteQuantumPressure

/-!
# Twisted (magnetic) discrete quantum pressure

Ref: [leitner2026] `prop:discrete-quantum-pressure` (the untwisted case),
`def:categorical-module-connection` (the twist lives on a module), `prop:module-connection-twist`.

The discrete quantum pressure of `QOU.FluidDynamics.DiscreteQuantumPressure` uses the graph
Laplacian `(Δa)_A = Σ_B κ_AB (a_B − a_A)`. A twist puts a unit `U_AB` on every edge (the
Peierls phase of a lattice gauge field; ring-first, `U` is any family of elements of a commutative
ring `K`), and the Laplacian becomes

  `(Δ_U a)_A = Σ_B κ_AB (U_AB a_B − a_A)`,   `Q^U_A(a) = −(Δ_U a)_A / a_A`.

The twist acts on the whole amplitude `a` (a section of the module), never on a factor of it.

Proved (sorry-free, over any commutative ring, `IsUnit` for nonvanishing):

* `tlap_one`, `tqp_one` — with `U = 1` the twisted Laplacian and pressure are the untwisted ones.
* `tlap_gauge`, `tqp_gauge` — **gauge covariance**: for units `g_A`, replacing
  `a ↦ g·a` and `U_AB ↦ g_A U_AB g_B⁻¹` multiplies `Δ_U a` by `g_A` and leaves `Q^U` unchanged.
* `tqp_pure_gauge` — if the twist is pure gauge, `U_AB = g_A⁻¹ g_B`, then
  `Q^U(a) = Q(g·a)`: a flat twist with trivial holonomy only relabels the amplitude.
* `hol3_gauge` — the holonomy `U_AB U_BC U_CA` around a triangle is gauge invariant, so a twist
  that matters is one with a holonomy different from `1`.
* `tqp_eq_of_stationary` — Bohm's balance holds for the twisted Laplacian:
  `−Δ_U a + V a = E a` at `A` gives `Q^U_A = E − V_A`.
* `twisted_quantum_pressure` — the above bundled as `prop:twisted-discrete-quantum-pressure`.

Not claimed: no physical field strength, no value of a charge, and no positivity statement (the
Dirichlet identity of the untwisted case needs an involution on `K`, not assumed here).
-/

namespace QOU.FluidDynamics.TwistedQuantumPressure

open Finset QOU.FluidDynamics.DiscreteQuantumPressure

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V]

/-- Twisted graph Laplacian `(Δ_U a)_A = Σ_B κ_AB (U_AB a_B − a_A)`. -/
def tlap (κ U : V → V → K) (a : V → K) (A : V) : K := ∑ B, κ A B * (U A B * a B - a A)

/-- Twisted discrete quantum pressure `Q^U_A = −(Δ_U a)_A / a_A`. -/
noncomputable def tqp (κ U : V → V → K) (a : V → K) (A : V) : K :=
  -(tlap κ U a A) * Ring.inverse (a A)

/-- With the trivial twist the Laplacian is the untwisted one. -/
theorem tlap_one (κ : V → V → K) (a : V → K) (A : V) :
    tlap κ (fun _ _ => 1) a A = lap κ a A := by
  simp [tlap, lap]

/-- With the trivial twist the pressure is the untwisted one. -/
theorem tqp_one (κ : V → V → K) (a : V → K) (A : V) :
    tqp κ (fun _ _ => 1) a A = qp κ a A := by
  simp [tqp, qp, tlap_one]

/-- The gauge transform of a twist by units `g`: `U_AB ↦ g_A U_AB g_B⁻¹`. -/
def gaugeU (g : V → Kˣ) (U : V → V → K) (A B : V) : K := (g A : K) * U A B * ((g B)⁻¹ : Kˣ)

/-- **Gauge covariance of the twisted Laplacian.** -/
theorem tlap_gauge (κ U : V → V → K) (a : V → K) (g : V → Kˣ) (A : V) :
    tlap κ (gaugeU g U) (fun B => (g B : K) * a B) A = (g A : K) * tlap κ U a A := by
  unfold tlap gaugeU
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun B _ => ?_
  have h : ((g B)⁻¹ : Kˣ) * (g B : K) = 1 := Units.inv_mul _
  linear_combination (κ A B * (g A : K) * U A B * a B) * h

/-- **Gauge invariance of the twisted pressure.** -/
theorem tqp_gauge (κ U : V → V → K) (a : V → K) (g : V → Kˣ) (A : V) :
    tqp κ (gaugeU g U) (fun B => (g B : K) * a B) A = tqp κ U a A := by
  unfold tqp
  rw [tlap_gauge, Ring.mul_inverse_rev]
  have h1 : (g A : K) * Ring.inverse (g A : K) = 1 :=
    Ring.mul_inverse_cancel _ (g A).isUnit
  linear_combination (-(tlap κ U a A) * Ring.inverse (a A)) * h1

/-- **A pure-gauge twist only relabels the amplitude**: if `U_AB = g_A⁻¹ g_B` then
`Q^U(a) = Q(g·a)`. -/
theorem tqp_pure_gauge (κ : V → V → K) (a : V → K) (g : V → Kˣ) (A : V) :
    tqp κ (fun A B => ((g A)⁻¹ : Kˣ) * (g B : K)) a A = qp κ (fun B => (g B : K) * a B) A := by
  have hU : gaugeU g (fun A B => ((g A)⁻¹ : Kˣ) * (g B : K)) = fun _ _ => 1 := by
    funext A B
    simp only [gaugeU]
    have h1 : (g A : K) * ((g A)⁻¹ : Kˣ) = 1 := Units.mul_inv _
    have h2 : (g B : K) * ((g B)⁻¹ : Kˣ) = 1 := Units.mul_inv _
    linear_combination (g B : K) * ((g B)⁻¹ : Kˣ) * h1 + h2
  rw [← tqp_one, ← hU, tqp_gauge]

/-- The holonomy of a twist around a triangle. -/
def hol3 (U : V → V → K) (A B C : V) : K := U A B * U B C * U C A

/-- **The triangle holonomy is gauge invariant.** -/
theorem hol3_gauge (U : V → V → K) (g : V → Kˣ) (A B C : V) :
    hol3 (gaugeU g U) A B C = hol3 U A B C := by
  unfold hol3 gaugeU
  have e : (g A : K) * U A B * ((g B)⁻¹ : Kˣ) * ((g B : K) * U B C * ((g C)⁻¹ : Kˣ)) *
      ((g C : K) * U C A * ((g A)⁻¹ : Kˣ))
      = U A B * U B C * U C A * ((g A : K) * ((g A)⁻¹ : Kˣ)) * (((g B)⁻¹ : Kˣ) * (g B : K)) *
        (((g C)⁻¹ : Kˣ) * (g C : K)) := by ring
  rw [e, Units.mul_inv, Units.inv_mul, Units.inv_mul]
  ring

/-- **Bohm's balance for the twisted Laplacian.** -/
theorem tqp_eq_of_stationary (κ U : V → V → K) (a : V → K) (Vp : V → K) (E : K) (A : V)
    (hA : IsUnit (a A)) (h : -tlap κ U a A + Vp A * a A = E * a A) :
    tqp κ U a A = E - Vp A := by
  unfold tqp
  have h1 : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  have h' : -tlap κ U a A = (E - Vp A) * a A := by linear_combination h
  rw [h']
  linear_combination (E - Vp A) * h1

/-- **`prop:twisted-discrete-quantum-pressure`**, bundled: every claim of items (a)–(e) in order,
the Laplacian and pressure halves of (a) and (b) each as its own conjunct. -/
theorem twisted_quantum_pressure (κ : V → V → K) :
    (∀ a A, tlap κ (fun _ _ => 1) a A = lap κ a A) ∧
    (∀ a A, tqp κ (fun _ _ => 1) a A = qp κ a A) ∧
    (∀ U a (g : V → Kˣ) A,
      tlap κ (gaugeU g U) (fun B => (g B : K) * a B) A = (g A : K) * tlap κ U a A) ∧
    (∀ U a (g : V → Kˣ) A, tqp κ (gaugeU g U) (fun B => (g B : K) * a B) A = tqp κ U a A) ∧
    (∀ a (g : V → Kˣ) A,
      tqp κ (fun A B => ((g A)⁻¹ : Kˣ) * (g B : K)) a A = qp κ (fun B => (g B : K) * a B) A) ∧
    (∀ U (g : V → Kˣ) A B C, hol3 (gaugeU g U) A B C = hol3 U A B C) ∧
    (∀ U a (Vp : V → K) (E : K) A, IsUnit (a A) → -tlap κ U a A + Vp A * a A = E * a A →
      tqp κ U a A = E - Vp A) :=
  ⟨fun a A => tlap_one κ a A, fun a A => tqp_one κ a A,
   fun U a g A => tlap_gauge κ U a g A, fun U a g A => tqp_gauge κ U a g A,
   fun a g A => tqp_pure_gauge κ a g A, fun U g A B C => hol3_gauge U g A B C,
   fun U a Vp E A hA h => tqp_eq_of_stationary κ U a Vp E A hA h⟩

end QOU.FluidDynamics.TwistedQuantumPressure
