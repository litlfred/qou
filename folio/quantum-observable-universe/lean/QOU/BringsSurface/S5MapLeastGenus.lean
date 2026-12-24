import MathlibExt.VoltageRecover
import QOU.BringsSurface.S5TorusUnconditional

/-!
# Least genus 4 for every free `S₅`-hypermap, with any number of dart orbits

Thread "Close the Bring surface gaps", bean `qou-gu23`: the several-orbit case.

`S5RegularMapTorus` handles a regular map (one dart orbit). Here `S₅` acts **freely** on a finite
set `D` of darts, commuting with a hypermap `(σ, τ)` on `D`; the number of `S₅`-orbits is
arbitrary.

**Theorem** (`s5_free_hypermap_least_genus_four`). If such a hypermap is connected, its genus
`g` satisfies `4 ≤ g`.

Proof: the voltage converse (`VoltageGraph.Recover.toLiftEquiv`) identifies `(D, σ, τ)` with the voltage
lift of the quotient hypermap on `D/S₅`; cycle counts, component counts and the number of darts
are carried across the identification; then `s5_voltage_least_genus_four_unconditional` applies.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.S5MapLeastGenus

open Equiv MulAction VoltageGraph VoltageLift
  CombinatorialMapQuotient VoltageGraph.Recover
open Hypermap (numCycles numComp compRel compRel_of_stab compRel_of_mem stab
  euler)

/-! ## 1. Transport along an equivalence -/

section Transport

variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

set_option linter.unusedSectionVars false

theorem permCongr_zpow_apply (e : α ≃ β) (p : Perm α) (k : ℤ) (x : α) :
    ((e.permCongr p) ^ k) (e x) = e ((p ^ k) x) := by
  induction k using Int.induction_on generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [zpow_add_one, zpow_add_one, Perm.mul_apply, Perm.mul_apply,
      Equiv.permCongr_apply, Equiv.symm_apply_apply]
    exact ih (p x)
  | pred n ih =>
    rw [zpow_sub_one, zpow_sub_one, Perm.mul_apply, Perm.mul_apply, Perm.inv_def, Perm.inv_def]
    have hsym : (e.permCongr p).symm (e x) = e (p.symm x) := by
      apply (e.permCongr p).injective
      simp [Equiv.permCongr_apply]
    rw [hsym]
    exact ih (p.symm x)

theorem sameCycle_permCongr (e : α ≃ β) (p : Perm α) (x y : α) :
    (e.permCongr p).SameCycle (e x) (e y) ↔ p.SameCycle x y := by
  constructor
  · rintro ⟨k, hk⟩
    rw [permCongr_zpow_apply] at hk
    exact ⟨k, e.injective hk⟩
  · rintro ⟨k, hk⟩
    exact ⟨k, by rw [permCongr_zpow_apply, hk]⟩

theorem numCycles_permCongr (e : α ≃ β) (p : Perm α) :
    numCycles (e.permCongr p) = numCycles p :=
  (Nat.card_congr (Quotient.congr e (fun x y => (sameCycle_permCongr e p x y).symm))).symm

theorem permCongr_mul (e : α ≃ β) (p q : Perm α) :
    e.permCongr (p * q) = e.permCongr p * e.permCongr q := by
  ext x; simp [Equiv.permCongr_apply, Perm.mul_apply]

theorem compRel_permCongr_of (e : α ≃ β) {p q : Perm α} {x y : α} (h : compRel p q x y) :
    compRel (e.permCongr p) (e.permCongr q) (e x) (e y) := by
  let k : α → Quotient (compRel (e.permCongr p) (e.permCongr q)) := fun u => Quotient.mk _ (e u)
  have hk : ∀ r : Perm α, e.permCongr r ∈
      Subgroup.closure ({e.permCongr p, e.permCongr q} : Set (Perm β)) → r ∈ stab k := by
    intro r hr u
    have := compRel_of_mem hr (e u)
    rw [Equiv.permCongr_apply, Equiv.symm_apply_apply] at this
    exact (Quotient.sound this).symm
  have := compRel_of_stab (hk p (Subgroup.subset_closure (by simp)))
    (hk q (Subgroup.subset_closure (by simp))) h
  exact Quotient.exact this

theorem compRel_permCongr (e : α ≃ β) (p q : Perm α) (x y : α) :
    compRel (e.permCongr p) (e.permCongr q) (e x) (e y) ↔ compRel p q x y := by
  refine ⟨fun h => ?_, compRel_permCongr_of e⟩
  have h2 := compRel_permCongr_of e.symm h
  have hp : ∀ r : Perm α, e.symm.permCongr (e.permCongr r) = r := by
    intro r; ext u; simp [Equiv.permCongr_apply]
  rwa [hp, hp, Equiv.symm_apply_apply, Equiv.symm_apply_apply] at h2

