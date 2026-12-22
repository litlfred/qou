import QOU.Transcendental.MathlibExt.QGamma.Defs

/-!
# `QGamma`, step 1 of 16: `eq_const_of_periodic`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 eq_const_of_periodic
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

/-- A holomorphic function on `0 < re s`, 1-periodic there and bounded on `1 ≤ re s < 2`, is
constant: it extends periodically to a bounded entire function, and Liouville applies. -/
theorem eq_const_of_periodic {h : ℂ → ℂ} (hd : DifferentiableOn ℂ h {s | 0 < s.re})
    (hp : ∀ s : ℂ, 0 < s.re → h (s + 1) = h s) {M : ℝ}
    (hb : ∀ s : ℂ, 1 ≤ s.re → s.re < 2 → ‖h s‖ ≤ M) {s : ℂ} (hs : 0 < s.re) : h s = h 1 := by
  have hpn : ∀ (n : ℕ) (s : ℂ), 0 < s.re → h (s + n) = h s := by
    intro n s hs
    induction n with
    | zero => simp
    | succ n ih =>
      have : 0 < (s + n).re := by simp; positivity
      rw [Nat.cast_succ, ← add_assoc, hp _ this, ih]
  let H : ℂ → ℂ := fun s => h (s + (⌈-s.re⌉₊ + 1 : ℕ))
  have hH : ∀ (s : ℂ) (m : ℕ), 0 < (s + m).re → H s = h (s + m) := by
    intro s m hm
    have h0 : 0 < (s + (⌈-s.re⌉₊ + 1 : ℕ)).re := by
      have := Nat.le_ceil (-s.re)
      simp; linarith
    have e1 := hpn m _ h0
    have e2 := hpn (⌈-s.re⌉₊ + 1) _ hm
    simp only [H]
    rw [← e1, ← e2]; congr 1; ring
  have hHd : Differentiable ℂ H := by
    intro s
    obtain ⟨m, hm⟩ := exists_nat_gt (-s.re)
    have hm' : 0 < (s + m).re := by simp; linarith
    have hopen : IsOpen {w : ℂ | 0 < w.re} := isOpen_lt continuous_const continuous_re
    have h1 : DifferentiableAt ℂ (fun w => h (w + m)) s :=
      DifferentiableAt.comp s (hd.differentiableAt (hopen.mem_nhds hm'))
        (differentiableAt_id.add_const _)
    refine h1.congr_of_eventuallyEq ?_
    have : ∀ᶠ w : ℂ in 𝓝 s, 0 < (w + m).re :=
      (hopen.preimage (continuous_id.add continuous_const)).mem_nhds hm'
    filter_upwards [this] with w hw using hH w m hw
  have hHp : ∀ s, H (s + 1) = H s := by
    intro s
    obtain ⟨m, hm⟩ := exists_nat_gt (-s.re)
    have hm' : 0 < (s + (m + 1 : ℕ)).re := by simp; linarith
    rw [hH s (m + 1) hm', hH (s + 1) m (by simp at hm' ⊢; linarith)]
    congr 1; push_cast; ring
  have hHb : ∀ s, ‖H s‖ ≤ M := by
    intro s
    have hz : ∀ (k : ℤ), H (s + k) = H s := fun k => by
      simpa using (show Function.Periodic H 1 from hHp).int_mul k s
    have h1 : 1 ≤ (s + ((1 - ⌊s.re⌋ : ℤ) : ℂ)).re := by
      have := Int.floor_le s.re
      simp; linarith
    have h2 : (s + ((1 - ⌊s.re⌋ : ℤ) : ℂ)).re < 2 := by
      have := Int.lt_floor_add_one s.re
      simp; linarith
    rw [← hz (1 - ⌊s.re⌋), hH _ 0 (by simpa using lt_of_lt_of_le one_pos h1)]
    simpa using hb _ h1 h2
  have hbd : Bornology.IsBounded (Set.range H) :=
    isBounded_iff_forall_norm_le.mpr ⟨M, by rintro _ ⟨s, rfl⟩; exact hHb s⟩
  have := hHd.apply_eq_apply_of_bounded hbd s 1
  rw [hH s 0 (by simpa using hs), hH 1 0 (by simp)] at this
  simpa using this

end MathlibExt.QGamma
