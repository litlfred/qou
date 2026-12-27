import QOU.Nuclear.GluonVertexPurePower
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NoncommRing

/-!
# The nucleon core has least full-trace action with no gluon

Three quark strands carry the core `V³`, `V = σ₀σ₁⁻¹`, and are joined to `g` octets (gluons) so that the
whole is colourless. The full trace, summed over all ways to do so, is

`S g = m₁ g · χ₍₁³₎(V³) + m₂ g · χ₍₂,₁₎(V³) + m₃ g · χ₍₃₎(V³)`,

with `m₁, m₂, m₃` the numbers of ways for the colour blocks `(1³)`, `(2,1)`, `(3)`.

* `chi_core`: `χ₍₂,₁₎(V³) = 2 - 3h⁴ - h⁶`, `h = q - q⁻¹`, over a commutative ring.
* `no_gluon_least`: `S 0 < S g` for `g ≥ 1`, if `m = (1,0,0)` at `g = 0`, `m₂ g ≥ 1` for `g ≥ 1`, and `3h⁴ + h⁶ < 1`.
* `small_step`: `3h⁴ + h⁶ < 1` holds for `1 ≤ q ≤ 7/5`.
* `core_strictMono`: for `1 ≤ q ≤ 7/5` the action of the core rises strictly with every gluon.
* `wordAction_lt_succ`: from one gluon on this holds for every word with non-negative block characters.
* `iter_equivariant`, `iter_ne_zero`: the iterated commutator is a non-zero conjugation-equivariant map from `g ≥ 1`
  octets to the octet, over any ring that has `[x, y] = y ≠ 0`. This is the reason for `m₂ g ≥ 1` at `q = 1`.
* `ways`: the numbers from the standard rule for tensoring an `SU(3)` module with the octet. The rule is the
  definition here. It is not derived from representations.

* `activate_raises`: with a fixed number of strands, the same order by the number of active pairs.
* `loop_activates`, `activation_strength`: a braid turns an inactive pair into an active one, so no strand is created.

Not proved here: that `S` is the categorical trace of the paper, and that the numbers of ways are the same
for generic `q` as at `q = 1`. No measured value is used.
-/

namespace QOU.NoGluonLeastAction

open QOU.QBeta.GluonVertexPurePower

section Ring
variable {R : Type*} [CommRing R]

/-- The step `h = q - q⁻¹`. -/
noncomputable def step (q : R) : R := q - Ring.inverse q

/-- **The core's character on the octet block.** `s q 3` is the trace of `V³` on `(2,1)`. -/
theorem chi_core {q : R} (hq : IsUnit q) : s q 3 = 2 - 3 * step q ^ 4 - step q ^ 6 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have ht : t q = -(1 + step q ^ 2) := by
    unfold t step
    linear_combination (-2 : R) * h1
  rw [s_three hq, ht]; ring

/-- The full trace of the core with `g` gluons. On `(1³)` and `(3)` the core acts as `1`. -/
noncomputable def action (q : R) (m₁ m₂ m₃ : ℕ → ℕ) (g : ℕ) : R :=
  m₁ g + m₂ g * s q 3 + m₃ g

end Ring

section Ordered
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **No gluon has the least action.** -/
theorem no_gluon_least {q : R} (hq : IsUnit q) (hs : 3 * step q ^ 4 + step q ^ 6 < 1)
    {m₁ m₂ m₃ : ℕ → ℕ} (h₁ : m₁ 0 = 1) (h₂ : m₂ 0 = 0) (h₃ : m₃ 0 = 0)
    (hoct : ∀ g, 1 ≤ g → 1 ≤ m₂ g) {g : ℕ} (hg : 1 ≤ g) :
    action q m₁ m₂ m₃ 0 < action q m₁ m₂ m₃ g := by
  have hc : 1 < s q 3 := by rw [chi_core hq]; linarith
  have h2 : (1 : R) ≤ m₂ g := by exact_mod_cast hoct g hg
  have p1 : (0 : R) ≤ m₁ g := Nat.cast_nonneg _
  have p3 : (0 : R) ≤ m₃ g := Nat.cast_nonneg _
  have : s q 3 ≤ m₂ g * s q 3 := le_mul_of_one_le_left (by linarith) h2
  simp only [action, h₁, h₂, h₃, Nat.cast_one, Nat.cast_zero, zero_mul, add_zero]
  linarith