theorem numComp_permCongr (e : α ≃ β) (p q : Perm α) :
    numComp (e.permCongr p) (e.permCongr q) = numComp p q :=
  (Nat.card_congr (Quotient.congr e (fun x y => (compRel_permCongr e p q x y).symm))).symm

end Transport

/-! ## 2. The theorem -/

local notation "S5" => Perm (Fin 5)

universe u

/-- **Least genus of a free `S₅`-hypermap**, any number of dart orbits. -/
theorem s5_free_hypermap_least_genus_four {D : Type u} [Fintype D] [DecidableEq D]
    [MulAction S5 D] (hfree : IsFree S5 D) {σ τ : Perm D} (hσ : Equivariant σ S5)
    (hτ : Equivariant τ S5) (hconn : numComp σ τ = 1) (g : ℕ)
    (hg : numCycles σ + numCycles τ + numCycles (σ * τ) + 2 * g = Nat.card D + 2) :
    4 ≤ g := by
  let E := orbitRel.Quotient S5 D
  letI : DecidableRel (orbitRel S5 D).r := fun a b => decidable_of_iff (∃ g : S5, g • b = a) Iff.rfl
  letI : DecidableEq E := Quotient.decidableEq
  letI : Fintype E := Quotient.fintype (orbitRel S5 D)
  let s : Sys S5 E := ⟨quotPerm hσ, quotPerm hτ, voltage σ, voltage τ⟩
  let e := toLiftEquiv hfree
  have hlift : ∀ (π : Perm D) (hπ : Equivariant π S5),
      liftPerm (quotPerm hπ) (voltage π) = e.permCongr π := by
    intro π hπ
    ext1 x
    rw [Equiv.permCongr_apply, toLiftEquiv_perm hfree hπ, Equiv.apply_symm_apply]
  have hP : s.lift .P = e.permCongr σ := hlift σ hσ
  have hT : s.lift .T = e.permCongr τ := hlift τ hτ
  have hliftc : numComp (s.lift .P) (s.lift .T) = 1 := by
    rw [hP, hT, numComp_permCongr]; exact hconn
  have hg' : numCycles (s.lift .P) + numCycles (s.lift .T) +
      numCycles (s.lift .P * s.lift .T) + 2 * g = Nat.card (Lift S5 E) + 2 := by
    rw [hP, hT, ← permCongr_mul, numCycles_permCongr, numCycles_permCongr, numCycles_permCongr,
      ← Nat.card_congr e]
    exact hg
  -- a base point
  have hne : Nonempty D := by
    by_contra h
    rw [not_nonempty_iff] at h
    have : numComp σ τ = 0 := by
      unfold numComp
      exact Nat.card_of_isEmpty
    omega
  obtain ⟨d⟩ := hne
  let e₀ : E := Quotient.mk'' d
  -- the base is connected
  have hall : ∀ x y : E, s.comp x y := by
    intro x y
    have hc : compRel (s.lift .P) (s.lift .T) (sheet 1 y) (sheet 1 x) := by
      have h1 : ∀ z : Lift S5 E, compRel (s.lift .P) (s.lift .T) z (sheet 1 x) := by
        intro z
        have hz : Nat.card (Quotient (compRel (s.lift .P) (s.lift .T))) = 1 := hliftc
        obtain ⟨c, hcu⟩ := Nat.card_eq_one_iff_exists.mp hz
        exact Quotient.exact ((hcu (Quotient.mk _ z)).trans (hcu (Quotient.mk _ (sheet 1 x))).symm)
      exact h1 _
    rw [compRel, orbitRel_apply, mem_orbit_iff] at hc
    obtain ⟨γ, hγ⟩ := hc
    have hr : Reach s.H (sheet 1 x) (sheet 1 y) := ⟨γ, γ.2, hγ⟩
    exact s.comp_of_reach hr
  have hbase : numComp s.σ s.τ = 1 := by
    unfold numComp
    refine Nat.card_eq_one_iff_exists.mpr ⟨Quotient.mk _ e₀, fun q => ?_⟩
    induction q using Quotient.inductionOn with
    | h x => exact Quotient.sound (hall x e₀)
  obtain ⟨h, hh⟩ := euler s.σ s.τ
  rw [hbase] at hh
  exact QOU.BringsSurface.S5TorusUnconditional.s5_voltage_least_genus_four_unconditional
    s e₀ g h hbase hliftc hg' hh

end QOU.BringsSurface.S5MapLeastGenus
