import Mathlib.Tactic
import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import QOU.Nuclear.CrossingStrandBondRange

/-!
# The strand-pair range and the nuclear spacing (named choice N47)

Chain recurrence over a commutative ring `K` with loop value `δ`: `f(n+2) = δ f(n+1) - f(n)`.

1. Over `K`: the product of two solutions satisfies the recurrence with loop value `δ² - 2` up to a
   constant, the invariant pairing of the two solutions; it is a solution iff that constant is `0`.
2. Over `K_q`: the `m`-th power of the decaying Green's function of the chain is the decaying
   Green's function with root `q⁻ᵐ`; its loop value `s_m(δ)` lies in `K`, and its source is
   multiplied by `u_m(δ)`.
3. Over an ordered commutative ring: a bond of `k` strands reaches at `a` the amplitude which one
   strand reaches at `ℓ` iff `k a = ℓ`; so `2a = ℓ` holds iff the bond has two strands.
4. The ratio `a/d` is free: models with one geometry and any two lengths. The number `1/3` is
   `1/n` for the regular `n`-simplex and for the mean of an exponential density in dimension `n`.

Ring-first: no fields, no division, no measured value.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2NuclearLengthStrandPair

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata AetherExt

section VacuumRing

variable {K : Type*} [CommRing K]

/-- `f` solves the source-free chain equation with loop value `δ`. -/
def Solves (δ : K) (f : ℕ → K) : Prop := ∀ n, f (n + 2) = δ * f (n + 1) - f n

/-- The invariant pairing of two sequences at `n` (polarisation of `2(x² - δxy + y²)`). -/
def pairing (δ : K) (f g : ℕ → K) (n : ℕ) : K :=
  2 * (f n * g n) + 2 * (f (n + 1) * g (n + 1)) - δ * (f (n + 1) * g n + f n * g (n + 1))

/-- The pairing of two solutions does not depend on `n`. -/
theorem pairing_const {δ : K} {f g : ℕ → K} (hf : Solves δ f) (hg : Solves δ g) (n : ℕ) :
    pairing δ f g n = pairing δ f g 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [← ih]
    simp only [pairing]
    rw [hf n, hg n]
    ring

/-- **Product of two solutions, over the vacuum ring.** It satisfies the recurrence with loop value
`δ² - 2` up to the constant `pairing δ f g 0`, and is a solution iff that constant vanishes. -/
theorem product_recurrence {δ : K} {f g : ℕ → K} (hf : Solves δ f) (hg : Solves δ g) :
    (∀ n, f (n + 2) * g (n + 2)
        = (δ ^ 2 - 2) * (f (n + 1) * g (n + 1)) - f n * g n + pairing δ f g 0) ∧
      (Solves (δ ^ 2 - 2) (fun n => f n * g n) ↔ pairing δ f g 0 = 0) := by
  have key : ∀ n, f (n + 2) * g (n + 2)
      = (δ ^ 2 - 2) * (f (n + 1) * g (n + 1)) - f n * g n + pairing δ f g 0 := by
    intro n
    rw [← pairing_const hf hg n, hf n, hg n]
    simp only [pairing]
    ring
  refine ⟨key, fun h => ?_, fun h n => ?_⟩
  · have h0 := h 0
    have k0 := key 0
    simp only at h0
    linear_combination h0 - k0
  · have := key n
    rw [h, add_zero] at this
    exact this

/-- The condition is needed: the solution `u_n(δ)` of the vacuum ring has pairing `2` with
itself, so its square solves the `δ² - 2` recurrence iff `2 = 0`. -/
theorem chebU_square_not_solution (δ : K) :
    Solves δ (chebU δ) ∧
      (Solves (δ ^ 2 - 2) (fun n => chebU δ n * chebU δ n) ↔ (2 : K) = 0) := by
  have h : Solves δ (chebU δ) := fun _ => rfl
  refine ⟨h, ?_⟩
  rw [(product_recurrence h h).2]
  simp [pairing, chebU]

