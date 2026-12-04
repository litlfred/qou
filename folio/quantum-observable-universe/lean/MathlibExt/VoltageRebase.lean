import MathlibExt.VoltageStep

/-!
# `QOU.RiemannSurface.VoltageMonodromy` — moving an entry along its own cycle

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2e.

An entry `(j, x)` of a good list may be replaced by `(j, X_j^n x)`: the new point is reachable,
lies on the same `j`-cycle and has the same value. This lets the two near cases of the step put
the entries they modify at a chosen sheet over a chosen dart.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.RiemannSurface.VoltageMonodromy

open Equiv QOU.RiemannSurface.VoltageLift QOU.RiemannSurface.CombinatorialMapQuotient
open QOU.MathlibExt.HypermapEuler (compRel compRel_of_mem rs rt rr)

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E] (s : Sys G E)

theorem lift_pow_snd (j : Tag) (n : ℕ) (x : Lift G E) :
    ((s.lift j ^ n) x).2 = (s.base j ^ n) x.2 := by
  rw [lift, liftPerm_pow_apply]

theorem hit_lift_pow (i j : Tag) (e : E) (n : ℕ) (x : Lift G E) :
    s.hit i e (j, (s.lift j ^ n) x) = s.hit i e (j, x) := by
  unfold hit
  congr 1
  apply propext
  simp only [lift_pow_snd]
  constructor
  · rintro ⟨rfl, h⟩; exact ⟨rfl, Perm.sameCycle_pow_left.mp h⟩
  · rintro ⟨rfl, h⟩; exact ⟨rfl, Perm.sameCycle_pow_left.mpr h⟩

theorem val_lift_pow (j : Tag) (n : ℕ) (x : Lift G E) :
    s.val (j, (s.lift j ^ n) x) = s.val (j, x) := by
  cases j
  · exact ymon_pow _ _ n x
  · exact ymon_pow _ _ n x
  · exact congrArg (·⁻¹) (ymon_pow _ _ n x)

/-- **Rebase.** Replacing an entry by a point further along its own lifted cycle keeps a list
good, and keeps every other entry. -/
theorem good_rebase {e₀ : E} {L : List (Tag × Lift G E)} (hL : s.Good e₀ L) {j : Tag}
    {x : Lift G E} (hx : (j, x) ∈ L) (n : ℕ) :
    ∃ L', s.Good e₀ L' ∧ (j, (s.lift j ^ n) x) ∈ L' ∧ ∀ q ∈ L, q ≠ (j, x) → q ∈ L' := by
  classical
  obtain ⟨hreach, hcov, hprod, hhol⟩ := hL
  set f : Tag × Lift G E → Tag × Lift G E := fun q => if q = (j, x) then (j, (s.lift j ^ n) x)
    else q with hf
  have hval : ∀ q, s.val (f q) = s.val q := by
    intro q
    simp only [hf]
    split_ifs with h
    · rw [h, val_lift_pow]
    · rfl
  have hhit : ∀ i e q, s.hit i e (f q) = s.hit i e q := by
    intro i e q
    simp only [hf]
    split_ifs with h
    · rw [h, hit_lift_pow]
    · rfl
  refine ⟨L.map f, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · intro q hq
    obtain ⟨q₀, hq₀, rfl⟩ := List.mem_map.mp hq
    simp only [hf]
    split_ifs with h
    · have := hreach q₀ hq₀
      rw [h] at this
      exact this.trans (Reach.of_mem (s.H.pow_mem (s.lift_mem j) n) x)
    · exact hreach q₀ hq₀
  · intro i e he
    rw [List.countP_map]
    convert hcov i e he using 2
    funext q
    exact hhit i e q
  · rw [List.map_map]
    rw [show s.val ∘ f = s.val from funext hval]
    exact hprod
  · have hset : {g | ∃ q ∈ L.map f, s.val q = g} = {g | ∃ q ∈ L, s.val q = g} := by
      ext g
      simp only [Set.mem_setOf_eq, List.mem_map]
      constructor
      · rintro ⟨q, ⟨q₀, hq₀, rfl⟩, rfl⟩; exact ⟨q₀, hq₀, (hval q₀).symm⟩
      · rintro ⟨q₀, hq₀, rfl⟩; exact ⟨f q₀, ⟨q₀, hq₀, rfl⟩, hval q₀⟩
    rw [hset]
    exact hhol
  · exact List.mem_map.mpr ⟨(j, x), hx, by simp [hf]⟩
  · intro q hq hne
    exact List.mem_map.mpr ⟨q, hq, by simp [hf, hne]⟩

/-- An entry hitting the `j`-cycle of `e` can be moved to a sheet over `e`. -/
theorem good_rebase_to {e₀ : E} {L : List (Tag × Lift G E)} (hL : s.Good e₀ L) {j : Tag}
    {x : Lift G E} (hx : (j, x) ∈ L) {e : E} (he : (s.base j).SameCycle x.2 e) :
    ∃ L' u, s.Good e₀ L' ∧ (j, sheet u e) ∈ L' ∧ s.val (j, sheet u e) = s.val (j, x) ∧
      ∀ q ∈ L, q ≠ (j, x) → q ∈ L' := by
  obtain ⟨n, hn⟩ := he.exists_nat_pow_eq
  obtain ⟨L', hL', hmem, hrest⟩ := s.good_rebase hL hx n
  have hsh : sheet ((s.lift j ^ n) x).1 e = (s.lift j ^ n) x :=
    Prod.ext rfl (by rw [sheet_snd, lift_pow_snd, hn])
  refine ⟨L', ((s.lift j ^ n) x).1, hL', ?_, ?_, hrest⟩
  · rw [hsh]; exact hmem
  · rw [hsh, val_lift_pow]

/-- A good list has an entry on each `j`-cycle of its component. -/
theorem exists_hit {e₀ : E} {L : List (Tag × Lift G E)} (hL : s.Good e₀ L) (j : Tag) {e : E}
    (he : s.comp e₀ e) : ∃ x, (j, x) ∈ L ∧ (s.base j).SameCycle x.2 e := by
  classical
  have h := hL.2.1 j e he
  obtain ⟨q, hq, hh⟩ := List.countP_pos_iff.mp (by rw [h]; exact Nat.one_pos)
  unfold hit at hh
  rw [decide_eq_true_iff] at hh
  obtain ⟨h1, h2⟩ := hh
  refine ⟨q.2, ?_, h2⟩
  rw [← h1]
  exact hq

end Sys

end QOU.RiemannSurface.VoltageMonodromy