/-- The condition holds for `1 ≤ q ≤ 7/5`. -/
theorem small_step {q : R} (hq : IsUnit q) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) :
    3 * step q ^ 4 + step q ^ 6 < 1 := by
  set p := Ring.inverse q with hp
  have hqp : q * p = 1 := Ring.mul_inverse_cancel q hq
  have hq0 : 0 < q := by linarith
  have hp0 : 0 < p := by
    by_contra hn
    have := mul_nonpos_of_nonneg_of_nonpos hq0.le (not_lt.mp hn)
    linarith
  have hp1 : p ≤ 1 := by nlinarith
  have hp7 : 5 ≤ 7 * p := by nlinarith
  have e : step q = q - p := rfl
  have l0 : 0 ≤ step q := by rw [e]; linarith
  have l1 : 35 * step q ≤ 24 := by rw [e]; linarith
  have x0 : 0 ≤ step q ^ 2 := sq_nonneg _
  have x1 : 1225 * step q ^ 2 ≤ 576 := by nlinarith
  have x2 : 2 * step q ^ 2 ≤ 1 := by linarith
  have y1 : 4 * step q ^ 4 ≤ 1 := by nlinarith
  have z1 : 8 * step q ^ 6 ≤ 1 := by
    have : step q ^ 6 = step q ^ 2 * step q ^ 4 := by ring
    have h4 : 0 ≤ step q ^ 4 := by positivity
    nlinarith
  linarith

end Ordered

/-! ### Why the octet block is always present once there is a gluon -/

section Octet
variable {A : Type*} [Ring A]

/-- The iterated commutator `[x₁, [x₂, … [x_k, y]]]`: `k + 1` octets to one. -/
def iter (y : A) : List A → A
  | [] => y
  | x :: l => x * iter y l - iter y l * x

/-- Every additive functional that is blind to the order of a product, and is zero on `y`, is zero on the result. So a
traceless `y` gives a traceless result, an octet element. -/
theorem blind_iter {M : Type*} [AddCommGroup M] (t : A →+ M) (ht : ∀ a b, t (a * b) = t (b * a)) {y : A}
    (hy : t y = 0) : ∀ l, t (iter y l) = 0
  | [] => hy
  | x :: l => by rw [iter, map_sub, ht x, sub_self]

/-- It commutes with every change of colour basis. -/
theorem iter_equivariant {u v : A} (h : v * u = 1) (y : A) :
    ∀ l, iter (u * y * v) (l.map fun x => u * x * v) = u * iter y l * v
  | [] => rfl
  | x :: l => by
    have key : ∀ a b : A, u * a * v * (u * b * v) = u * (a * b) * v := by
      intro a b
      calc u * a * v * (u * b * v) = u * a * (v * u) * b * v := by simp only [mul_assoc]
        _ = u * (a * b) * v := by rw [h, mul_one]; simp only [mul_assoc]
    simp only [List.map_cons, iter, iter_equivariant h y l, key]
    rw [mul_sub, sub_mul]

/-- If `[x, y] = y`, commuting with `x` any number of times gives `y` back. -/
theorem iter_replicate {x y : A} (h : x * y - y * x = y) (k : ℕ) : iter y (List.replicate k x) = y := by
  induction k with
  | zero => rfl
  | succ k ih => rw [List.replicate_succ, iter, ih, h]

/-- **For every number `k + 1 ≥ 1` of octets the map is not zero**, given `x` and `y ≠ 0` with `[x, y] = y`. Two octet
elements do this: `x` diagonal with entries `1, 0, -1`, and `y` the unit in row one and column two. -/
theorem iter_ne_zero {x y : A} (h : x * y - y * x = y) (hy : y ≠ 0) (k : ℕ) :
    iter y (List.replicate k x) ≠ 0 := by
  rwa [iter_replicate h]

end Octet

/-! ### The numbers of ways, from the standard octet rule -/

/-- Multiplicity of the `SU(3)` module with highest weight `(a, b)` in `g` octets. -/
def ways : ℕ → ℕ → ℕ → ℕ
  | 0, a, b => if a = 0 ∧ b = 0 then 1 else 0
  | g + 1, a, b =>
    ((if a = 0 then 0 else 1) + (if b = 0 then 0 else 1)) * ways g a b + ways g (a + 1) (b + 1)
      + (if 1 ≤ a ∧ 1 ≤ b then ways g (a - 1) (b - 1) else 0)
      + (if 2 ≤ a then ways g (a - 2) (b + 1) else 0) + (if 2 ≤ b then ways g (a + 1) (b - 2) else 0)
      + (if 1 ≤ a then ways g (a - 1) (b + 2) else 0) + (if 1 ≤ b then ways g (a + 2) (b - 1) else 0)