/-- **Decaying and growing solutions.** With `q qi = 1`, `δ = q + qi`: both powers solve; two
decaying solutions have pairing `0`; a decaying and a growing one have pairing `-h²`. -/
theorem pairing_of_roots {q qi : K} (hq : q * qi = 1) :
    Solves (q + qi) (fun n => qi ^ n) ∧ Solves (q + qi) (fun n => q ^ n) ∧
      pairing (q + qi) (fun n => qi ^ n) (fun n => qi ^ n) 0 = 0 ∧
      pairing (q + qi) (fun n => qi ^ n) (fun n => q ^ n) 0 = -(q - qi) ^ 2 := by
  refine ⟨fun n => ?_, fun n => ?_, ?_, ?_⟩
  · simp only [pow_succ]
    linear_combination (-(qi ^ n)) * hq
  · simp only [pow_succ]
    linear_combination (-(q ^ n)) * hq
  · simp only [pairing, pow_zero, zero_add, pow_one]
    linear_combination (-2) * hq
  · simp only [pairing, pow_zero, zero_add, pow_one]
    linear_combination (-2) * hq

end VacuumRing

section Greens

variable {S : Type*} [CommRing S]

/-- The decaying profile `n ↦ rⁿ` on the two-sided chain, `r^|n|`. -/
def profile (r : S) (n : ℤ) : S := r ^ n.natAbs

/-- The chain operator with loop value `D`: `f(n+1) + f(n-1) - D f(n)`. -/
def chainOp (D : S) (f : ℤ → S) (n : ℤ) : S := f (n + 1) + f (n - 1) - D * f n

/-- **Green's function of the chain.** With `q qi = 1`, the profile `qi^|n|` is killed by the
operator of loop value `q + qi` off the origin, and has the value `-(q - qi)` at the origin. -/
theorem profile_green {q qi : S} (hq : q * qi = 1) (n : ℤ) :
    chainOp (q + qi) (profile qi) n = if n = 0 then -(q - qi) else 0 := by
  have step : ∀ m : ℕ, qi ^ (m + 2) + qi ^ m - (q + qi) * qi ^ (m + 1) = 0 := by
    intro m
    simp only [pow_succ]
    linear_combination (-(qi ^ m)) * hq
  rcases lt_trichotomy n 0 with h | h | h
  · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = -((m : ℤ) + 1) := ⟨(-n - 1).toNat, by omega⟩
    have e1 : (-((m : ℤ) + 1) + 1).natAbs = m := by omega
    have e2 : (-((m : ℤ) + 1) - 1).natAbs = m + 2 := by omega
    have e3 : (-((m : ℤ) + 1)).natAbs = m + 1 := by omega
    rw [if_neg (by omega)]
    simp only [chainOp, profile, e1, e2, e3]
    linear_combination step m
  · subst h
    simp [chainOp, profile]
  · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = (m : ℤ) + 1 := ⟨(n - 1).toNat, by omega⟩
    have e1 : ((m : ℤ) + 1 + 1).natAbs = m + 2 := by omega
    have e2 : ((m : ℤ) + 1 - 1).natAbs = m := by omega
    have e3 : ((m : ℤ) + 1).natAbs = m + 1 := by omega
    rw [if_neg (by omega)]
    simp only [chainOp, profile, e1, e2, e3]
    linear_combination step m

/-- `s_m` commutes with the embedding of the vacuum ring in the aether ring. -/
theorem chebS_ofBase {K : Type*} [CommRing K] (δ : K) (m : ℕ) :
    chebS (ofBase K δ δ) m = ofBase K δ (chebS δ m) ∧
      chebU (ofBase K δ δ) m = ofBase K δ (chebU δ m) := by
  induction m using Nat.strong_induction_on with
  | h k ih =>
    rcases k with _ | _ | r
    · simpa [chebS, chebU] using (map_ofNat (ofBase K δ) 2).symm
    · simp [chebS, chebU]
    · obtain ⟨a1, b1⟩ := ih (r + 1) (by omega)
      obtain ⟨a0, b0⟩ := ih r (by omega)
      simp only [chebS, chebU, map_sub, map_mul, a1, b1, a0, b0, and_self]

