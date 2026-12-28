import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# The sign of the nuclear Skein polynomial

A nucleus is a list of protons and neutrons, in the order in which they are linked. The nucleon
`x` at the head of a list `x :: l` contributes the chain `∏ (σ + d)`, one factor for each
nucleon of `l`, with `d = 0` for two protons, `d = -h` for two neutrons and `d = -h/2` for a
mixed pair, in an algebra where `σ² = h σ + 1`, `h = q - q⁻¹`. The chain equals `a σ + b`, its
traced volume is `V = z a + b` with `z (q + q⁻¹) = q²`, and the Skein polynomial is the product
of the traced volumes (`prop:skein-polynomial-transfer-matrix`).

The two roots `q` and `-q⁻¹` of `x² = h x + 1` turn the chain into two plain products, and this
gives `V` in closed form (`volume_closed`), and then its sign for `q > 1`: positive for a
proton; for a neutron it is the sign of a single comparison (`volume_neutron_sign`).

**Ground ring**: a commutative ring with `q * qi = 1` and `2 * half = 1`; the signs are taken in
a linearly ordered commutative ring.

LaTeX label: `prop:skein-polynomial-sign`
-/

namespace QOU.MassTheory.SkeinSign

section Chain

variable {S : Type*} [CommRing S]

/-- The coefficients `(a, b)` of the chain `∏ (σ + d) = a σ + b` when `σ² = h σ + 1`. -/
def chain (h : S) : List S → S × S
  | [] => (0, 1)
  | d :: ds => ((chain h ds).1 * h + (chain h ds).2 + d * (chain h ds).1,
      (chain h ds).1 + d * (chain h ds).2)

/-- In an algebra with `σ² = h σ + 1` the product of the factors `σ + d` is `a σ + b`. -/
theorem chain_prod {B : Type*} [Ring B] [Algebra S B] (σ : B) (h : S) (hσ : σ * σ = h • σ + 1)
    (ds : List S) :
    (ds.map fun d => σ + algebraMap S B d).prod =
      (chain h ds).1 • σ + algebraMap S B (chain h ds).2 := by
  induction ds with
  | nil => simp [chain]
  | cons d ds ih =>
    rw [List.map_cons, List.prod_cons, ih, chain]
    simp only [add_mul, mul_add, mul_smul_comm, hσ,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, mul_one, smul_smul, add_smul,
      smul_add, mul_comm d]
    abel

/-- A root `x` of `x² = h x + 1` evaluates the chain to the product of the numbers `x + d`. -/
theorem chain_eval (h x : S) (hx : x * x = h * x + 1) (ds : List S) :
    (chain h ds).1 * x + (chain h ds).2 = (ds.map fun d => x + d).prod := by
  induction ds with
  | nil => simp [chain]
  | cons d ds ih =>
    simp only [List.map_cons, List.prod_cons, ← ih, chain]
    linear_combination (-(chain h ds).1) * hx

/-- The traced volume `z a + b` of a chain. -/
def tracedVolume (h z : S) (ds : List S) : S := z * (chain h ds).1 + (chain h ds).2

/-- **The traced volume in closed form**, for arbitrary `d`:
`[2]² V = [3] ∏ (q + d) + ∏ (-q⁻¹ + d)`. -/
theorem tracedVolume_closed (q qi z : S) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (ds : List S) :
    (q + qi) ^ 2 * tracedVolume (q - qi) z ds =
      (q ^ 2 + 1 + qi ^ 2) * (ds.map fun d => q + d).prod +
        (ds.map fun d => -qi + d).prod := by
  rw [← chain_eval (q - qi) q (by linear_combination hq),
    ← chain_eval (q - qi) (-qi) (by linear_combination hq), tracedVolume]
  linear_combination (q + qi) * (chain (q - qi) ds).1 * hz +
    (2 * (chain (q - qi) ds).2 + (q - qi) * (chain (q - qi) ds).1) * hq

end Chain

section Nucleus

variable {S : Type*} [CommRing S]

