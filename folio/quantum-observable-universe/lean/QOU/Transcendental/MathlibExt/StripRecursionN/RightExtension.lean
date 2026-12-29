import QOU.Transcendental.MathlibExt.StripRecursionN.GoodWiden

/-!
# Extension to a half plane

One step of the chain in `StripRecursionN/ExistsExtension.lean`.

Archimedean step: T1 right_extension
-/

set_option autoImplicit false

namespace Complex.StripRecursionN

open Set Filter Topology

/-- **Extension to the half plane `Re ζ > l(b)`.** -/
theorem right_extension {n : ℕ} {B : Set ℂ} {β : ℂ → ℂ} {a : ℕ → ℂ → ℂ → ℂ} {l u : ℂ → ℝ} {F : ℂ → ℂ → ℂ} (hn : 0 < n)
    (hB : IsOpen B) (hβ : ∀ b ∈ B, AnalyticAt ℂ β b) (pos : ∀ b ∈ B, 0 < (β b).re)
    (ha : ∀ k ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => a k p.1 p.2) (ζ, b)) (h : Good n B β a l u F) :
    ∃ G : ℂ → ℂ → ℂ, (∀ ζ, ∀ b ∈ B, l b < ζ.re → AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b)) ∧
      ∀ ζ, ∀ b ∈ B, ζ.re < u b → G ζ b = F ζ b := by
  have hg : ∀ m : ℕ, Good n B β a l (fun b => u b + m * (β b).re) (iter n β a u F m) := by
    intro m
    induction m with
    | zero => simpa [iter] using h
    | succ m ih =>
      have := good_widen hn hB hβ pos ha ih
      have e : (fun b => u b + m * (β b).re + (β b).re) = fun b => u b + (m + 1 : ℕ) * (β b).re := by
        funext b; push_cast; ring
      rw [e] at this; exact this
  have stab : ∀ m k : ℕ, ∀ ζ : ℂ, ∀ b ∈ B, ζ.re < u b + m * (β b).re →
      iter n β a u F (m + k) ζ b = iter n β a u F m ζ b := by
    intro m k ζ b hb h1
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [← ih]
      refine if_pos (h1.trans_le ?_)
      have h2 := mul_nonneg (Nat.cast_nonneg (α := ℝ) k) (pos b hb).le
      show u b + m * (β b).re ≤ u b + ((m + k : ℕ) : ℝ) * (β b).re
      push_cast; linarith
  have reach : ∀ ζ : ℂ, ∀ b ∈ B, ∃ m : ℕ, ζ.re < u b + m * (β b).re := by
    intro ζ b hb
    obtain ⟨m, hm⟩ := exists_nat_gt ((ζ.re - u b) / (β b).re)
    exact ⟨m, by have := (div_lt_iff₀ (pos b hb)).1 hm; linarith⟩
  let G : ℂ → ℂ → ℂ := fun ζ b => iter n β a u F (sInf {m : ℕ | ζ.re < u b + m * (β b).re}) ζ b
  have hG : ∀ m : ℕ, ∀ ζ : ℂ, ∀ b ∈ B, ζ.re < u b + m * (β b).re → G ζ b = iter n β a u F m ζ b := by
    intro m ζ b hb h1
    have m1 : ζ.re < u b + (sInf {m : ℕ | ζ.re < u b + m * (β b).re} : ℕ) * (β b).re :=
      Nat.sInf_mem (s := {m : ℕ | ζ.re < u b + m * (β b).re}) ⟨m, h1⟩
    have m2 : sInf {m : ℕ | ζ.re < u b + m * (β b).re} ≤ m := Nat.sInf_le h1
    have := stab _ (m - sInf {m : ℕ | ζ.re < u b + m * (β b).re}) ζ b hb m1
    rw [Nat.add_sub_cancel' m2] at this
    exact this.symm
  refine ⟨G, fun ζ b hb h0 => ?_, fun ζ b hb h1 => hG 0 ζ b hb (by simpa using h1)⟩
  obtain ⟨m, hm⟩ := reach ζ b hb
  refine ((hg m).an ζ b hb h0 hm).congr ?_
  have c1 : ContinuousAt (fun p : ℂ × ℂ => u p.2 + m * (β p.2).re) (ζ, b) :=
    ContinuousAt.comp (g := fun b => u b + m * (β b).re) (f := fun p : ℂ × ℂ => p.2)
      ((hg m).contu b hb) continuousAt_snd
  have c2 : ContinuousAt (fun p : ℂ × ℂ => p.1.re) (ζ, b) := by fun_prop
  filter_upwards [c2.eventually_lt c1 hm, continuousAt_snd.eventually (hB.mem_nhds hb)] with p h1 h2
  exact (hG m _ _ h2 h1).symm

end Complex.StripRecursionN
