import QOU.Transcendental.FccMadelung.FillingRadius
import QOU.Transcendental.Radial.RadialLittleOBox

/-!
# The first radial moment of a ball filling

`Σ_{a ∈ P} (|a| − ρ) = −πρ⁴/6 + o(ρ²)`. The ramp sum over `P` at `R = √N` is the ramp sum over the
lattice (sites on the sphere contribute `0`), so `Σ |a| = R·|P| − πR⁴/6 + o(R²)`; replacing `R` by
`ρ = R + o(1)` costs `πρ²(R − ρ)² + … = o(ρ²)`, the linear terms cancelling because `|P| = (2π/3)ρ³`.

Archimedean step: T3 filling_first_moment
-/

open Real Finset
open QOU.Nuclear.FccBallCoulombLimit QOU.Radial

namespace QOU.FccMadelung



set_option maxHeartbeats 16000000 in
/-- **First moment of a ball filling:** `Σ_{a∈P} |a| − ρ|P| + πρ⁴/6 = o(ρ²)`. -/
theorem filling_first_moment (ε : ℝ) (hε : 0 < ε) : ∃ N₀ : ℝ, ∀ P : Finset Site,
    (∀ x ∈ P, IsFcc x) → ∀ N : ℤ, (∀ x ∈ P, normSq x ≤ N) →
    (∀ x, IsFcc x → normSq x < N → x ∈ P) → N₀ ≤ N →
    ∀ ρ : ℝ, 0 < ρ → 2 * π * ρ ^ 3 = 3 * P.card →
    |∑ a ∈ P, √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) - ρ * P.card + π * ρ ^ 4 / 6|
      ≤ ε * ρ ^ 2 := by
  have filling_ramp : ∀ (P : Finset Site) (hF : ∀ x ∈ P, IsFcc x) (N : ℤ) (hle : ∀ x ∈ P, normSq x ≤ N) (hlt : ∀ x, IsFcc x → normSq x < N → x ∈ P) (K : ℕ) (hK : √(N : ℝ) ≤ K) (hK1 : (1 : ℝ) ≤ K), ∑ a ∈ P, (√(N : ℝ) - √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2)) = ∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ z ∈ Ioc (2 * -(K : ℤ)) (2 * K), (if (x + y + z) % 2 = 0 then max (√(N : ℝ) - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) := by
    intro P hF N hle hlt K hK hK1
    set B := Ioc (2 * -(K : ℤ)) (2 * (K : ℤ)) with hB
    set f : Site → ℝ := fun p => max (√(N : ℝ) - √((p.1 : ℝ) ^ 2 + (p.2.1 : ℝ) ^ 2 + (p.2.2 : ℝ) ^ 2)) 0
      with hf
    have hsplit : ∑ x ∈ B, ∑ y ∈ B, ∑ z ∈ B, (if (x + y + z) % 2 = 0 then
        max (√(N : ℝ) - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) =
        ∑ p ∈ (B ×ˢ (B ×ˢ B)).filter (fun p : Site => (p.1 + p.2.1 + p.2.2) % 2 = 0), f p := by
      rw [Finset.sum_filter, Finset.sum_product]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_product]
    rw [hsplit]
    have hbox : ∀ a : ℤ, (a : ℝ) ^ 2 ≤ (N : ℝ) → a ∈ B := by
      intro a ha
      have h1 : |(a : ℝ)| ≤ √(N : ℝ) := Real.abs_le_sqrt ha
      have h3 := abs_le.1 (h1.trans hK)
      have hK0 : (0 : ℝ) ≤ K := Nat.cast_nonneg _
      have hlo : (2 * -(K : ℝ)) < (a : ℝ) := by linarith
      have hhi : (a : ℝ) ≤ 2 * (K : ℝ) := by linarith
      rw [hB, Finset.mem_Ioc]
      exact ⟨by exact_mod_cast hlo, by exact_mod_cast hhi⟩
    have hsub : P ⊆ (B ×ˢ (B ×ˢ B)).filter (fun p : Site => (p.1 + p.2.1 + p.2.2) % 2 = 0) := by
      intro p hp
      have hN : ((normSq p : ℤ) : ℝ) ≤ (N : ℝ) := by exact_mod_cast hle p hp
      simp only [normSq] at hN; push_cast at hN
      have hp1 : (p.1 : ℝ) ^ 2 ≤ (N : ℝ) := by nlinarith [sq_nonneg (p.2.1 : ℝ), sq_nonneg (p.2.2 : ℝ)]
      have hp2 : (p.2.1 : ℝ) ^ 2 ≤ (N : ℝ) := by nlinarith [sq_nonneg (p.1 : ℝ), sq_nonneg (p.2.2 : ℝ)]
      have hp3 : (p.2.2 : ℝ) ^ 2 ≤ (N : ℝ) := by nlinarith [sq_nonneg (p.2.1 : ℝ), sq_nonneg (p.1 : ℝ)]
      simp only [Finset.mem_filter, Finset.mem_product]
      exact ⟨⟨hbox _ hp1, hbox _ hp2, hbox _ hp3⟩, Int.even_iff.1 (hF p hp)⟩
    rw [← Finset.sum_subset hsub ?_]
    · refine Finset.sum_congr rfl fun p hp => ?_
      have hN : ((normSq p : ℤ) : ℝ) ≤ (N : ℝ) := by exact_mod_cast hle p hp
      simp only [normSq] at hN; push_cast at hN
      have := Real.sqrt_le_sqrt hN
      rw [hf]; simp only
      rw [max_eq_left (by linarith)]
    · intro p hp hnp
      simp only [Finset.mem_filter] at hp
      have hge : N ≤ normSq p := by
        by_contra h
        exact hnp (hlt p (Int.even_iff.2 hp.2) (lt_of_not_ge h))
      have hge' : ((N : ℤ) : ℝ) ≤ ((normSq p : ℤ) : ℝ) := by exact_mod_cast hge
      simp only [normSq] at hge'; push_cast at hge'
      have := Real.sqrt_le_sqrt hge'
      rw [hf]; simp only
      exact max_eq_right (by linarith)
  obtain ⟨R₁, hR₁⟩ := radial_little_o_box (ε / 8) (by linarith)
  set δ := min (1 / 2) (ε / 48) with hδ
  have hδ0 : 0 < δ := lt_min (by norm_num) (by linarith)
  have hδ1 : δ ≤ 1 / 2 := min_le_left _ _
  have hδε : δ ≤ ε / 48 := min_le_right _ _
  obtain ⟨N₁, hN₁⟩ := filling_radius δ hδ0
  refine ⟨max (max N₁ 4) ((max R₁ 1) ^ 2), fun P hF N hle hlt hN ρ hρ hcard => ?_⟩
  have hN4 : (4 : ℝ) ≤ N := (le_max_right _ _).trans ((le_max_left _ _).trans hN)
  have hNN₁ : N₁ ≤ (N : ℝ) := (le_max_left _ _).trans ((le_max_left _ _).trans hN)
  have hNR : (max R₁ 1) ^ 2 ≤ (N : ℝ) := (le_max_right _ _).trans hN
  set R := √(N : ℝ) with hRdef
  have hR2 : 2 ≤ R := Real.le_sqrt_of_sq_le (by linarith)
  have hRR₁ : R₁ ≤ R := (le_max_left _ _).trans (Real.le_sqrt_of_sq_le hNR)
  have hd : |ρ - R| ≤ δ := hN₁ P hF N hle hlt hNN₁ ρ hρ hcard
  have hK1 : R ≤ (⌈R⌉₊ : ℝ) := Nat.le_ceil _
  have hK2 : (⌈R⌉₊ : ℝ) < R + 1 := Nat.ceil_lt_add_one (by linarith)
  have hramp := filling_ramp P hF N hle hlt ⌈R⌉₊ hK1 (by linarith)
  have hbox := hR₁ R hRR₁ ⌈R⌉₊ hK1 (by linarith)
  rw [← hramp, Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul] at hbox
  set S := ∑ a ∈ P, √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) with hS
  set A : ℝ := (P.card : ℝ) with hA
  have hA' : A = 2 * π / 3 * ρ ^ 3 := by field_simp; linarith
  set d := R - ρ with hddef
  have hd' : |d| ≤ δ := by rw [hddef, abs_sub_comm]; exact hd
  have hdd := abs_le.1 hd'
  have hρ1 : 1 ≤ ρ := by linarith
  have hkey : S - ρ * A + π * ρ ^ 4 / 6 =
      -(A * R - S - π * R ^ 4 / 6) + π * (-(d ^ 2) * (ρ ^ 2 + 2 / 3 * ρ * d + d ^ 2 / 6)) := by
    rw [hA', hddef]; ring
  rw [hkey]
  have hg : |π * (-(d ^ 2) * (ρ ^ 2 + 2 / 3 * ρ * d + d ^ 2 / 6))| ≤ 4 * (δ * (3 * ρ ^ 2)) := by
    rw [abs_mul, abs_mul, abs_neg, abs_of_pos Real.pi_pos, abs_of_nonneg (sq_nonneg d)]
    have hd2 : d ^ 2 ≤ δ := by nlinarith
    have hq : |ρ ^ 2 + 2 / 3 * ρ * d + d ^ 2 / 6| ≤ 3 * ρ ^ 2 := by
      rw [abs_le]; constructor <;> nlinarith
    have := Real.pi_le_four
    have h1 : d ^ 2 * |ρ ^ 2 + 2 / 3 * ρ * d + d ^ 2 / 6| ≤ δ * (3 * ρ ^ 2) :=
      mul_le_mul hd2 hq (abs_nonneg _) hδ0.le
    exact mul_le_mul Real.pi_le_four h1 (by positivity) (by norm_num)
  have hRρ : R ^ 2 ≤ 4 * ρ ^ 2 := by
    have h2 : R ≤ 2 * ρ := by linarith
    have := pow_le_pow_left₀ (Real.sqrt_nonneg _) h2 2
    linarith [show (2 * ρ) ^ 2 = 4 * ρ ^ 2 by ring]
  have hb : |-(A * R - S - π * R ^ 4 / 6)| ≤ ε / 8 * (4 * ρ ^ 2) := by
    rw [abs_neg]
    exact hbox.trans (mul_le_mul_of_nonneg_left hRρ (by linarith))
  calc _ ≤ |-(A * R - S - π * R ^ 4 / 6)| + |π * (-(d ^ 2) * (ρ ^ 2 + 2 / 3 * ρ * d + d ^ 2 / 6))| :=
        abs_add_le _ _
    _ ≤ ε / 8 * (4 * ρ ^ 2) + 4 * (δ * (3 * ρ ^ 2)) := add_le_add hb hg
    _ ≤ ε * ρ ^ 2 := by
      have h12 : 4 * (δ * (3 * ρ ^ 2)) ≤ 4 * (ε / 48 * (3 * ρ ^ 2)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hδε (by positivity)) (by norm_num)
      have := mul_nonneg hε.le (sq_nonneg ρ)
      linarith

end QOU.FccMadelung
