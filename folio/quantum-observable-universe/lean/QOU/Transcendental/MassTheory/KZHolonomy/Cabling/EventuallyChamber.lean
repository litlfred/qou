import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsUnitPsiAt

/-!
# Small clusters are ordered

`N` points in clusters, point `x` at `b x + ε ζ x` (`cfg`). For small `ε > 0` the configuration lies in the
ordered chamber.

Archimedean step: T3 `eventually_chamber`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {N n : ℕ}

/-- The configuration of clusters of size `ε`. -/
def cfg (b : Fin N → Fin n) (ζ : Fin N → ℝ) (ε : ℂ) : Fin N → ℂ := fun x => (b x : ℕ) + ε * ζ x

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}

/-- **Small clusters lie in the ordered chamber.** -/
theorem eventually_chamber (hb : IsClustering b ζ) :
    Filter.Eventually (fun e : ℝ => Chamber (cfg b ζ e)) (𝓝[>] 0) := by
  have : ∀ x y : Fin N, x < y → ∀ᶠ e : ℝ in 𝓝[>] 0, (cfg b ζ e x).re < (cfg b ζ e y).re := by
    intro x y hxy
    have hre : ∀ (e : ℝ) x, (cfg b ζ e x).re = (b x : ℕ) + e * ζ x := fun e x => by
      simp [cfg]
    simp only [hre]
    rcases eq_or_lt_of_le (hb.mono hxy.le) with h | h
    · filter_upwards [self_mem_nhdsWithin] with e he
      rw [h]
      have := mul_lt_mul_of_pos_left (hb.lt x y h hxy) (show (0 : ℝ) < e from he)
      linarith
    · have hc : Continuous fun e : ℝ => ((b y : ℕ) : ℝ) + e * ζ y - ((b x : ℕ) + e * ζ x) := by
        fun_prop
      have h0 : (0 : ℝ) < ((b y : ℕ) : ℝ) + 0 * ζ y - ((b x : ℕ) + 0 * ζ x) := by
        have : ((b x : ℕ) : ℝ) < (b y : ℕ) := by exact_mod_cast h
        linarith
      filter_upwards [nhdsWithin_le_nhds (hc.continuousAt.eventually (lt_mem_nhds h0))] with e he
      linarith
  have h2 : ∀ᶠ e : ℝ in 𝓝[>] 0, ∀ x y : Fin N, x < y →
      (cfg b ζ e x).re < (cfg b ζ e y).re :=
    eventually_all.2 fun x => eventually_all.2 fun y => by
      by_cases h : x < y
      · simpa [h] using this x y h
      · simp [h]
  exact h2.mono fun e he x y hxy => he x y hxy

end KZHolonomy.Cabling
