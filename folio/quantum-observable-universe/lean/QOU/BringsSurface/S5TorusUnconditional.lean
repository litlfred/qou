import MathlibExt.VoltageTorus
import QOU.BringsSurface.S5TorusConditional

/-!
# The torus input, proved: least genus 4 for a combinatorial `S₅`-surface

Thread "Close the Bring surface gaps", bean `qou-gu23` (owner card 2026-12-04 00:57Z,
"A. Prove it in Lean").

`QOU.BringsSurface.S5TorusConditional` stated the classical step "an unbranched cover of a torus
has abelian holonomy" as the class `TorusHolonomyAbelian`, with no instance. This file gives the
instance, from the combinatorial theorem
`QOU.RiemannSurface.VoltageMonodromy.Sys.isComm_hol_of_genusLe_one` (peel induction on the base
hypermap, no fundamental group needed), and so makes the least-genus bound unconditional:

**Theorem** (`s5_voltage_least_genus_four_unconditional`). A voltage hypermap with voltages in
`S₅`, with connected base of any genus `h` and connected derived (lifted) hypermap of genus `g`,
has `4 ≤ g`.

No `sorry`, no axiom, no `native_decide`.
-/

namespace QOU.BringsSurface.S5TorusUnconditional

open Equiv QOU.RiemannSurface.VoltageMonodromy QOU.RiemannSurface.VoltageLift
open QOU.MathlibExt.HypermapEuler (numCycles numComp)
open QOU.BringsSurface.S5TorusConditional

universe u

local notation "S5" => Perm (Fin 5)

/-- **The torus input holds.** -/
instance torusHolonomyAbelian : TorusHolonomyAbelian.{u} where
  comm := by
    intro G E _ _ _ _ s e₀ hconn heq hsum
    exact Sys.isComm_hol_of_genusLe_one _ s le_rfl (Sys.unbr_of_branches s hsum)
      ⟨1, le_rfl, by omega⟩ e₀

variable {E : Type u} [Fintype E] [DecidableEq E]

/-- **Least genus of a combinatorial `S₅`-surface**, unconditional. -/
theorem s5_voltage_least_genus_four_unconditional (s : Sys S5 E) (e₀ : E) (g h : ℕ)
    (hconn : numComp s.σ s.τ = 1) (hliftc : numComp (s.lift .P) (s.lift .T) = 1)
    (hg : numCycles (s.lift .P) + numCycles (s.lift .T) + numCycles (s.lift .P * s.lift .T) +
      2 * g = Nat.card (Lift S5 E) + 2)
    (hh : numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) + 2 * h = Nat.card E + 2) :
    4 ≤ g :=
  s5_voltage_least_genus_four_of_class s e₀ g h hconn hliftc hg hh

end QOU.BringsSurface.S5TorusUnconditional
