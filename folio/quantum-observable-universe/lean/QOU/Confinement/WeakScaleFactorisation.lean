import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Weak-scale factorisation of the β-decay rate (bean `qou-99qc`)

The rate `𝔇 = G² · M2 · mₑ⁵ · f / (2π³)` with the W-exchange relation
`G = s · g² / (8 · m²)`, `s² = 2` (`s` stands for `√2`). Everything is stated over a
generic field `K`; `π` enters as a nonzero parameter `p`, so nothing here is archimedean.

What this file shows, and what it does not:

* `rate_via_W` — once `G` is expressed through `(g, m)`, the rate depends on the weak
  scale only through the dimensionless ratio `mₑ / m`, to the fourth power.
* `rate_ratio_of_scales` — two weak scales give rates in the ratio `(m' / m)⁴`; the rate
  pins the scale at most up to that fourth root, and only once `g` is fixed.
* `normSq_eq` — the derived charged-current factor `(q² − 1)²` equals `q² h²`,
  `h = q − q⁻¹` (the h-term of the strand-tracked crossing, `ChargedCurrentW.lean`).
* `volume_channel_gives_no_fermi_scale` — the canonical volume channel
  `m = mₑ · V · ρ / ℏ²` evaluated at `V = 0` (every torus knot or link, including the
  corpus's β vertex `T_{3,5}` and its conjectural `W = T(2,4)`) returns `0`, and no `G`
  satisfies the W-exchange relation at that scale unless `s · g² = 0`. So that channel
  supplies no W scale. It does **not** say the W is massless: the corpus reading
  (`rem:pion-mass-hyperbolic-threshold`) is that the mass is not derivable from volume.

No physical value of `g`, `m_W` or `G_F` is derived here.
-/

namespace QOU.QuarkState.WeakScaleFactorisation

section RingForms

variable {R : Type*} [CommRing R]

/-- Ring form of `volumeMass`: `mₑ V ρ (ℏ²)⁻¹` with `Ring.inverse`. -/
noncomputable def volumeMassR (me V ρ ħ : R) : R := me * V * ρ * Ring.inverse (ħ ^ 2)

/-- The volume channel vanishes on a `Vol = 0` carrier, over any commutative ring. -/
theorem volumeMassR_zero (me ρ ħ : R) : volumeMassR me 0 ρ ħ = 0 := by
  unfold volumeMassR; ring

/-- `(q² − 1)² = q² h²`, `h = q − q⁻¹`, over a commutative ring with `q` a unit. -/
theorem normSq_eqR (q : R) (hq : IsUnit q) :
    (q ^ 2 - 1) ^ 2 = q ^ 2 * (q - Ring.inverse q) ^ 2 := by
  linear_combination (2*q^2 - q*Ring.inverse q - 1) * Ring.mul_inverse_cancel q hq

/-- Ring form of `volume_channel_gives_no_fermi_scale`. -/
theorem volume_channel_gives_no_fermi_scaleR (me ρ ħ s g : R) (hsg : s * g ^ 2 ≠ 0) :
    ¬ ∃ G : R, G * (8 * volumeMassR me 0 ρ ħ ^ 2) = s * g ^ 2 := by
  rintro ⟨G, hG⟩
  apply hsg
  rw [← hG, volumeMassR_zero]
  ring

end RingForms

variable {K : Type*} [CommRing K]

theorem n32_isUnit (h2 : IsUnit (2 : K)) : IsUnit (32 : K) := by
  rw [show (32 : K) = 2 ^ 5 by norm_num]; exact h2.pow 5

theorem n64_isUnit (h2 : IsUnit (2 : K)) : IsUnit (64 : K) := by
  rw [show (64 : K) = 2 ^ 6 by norm_num]; exact h2.pow 6

/-- The β-decay rate in terms of the Fermi constant `G`. -/
noncomputable def rate (p G M2 me f : K) : K := G ^ 2 * M2 * me ^ 5 * f * Ring.inverse (2 * p ^ 3)

/-- The tree-level W-exchange Fermi constant `G = s g² / (8 m²)` (`s = √2`). -/
noncomputable def fermiOfW (s g m : K) : K := s * g ^ 2 * Ring.inverse (8 * m ^ 2)

/-- With `s² = 2`, `G² = g⁴ / (32 m⁴)`. -/
theorem fermiOfW_sq (s g m : K) (hs : s ^ 2 = 2) (hm : IsUnit m) (h2 : IsUnit (2 : K)) :
    fermiOfW s g m ^ 2 = g ^ 4 * Ring.inverse (32 * m ^ 4) := by
  unfold fermiOfW
  have h8 : IsUnit (8 : K) := by
    rw [show (8 : K) = 2 ^ 3 by norm_num]; exact h2.pow 3
  have h32 := n32_isUnit h2
  have e8m : IsUnit (8 * m ^ 2) := h8.mul (hm.pow 2)
  have e32m : IsUnit (32 * m ^ 4) := h32.mul (hm.pow 4)
  have hmul : (s * g ^ 2 * Ring.inverse (8 * m ^ 2)) ^ 2 * (32 * m ^ 4) = g ^ 4 := by
    have h1 := Ring.mul_inverse_cancel _ e8m
    linear_combination (g ^ 4 * (Ring.inverse (8 * m ^ 2)) ^ 2 * (32 * m ^ 4)) * hs
      + (g ^ 4 * (8 * m ^ 2 * Ring.inverse (8 * m ^ 2) + 1)) * h1
  have h32c := Ring.mul_inverse_cancel _ e32m
  linear_combination Ring.inverse (32 * m ^ 4) * hmul
    - (s * g ^ 2 * Ring.inverse (8 * m ^ 2)) ^ 2 * h32c

/-- **The rate depends on the weak scale only through `(mₑ / m)⁴`.** -/
theorem rate_via_W (p s g m M2 me f : K) (hs : s ^ 2 = 2) (hm : IsUnit m) (hp : IsUnit p)
    (h2 : IsUnit (2 : K)) :
    rate p (fermiOfW s g m) M2 me f
      = g ^ 4 * M2 * f * me * (me * Ring.inverse m) ^ 4 * Ring.inverse (64 * p ^ 3) := by
  unfold rate
  rw [fermiOfW_sq s g m hs hm h2]
  have h32 := n32_isUnit h2
  have h64 := n64_isUnit h2
  have e32m : IsUnit (32 * m ^ 4) := h32.mul (hm.pow 4)
  have e2p : IsUnit (2 * p ^ 3) := h2.mul (hp.pow 3)
  have e64p : IsUnit (64 * p ^ 3) := h64.mul (hp.pow 3)
  have c32m := Ring.mul_inverse_cancel _ e32m
  have c2p := Ring.mul_inverse_cancel _ e2p
  have c64p := Ring.mul_inverse_cancel _ e64p
  have cm := Ring.mul_inverse_cancel m hm
  have hinv : Ring.inverse (32 * m ^ 4) * Ring.inverse (2 * p ^ 3) =
      Ring.inverse m ^ 4 * Ring.inverse (64 * p ^ 3) := by
    have hmul : (Ring.inverse (32 * m ^ 4) * Ring.inverse (2 * p ^ 3)) * (m ^ 4 * (64 * p ^ 3)) = 1 := by
      linear_combination (2 * p ^ 3 * Ring.inverse (2 * p ^ 3)) * c32m + c2p
    have hmul2 : (Ring.inverse m ^ 4 * Ring.inverse (64 * p ^ 3)) * (m ^ 4 * (64 * p ^ 3)) = 1 := by
      linear_combination (64 * p ^ 3 * Ring.inverse (64 * p ^ 3)) *
        ((m ^ 3 * Ring.inverse m ^ 3 + m ^ 2 * Ring.inverse m ^ 2 + m * Ring.inverse m + 1) * cm) + c64p
    have hu : IsUnit (m ^ 4 * (64 * p ^ 3)) := (hm.pow 4).mul e64p
    have := Ring.mul_inverse_cancel _ hu
    linear_combination Ring.inverse (m ^ 4 * (64 * p ^ 3)) * (hmul - hmul2)
      - (Ring.inverse (32 * m ^ 4) * Ring.inverse (2 * p ^ 3) - Ring.inverse m ^ 4 * Ring.inverse (64 * p ^ 3)) * this
  linear_combination (g ^ 4 * M2 * me ^ 5 * f) * hinv

/-- **Two weak scales:** at fixed `g`, the rates are in the ratio `(m' / m)⁴`. -/
theorem rate_ratio_of_scales (p s g m m' M2 me f : K) (hs : s ^ 2 = 2) (hm : IsUnit m)
    (hm' : IsUnit m') (hp : IsUnit p) (h2 : IsUnit (2 : K))
    (hg : IsUnit g) (hM : IsUnit M2) (hf : IsUnit f) (hme : IsUnit me) :
    rate p (fermiOfW s g m) M2 me f * Ring.inverse (rate p (fermiOfW s g m') M2 me f) =
      (m' * Ring.inverse m) ^ 4 := by
  rw [rate_via_W p s g m M2 me f hs hm hp h2, rate_via_W p s g m' M2 me f hs hm' hp h2]
  have h64 := n64_isUnit h2
  have e64p : IsUnit (64 * p ^ 3) := h64.mul (hp.pow 3)
  set A := g ^ 4 * M2 * f * me * me ^ 4 * Ring.inverse (64 * p ^ 3)
  have hA : IsUnit A :=
    ((((hg.pow 4).mul hM).mul hf).mul hme).mul (hme.pow 4) |>.mul e64p.ringInverse
  have hL : g ^ 4 * M2 * f * me * (me * Ring.inverse m) ^ 4 * Ring.inverse (64 * p ^ 3) =
      A * Ring.inverse m ^ 4 := by ring
  have hR : g ^ 4 * M2 * f * me * (me * Ring.inverse m') ^ 4 * Ring.inverse (64 * p ^ 3) =
      A * Ring.inverse m' ^ 4 := by ring
  rw [hL, hR]
  have hRu : IsUnit (A * Ring.inverse m' ^ 4) := hA.mul (hm'.ringInverse.pow 4)
  have cR := Ring.mul_inverse_cancel _ hRu
  have cm' := Ring.mul_inverse_cancel m' hm'
  have hstep : A * Ring.inverse m ^ 4 = (m' * Ring.inverse m) ^ 4 * (A * Ring.inverse m' ^ 4) := by
    linear_combination (-A * Ring.inverse m ^ 4 *
      (m' ^ 3 * Ring.inverse m' ^ 3 + m' ^ 2 * Ring.inverse m' ^ 2 + m' * Ring.inverse m' + 1)) * cm'
  rw [hstep, mul_assoc, cR, mul_one]

/-- **The derived charged-current factor:** `(q² − 1)² = q² h²`, `h = q − q⁻¹`. -/
theorem normSq_eq (q : K) (hq : IsUnit q) : (q ^ 2 - 1) ^ 2 = q ^ 2 * (q - Ring.inverse q) ^ 2 :=
  normSq_eqR q hq

/-- The canonical volume channel `m = mₑ V ρ / ℏ²`. -/
noncomputable def volumeMass (me V ρ ħ : K) : K := me * V * ρ * Ring.inverse (ħ ^ 2)

theorem volumeMass_eq_R (me V ρ ħ : K) : volumeMass me V ρ ħ = volumeMassR me V ρ ħ := rfl

/-- Ring form of `volumeMassR_zero`. -/
theorem volumeMass_zero (me ρ ħ : K) : volumeMass me 0 ρ ħ = 0 := volumeMassR_zero me ρ ħ

/-- **No W scale from the volume channel on a `Vol = 0` carrier.** At `V = 0` the
channel returns `0`, and then no Fermi constant `G` solves `G · 8 m² = s g²`
unless `s g² = 0`. -/
theorem volume_channel_gives_no_fermi_scale (me ρ ħ s g : K) (hsg : s * g ^ 2 ≠ 0) :
    ¬ ∃ G : K, G * (8 * volumeMass me 0 ρ ħ ^ 2) = s * g ^ 2 :=
  volume_channel_gives_no_fermi_scaleR me ρ ħ s g hsg

/-- Converse sanity check: at a nonzero scale the relation is solved by `fermiOfW`. -/
theorem fermiOfW_solves (s g m : K) (hm : IsUnit m) (h2 : IsUnit (2 : K)) :
    fermiOfW s g m * (8 * m ^ 2) = s * g ^ 2 := by
  unfold fermiOfW
  have h8 : IsUnit (8 : K) := by
    rw [show (8 : K) = 2 ^ 3 by norm_num]; exact h2.pow 3
  have e8m : IsUnit (8 * m ^ 2) := h8.mul (hm.pow 2)
  linear_combination (s * g ^ 2) * Ring.mul_inverse_cancel _ e8m

end QOU.QuarkState.WeakScaleFactorisation
