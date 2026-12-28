import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvUnique

/-!
# Convergence of the theta constants: `prodP_formula`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `prodP_formula`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

/-- **The algebraic equation.** The three products of the Schottky relation are polynomials in the
theta constants of one variable at `5τ` and `τ`. -/
theorem prodP_formula {τ : ℂ} (h : 0 < τ.im) :
    let A := theta 0 0 (5 * τ); let a := theta 0 0 τ
    let B := theta 0 1 (5 * τ); let b := theta 0 1 τ
    let D := theta 1 0 (5 * τ); let d := theta 1 0 τ
    2 ^ 8 * prodP ![0, 0, 0, 0] 0 τ = (A ^ 3 * a + B ^ 3 * b + D ^ 3 * d) *
      (B ^ 2 * A * a + A ^ 2 * B * b) ^ 6 * (A ^ 3 * a + B ^ 3 * b - D ^ 3 * d) ∧
    2 ^ 8 * prodP ![0, 0, 0, 1] 0 τ = (A ^ 3 * a - B ^ 3 * b + D ^ 3 * d) *
      (A ^ 2 * B * b - B ^ 2 * A * a) ^ 6 * (A ^ 3 * a - B ^ 3 * b - D ^ 3 * d) ∧
    2 ^ 8 * prodP ![0, 0, 0, 0] 1 τ = (B ^ 2 * A * a + A ^ 2 * B * b) ^ 4 *
      (A ^ 3 * a + B ^ 3 * b - D ^ 3 * d) ^ 4 := by
  intro A a B b D d
  have hz := norm_par_lt (n := 4) (by norm_num) h
  obtain ⟨F, hF, eF⟩ := ev_prodP ![0, 0, 0, 0] 0
  obtain ⟨G, hG, eG⟩ := ev_prodP ![0, 0, 0, 1] 0
  obtain ⟨H, hH, eH⟩ := ev_prodP ![0, 0, 0, 0] 1
  obtain ⟨A', hA, eA⟩ := ev_theta 0 0 (m := 5) (by norm_num)
  obtain ⟨a', ha, ea⟩ := ev_theta 0 0 (m := 1) (by norm_num)
  obtain ⟨B', hB, eB⟩ := ev_theta 0 1 (m := 5) (by norm_num)
  obtain ⟨b', hb, eb⟩ := ev_theta 0 1 (m := 1) (by norm_num)
  obtain ⟨D', hD, eD⟩ := ev_theta 1 0 (m := 5) (by norm_num)
  obtain ⟨d', hd, ed⟩ := ev_theta 1 0 (m := 1) (by norm_num)
  have e5 : ∀ ε δ : ℤ, theta ε δ (5 * τ) = theta ε δ ((5 : ℤ) * τ) := fun _ _ => by norm_num
  have e1 : ∀ ε δ : ℤ, theta ε δ τ = theta ε δ ((1 : ℤ) * τ) := fun _ _ => by norm_num
  simp only [A, a, B, b, D, d, e5]
  rw [e1 0 0, e1 0 1, e1 1 0, eF, eG, eH, eA, ea, eB, eb, eD, ed]
  -- evaluation at a point is a ring homomorphism on the convergent series
  have pw : ∀ {f : PowerSeries ℤ} {F : ℂ → ℂ}, Ev f F → ∀ n : ℕ, Ev (f ^ n) fun z => F z ^ n :=
    fun {f F} hf n => by
      induction n with
      | zero => simpa using ev_int 1
      | succ n ih => simpa only [pow_succ] using ih.mul hf
  have hc : Ev (2 ^ 8 : PowerSeries ℤ) fun _ => 2 ^ 8 := by
    have := pw (ev_int 2) 8
    rw [show (C 2 : PowerSeries ℤ) = 2 from map_ofNat _ 2] at this
    exact_mod_cast this
  have p := ((pw hA 3).mul ha)
  have q := ((pw hB 3).mul hb)
  have r := ((pw hD 3).mul hd)
  have u := (((pw hB 2).mul hA).mul ha)
  have v := (((pw hA 2).mul hB).mul hb)
  refine ⟨?_, ?_, ?_⟩
  · have k := (((p.add q).add r).mul (pw (u.add v) 6)).mul ((p.add q).sub r)
    rw [← r₁_formula] at k
    exact (hc.mul hF).unique k hz
  · have k := (((p.sub q).add r).mul (pw (v.sub u) 6)).mul ((p.sub q).sub r)
    rw [← r₂_formula] at k
    exact (hc.mul hG).unique k hz
  · have k := (pw (u.add v) 4).mul (pw ((p.add q).sub r) 4)
    rw [← r₃_formula] at k
    exact (hc.mul hH).unique k hz

end

end MathlibExt.BringSchottkyZeros