/-- The coefficient `d` of a pair; `true` is a proton, `false` a neutron. -/
def offset (h half : S) : Bool → Bool → S
  | true, true => 0
  | false, false => -h
  | _, _ => -(half * h)

/-- The traced volume of the nucleon `x` followed by the nucleons `l`. -/
def volume (q qi z half : S) (x : Bool) (l : List Bool) : S :=
  tracedVolume (q - qi) z (l.map (offset (q - qi) half x))

/-- The Skein polynomial: the product of the traced volumes. The last nucleon has an empty chain
and contributes `1`. -/
def skein (q qi z half : S) : List Bool → S
  | [] => 1
  | x :: l => volume q qi z half x l * skein q qi z half l

theorem volume_nil (q qi z half : S) (x : Bool) : volume q qi z half x [] = 1 := by
  simp [volume, tracedVolume, chain]

variable {q qi z half : S}

private theorem prod_proton (h2 : 2 * half = 1) (l : List Bool) :
    ((l.map (offset (q - qi) half true)).map fun d => q + d).prod =
        q ^ l.count true * (half * (q + qi)) ^ l.count false ∧
      ((l.map (offset (q - qi) half true)).map fun d => -qi + d).prod =
        (-1) ^ l.length * qi ^ l.count true * (half * (q + qi)) ^ l.count false := by
  induction l with
  | nil => simp
  | cons y l ih =>
    simp only [List.map_cons, List.prod_cons, ih.1, ih.2, List.length_cons]
    cases y <;> simp [offset, pow_succ]
    · constructor
      · linear_combination (-(q * q ^ l.count true * (half * (q + qi)) ^ l.count false)) * h2
      · linear_combination
          (qi * (-1) ^ l.length * qi ^ l.count true * (half * (q + qi)) ^ l.count false) * h2
    · constructor <;> ring

private theorem prod_neutron (h2 : 2 * half = 1) (l : List Bool) :
    ((l.map (offset (q - qi) half false)).map fun d => q + d).prod =
        qi ^ l.count false * (half * (q + qi)) ^ l.count true ∧
      ((l.map (offset (q - qi) half false)).map fun d => -qi + d).prod =
        (-1) ^ l.length * q ^ l.count false * (half * (q + qi)) ^ l.count true := by
  induction l with
  | nil => simp
  | cons y l ih =>
    simp only [List.map_cons, List.prod_cons, ih.1, ih.2, List.length_cons]
    cases y <;> simp [offset, pow_succ]
    · constructor <;> ring
    · constructor
      · linear_combination (-(q * qi ^ l.count false * (half * (q + qi)) ^ l.count true)) * h2
      · linear_combination
          (qi * (-1) ^ l.length * q ^ l.count false * (half * (q + qi)) ^ l.count true) * h2

/-- **The traced volume of a proton** followed by `p` protons and `n` neutrons:
`[2]² V = ([2]/2)ⁿ ([3] qᵖ + (-1)ᵖ⁺ⁿ q⁻ᵖ)`. -/
theorem volume_proton (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2) (h2 : 2 * half = 1)
    (l : List Bool) :
    (q + qi) ^ 2 * volume q qi z half true l = (half * (q + qi)) ^ l.count false *
      ((q ^ 2 + 1 + qi ^ 2) * q ^ l.count true + (-1) ^ l.length * qi ^ l.count true) := by
  rw [volume, tracedVolume_closed q qi z hq hz, (prod_proton h2 l).1, (prod_proton h2 l).2]
  ring

/-- **The traced volume of a neutron** followed by `p` protons and `n` neutrons:
`[2]² V = ([2]/2)ᵖ ([3] q⁻ⁿ + (-1)ᵖ⁺ⁿ qⁿ)`. -/
theorem volume_neutron (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2) (h2 : 2 * half = 1)
    (l : List Bool) :
    (q + qi) ^ 2 * volume q qi z half false l = (half * (q + qi)) ^ l.count true *
      ((q ^ 2 + 1 + qi ^ 2) * qi ^ l.count false + (-1) ^ l.length * q ^ l.count false) := by
  rw [volume, tracedVolume_closed q qi z hq hz, (prod_neutron h2 l).1, (prod_neutron h2 l).2]
  ring

