import BraidKnotOctonion.OpenBraidTrace.Fan

/-!
# The class of the open trace is the class of the bundle

At a saddle point of the open trace of `σ₀ⁿ σ₁⁻¹`, the four terms of the trace add up to half the sum over the `n + 1`
tetrahedra of the punctured-torus bundle `RⁿL`, for every `n ≥ 1`. The saddle equations are hypotheses here
(`SaddleFromSum` derives them). Everything is over a commutative ring, with the shapes as units.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

variable {R G : Type*} [CommRing R] [AddCommGroup G] {L : Rˣ → G}

/-- A nondegenerate saddle of the open trace of `σ₀ⁿ σ₁⁻¹`, in `Z = v^(2z)`, `E = v^(2e)`, `A = v^(2f)`. The units
`z0, …, z3` are the complementary shapes. `ez`, `ee`, `ea` are the saddle equations of the colours `z`, `e`, `f`. The
last four conditions exclude the other branch of the curve and degenerate shapes. -/
structure Saddle (R : Type*) [CommRing R] (n : ℕ) where
  (E A Z z0 z1 z2 z3 g : Rˣ)
  h0 : 1 - (Z : R) = z0
  h1 : 1 - ((Z / E : Rˣ) : R) = z1
  h2 : 1 - ((Z / A : Rˣ) : R) = z2
  h3 : 1 - ((Z / (E * A) : Rˣ) : R) = z3
  ez : z0 * z3 = -(z1 * z2)
  ee : (-E) ^ n * z1 ^ 4 = A ^ 2 * z3 ^ 4
  ea : z2 ^ 4 = -A * E ^ 2 * z3 ^ 4
  hg : g = z2 ^ 2 / (E * z1 * z3)
  hE : IsUnit (1 - (E : R))
  hS : IsUnit ((z2 : R) ^ 2 - E * z3 ^ 2)
  hg1 : IsUnit ((g : R) ^ 2 - 1)
  hfan : ∀ i ≤ n, IsUnit ((g : R) ^ 2 + (-E) ^ i)

namespace Saddle

variable {n : ℕ} (D : Saddle R n)

def t : Rˣ := D.z2 / D.z3
def u : Rˣ := D.z1 / D.z3
def S : Rˣ := D.t ^ 2 / D.E

theorem hgS : D.g * D.u = D.S := by rw [D.hg]; simp only [u, S, t]; mono

theorem hP : D.z0 = -(D.u * D.t * D.z3) := by
  have : D.z0 = D.z0 * D.z3 / D.z3 := by mono
  rw [this, D.ez]; simp only [u, t]; mono

theorem hAS : D.A = -D.S ^ 2 := by
  have : D.A = -(-D.A * D.E ^ 2 * D.z3 ^ 4 / (D.E ^ 2 * D.z3 ^ 4)) := by mono
  rw [this, ← D.ea]; simp only [S, t]; mono

theorem hSE : (D.S : R) * D.E = (D.t : R) ^ 2 := by
  rw [← Units.val_mul, ← Units.val_pow_eq_pow_val]; congr 1; simp only [S]; mono

