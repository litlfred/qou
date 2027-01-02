import QOU.Nuclear.PackedHopBound
import QOU.Nuclear.PauliLadderFermiSpacing

/-!
# Packed nucleons do not follow the Pauli ladder at the Fermi-gas spacing

`def:pauli-ladder-fermi-spacing` takes the level spacing of a Fermi gas at the density of one nucleon per site. This file
compares that spacing with the hopping model on the same sites (`PackedHopBound`), one nucleon per site, `U ≥ 72 t`.

* `ground_mem`: the ground energy of `N` neutrons and `Z` protons on `A = N + Z` sites lies between `-4 t A` and `0`, for every
  split into `N` and `Z`. The upper end is the packed state, in which no hop keeps one nucleon per site (`energy_packed`).
* `epsF_le`: if these energies follow the Pauli ladder with Fermi energy `ε`, then `ε ≤ 12 t`. The case used is all neutrons
  against `N = Z`.
* `fermi_cube`: the Fermi energy of the gas at the density of the same sites has `ε³ = 36 π⁴ t³`. The distance of the sites
  drops out, so no length is needed.
* `packed_not_fermi_ladder`: since `36 · 81 > 12³`, the two contradict each other.

So the spacing cannot be derived from motion on packed sites. What is not excluded: more sites than nucleons, a smaller cost of
sharing a site, or a level spacing that comes from the bonds and not from motion. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PackedNoFermiLadder

open QOU.Nuclear.PackedHopBound
open QOU.Nuclear.PauliLadderFermiSpacing

variable {S : Type*} [Fintype S] [DecidableEq S]

/-- `N` neutrons (labels `0`, `1`) and `Z` protons (labels `2`, `3`). -/
def InSector (N Z : ℕ) (c : Finset (S × Fin 4)) : Prop :=
  (c.filter fun z => z.2 < 2).card = N ∧ (c.filter fun z => ¬z.2 < 2).card = Z

omit [Fintype S] [DecidableEq S] in
theorem card_of_inSector {N Z : ℕ} {c : Finset (S × Fin 4)} (h : InSector N Z c) :
    c.card = N + Z := by
  rw [← h.1, ← h.2, Finset.card_filter_add_card_filter_not]

/-- One nucleon on every site: a neutron on the sites in `T`, a proton on the others. -/
def packed (T : Finset S) : Finset (S × Fin 4) :=
  Finset.univ.filter fun z => z.2 = if z.1 ∈ T then 0 else 2

theorem occ_packed (T : Finset S) (x : S) : (occ (packed T) x).card = 1 := by
  rw [Finset.card_eq_one]
  exact ⟨if x ∈ T then 0 else 2, by ext l; simp [occ, packed]⟩

theorem packed_inSector (T : Finset S) :
    InSector T.card (Fintype.card S - T.card) (packed T) := by
  have h1 : ((packed T).filter fun z => z.2 < 2).card = T.card := by
    refine Finset.card_bij' (fun z _ => z.1) (fun x _ => (x, 0)) ?_ ?_ ?_ ?_
    · rintro ⟨x, l⟩ hz
      simp only [packed, Finset.mem_filter, Finset.mem_univ, true_and] at hz
      by_contra hx
      rw [ite_eq_right hx] at hz
      obtain ⟨rfl, h⟩ := hz
      exact absurd h (by decide)
    · intro x hx; simp [packed, hx]
    · rintro ⟨x, l⟩ hz
      simp only [packed, Finset.mem_filter, Finset.mem_univ, true_and] at hz
      by_cases hx : x ∈ T
      · rw [ite_eq_left hx] at hz; rw [hz.1]
      · rw [ite_eq_right hx] at hz
        obtain ⟨rfl, h⟩ := hz
        exact absurd h (by decide)
    · intro x _; rfl
  refine ⟨h1, ?_⟩
  have h2 : (packed T).card = Fintype.card S := by
    rw [card_eq_sum_occ]; simp [occ_packed]
  have h3 := Finset.card_filter_add_card_filter_not (s := packed T) (fun z => z.2 < 2)
  omega

variable {R : Type*} [CommRing R]

/-- The state with the single configuration `c`. -/
def single (c : Finset (S × Fin 4)) : Finset (S × Fin 4) → R := fun c' => if c' = c then 1 else 0

theorem normSq_single (c : Finset (S × Fin 4)) : normSq (single c : _ → R) = 1 := by
  simp [normSq, single]