end Nucleus

section Sign

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {q qi z half : S}

private theorem inv_facts (h1 : 1 < q) (hq : q * qi = 1) : 0 < qi ∧ qi < 1 := by
  have h0 : 0 < qi := by
    by_contra h
    nlinarith [mul_nonneg (by linarith : (0 : S) ≤ q) (by linarith : (0 : S) ≤ -qi)]
  exact ⟨h0, by nlinarith⟩

private theorem half_pos' (h2 : 2 * half = 1) : 0 < half := by linarith

/-- The traced volume of a proton is positive for every `q > 1`. -/
theorem volume_proton_pos (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (l : List Bool) : 0 < volume q qi z half true l := by
  obtain ⟨hi, hi1⟩ := inv_facts h1 hq
  have hh := half_pos' h2
  have hs : 0 < q + qi := by linarith
  have hqp : 1 ≤ q ^ l.count true := one_le_pow₀ h1.le
  have hip : qi ^ l.count true ≤ 1 := pow_le_one₀ hi.le hi1.le
  have hip0 : 0 < qi ^ l.count true := pow_pos hi _
  have hpos : 0 < (q ^ 2 + 1 + qi ^ 2) * q ^ l.count true +
      (-1) ^ l.length * qi ^ l.count true := by
    have h3 : 1 < q ^ 2 + 1 + qi ^ 2 := by nlinarith [pow_pos hi 2]
    have h4 : 1 < (q ^ 2 + 1 + qi ^ 2) * q ^ l.count true := by nlinarith
    rcases neg_one_pow_eq_or S l.length with h | h <;> rw [h] <;> linarith
  have := volume_proton hq hz h2 l
  exact pos_of_mul_pos_right (this ▸ mul_pos (pow_pos (mul_pos hh hs) _) hpos) (pow_pos hs 2).le

/-- **The sign of the traced volume of a neutron.** With `k` nucleons after it, `n` of them
neutrons, the volume is a positive factor times `[3] + (-1)ᵏ q²ⁿ`. -/
theorem volume_neutron_sign (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (l : List Bool) :
    ∃ c : S, 0 < c ∧ (q + qi) ^ 2 * volume q qi z half false l =
      c * (q ^ 2 + 1 + qi ^ 2 + (-1) ^ l.length * q ^ (2 * l.count false)) := by
  obtain ⟨hi, -⟩ := inv_facts h1 hq
  refine ⟨(half * (q + qi)) ^ l.count true * qi ^ l.count false,
    mul_pos (pow_pos (mul_pos (half_pos' h2) (by linarith)) _) (pow_pos hi _), ?_⟩
  have e : qi ^ l.count false * q ^ (2 * l.count false) = q ^ l.count false := by
    rw [two_mul, pow_add, ← mul_assoc, ← mul_pow, mul_comm qi, hq, one_pow, one_mul]
  rw [volume_neutron hq hz h2 l]
  linear_combination (-(half * (q + qi)) ^ l.count true * (-1) ^ l.length) * e

theorem volume_neutron_pos_iff (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (l : List Bool) :
    0 < volume q qi z half false l ↔
      0 < q ^ 2 + 1 + qi ^ 2 + (-1) ^ l.length * q ^ (2 * l.count false) := by
  obtain ⟨c, hc, he⟩ := volume_neutron_sign h1 hq hz h2 l
  have hs : 0 < (q + qi) ^ 2 := pow_pos (by linarith [(inv_facts h1 hq).1]) 2
  rw [← mul_pos_iff_of_pos_left hs, he, mul_pos_iff_of_pos_left hc]

/-- A neutron followed by an even number of nucleons has positive traced volume. -/
theorem volume_neutron_pos_of_even (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (l : List Bool) (hl : Even l.length) :
    0 < volume q qi z half false l := by
  rw [volume_neutron_pos_iff h1 hq hz h2, hl.neg_one_pow]
  have : 0 < q := by linarith
  positivity

/-- A nucleus of protons only has positive Skein polynomial, however many there are. -/
theorem skein_protons_pos (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (A : ℕ) : 0 < skein q qi z half (List.replicate A true) := by
  induction A with
  | zero => simp [skein]
  | succ A ih => exact mul_pos (volume_proton_pos h1 hq hz h2 _) ih

/-- The alternating filling, proton first: `m` pairs (proton, neutron) followed by `t`. -/
def alternating (t : List Bool) : ℕ → List Bool
  | 0 => t
  | m + 1 => true :: false :: alternating t m

theorem alternating_length (t : List Bool) (m : ℕ) :
    (alternating t m).length = 2 * m + t.length := by
  induction m with
  | zero => simp [alternating]
  | succ m ih => simp [alternating, ih]; ring

theorem alternating_count (t : List Bool) (m : ℕ) :
    (alternating t m).count false = m + t.count false := by
  induction m with
  | zero => simp [alternating]
  | succ m ih => simp [alternating, ih]; ring

/-- The alternating filling with an even number of nucleons has positive Skein polynomial for
every `q > 1`. -/
theorem skein_even_pos (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (m : ℕ) : 0 < skein q qi z half (alternating [] m) := by
  induction m with
  | zero => simp [skein, alternating]
  | succ m ih =>
    refine mul_pos (volume_proton_pos h1 hq hz h2 _)
      (mul_pos (volume_neutron_pos_of_even h1 hq hz h2 _ ?_) ih)
    simp [alternating_length]

/-- **The alternating filling with `2m + 1` nucleons.** Its Skein polynomial is a positive factor
times `∏_{n < m} ([3] - q²ⁿ)`. -/
theorem skein_odd_sign (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (m : ℕ) : ∃ c : S, 0 < c ∧
      (q + qi) ^ (2 * m) * skein q qi z half (alternating [true] m) =
        c * ∏ n ∈ Finset.range m, (q ^ 2 + 1 + qi ^ 2 - q ^ (2 * n)) := by
  induction m with
  | zero => exact ⟨1, one_pos, by simp [skein, alternating, volume_nil]⟩
  | succ m ih =>
    obtain ⟨c, hc, he⟩ := ih
    obtain ⟨c', hc', he'⟩ := volume_neutron_sign h1 hq hz h2 (alternating [true] m)
    have ho : (-1 : S) ^ (alternating [true] m).length = -1 := by
      rw [alternating_length]; simp [pow_succ, pow_mul]
    rw [ho, alternating_count] at he'
    simp only [List.count_cons, List.count_nil, add_zero, beq_iff_eq, Bool.true_eq_false,
      if_false] at he'
    refine ⟨volume q qi z half true (false :: alternating [true] m) * c' * c,
      mul_pos (mul_pos (volume_proton_pos h1 hq hz h2 _) hc') hc, ?_⟩
    rw [Finset.prod_range_succ, alternating, skein, skein]
    linear_combination
      volume q qi z half true (false :: alternating [true] m) *
          ((q + qi) ^ (2 * m) * skein q qi z half (alternating [true] m)) * he' +
        volume q qi z half true (false :: alternating [true] m) *
          (c' * (q ^ 2 + 1 + qi ^ 2 + -1 * q ^ (2 * m))) * he

theorem skein_odd_pos_iff (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (m : ℕ) :
    0 < skein q qi z half (alternating [true] m) ↔
      0 < ∏ n ∈ Finset.range m, (q ^ 2 + 1 + qi ^ 2 - q ^ (2 * n)) := by
  obtain ⟨c, hc, he⟩ := skein_odd_sign h1 hq hz h2 m
  have hs : 0 < (q + qi) ^ (2 * m) := pow_pos (by linarith [(inv_facts h1 hq).1]) _
  rw [← mul_pos_iff_of_pos_left hs, he, mul_pos_iff_of_pos_left hc]

private theorem first_factors (h1 : 1 < q) (hq : q * qi = 1) :
    0 < q ^ 2 + 1 + qi ^ 2 - q ^ (2 * 0) ∧ 0 < q ^ 2 + 1 + qi ^ 2 - q ^ (2 * 1) := by
  have := pow_pos (inv_facts h1 hq).1 2
  have h0 : 0 < q := by linarith
  constructor
  · have : 0 < q ^ 2 := pow_pos h0 2
    simp; linarith
  · simp; linarith

/-- With at most five nucleons the alternating filling has positive Skein polynomial. -/
theorem skein_odd_small_pos (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) (m : ℕ) (hm : m ≤ 2) :
    0 < skein q qi z half (alternating [true] m) := by
  rw [skein_odd_pos_iff h1 hq hz h2]
  obtain ⟨f0, f1⟩ := first_factors h1 hq
  interval_cases m
  · simp
  · rw [Finset.prod_range_one]; exact f0
  · rw [Finset.prod_range_succ, Finset.prod_range_one]; exact mul_pos f0 f1

/-- **Seven nucleons.** The alternating filling with seven nucleons has positive Skein polynomial
exactly when `q⁴ < q² + 1 + q⁻²`. -/
theorem skein_seven_pos_iff (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) :
    0 < skein q qi z half (alternating [true] 3) ↔ q ^ 4 < q ^ 2 + 1 + qi ^ 2 := by
  obtain ⟨f0, f1⟩ := first_factors h1 hq
  rw [skein_odd_pos_iff h1 hq hz h2, Finset.prod_range_succ, Finset.prod_range_succ,
    Finset.prod_range_one, mul_pos_iff_of_pos_left (mul_pos f0 f1), sub_pos]

/-- **Statement of `prop:skein-polynomial-sign`.** -/
theorem skein_sign (h1 : 1 < q) (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (h2 : 2 * half = 1) :
    (∀ l : List Bool,
      (q + qi) ^ 2 * volume q qi z half true l = (half * (q + qi)) ^ l.count false *
        ((q ^ 2 + 1 + qi ^ 2) * q ^ l.count true + (-1) ^ l.length * qi ^ l.count true) ∧
      (q + qi) ^ 2 * volume q qi z half false l = (half * (q + qi)) ^ l.count true *
        ((q ^ 2 + 1 + qi ^ 2) * qi ^ l.count false + (-1) ^ l.length * q ^ l.count false)) ∧
    (∀ l : List Bool, 0 < volume q qi z half true l ∧
      (0 < volume q qi z half false l ↔
        0 < q ^ 2 + 1 + qi ^ 2 + (-1) ^ l.length * q ^ (2 * l.count false))) ∧
    (∀ m : ℕ, 0 < skein q qi z half (List.replicate m true) ∧
      0 < skein q qi z half (alternating [] m) ∧
      (0 < skein q qi z half (alternating [true] m) ↔
        0 < ∏ n ∈ Finset.range m, (q ^ 2 + 1 + qi ^ 2 - q ^ (2 * n)))) ∧
    (∀ m ≤ 2, 0 < skein q qi z half (alternating [true] m)) ∧
    (0 < skein q qi z half (alternating [true] 3) ↔ q ^ 4 < q ^ 2 + 1 + qi ^ 2) :=
  ⟨fun l => ⟨volume_proton hq hz h2 l, volume_neutron hq hz h2 l⟩,
    fun l => ⟨volume_proton_pos h1 hq hz h2 l, volume_neutron_pos_iff h1 hq hz h2 l⟩,
    fun m => ⟨skein_protons_pos h1 hq hz h2 m, skein_even_pos h1 hq hz h2 m,
      skein_odd_pos_iff h1 hq hz h2 m⟩,
    fun m hm => skein_odd_small_pos h1 hq hz h2 m hm, skein_seven_pos_iff h1 hq hz h2⟩

end Sign

end QOU.MassTheory.SkeinSign