/-- **`m` strands.** In the aether ring over any `(K, δ)`, the `m`-th power of the decaying
Green's function is the decaying profile with root `q⁻ᵐ`. It is the Green's function of the chain
whose loop value `s_m(δ)` lies in the vacuum ring, with source `u_m(δ)` times the source `-h` of
one strand. -/
theorem strand_power_green {K : Type*} [CommRing K] (δ : K) (m : ℕ) (n : ℤ) :
    profile (qiRoot δ) n ^ m = profile (qiRoot δ ^ m) n ∧
      chainOp (ofBase K δ (chebS δ m)) (fun j => profile (qiRoot δ) j ^ m) n
        = if n = 0 then ofBase K δ (chebU δ m) * -(qRoot δ - qiRoot δ) else 0 := by
  have hp : ∀ j : ℤ, profile (qiRoot δ) j ^ m = profile (qiRoot δ ^ m) j := by
    intro j
    simp only [profile, ← pow_mul, mul_comm]
  have rel := aetherExt_defining_relations_and_deck δ 0 (0 : AetherExt K δ)
  have hq : qRoot δ * qiRoot δ = 1 := rel.2.1
  have hδ : qRoot δ + qiRoot δ = ofBase K δ δ := rel.2.2.1
  obtain ⟨hs, _, hu⟩ := cheb_pullback_specialization hq m
  rw [hδ, (chebS_ofBase δ m).1] at hs
  rw [hδ, (chebS_ofBase δ m).2] at hu
  have hqm : qRoot δ ^ m * qiRoot δ ^ m = 1 := by rw [← mul_pow, hq, one_pow]
  refine ⟨hp n, ?_⟩
  rw [funext hp, hs, profile_green hqm n]
  split_ifs
  · linear_combination hu
  · rfl

/-- **Two strands**: loop value `δ² - 2` in the vacuum ring, source `-δh`. -/
theorem strand_pair_green {K : Type*} [CommRing K] (δ : K) (n : ℤ) :
    chainOp (ofBase K δ (δ ^ 2 - 2)) (fun j => profile (qiRoot δ) j ^ 2) n
      = if n = 0 then ofBase K δ δ * -(qRoot δ - qiRoot δ) else 0 := by
  have h := (strand_power_green δ 2 n).2
  have e1 : chebS δ 2 = δ ^ 2 - 2 := by simp only [chebS]; ring
  have e2 : chebU δ 2 = δ := by simp [chebU]
  rwa [e1, e2] at h

end Greens

section Range

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- **Range and number of strands.** Let the amplitude of one strand be multiplicative in the
separation and strictly decreasing. A bond of `k` strands has at `a` the amplitude which one strand
has at `ℓ` iff `k a = ℓ`. -/
theorem strands_iff_range (amp : F → F) (h0 : amp 0 = 1)
    (hadd : ∀ r s, 0 ≤ r → 0 ≤ s → amp (r + s) = amp r * amp s)
    (hanti : ∀ r s, 0 ≤ r → r < s → amp s < amp r)
    {ℓ a : F} (hℓ : 0 ≤ ℓ) (ha : 0 ≤ a) (k : ℕ) :
    amp a ^ k = amp ℓ ↔ (k : F) * a = ℓ := by
  have hpow : ∀ j : ℕ, amp a ^ j = amp ((j : F) * a) := by
    intro j
    induction j with
    | zero => simp [h0]
    | succ j ih =>
      rw [pow_succ, ih, ← hadd _ _ (by positivity) ha]
      congr 1
      push_cast
      ring
  rw [hpow]
  constructor
  · intro h
    rcases lt_trichotomy ((k : F) * a) ℓ with hlt | heq | hgt
    · exact absurd h (hanti _ _ (by positivity) hlt).ne'
    · exact heq
    · exact absurd h (hanti _ _ hℓ hgt).ne
  · intro h
    rw [h]

/-- **`2a = ℓ` says that the bond has two strands.** If `2a = ℓ > 0`, a bond of `k` strands has
range `a` iff `k = 2`. -/
theorem half_range_iff_two_strands (amp : F → F) (h0 : amp 0 = 1)
    (hadd : ∀ r s, 0 ≤ r → 0 ≤ s → amp (r + s) = amp r * amp s)
    (hanti : ∀ r s, 0 ≤ r → r < s → amp s < amp r)
    {ℓ a : F} (hℓ : 0 < ℓ) (h2 : 2 * a = ℓ) (k : ℕ) :
    amp a ^ k = amp ℓ ↔ k = 2 := by
  have ha : 0 < a := by linarith
  rw [strands_iff_range amp h0 hadd hanti hℓ.le ha.le k]
  constructor
  · intro h
    have h3 : ((k : F) - 2) * a = 0 := by linear_combination h - h2
    have h4 := (mul_eq_zero.mp h3).resolve_right ha.ne'
    have h5 : (k : F) = ((2 : ℕ) : F) := by push_cast; linear_combination h4
    exact_mod_cast h5
  · rintro rfl
    exact_mod_cast h2

