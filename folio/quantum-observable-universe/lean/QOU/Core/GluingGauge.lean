import QOU.Core.IdealGluingCycles

/-!
# Change of placement of a gluing

Let `pair` be face pairings of a connected gluing with values in a group. Move the tetrahedron
`i` by `g i`; then the pairing of the face `(i, k)` becomes `g j * pair i k * (g i)⁻¹`, where `j` is the
tetrahedron across the face. If `g i` is the holonomy of a path from `i₀` to `i`, then every
tetrahedron is reached from `i₀` with holonomy `1`, and every new pairing is the holonomy of a loop
at `i₀`.
-/

set_option autoImplicit false

namespace QOU.Core.IdealGluingCycles

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n} {H : Type*} [Group H] {pair : Fin n → Fin 4 → H} {i₀ : Fin n}

/-- The face pairings after the tetrahedra have been moved by `g`. -/
def regauge (G : Gluing n) (pair : Fin n → Fin 4 → H) (g : Fin n → H) (i : Fin n) (k : Fin 4) : H :=
  g (G.partner i k).1 * pair i k * (g i)⁻¹

theorem Reach.moved (g : Fin n → H) {i : Fin n} {h : H} (hr : Reach G pair i₀ i h) :
    Reach G (regauge G pair g) i₀ i (g i₀ * h * (g i)⁻¹) := by
  induction hr with
  | base => simpa using Reach.base (G := G) (pair := regauge G pair g) (i₀ := i₀)
  | @step i h k _ ih =>
    have := ih.step k
    rwa [regauge, mul_inv_rev, inv_inv, mul_inv_rev, mul_assoc (g i₀ * h),
      inv_mul_cancel_left, mul_assoc (g i₀), ← mul_assoc h, ← mul_assoc (g i₀)] at this

/-- A path to `i` can be followed back to `i₀`. -/
theorem Reach.back (hG : G.WellFormed)
    (hp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹) {i : Fin n} {a : H}
    (hr : Reach G pair i₀ i a) : ∀ x, Reach G pair i₀ i x → Reach G pair i₀ i₀ (x * a⁻¹) := by
  induction hr with
  | base => exact fun x hx => by simpa using hx
  | @step i a k _ ih =>
    intro x hx
    have := hx.step (G.partner i k).2
    rw [hG.2.1, hp, inv_inv] at this
    simpa [mul_assoc] using ih _ this

theorem cycleHol_regauge (g : Fin n → H) (φ : Flag n) (N : ℕ) :
    cycleHol G (fun x => regauge G pair g x.1 x.2) φ N =
      g φ.1 * cycleHol G (fun x => pair x.1 x.2) φ N * (g (G.next^[N] φ).1)⁻¹ := by
  induction N with
  | zero => simp [cycleHol_zero]
  | succ N ih =>
    rw [cycleHol_succ, ih, cycleHol_succ, Function.iterate_succ_apply']
    simp only [regauge, exitFace, Gluing.next]
    group

/-- **Every tetrahedron reached with holonomy `1`, every pairing the holonomy of a loop.** -/
theorem exists_gauge (hG : G.WellFormed)
    (hp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hc : ∀ i, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i₀ i) :
    ∃ g : Fin n → H, (∀ i, Reach G (regauge G pair g) i₀ i 1) ∧
      ∀ i k, regauge G pair g i k ∈ Subgroup.closure {h | Reach G (regauge G pair g) i₀ i₀ h} := by
  have hr : ∀ i, ∃ h, Reach G pair i₀ i h ∧ (i = i₀ → h = 1) := fun i => by
    by_cases hi : i = i₀
    · subst hi
      exact ⟨1, .base, fun _ => rfl⟩
    · have : ∃ h, Reach G pair i₀ i h := by
        induction hc i with
        | refl => exact ⟨1, .base⟩
        | @tail b _ _ h ih =>
          obtain ⟨k, rfl⟩ := h
          by_cases e : b = i₀
          · subst e
            exact ⟨_, Reach.base.step k⟩
          · obtain ⟨a, ha⟩ := ih e
            exact ⟨_, ha.step k⟩
      exact this.imp fun h hh => ⟨hh, fun e => absurd e hi⟩
  choose g hg h1 using hr
  have h2 : ∀ i, Reach G (regauge G pair g) i₀ i 1 := fun i => by
    simpa [h1 i₀ rfl] using (hg i).moved g
  have hp' : ∀ i k, regauge G pair g (G.partner i k).1 (G.partner i k).2 =
      (regauge G pair g i k)⁻¹ := fun i k => by
    simp only [regauge, hG.2.1, hp]
    group
  refine ⟨g, h2, fun i k => ?_⟩
  have := (h2 (G.partner i k).1).back hG hp' _ ((h2 i).step k)
  rw [one_mul, inv_one, mul_one] at this
  exact (Subgroup.inv_mem_iff _).1 (Subgroup.subset_closure this)

end QOU.Core.IdealGluingCycles
