import MathlibExt.SurrealNumbers.Dyadic
import Mathlib.Data.Real.Archimedean

/-!
# The real numbers inside the surreal numbers

`ofReal : ℝ →+* Surreal` sends `r` to the cut of the dyadic rationals below `r` and those above it.
It is strictly increasing, and every real number is born by day `ω`.

The proof uses one notion: `Near z r` says that the surreal number `z` and the real number `r`
lie on the same side of every rational number different from `r`. It is compatible with sums and
products. A cut whose options are near to real numbers `≠ t`, and which is itself near to `t`, is
`ofReal t` (`eq_ofReal`); applied to Conway's formulas for `x + y` and `x y`, this gives the two
homomorphism laws at once.

-- Ref: [conway1976] Ch. 2, Theorem 13; [gonshor1986] Ch. 4.
-/

set_option autoImplicit false

open Ordinal

universe u

namespace MathlibExt.SurrealNumbers

/-- `z` and `r` lie on the same side of every rational number different from `r`. -/
def Near (z : Surreal.{u}) (r : ℝ) : Prop :=
  ∀ q : ℚ, ((q : ℝ) < r → (q : Surreal.{u}) < z) ∧ (r < q → z < q)

theorem near_ratCast (q : ℚ) : Near (q : Surreal.{u}) q := fun p => by
  constructor <;> intro h <;> exact_mod_cast h