/-- **The saddle points lie on one curve**, whatever `n` is. -/
theorem coords : IsUnit (1 - (D.t : R)) ∧ IsUnit ((D.S : R) + D.t) ∧ IsUnit (1 + (D.t : R)) ∧
    (D.S : R) = -(D.t * D.g + D.t + 1) ∧ (D.g : R) * (1 - D.t) * (D.t * D.g + D.t + 1) = 1 + D.t ∧
      (D.E : R) * (D.g * (D.g + 1)) = 1 - D.g ∧ (D.Z : R) * (D.S + D.t) = D.t * (1 + D.t) := by
  have hc := D.h3
  have hgS : (D.g : R) * D.u = D.S := by rw [← D.hgS]; push_cast; ring
  have hSd := D.hSE
  have hAS : (D.A : R) = -(D.S : R) ^ 2 := by have := congrArg Units.val D.hAS; push_cast at this; exact this
  have hP : (D.z0 : R) = -(D.u * D.t * D.z3) := by have := congrArg Units.val D.hP; push_cast at this; exact this
  have huc : (D.u : R) * D.z3 = D.z1 := by rw [← Units.val_mul]; congr 1; simp only [u]; mono
  have htc : (D.t : R) * D.z3 = D.z2 := by rw [← Units.val_mul]; congr 1; simp only [t]; mono
  have hEAd : ((D.Z / (D.E * D.A) : Rˣ) : R) * (D.E * D.A) = D.Z := by
    rw [← Units.val_mul, ← Units.val_mul]; congr 1; mono
  have hEd : ((D.Z / D.E : Rˣ) : R) = D.A * ((D.Z / (D.E * D.A) : Rˣ) : R) := by rw [← Units.val_mul]; congr 1; mono
  have hAd : ((D.Z / D.A : Rˣ) : R) = D.E * ((D.Z / (D.E * D.A) : Rˣ) : R) := by rw [← Units.val_mul]; congr 1; mono
  have h1 : 1 - (D.u : R) * D.z3 = D.A * (1 - D.z3) := by rw [huc, ← D.h1, hEd, ← hc]; ring
  have h2 : 1 - (D.t : R) * D.z3 = D.E * (1 - D.z3) := by rw [htc, ← D.h2, hAd, ← hc]; ring
  have u3 : IsUnit (1 - (D.z3 : R)) := by rw [← hc, sub_sub_cancel]; exact Units.isUnit _
  have hZc : (D.Z : R) = D.E * D.A * (1 - D.z3) := by rw [← hEAd, ← hc]; ring
  have h4 : 1 - (D.E : R) * D.A * (1 - D.z3) = -(D.u * D.t * D.z3) := by rw [← hZc, D.h0, hP]
  have hSu : IsUnit ((D.S : R) - 1) := by
    have h := D.hS
    have e : ((D.z2 : R) ^ 2 - D.E * D.z3 ^ 2) = (D.S - 1) * (D.E * D.z3 ^ 2) := by rw [← htc]; linear_combination -(D.z3 : R) ^ 2 * hSd
    rw [e] at h; exact isUnit_of_mul_isUnit_left h
  have ut := D.t.isUnit
  have uS := D.S.isUnit
  have uu := D.u.isUnit
  have uz := D.z3.isUnit
  have uE := D.E.isUnit
  have hE := D.hE
  have hZ := D.Z.isUnit
  generalize (D.Z : R) = Z at *
  generalize (D.E : R) = E at *
  generalize (D.A : R) = A at *
  generalize (D.S : R) = S at *
  generalize (D.t : R) = t at *
  generalize (D.u : R) = u at *
  generalize (D.g : R) = g at *
  generalize (D.z3 : R) = c at *
  have e2 : S - t ^ 2 + c * (t ^ 2 - S * t) = 0 := by linear_combination S * h2 + (1 - c) * hSd
  have e1 : 1 - u * c + S ^ 2 * (1 - c) = 0 := by rw [h1, hAS]; ring
  have e4 : 1 + t ^ 2 * S * (1 - c) + u * t * c = 0 := by
    linear_combination h4 + (1 - c) * (E * hAS - S * hSd)
  have v1 : IsUnit (1 - t) := by
    have h : c * (1 - t) = -(1 - E) * (1 - c) := by linear_combination h2
    have : IsUnit (c * (1 - t)) := by rw [h]; exact hE.neg.mul u3
    exact isUnit_of_mul_isUnit_right this
  have hd : IsUnit (t ^ 2 - S * t) := by
    have h : (1 - c) * (t ^ 2 - S * t) = S * (1 - t) := by linear_combination -e2
    have : IsUnit ((1 - c) * (t ^ 2 - S * t)) := by rw [h]; exact uS.mul v1
    exact isUnit_of_mul_isUnit_right this
  have C : S ^ 2 * t - S ^ 2 + S * t ^ 2 - S + t ^ 2 + t = 0 := by
    apply (ut.mul hSu).mul_left_cancel
    linear_combination -(S * t * (S + t)) * e2 - (t ^ 2 - S * t) * (t * e1 + e4)
  have hU : u = S - S * t - t := by
    apply uz.mul_right_cancel; apply hd.mul_right_cancel
    linear_combination -(t ^ 2 - S * t) * e1 - (S ^ 2 + (S - S * t - t)) * e2 + (t - S) * C
  have hgS' : S = -(t * g + t + 1) := by
    apply uu.mul_right_cancel; linear_combination t * hgS + (t + 1 + S) * hU - C
  have hK : g * (1 - t) * (t * g + t + 1) = 1 + t := by
    apply uu.mul_right_cancel
    linear_combination (g * (1 - t) * u) * hgS' - (1 - t) * S * hgS - (1 + t) * hU + C
  have hEg : E * (g * (g + 1)) = 1 - g := by
    apply (uS.mul (uu.pow 2)).mul_right_cancel
    linear_combination u ^ 2 * g * (g + 1) * hSd + (t ^ 2 * (g * u + S + u) + S * u) * hgS +
      S * (t ^ 2 - (u + (S - S * t - t)) + S) * hU - S * t * C
  have hkZ : Z * (S + t) = t * (1 + t) := by
    apply hd.mul_right_cancel
    linear_combination (S + t) * (t ^ 2 - S * t) * (hZc + (1 - c) * E * hAS - (1 - c) * S * hSd) +
      t ^ 2 * (S - 1) * C + t ^ 2 * S * (S + t) * e2
  have v2 : IsUnit (S + t) := by
    have h : (Z - t) * (S + t) = -(t * (S - 1)) := by linear_combination hkZ
    have : IsUnit ((Z - t) * (S + t)) := by rw [h]; exact (ut.mul hSu).neg
    exact isUnit_of_mul_isUnit_right this
  have v3 : IsUnit (1 + t) := by
    have : IsUnit (t * (1 + t)) := by rw [← hkZ]; exact hZ.mul v2
    exact isUnit_of_mul_isUnit_right this
  exact ⟨v1, v2, v3, hgS', hK, hEg, hkZ⟩