/-- A packed configuration has no hopping energy to first order, and no sharing cost. -/
theorem energy_packed (B : Finset (S × S)) (t U : R)
    (σ : S × S → Fin 4 → Finset (S × Fin 4) → R) (T : Finset S) :
    energy B t U σ (single (packed T)) = 0 := by
  have hp : pairs (packed T) = 0 := by simp [pairs, occ_packed]
  have hh : hopEnergy B t σ (single (packed T)) = 0 := by
    unfold hopEnergy
    refine Finset.sum_eq_zero fun b _ => Finset.sum_eq_zero fun l _ =>
      Finset.sum_eq_zero fun c _ => ?_
    split_ifs with hc
    · by_cases h1 : c = packed T
      · have h2 : move b.1 b.2 l c ≠ packed T := fun h => by
          have hP : Packed (occ c b.1) (occ c b.2) := by
            rw [h1]; exact ⟨occ_packed T _, occ_packed T _⟩
          refine packed_leaves l _ _ hc hP ?_
          rw [← occ_move_left, ← occ_move_right, h]
          exact ⟨occ_packed T _, occ_packed T _⟩
        simp [single, h2]
      · simp [single, h1]
    · rfl
  unfold energy
  rw [hh, zero_add]
  simp [single, hp]

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- `e` is the lowest energy of `N` neutrons and `Z` protons on the sites. -/
structure IsGround (B : Finset (S × S)) (t U : R)
    (σ : S × S → Fin 4 → Finset (S × Fin 4) → R) (N Z : ℕ) (e : R) : Prop where
  le : ∀ ψ : Finset (S × Fin 4) → R, (∀ c, ψ c ≠ 0 → InSector N Z c) →
    e * normSq ψ ≤ energy B t U σ ψ
  attained : ∃ ψ : Finset (S × Fin 4) → R, (∀ c, ψ c ≠ 0 → InSector N Z c) ∧ 0 < normSq ψ ∧
    energy B t U σ ψ = e * normSq ψ

/-- Every ground energy lies between `-4 t A` and `0`, whatever `N` and `Z` are. -/
theorem ground_mem {B : Finset (S × S)}
    (hB : ∀ x, (B.filter fun b => b.1 = x).card + (B.filter fun b => b.2 = x).card ≤ 12)
    {t U : R} (ht : 0 ≤ t) (hU : 72 * t ≤ U) {σ : S × S → Fin 4 → Finset (S × Fin 4) → R}
    (h1 : ∀ b l c, -1 ≤ σ b l c) (h2 : ∀ b l c, σ b l c ≤ 1) {N Z : ℕ}
    (hA : N + Z = Fintype.card S) {e : R} (he : IsGround B t U σ N Z e) :
    -(4 * t * Fintype.card S) ≤ e ∧ e ≤ 0 := by
  constructor
  · obtain ⟨ψ, hs, hpos, heq⟩ := he.attained
    have h := energy_ge hB ht hU h1 h2 (ψ := ψ)
      fun c hc => (card_of_inSector (hs c hc)).trans hA
    rw [heq] at h
    by_contra hlt
    push Not at hlt
    nlinarith [mul_lt_mul_of_pos_right hlt hpos]
  · obtain ⟨T, -, hT⟩ := Finset.exists_subset_card_eq
      (show N ≤ (Finset.univ : Finset S).card by rw [Finset.card_univ]; omega)
    have hsec := packed_inSector T
    rw [hT, show Fintype.card S - N = Z by omega] at hsec
    have h := he.le (single (packed T)) fun c hc => by
      have : c = packed T := by by_contra h; exact hc (by simp [single, h])
      rw [this]; exact hsec
    rwa [normSq_single, energy_packed, mul_one] at h