theorem near_iff {z : Surreal.{u}} {r : ℝ} : Near z r ↔
    ∀ ε : ℚ, 0 < ε → ∃ a : ℚ, |r - a| < ε ∧ |z - a| < ε := by
  constructor
  · intro h ε hε
    have hε' : (0 : ℝ) < ε := by exact_mod_cast hε
    obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (sub_lt_self r hε')
    have h₁ := (h a).1 ha'
    have h₂ := (h (a + ε)).2 (by push_cast; linarith)
    push_cast at h₂
    exact ⟨a, abs_lt.2 ⟨by linarith, by linarith⟩, abs_lt.2 ⟨by
      have : (0 : Surreal.{u}) < ε := by exact_mod_cast hε
      linarith, by linarith⟩⟩
  · intro h q
    constructor <;> intro hq
    · obtain ⟨ε, h0, hε⟩ := exists_rat_btwn (show (0 : ℝ) < (r - q) / 2 by linarith)
      obtain ⟨a, ha, ha'⟩ := h ε (by exact_mod_cast h0)
      have h₁ : (q : ℝ) < a - ε := by linarith [(abs_lt.1 ha).2]
      have h₂ : (q : Surreal.{u}) < a - ε := by exact_mod_cast h₁
      linarith [(abs_lt.1 ha').1]
    · obtain ⟨ε, h0, hε⟩ := exists_rat_btwn (show (0 : ℝ) < (q - r) / 2 by linarith)
      obtain ⟨a, ha, ha'⟩ := h ε (by exact_mod_cast h0)
      have h₁ : (a : ℝ) + ε < q := by linarith [(abs_lt.1 ha).1]
      have h₂ : (a : Surreal.{u}) + ε < q := by exact_mod_cast h₁
      linarith [(abs_lt.1 ha').2]

namespace Near

variable {z w : Surreal.{u}} {r s : ℝ}

theorem lt (h : Near z r) (h' : Near w s) (hrs : r < s) : z < w := by
  obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn hrs
  exact ((h q).2 h₁).trans ((h' q).1 h₂)

theorem add (h : Near z r) (h' : Near w s) : Near (z + w) (r + s) := by
  rw [near_iff] at h h' ⊢
  intro ε hε
  obtain ⟨a, ha, ha'⟩ := h (ε / 2) (by linarith)
  obtain ⟨b, hb, hb'⟩ := h' (ε / 2) (by linarith)
  push_cast at ha ha' hb hb'
  refine ⟨a + b, ?_, ?_⟩ <;> push_cast
  · calc |r + s - (a + b)| = |(r - a) + (s - b)| := by ring_nf
      _ ≤ _ := abs_add_le _ _
      _ < _ := by linarith
  · calc |z + w - (a + b)| = |(z - a) + (w - b)| := by ring_nf
      _ ≤ _ := abs_add_le _ _
      _ < _ := by linarith

theorem neg (h : Near z r) : Near (-z) (-r) := fun q => by
  have := h (-q)
  push_cast at this
  exact ⟨fun hq => by linarith [this.2 (by linarith)], fun hq => by linarith [this.1 (by linarith)]⟩

theorem sub (h : Near z r) (h' : Near w s) : Near (z - w) (r - s) := by
  rw [sub_eq_add_neg, sub_eq_add_neg]
  exact h.add h'.neg

/-- The estimate behind `Near.mul`, in any linearly ordered commutative ring. -/
theorem abs_mul_sub_lt {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {x y a b M δ : F} (hb : |b| < M) (hx : |x| < M)
    (hxa : |x - a| < δ) (hyb : |y - b| < δ) : |x * y - a * b| < 2 * M * δ := by
  calc |x * y - a * b| = |x * (y - b) + b * (x - a)| := by ring_nf
    _ ≤ |x * (y - b)| + |b * (x - a)| := abs_add_le _ _
    _ = |x| * |y - b| + |b| * |x - a| := by rw [abs_mul, abs_mul]
    _ < M * δ + M * δ := add_lt_add
        (mul_lt_mul'' hx hyb (abs_nonneg _) (abs_nonneg _))
        (mul_lt_mul'' hb hxa (abs_nonneg _) (abs_nonneg _))
    _ = 2 * M * δ := by ring

theorem mul (h : Near z r) (h' : Near w s) : Near (z * w) (r * s) := by
  rw [near_iff] at h h' ⊢
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (|r| + |s| + 4)
  have hN4 : (4 : ℝ) < N := by linarith [abs_nonneg r, abs_nonneg s]
  have hN0 : (0 : ℚ) < N := by
    have : (0 : ℝ) < N := by linarith
    exact_mod_cast this
  let δ : ℚ := min 1 (ε / (2 * N))
  have hδ : 0 < δ := lt_min one_pos (by positivity)
  have hδ1 : δ ≤ 1 := min_le_left _ _
  have hδε : 2 * N * δ ≤ ε := by
    have := min_le_right (1 : ℚ) (ε / (2 * N))
    calc 2 * N * δ ≤ 2 * N * (ε / (2 * N)) := by gcongr
      _ = ε := by field_simp
  obtain ⟨a, ha, ha'⟩ := h δ hδ
  obtain ⟨b, hb, hb'⟩ := h' δ hδ
  have hδ1R : (δ : ℝ) ≤ 1 := by exact_mod_cast hδ1
  have hδ1S : (δ : Surreal.{u}) ≤ 1 := by exact_mod_cast hδ1
  have hbR : |(b : ℝ)| < N := by
    have : |(b : ℝ)| ≤ |s| + |s - b| := by
      calc |(b : ℝ)| = |s - (s - b)| := by ring_nf
        _ ≤ _ := abs_sub _ _
    linarith [abs_nonneg r]
  have haR : |(a : ℝ)| < N - 1 := by
    have : |(a : ℝ)| ≤ |r| + |r - a| := by
      calc |(a : ℝ)| = |r - (r - a)| := by ring_nf
        _ ≤ _ := abs_sub _ _
    linarith [abs_nonneg s]
  have hbS : |(b : Surreal.{u})| < N := by exact_mod_cast hbR
  have haS : |(a : Surreal.{u})| < N - 1 := by exact_mod_cast haR
  have hzS : |z| < N := by
    have : |z| ≤ |z - a| + |(a : Surreal.{u})| := by
      calc |z| = |(z - a) + a| := by ring_nf
        _ ≤ _ := abs_add_le _ _
    linarith
  have hrR : |r| < N := by linarith [abs_nonneg s]
  have h1 := abs_mul_sub_lt (F := ℝ) hbR hrR ha hb
  have h2 := abs_mul_sub_lt (F := Surreal.{u}) hbS hzS ha' hb'
  have e1 : 2 * (N : ℝ) * δ ≤ ε := by exact_mod_cast hδε
  have e2 : 2 * (N : Surreal.{u}) * δ ≤ ε := by exact_mod_cast hδε
  exact ⟨a * b, by push_cast; exact h1.trans_le e1, by push_cast; exact h2.trans_le e2⟩

end Near

/-- A dyadic rational between two real numbers. -/
theorem exists_dyadic_btwn {r s : ℝ} (h : r < s) :
    ∃ (m : ℤ) (n : ℕ), r < ((m / 2 ^ n : ℚ) : ℝ) ∧ ((m / 2 ^ n : ℚ) : ℝ) < s := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / (s - r))
  have hs : 0 < s - r := sub_pos.2 h
  have h2 : 1 / (s - r) < 2 ^ n := hn.trans (by exact_mod_cast Nat.lt_two_pow_self)
  have hp : (0 : ℝ) < 2 ^ n := by positivity
  have h3 : 1 < (s - r) * 2 ^ n := by
    rw [div_lt_iff₀ hs] at h2; linarith
  refine ⟨⌊r * 2 ^ n⌋ + 1, n, ?_, ?_⟩ <;> push_cast
  · rw [lt_div_iff₀ hp]; exact Int.lt_floor_add_one _
  · rw [div_lt_iff₀ hp]
    linarith [Int.floor_le (r * 2 ^ n)]

/-- The dyadic rationals below `r`. -/
abbrev Below (r : ℝ) : Type u := ULift.{u} {p : ℤ × ℕ // ((p.1 / 2 ^ p.2 : ℚ) : ℝ) < r}

/-- The dyadic rationals above `r`. -/
abbrev Above (r : ℝ) : Type u := ULift.{u} {p : ℤ × ℕ // r < ((p.1 / 2 ^ p.2 : ℚ) : ℝ)}

theorem exists_real_cut (r : ℝ) : ∃ x : Surreal.{u},
    IsCut x (fun p : Below.{u} r => ((p.down.1.1 / 2 ^ p.down.1.2 : ℚ) : Surreal.{u}))
      (fun p : Above.{u} r => ((p.down.1.1 / 2 ^ p.down.1.2 : ℚ) : Surreal.{u})) :=
  exists_isCut _ _ fun p q => by
    have h : ((p.down.1.1 / 2 ^ p.down.1.2 : ℚ) : ℝ) < ((q.down.1.1 / 2 ^ q.down.1.2 : ℚ) : ℝ) :=
      p.down.2.trans q.down.2
    exact_mod_cast h

/-- The surreal number of a real number, as a function. -/
noncomputable def realCut (r : ℝ) : Surreal.{u} := (exists_real_cut r).choose

theorem isCut_realCut (r : ℝ) : IsCut (realCut.{u} r)
    (fun p : Below.{u} r => ((p.down.1.1 / 2 ^ p.down.1.2 : ℚ) : Surreal.{u}))
    (fun p : Above.{u} r => ((p.down.1.1 / 2 ^ p.down.1.2 : ℚ) : Surreal.{u})) :=
  (exists_real_cut r).choose_spec

theorem near_realCut (r : ℝ) : Near (realCut.{u} r) r := fun q => by
  constructor <;> intro hq
  · obtain ⟨m, n, h₁, h₂⟩ := exists_dyadic_btwn hq
    have := (isCut_realCut.{u} r).left_lt ⟨⟨(m, n), h₂⟩⟩
    exact lt_trans (by exact_mod_cast h₁) this
  · obtain ⟨m, n, h₁, h₂⟩ := exists_dyadic_btwn hq
    have := (isCut_realCut.{u} r).lt_right ⟨⟨(m, n), h₁⟩⟩
    exact this.trans (by exact_mod_cast h₂)

/-- A cut near to `t`, whose options are near to real numbers other than `t`, is the number of
`t`. -/
theorem eq_realCut {ι κ : Type u} {z : Surreal.{u}} {L : ι → Surreal.{u}} {R : κ → Surreal.{u}}
    (h : IsCut z L R) {t : ℝ} (ht : Near z t) (hL : ∀ i, ∃ ρ < t, Near (L i) ρ)
    (hR : ∀ j, ∃ ρ > t, Near (R j) ρ) : z = realCut t :=
  h.eq_of (isCut_realCut t)
    (fun i => let ⟨_, hρ, hn⟩ := hL i; hn.lt (near_realCut t) hρ)
    (fun j => let ⟨_, hρ, hn⟩ := hR j; (near_realCut t).lt hn hρ)
    (fun p => (ht _).1 p.down.2) (fun p => (ht _).2 p.down.2)

theorem realCut_zero : realCut.{u} 0 = 0 :=
  (eq_realCut isCut_zero (by simpa using near_ratCast.{u} 0) (fun i => i.elim)
    fun i => i.elim).symm

theorem realCut_one : realCut.{u} 1 = 1 :=
  (eq_realCut isCut_one (by simpa using near_ratCast.{u} 1)
    (fun _ => ⟨0, one_pos, by simpa using near_ratCast.{u} 0⟩) fun i => i.elim).symm

theorem realCut_add (r s : ℝ) : realCut.{u} (r + s) = realCut r + realCut s := by
  refine (eq_realCut ((isCut_realCut r).add (isCut_realCut s))
    ((near_realCut r).add (near_realCut s)) ?_ ?_).symm
  · rintro (p | p)
    · exact ⟨_, add_lt_add_left p.down.2 s, (near_ratCast _).add (near_realCut s)⟩
    · exact ⟨_, add_lt_add_right p.down.2 r, (near_realCut r).add (near_ratCast _)⟩
  · rintro (p | p)
    · exact ⟨_, add_lt_add_left p.down.2 s, (near_ratCast _).add (near_realCut s)⟩
    · exact ⟨_, add_lt_add_right p.down.2 r, (near_realCut r).add (near_ratCast _)⟩

theorem realCut_mul (r s : ℝ) : realCut.{u} (r * s) = realCut r * realCut s := by
  have key : ∀ a b : ℚ, Near ((a : Surreal.{u}) * realCut s + realCut r * b - a * b)
      (a * s + r * b - a * b) := fun a b =>
    (((near_ratCast a).mul (near_realCut s)).add ((near_realCut r).mul (near_ratCast b))).sub
      ((near_ratCast a).mul (near_ratCast b))
  refine (eq_realCut ((isCut_realCut r).mul (isCut_realCut s))
    ((near_realCut r).mul (near_realCut s)) ?_ ?_).symm
  · rintro (⟨p, q⟩ | ⟨p, q⟩)
    · exact ⟨_, by nlinarith [mul_pos (sub_pos.2 p.down.2) (sub_pos.2 q.down.2)], key _ _⟩
    · exact ⟨_, by nlinarith [mul_pos (sub_pos.2 p.down.2) (sub_pos.2 q.down.2)], key _ _⟩
  · rintro (⟨p, q⟩ | ⟨p, q⟩)
    · exact ⟨_, by nlinarith [mul_pos (sub_pos.2 p.down.2) (sub_pos.2 q.down.2)], key _ _⟩
    · exact ⟨_, by nlinarith [mul_pos (sub_pos.2 p.down.2) (sub_pos.2 q.down.2)], key _ _⟩

/-- **The embedding of the real numbers into the surreal numbers.** -/
noncomputable def ofReal : ℝ →+* Surreal.{u} where
  toFun := realCut
  map_zero' := realCut_zero
  map_one' := realCut_one
  map_add' := realCut_add
  map_mul' := realCut_mul

theorem near_ofReal (r : ℝ) : Near (ofReal.{u} r) r := near_realCut r

theorem ofReal_strictMono : StrictMono ofReal.{u} := fun r s h =>
  (near_ofReal r).lt (near_ofReal s) h

/-- **Every real number is born by day `ω`.** -/
theorem birthday_ofReal_le_omega0 (r : ℝ) : birthday (ofReal.{u} r) ≤ ω := by
  refine (isCut_realCut r).birthday_le_of_lt (fun p => ?_) fun p => ?_ <;>
  · push_cast
    exact birthday_dyadic_lt_omega0 _ _

end MathlibExt.SurrealNumbers
