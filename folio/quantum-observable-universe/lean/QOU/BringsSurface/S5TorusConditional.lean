import QOU.BringsSurface.S5HypermapGenus

/-!
# The torus case `hTorus`, as a named classical input

`s5_voltage_least_genus_four` proves `4 ≤ g` for a combinatorial `S₅`-surface given as a voltage
hypermap, modulo one hypothesis `hTorus`: there is no connected unbranched `S₅`-cover of genus 1
of a hypermap of genus 1.

The missing step is classical: an unbranched regular cover of a torus has its holonomy group a
quotient of `π₁(T²) ≅ ℤ²`, so the holonomy is abelian. In Lean the fundamental group of a
genus-1 hypermap has not been computed, so this file states that step as the content-bearing
class `TorusHolonomyAbelian`, which has no instance here. Everything downstream of it is proved.

-- Ref: [hatcher2002] A. Hatcher, *Algebraic Topology*, Cambridge (2002), Prop. 1.12
-- (π₁(T²) ≅ ℤ²) and Prop. 1.39 (deck group of a normal cover is a quotient of π₁).
-/

namespace QOU.BringsSurface.S5TorusConditional

open Equiv QOU.RiemannSurface.VoltageMonodromy QOU.RiemannSurface.VoltageLift
open QOU.MathlibExt.HypermapEuler (numCycles numComp)
open QOU.BringsSurface.S5EuclideanSignatures QOU.BringsSurface.S5HypermapGenus

universe u

local notation "S5" => Perm (Fin 5)

/-- **Classical input (not proved here).** A voltage hypermap whose base is connected of genus 1
and whose every cell is unbranched has abelian holonomy: the holonomy group is a quotient of
`π₁(T²) ≅ ℤ²`. Stated for voltages in any finite group and darts in `Type u`. -/
class TorusHolonomyAbelian : Prop where
  comm : ∀ {G : Type} {E : Type u} [Group G] [Fintype G] [Fintype E] [DecidableEq E]
    (s : Sys G E) (e₀ : E), numComp s.σ s.τ = 1 →
    numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) = Nat.card E →
    s.branches.sum = 0 →
    ∀ a ∈ hol s.H s.H_le e₀, ∀ b ∈ hol s.H s.H_le e₀, a * b = b * a

theorem s5_not_comm : ∃ a b : S5, a * b ≠ b * a :=
  ⟨swap 0 1, swap 1 2, by decide⟩

variable {E : Type u} [Fintype E] [DecidableEq E]

/-- **`hTorus` from the classical input.** -/
theorem hTorus_of_class [TorusHolonomyAbelian.{u}] (s : Sys S5 E) (e₀ : E) (g h : ℕ)
    (hconn : numComp s.σ s.τ = 1) (hliftc : numComp (s.lift .P) (s.lift .T) = 1)
    (hg : numCycles (s.lift .P) + numCycles (s.lift .T) + numCycles (s.lift .P * s.lift .T) +
      2 * g = Nat.card (Lift S5 E) + 2)
    (hh : numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) + 2 * h = Nat.card E + 2) :
    g = 1 → h = 1 → False := by
  rintro rfl rfl
  have hrh := s.rh 1 1 hg hh
  rw [card_s5] at hrh
  have hsum : s.branches.sum = 0 := by omega
  have htop := s.hol_eq_top e₀ hliftc
  obtain ⟨a, b, hab⟩ := s5_not_comm
  exact hab (TorusHolonomyAbelian.comm s e₀ hconn (by omega) hsum a (by rw [htop]; trivial)
    b (by rw [htop]; trivial))

/-- **Least genus of a combinatorial `S₅`-surface, conditional on the torus input.** -/
theorem s5_voltage_least_genus_four_of_class [TorusHolonomyAbelian.{u}] (s : Sys S5 E) (e₀ : E)
    (g h : ℕ) (hconn : numComp s.σ s.τ = 1) (hliftc : numComp (s.lift .P) (s.lift .T) = 1)
    (hg : numCycles (s.lift .P) + numCycles (s.lift .T) + numCycles (s.lift .P * s.lift .T) +
      2 * g = Nat.card (Lift S5 E) + 2)
    (hh : numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) + 2 * h = Nat.card E + 2) :
    4 ≤ g :=
  s5_voltage_least_genus_four s e₀ g h hconn hliftc hg hh
    (hTorus_of_class s e₀ g h hconn hliftc hg hh)

end QOU.BringsSurface.S5TorusConditional
