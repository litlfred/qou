/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealGluingCycles

/-!
# QOU.Core.CuspWalk — walking round one cusp of an ideal gluing

A *corner* is a pair `(i, m)`: vertex `m` of tetrahedron `i`. Crossing a face `k ≠ m` of
tetrahedron `i` keeps the vertex `m`. The walk enters the partner tetrahedron at the corner
`((partner i k).1, perm i k m)` and multiplies the holonomy on the right by `(pair i k)⁻¹`,
as in `QOU.Core.IdealGluingCycles.Reach`. `CuspReach c₀ c h` says that such a walk goes from
the corner `c₀` to the corner `c` with holonomy `h`. The developed copy of the corner `c` is
then `h • T_{c.1}`, and its vertex `c.2` sits at the cusp of `c₀`.

For a well-formed gluing whose pairings satisfy `pair (partner i k) = (pair i k)⁻¹`:

* walks compose: `CuspReach c₀ c₁ g → CuspReach c₁ c h → CuspReach c₀ c (g h)`;
* walks reverse: `CuspReach c₀ c h → CuspReach c c₀ h⁻¹`;
* the holonomies of closed walks at `c₀` form a subgroup `cuspGroup`, which acts on the
  walks from `c₀` by left multiplication;
* two walks from `c₀` to the same corner differ by a closed walk: `h' h⁻¹ ∈ cuspGroup`.

These are the symmetries of the developed cusp link: by P3a
(`QOU.Archimedean.IdealPoincareCuspStep.cuspHolonomy_parabolic_of_conditions`) every closed
holonomy is parabolic, so it translates the link plane. The statements are over any group
`H`.

-- Ref: [thurston1978] Ch. 4 (the link of a cusp; its holonomy); [ratcliffe] §10.2
-/

namespace QOU.Core.CuspWalk

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {H : Type*} [Group H] (G : Gluing n)

/-- **Walking round a cusp**: from the corner `c₀` to the corner `c` with holonomy `h`, by
crossing faces that do not contain the cusp vertex's opposite face. -/
inductive CuspReach (pair : Fin n → Fin 4 → H) (c₀ : Fin n × Fin 4) : Fin n × Fin 4 → H → Prop
  | base : CuspReach pair c₀ c₀ 1
  | step {c : Fin n × Fin 4} {h : H} (k : Fin 4) (hk : k ≠ c.2) :
      CuspReach pair c₀ c h →
        CuspReach pair c₀ ((G.partner c.1 k).1, G.perm c.1 k c.2) (h * (pair c.1 k)⁻¹)

variable {G} {pair : Fin n → Fin 4 → H}

/-- Walks compose. -/
theorem CuspReach.trans {c₀ c₁ c : Fin n × Fin 4} {g h : H} (h₁ : CuspReach G pair c₀ c₁ g)
    (h₂ : CuspReach G pair c₁ c h) : CuspReach G pair c₀ c (g * h) := by
  induction h₂ with
  | base => simpa using h₁
  | step k hk _ ih => simpa [mul_assoc] using CuspReach.step k hk ih

/-- One step taken back: crossing the partner face returns to the corner `c`. -/
theorem CuspReach.step_back (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (c : Fin n × Fin 4) (k : Fin 4) (hk : k ≠ c.2) :
    CuspReach G pair ((G.partner c.1 k).1, G.perm c.1 k c.2) c (pair c.1 k) := by
  obtain ⟨-, hpart, hpk, hinv, -⟩ := hwf
  have hk' : (G.partner c.1 k).2 ≠ G.perm c.1 k c.2 := by
    intro h
    apply hk
    calc k = G.perm (G.partner c.1 k).1 (G.partner c.1 k).2 (G.perm c.1 k k) := (hinv c.1 k k).symm
      _ = G.perm (G.partner c.1 k).1 (G.partner c.1 k).2 (G.perm c.1 k c.2) :=
          congrArg (G.perm _ _) ((hpk c.1 k).trans h)
      _ = c.2 := hinv c.1 k c.2
  have := CuspReach.step (G := G) (pair := pair) (c₀ := ((G.partner c.1 k).1, G.perm c.1 k c.2))
    _ hk' CuspReach.base
  simp only at this
  rw [hpart, hinv, hpp, inv_inv, one_mul] at this
  exact this

/-- Walks reverse. -/
theorem CuspReach.symm (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {c₀ c : Fin n × Fin 4} {h : H} (hr : CuspReach G pair c₀ c h) :
    CuspReach G pair c c₀ h⁻¹ := by
  induction hr with
  | base => simpa using (CuspReach.base : CuspReach G pair c₀ c₀ 1)
  | step k hk _ ih =>
    simpa [mul_inv_rev] using (CuspReach.step_back hwf hpp _ k hk).trans ih

/-- **The cusp group**: the holonomies of the closed walks at `c₀`. -/
def cuspGroup (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (c₀ : Fin n × Fin 4) : Subgroup H where
  carrier := {g | CuspReach G pair c₀ c₀ g}
  one_mem' := CuspReach.base
  mul_mem' := fun ha hb => ha.trans hb
  inv_mem' := fun ha => ha.symm hwf hpp

/-- Closed holonomies act on the walks from `c₀` by left multiplication. -/
theorem CuspReach.mul_left {c₀ c : Fin n × Fin 4} {g h : H} (hg : CuspReach G pair c₀ c₀ g)
    (hr : CuspReach G pair c₀ c h) : CuspReach G pair c₀ c (g * h) :=
  hg.trans hr

/-- Two walks from `c₀` to the same corner differ by a closed walk. -/
theorem CuspReach.closed_of_two (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {c₀ c : Fin n × Fin 4} {h h' : H} (hr : CuspReach G pair c₀ c h)
    (hr' : CuspReach G pair c₀ c h') : CuspReach G pair c₀ c₀ (h' * h⁻¹) :=
  hr'.trans (hr.symm hwf hpp)

end QOU.Core.CuspWalk