/-- Blocks `(1³)`, `(2,1)`, `(3)` need the singlet, the octet and the conjugate ten. -/
theorem ways_table :
    (List.range 5).map (fun g => (ways g 0 0, ways g 1 1, ways g 0 3)) =
      [(1, 0, 0), (0, 1, 0), (1, 2, 1), (2, 8, 4), (8, 32, 20)] := by decide +kernel

theorem ways_octet_pos : ∀ g, 1 ≤ g → 1 ≤ ways g 1 1
  | 1, _ => by decide
  | g + 2, _ => by
    have ih := ways_octet_pos (g + 1) (by omega)
    rw [ways]; simp only [one_ne_zero, if_false]; omega

/-- **With the standard numbers of ways, no gluon is least for `1 ≤ q ≤ 7/5`.** -/
theorem no_gluon_least_standard {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : IsUnit q) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) {g : ℕ} (hg : 1 ≤ g) :
    action q (ways · 0 0) (ways · 1 1) (ways · 0 3) 0 <
      action q (ways · 0 0) (ways · 1 1) (ways · 0 3) g :=
  no_gluon_least hq (small_step hq h1 h2) (by decide) (by decide) (by decide) ways_octet_pos hg

/-! ### Excited states: the action grows with every further gluon -/

/-- A colourless state with `g + 1` octets comes from an octet state with `g`. -/
theorem ways_singlet_succ (g : ℕ) : ways (g + 1) 0 0 = ways g 1 1 := by simp [ways]

theorem ways_octet_succ (g : ℕ) : 2 * ways g 1 1 + ways g 0 0 ≤ ways (g + 1) 1 1 := by
  simp [ways]; omega

theorem ways_ten_succ (g : ℕ) : ways g 0 3 + ways g 1 1 ≤ ways (g + 1) 0 3 := by
  simp [ways]; omega

theorem ways_singlet_lt_octet : ∀ g, 1 ≤ g → ways g 0 0 < ways g 1 1
  | g + 1, _ => by
    rw [ways_singlet_succ]
    have h := ways_octet_succ g
    rcases Nat.eq_zero_or_pos g with rfl | hg
    · decide
    · have := ways_octet_pos g hg; omega

section Excited
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Full trace of a word with block characters `1, c, d` on `(1³), (2,1), (3)`, and `g` gluons. -/
def wordAction (c d : R) (g : ℕ) : R := ways g 0 0 + ways g 1 1 * c + ways g 0 3 * d

/-- **From one gluon on, each further gluon raises the action, for every word that passes positivity.** -/
theorem wordAction_lt_succ {c d : R} (hc : 0 ≤ c) (hd : 0 ≤ d) {g : ℕ} (hg : 1 ≤ g) :
    wordAction c d g < wordAction c d (g + 1) := by
  have e1 : ((ways (g + 1) 0 0 : ℕ) : R) = ways g 1 1 := by rw [ways_singlet_succ]
  have e2 : (2 * ways g 1 1 + ways g 0 0 : R) ≤ ways (g + 1) 1 1 := by exact_mod_cast ways_octet_succ g
  have e3 : (ways g 0 3 + ways g 1 1 : R) ≤ ways (g + 1) 0 3 := by exact_mod_cast ways_ten_succ g
  have e4 : (ways g 0 0 : R) < ways g 1 1 := by exact_mod_cast ways_singlet_lt_octet g hg
  have n1 : (0 : R) ≤ ways g 0 0 := Nat.cast_nonneg _
  have n2 : (0 : R) ≤ ways g 1 1 := Nat.cast_nonneg _
  have f2 := mul_le_mul_of_nonneg_right e2 hc
  have f3 := mul_le_mul_of_nonneg_right e3 hd
  have g1 := mul_nonneg n1 hc
  have g2 := mul_nonneg n2 hc
  have g3 := mul_nonneg n2 hd
  unfold wordAction
  rw [e1]
  nlinarith