/-- **Ceiling of the ladder.** If the ground energies of `4 m` packed nucleons follow the
Pauli ladder with Fermi energy `epsF`, then `epsF ≤ 12 t`. -/
theorem epsF_le {B : Finset (S × S)}
    (hB : ∀ x, (B.filter fun b => b.1 = x).card + (B.filter fun b => b.2 = x).card ≤ 12)
    {t U : R} (ht : 0 ≤ t) (hU : 72 * t ≤ U) {σ : S × S → Fin 4 → Finset (S × Fin 4) → R}
    (h1 : ∀ b l c, -1 ≤ σ b l c) (h2 : ∀ b l c, σ b l c ≤ 1) (h2u : IsUnit (2 : R))
    {m : ℕ} (hm : 0 < m) (hA : Fintype.card S = 4 * m)
    {epsF : R} {spacing : ℕ → R} {correction : ℕ → ℕ → R}
    [FermiSpacing R epsF spacing correction] {e : ℕ → ℕ → R} {e₀ : R}
    (he : ∀ N Z, N + Z = Fintype.card S → IsGround B t U σ N Z (e N Z))
    (hl : ∀ N Z, N + Z = Fintype.card S → e N Z = e₀ + correction N Z) :
    epsF ≤ 12 * t := by
  have c1 := asymmetry_coefficient (correction := correction) (spacing := spacing) (epsF := epsF)
    h2u (2 * m) 0 (by omega)
  have c2 := asymmetry_coefficient (correction := correction) (spacing := spacing) (epsF := epsF)
    h2u m m (by omega)
  have g1 := ground_mem hB ht hU h1 h2 (by omega) (he (2 * (2 * m)) (2 * 0) (by omega))
  have g2 := ground_mem hB ht hU h1 h2 (by omega) (he (2 * m) (2 * m) (by omega))
  rw [hl _ _ (by omega)] at g1 g2
  have hmR : (0 : R) < m := by exact_mod_cast hm
  rw [hA] at g1 g2
  push_cast at c1 c2 g1 g2
  have c2' : correction (2 * m) (2 * m) = 0 := by
    have : correction (2 * m) (2 * m) * (12 * (m : R)) = 0 := by linear_combination c2
    exact (mul_eq_zero.1 this).resolve_right (by positivity)
  have c1' : 3 * correction (2 * (2 * m)) (2 * 0) = epsF * (4 * m) := by
    have : (3 * correction (2 * (2 * m)) (2 * 0) - epsF * (4 * m)) * (4 * (m : R)) = 0 := by
      linear_combination c1
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right (by positivity))
  rw [c2'] at g2
  have : epsF * (4 * m) ≤ 12 * t * (4 * m) := by linarith [g1.1, g1.2, g2.1, g2.2]
  exact le_of_mul_le_mul_right this (by positivity)

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The Fermi energy in units of the hop. `κ` is `ħ²/2m`, the hop is `κ/(2d²)`, `r` is the square
of the Wigner–Seitz radius of the face-centred cubic sites (`r³ = 9 d⁶/(32 p²)`), and the Fermi
energy is `w κ / r` with `w³ = (9p/8)²`. Then `ε³ = 36 p⁴ t³`: the spacing `d` drops out. -/
theorem fermi_cube [IsDomain R] {p κ d r w t epsF : R} (hd : d ≠ 0) (h576 : (576 : R) ≠ 0)
    (ht : 2 * t * d ^ 2 = κ) (hr : 32 * p ^ 2 * r ^ 3 = 9 * d ^ 6) (hw : 64 * w ^ 3 = 81 * p ^ 2)
    (he : epsF * r = w * κ) : epsF ^ 3 = 36 * p ^ 4 * t ^ 3 := by
  have hc : epsF ^ 3 * r ^ 3 = w ^ 3 * κ ^ 3 := by rw [← mul_pow, he, mul_pow]
  have : (576 * d ^ 6) * (epsF ^ 3 - 36 * p ^ 4 * t ^ 3) = 0 := by
    subst ht
    linear_combination (-64 * epsF ^ 3) * hr + 2048 * p ^ 2 * hc +
      32 * p ^ 2 * (2 * t * d ^ 2) ^ 3 * hw
  exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left (mul_ne_zero h576 (pow_ne_zero 6 hd)))

/-- **The Fermi-gas spacing contradicts packed sites.** With `p ≥ 3` (`p` is the constant `π`) and
`t > 0`, a Fermi energy with `ε³ = 36 p⁴ t³` is above the ceiling `12 t`. -/
theorem not_fermi {p t epsF : R} (hp : 3 ≤ p) (ht : 0 < t) (hε : epsF ^ 3 = 36 * p ^ 4 * t ^ 3) :
    ¬epsF ≤ 12 * t := by
  intro h
  have hp4 : (3 : R) ^ 4 ≤ p ^ 4 := pow_le_pow_left₀ (by norm_num) hp 4
  have ht3 : 0 < t ^ 3 := pow_pos ht 3
  have h1 : 2916 * t ^ 3 ≤ epsF ^ 3 := by
    rw [hε]; nlinarith [mul_le_mul_of_nonneg_right hp4 ht3.le]
  have h0 : 0 ≤ epsF := by
    by_contra hn
    push Not at hn
    have : epsF ^ 3 < 0 := Odd.pow_neg (by decide) hn
    linarith
  have h2 : epsF ^ 3 ≤ (12 * t) ^ 3 := pow_le_pow_left₀ h0 h 3
  nlinarith

/-- The two together: on `4 m` packed sites with `U ≥ 72 t > 0`, the ground energies do not follow
the Pauli ladder at the Fermi-gas spacing of the same sites. -/
theorem packed_not_fermi_ladder {B : Finset (S × S)}
    (hB : ∀ x, (B.filter fun b => b.1 = x).card + (B.filter fun b => b.2 = x).card ≤ 12)
    {t U : R} (ht : 0 < t) (hU : 72 * t ≤ U) {σ : S × S → Fin 4 → Finset (S × Fin 4) → R}
    (h1 : ∀ b l c, -1 ≤ σ b l c) (h2 : ∀ b l c, σ b l c ≤ 1) (h2u : IsUnit (2 : R))
    {m : ℕ} (hm : 0 < m) (hA : Fintype.card S = 4 * m) {p epsF : R} (hp : 3 ≤ p)
    (hε : epsF ^ 3 = 36 * p ^ 4 * t ^ 3) {spacing : ℕ → R} {correction : ℕ → ℕ → R}
    [FermiSpacing R epsF spacing correction] {e : ℕ → ℕ → R} {e₀ : R}
    (he : ∀ N Z, N + Z = Fintype.card S → IsGround B t U σ N Z (e N Z)) :
    ¬∀ N Z, N + Z = Fintype.card S → e N Z = e₀ + correction N Z := fun hl =>
  not_fermi hp ht hε
    (epsF_le (spacing := spacing) (correction := correction) hB ht.le hU h1 h2 h2u hm hA he hl)

end QOU.Nuclear.PackedNoFermiLadder