/-- **On the curve, the equation of the colour `e` says `(-E)ⁿ = g⁴`.** -/
theorem pow_eq : (-D.E) ^ n = D.g ^ 4 := by
  have : (-D.E) ^ n = (-D.E) ^ n * D.z1 ^ 4 / D.z1 ^ 4 := by mono
  rw [this, D.ee, D.hAS, ← D.hgS, u]; mono

theorem fan_unit {i : ℕ} (hi : i ≤ n + 2) :
    IsUnit (1 + (((-D.E) ^ i / (-D.E * D.g ^ 2) : Rˣ) : R)) := by
  obtain ⟨-, -, -, -, -, hEg, -⟩ := D.coords
  have hE := hEg
  have h0 : IsUnit (1 - (D.E : R) * D.g ^ 2) := by
    have h1 := D.hfan 0 (by omega)
    have e : (1 - (D.E : R) * D.g ^ 2) * (D.g + 1) = D.g ^ 2 + (-D.E) ^ 0 := by rw [pow_zero]; linear_combination -D.g * hEg
    rw [← e] at h1; exact isUnit_of_mul_isUnit_left h1
  have key : ∀ x y : Rˣ, IsUnit ((y : R) + x) → IsUnit (1 + ((x / y : Rˣ) : R)) := fun x y h => by
    have e : 1 + ((x / y : Rˣ) : R) = (y + x) * (y⁻¹ : Rˣ) := by
      rw [div_eq_mul_inv, Units.val_mul, add_mul, Units.mul_inv]
    rw [e]; exact h.mul (Units.isUnit _)
  apply key
  rcases i with _ | i
  · push_cast; rw [pow_zero, show -(D.E : R) * D.g ^ 2 + 1 = 1 - D.E * D.g ^ 2 by ring]; exact h0
  · rw [pow_succ' (-D.E) i, show ((-D.E * D.g ^ 2 : Rˣ) : R) + ((-D.E * (-D.E) ^ i : Rˣ) : R) = (-D.E : Rˣ) * (D.g ^ 2 + (-D.E) ^ i) by
      push_cast; ring]
    refine (Units.isUnit _).mul ?_
    rcases Nat.lt_or_ge n i with h1 | h1
    · obtain rfl : i = n + 1 := by omega
      have h2 := congrArg Units.val D.pow_eq
      push_cast at h2
      rw [pow_succ (-(D.E : R)) n, h2, show (D.g : R) ^ 2 + D.g ^ 4 * -D.E = D.g ^ 2 * (1 - D.E * D.g ^ 2) by ring]
      exact (D.g.isUnit.pow 2).mul h0
    · exact D.hfan i h1