omit [IsStrictOrderedRing R] in
/-- **The first gluon raises the action exactly when `c > 1`.** -/
theorem wordAction_zero_lt_one_iff (c d : R) : wordAction c d 0 < wordAction c d 1 ↔ 1 < c := by
  have h0 : wordAction c d 0 = 1 := by simp [wordAction, ways]
  have h1 : wordAction c d 1 = c := by simp [wordAction, ways]
  rw [h0, h1]

theorem wordAction_strictMono {c d : R} (hc : 1 < c) (hd : 0 ≤ d) : StrictMono (wordAction c d) := by
  refine strictMono_nat_of_lt_succ fun g => ?_
  rcases Nat.eq_zero_or_pos g with rfl | hg
  · exact (wordAction_zero_lt_one_iff c d).2 hc
  · exact wordAction_lt_succ (by linarith) hd hg

/-- **For the core, the states are ordered by the number of gluons**, for `1 ≤ q ≤ 7/5`: the lowest has none,
the first excited one has one, and so on. -/
theorem core_strictMono {q : R} (hq : IsUnit q) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) :
    StrictMono (wordAction (s q 3) 1) :=
  wordAction_strictMono (by rw [chi_core hq]; linarith [small_step hq h1 h2]) zero_le_one

end Excited

/-! ### A fixed number of strands

`p` strand–antistrand pairs are always present. A pair in the singlet is inactive, a pair in the octet is a gluon.
Nothing is created: the total number of strands is `3 + 2p` in every state. -/

section Conserved
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **With a fixed set of pairs, activating one more pair raises the action of the core.** An inactive pair
contributes the factor `1`, the trace of its singlet projector (`trace_singlet`). -/
theorem activate_raises {q : R} (hq : IsUnit q) (h1 : 1 ≤ q) (h2 : 5 * q ≤ 7) {p : ℕ}
    {A B : Finset (Fin p)} (h : A.card < B.card) :
    wordAction (s q 3) 1 A.card < wordAction (s q 3) 1 B.card :=
  core_strictMono hq h1 h2 h

end Conserved

/-- The singlet projector has entries `d⁻¹ uᵢ vⱼ`, with `∑ uᵢ vᵢ = d`. Its diagonal sum is `1`, for every loop
value `d`. -/
theorem trace_singlet {K : Type*} [CommRing K] {n : Type*} [Fintype n] {d e : K} (hd : e * d = 1)
    (u v : n → K) (h : ∑ i, u i * v i = d) : ∑ i, e * (u i * v i) = 1 := by
  rw [← Finset.mul_sum, h, hd]

section Emission
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **A quark going once round one strand of an inactive pair activates it, with amplitude `h`.**
`x` is the crossing, `E` the projector on the pair's singlet. -/
theorem loop_activates {h : R} {x E : A} (hx : x * x = h • x + 1) (hE : E * E = E) :
    (1 - E) * (x * x) * E = h • ((1 - E) * x * E) := by
  have h0 : (1 - E) * E = 0 := by rw [sub_mul, one_mul, hE, sub_self]
  rw [hx, mul_add, mul_one, add_mul, h0, add_zero, mul_smul_comm, smul_mul_assoc]

/-- **The strength of one activation.** If `E x E = c E`, then `E x (1 - E) x E = (1 + h c - c²) E`. -/
theorem activation_strength {h c : R} {x E : A} (hx : x * x = h • x + 1) (hE : E * E = E)
    (hc : E * x * E = c • E) :
    E * x * (1 - E) * x * E = (1 + h * c - c ^ 2) • E := by
  have e1 : E * x * (1 - E) * x * E = E * (x * x) * E - (E * x * E) * (E * x * E) := by
    have : (E * x * E) * (E * x * E) = E * x * E * x * E := by
      calc (E * x * E) * (E * x * E) = E * x * (E * E) * x * E := by simp only [mul_assoc]
        _ = E * x * E * x * E := by rw [hE]
    rw [this]; noncomm_ring
  have e2 : E * (x * x) * E = (h * c + 1) • E := by
    rw [hx, mul_add, mul_one, add_mul, hE, mul_smul_comm, smul_mul_assoc, hc, smul_smul, add_smul, one_smul]
  rw [e1, e2, hc, smul_mul_smul_comm, hE, ← sub_smul]
  congr 1; ring

end Emission

end QOU.NoGluonLeastAction