open QOU.Nuclear.CrossingStrandBondRange in
/-- **The named hypothesis does not fix the range.** Any instance at `ℓ` gives, with the same
amplitude, an instance at every multiple `(m+1)ℓ`; and the squared amplitude is again an instance at
the same `ℓ`. -/
theorem hypothesis_does_not_fix_range {ℓ : F} (h : CrossingStrandBondRangeHypothesis F ℓ)
    (m : ℕ) :
    (∃ h' : CrossingStrandBondRangeHypothesis F ((m + 1) • ℓ), h'.amp = h.amp) ∧
      (∃ h' : CrossingStrandBondRangeHypothesis F ℓ, h'.amp = fun r => h.amp r ^ 2) := by
  have hl := h.amp_pos ℓ h.lam_pos.le
  refine ⟨⟨⟨h.amp, nsmul_pos h.lam_pos (by omega), h.amp_zero, h.amp_add, h.amp_pos,
      amp_range_pow_lt_one (h := h) (m + 1) (by omega)⟩, rfl⟩,
    ⟨⟨fun r => h.amp r ^ 2, h.lam_pos, by simp [h.amp_zero], ?_,
      fun r hr => pow_pos (h.amp_pos r hr) 2,
      pow_lt_one₀ hl.le h.amp_lam_lt_one (by norm_num)⟩, rfl⟩⟩
  intro r s hr hs
  simp only [h.amp_add r s hr hs]
  ring

end Range

section Thirds

variable {K : Type*} [CommRing K]

/-- `n+1` times the vector from the centroid of the standard `n`-simplex `e_0, …, e_n` to the vertex
`e_0`. -/
def toVertex (K : Type*) [CommRing K] (n : ℕ) : Fin (n + 1) → K := Fin.cons (n : K) fun _ => -1

/-- `n(n+1)` times the vector from the centroid of the standard `n`-simplex to the centroid of the
face opposite `e_0`. -/
def toFace (K : Type*) [CommRing K] (n : ℕ) : Fin (n + 1) → K := Fin.cons (-(n : K)) fun _ => 1

/-- **Regular `n`-simplex.** Let `R2`, `r2` be the squared circumradius and inradius of the standard
simplex (squared edge `2`), scaled by `t`, so that the squared edge is `e = 2t`. Then `n² r2 = R2`
(ratio `1/n`), while against the edge `2(n+1) R2 = n e` and `2n(n+1) r2 = e`. The integer
`n(n+1)` is assumed to be a unit of `K`. -/
theorem simplex_radii (n : ℕ) (t e R2 r2 : K) (he : e = 2 * t)
    (hu : IsUnit ((n : K) * (n + 1)))
    (hR : ((n : K) + 1) ^ 2 * R2 = t * ∑ i, toVertex K n i ^ 2)
    (hr : ((n : K) * (n + 1)) ^ 2 * r2 = t * ∑ i, toFace K n i ^ 2) :
    (n : K) ^ 2 * r2 = R2 ∧ 2 * ((n : K) + 1) * R2 = n * e ∧ 2 * ((n : K) * (n + 1)) * r2 = e := by
  have s1 : ∑ i, toVertex K n i ^ 2 = (n : K) * (n + 1) := by
    simp [toVertex, Fin.sum_univ_succ]; ring
  have s2 : ∑ i, toFace K n i ^ 2 = (n : K) * (n + 1) := by
    simp [toFace, Fin.sum_univ_succ]; ring
  rw [s1] at hR
  rw [s2] at hr
  have hn1 : IsUnit ((n : K) + 1) := isUnit_of_mul_isUnit_right hu
  have a1 : ((n : K) + 1) * R2 = t * n := hn1.mul_left_cancel (by linear_combination hR)
  have a2 : ((n : K) * (n + 1)) * r2 = t := hu.mul_left_cancel (by linear_combination hr)
  refine ⟨hn1.mul_left_cancel ?_, ?_, ?_⟩
  · linear_combination (n : K) * a2 - a1
  · linear_combination 2 * a1 - (n : K) * he
  · linear_combination 2 * a2 - he