/-- The fan of a saddle. -/
noncomputable def fan (hn : 1 ≤ n) : FanData R n where
  T := -D.E
  g := D.g
  h := (show IsUnit ((D.g : R) + 1) from isUnit_of_mul_isUnit_left (y := (D.g : R) - 1) (by
    rw [show ((D.g : R) + 1) * (D.g - 1) = D.g ^ 2 - 1 by ring]; exact D.hg1)).unit
  a := (show IsUnit ((D.g : R) ^ 2 + 1) by simpa using D.hfan 0 (by omega)).unit
  b := (show IsUnit ((D.g : R) ^ 2 + (-D.E : Rˣ)) by simpa using D.hfan 1 hn).unit
  V i := if hi : i ≤ n + 2 then (D.fan_unit hi).unit else 1
  hh := rfl
  ha := rfl
  hb := rfl
  eT := by
    obtain ⟨-, -, -, -, -, hEg, -⟩ := D.coords
    push_cast; linear_combination -hEg
  en := by have := congrArg Units.val D.pow_eq; push_cast at this ⊢; exact this
  hV i hi := by rw [dite_eq_left hi]; rfl

/-- **The class of the saddle of the open trace of `σ₀ⁿ σ₁⁻¹` is the class of the bundle `RⁿL`.** -/
theorem trace_eq_bundle (hL : IsDilog L) (hn : 1 ≤ n) :
    ∑ i ∈ Finset.range (n + 1), L ((D.fan hn).shape i) =
      (2 : ℤ) • (L D.Z - L (D.Z / D.E) - L (D.Z / D.A) + L (D.Z / (D.E * D.A))) := by
  obtain ⟨⟨t1, ht1⟩, ⟨k', hk'⟩, ⟨n', hn'⟩, hgS', hK, hEg, hkZ⟩ := D.coords
  have hr : ((D.z0 * -k' : Rˣ) : R) = D.t * D.g + 1 + D.t * (1 + D.t) := by
    push_cast; rw [hk', ← D.h0]; linear_combination hkZ - hgS'
  have main := curve hL (t := D.t) (g := D.g) (S := D.S) (t1 := t1) (q := (D.fan hn).q) (m := (D.fan hn).m) (k := -k')
    (n := n') (r := D.z0 * -k') hgS' ht1 (D.fan hn).hq (D.fan hn).hm
    (by push_cast; rw [hk']; linear_combination -hgS') hn' hr hK
  rw [(D.fan hn).shape_sum hL hn]
  have eP : D.z0 * -k' / -k' = D.z0 := by mono
  have ep : -(D.t * n' / -k') = D.Z := Units.ext (by
    rw [show -(D.t * n' / -k') = D.t * n' * k'⁻¹ by mono, Units.val_mul, Units.mul_inv_eq_iff_eq_mul]
    push_cast; rw [hk', hn']; exact hkZ.symm)
  rw [eP, ep] at main
  have gT : (D.fan hn).T = -D.E := rfl
  have gg : (D.fan hn).g = D.g := rfl
  have lZ : L D.z0 = -L D.Z := orb_co hL D.h0 rfl
  have lE : L (-(D.t / D.z0)) = L (D.Z / D.E) := orb_coinv hL D.h1 (by rw [D.hP]; simp only [u]; mono)
  have lA : L (-((D.g * D.z0) / D.S)) = -L (D.Z / D.A) := orb_co hL D.h2 (by rw [D.hP, ← D.hgS]; simp only [t]; mono)
  have hA := D.hAS
  have hg' : D.g = D.S / D.u := by rw [← D.hgS]; mono
  have lC : L (-((D.g * D.t * D.z0) / D.Z)) = L (D.Z / (D.E * D.A)) :=
    orb_q hL D.h3 (by rw [hA, D.hP, hg']; simp only [S]; mono)
  have v2 : -(D.S / (D.t ^ 2 * ((D.fan hn).q / (D.fan hn).m))) = (D.fan hn).g * (D.fan hn).h / (D.fan hn).q := by
    simp only [S, FanData.m, gT, gg]; mono
  have v3 : -(D.S / (D.t ^ 2 * (D.g / (D.fan hn).q) * ((D.fan hn).q / (D.fan hn).m) ^ 2)) = (D.fan hn).s := by
    simp only [S, FanData.m, FanData.q, FanData.s, gT, gg]; mono
  rw [v2, v3, lZ, lE, lA, lC] at main
  linear_combination (norm := module) (-1 : ℤ) • main

end Saddle

end BraidKnotOctonion.OpenBraidTrace