/-- **The simplex does not give `d = n a`.** The spacing `d` is the edge. If the range `a` were the
inradius of the simplex with edge `d`, then `d² = 2n(n+1)a²`, and `d = n a` would force
`n(n+2)a² = 0`; for `n = 3`, `15a² = 0`. -/
theorem inradius_reading_fails (n : ℕ) (a d : K) (h : 2 * ((n : K) * (n + 1)) * a ^ 2 = d ^ 2)
    (hd : d = n * a) : (n : K) * (n + 2) * a ^ 2 = 0 := by
  subst hd
  linear_combination h

/-- **Radial moments.** Let `M j` be the moments `∫ rʲ e^{-r/a} dr`, given by integration by parts
`M(j+1) = (j+1) a M(j)`. The mean separation `d` for the radial weight `rʲ` is `(j+1)a`. In dimension
`n = j+1` the density `e^{-r/a}` has weight `r^{n-1}` and mean `n a`; the density `e^{-r/a}/r` has
weight `r^{n-2}` and mean `(n-1)a`. -/
theorem mean_separation (a d : K) (M : ℕ → K) (hM : ∀ j, M (j + 1) = ((j : K) + 1) * a * M j)
    (j : ℕ) (hj : M j ∈ nonZeroDivisors K) (hd : d * M j = M (j + 1)) : d = ((j : K) + 1) * a := by
  rw [hM j] at hd
  have h0 : (d - ((j : K) + 1) * a) * M j = 0 := by linear_combination hd
  exact sub_eq_zero.mp ((mem_nonZeroDivisors_iff_right.mp hj) _ h0)

/-- What the paper states about the nuclear lengths besides the value of `d/a`: the pion length
`ℓ m = ħc`; a bond of two strands, `2a = ℓ`; the spacing `d` is the edge of the regular tetrahedron
with squared circumradius `R2` and squared inradius `r2`; one strand has over one spacing a decay
factor `t` with inverse `u`, and loop value `δ`. -/
structure NuclearLengths (K : Type*) [CommRing K] (hc m ℓ a d R2 r2 δ t u : K) : Prop where
  compton : ℓ * m = hc
  two_strands : 2 * a = ℓ
  circumradius : 8 * R2 = 3 * d ^ 2
  inradius : 24 * r2 = d ^ 2
  radii : 9 * r2 = R2
  unit : t * u = 1
  loop : δ = t + u

/-- **The ratio is free.** For every commutative ring, every `a`, every mass `m`, every edge `12x`
and every unit `t` there is a model. The range and the spacing are not related by the axioms. -/
theorem NuclearLengths.exists_model (m a x t u : K) (ht : t * u = 1) :
    NuclearLengths K (2 * a * m) m (2 * a) a (12 * x) (54 * x ^ 2) (6 * x ^ 2) (t + u) t u :=
  ⟨rfl, rfl, by ring, by ring, by ring, ht, rfl⟩

/-- **Independence of `d = 3a`.** Over `ℤ`, two models with one tetrahedron, one spacing and one loop
value: in the first `d = 3a`, in the second `d = 2a`. A third model has the pion length, range and mass of the
first and `d = 6a`. -/
theorem ratio_independent :
    (∃ hc m ℓ a d R2 r2 δ t u : ℤ, NuclearLengths ℤ hc m ℓ a d R2 r2 δ t u ∧ 0 < a ∧ d = 3 * a ∧
      (∃ hc' ℓ' a' : ℤ, NuclearLengths ℤ hc' m ℓ' a' d R2 r2 δ t u ∧ 0 < a' ∧ d = 2 * a') ∧
      (∃ d' R2' r2' : ℤ, NuclearLengths ℤ hc m ℓ a d' R2' r2' δ t u ∧ d' = 6 * a)) :=
  ⟨8, 1, 8, 4, 12, 54, 6, 2, 1, 1, by constructor <;> norm_num, by norm_num, by norm_num,
    ⟨12, 12, 6, by constructor <;> norm_num, by norm_num, by norm_num⟩,
    ⟨24, 216, 24, by constructor <;> norm_num, by norm_num⟩⟩

end Thirds

end QOU.PreTranscription.T2NuclearLengthStrandPair

