/-
Copyright (c) 2026 QOU authors. Released under CC BY 4.0.

# A bond to a fresh strand is a Markov stabilisation: the vacuum-ring trace has no port cap

Bonds are Temperley–Lieb cup–caps (owner ruling 2026-12-07). A bond between an existing strand and a
**fresh** strand is the cup–cap `e` on the last two strands, conjugated by a braid `g` on the old strands
that carries the bonded strand next to the fresh one. We work with any trace `τ` (a function with `τ(a b) = τ(b a)`; no linearity is used) on an
`R`-algebra `A` with the Markov property for the old-strand subalgebra `S`,
`d · τ(y · e) = τ(y)` for `y ∈ S` [Jones 1983; Goodman–de la Harpe–Jones, *Coxeter graphs and towers
of algebras*, §2.8], written without division.

* `fresh_bond`: for `x ∈ S` and `g, u ∈ S` with `g u = 1`, `d · τ(x · (g e u)) = τ(x)`. A fresh-strand
  bond multiplies the trace by `d⁻¹` exactly, whatever braid carries it and whatever else `x` contains.
* `forest_trace`: in a tower `S 0 ≤ S 1 ≤ …`, with bond `k` a fresh-strand bond at level `k`, the
  product of the first `k` bonds satisfies `d ^ k · τ(x · P k) = τ(x)` for every `x ∈ S 0` and **every**
  `k`. So the binding `L = −log τ` of a strand forest is `k · log d`, additive in the bonds.
* `star_trace`: one centre nucleon bonded to `k` neighbour nucleons, each bond bringing a fresh strand,
  has `d ^ k · τ(P k) = τ(1)` for every `k`, including `k ≥ 4`, where the centre reuses a strand. The
  trace therefore gives no cap at three bonds per nucleon. This proves for every `k` what the exact
  probe `computations/probes/port_cap_channel_weighted/tl_star_saturation_probe.py` found for
  `k ≤ 4` (`L(k) = k ln [2]_q`).

What is not covered: a bond whose two strands are both already present, which closes a strand cycle
(`QOU.Nuclear.VacuumRingStrandCycle` treats the three-strand cycle, a factor `−q^{∓3}`). Any saturation
of the vacuum-ring trace must come from such cycles.

Ring-first: a commutative ring, no division, no inverse beyond the braid's own `g u = 1`. No measured
value. No `sorry`, no new axiom.
-/
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Tactic.Ring

namespace QOU.Nuclear.VacuumRingFreshStrand

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A trace: a function with `τ(a b) = τ(b a)`. Linearity is not needed below. -/
def IsTrace (τ : A → R) : Prop := ∀ a b : A, τ (a * b) = τ (b * a)

/-- The Markov property of the cup–cap `e` over the old-strand subalgebra `S`, loop value `d`:
`d · τ(y e) = τ(y)` for every `y ∈ S`. -/
def IsMarkov (τ : A → R) (S : Subalgebra R A) (e : A) (d : R) : Prop :=
  ∀ y ∈ S, d * τ (y * e) = τ y

/-- **A fresh-strand bond is a Markov stabilisation.** For a trace with the Markov property, a bond
`g e u` carried by a braid `g` on the old strands (with inverse `u`, `g u = 1`) multiplies the trace of
any old-strand element `x` by exactly `d⁻¹`. -/
theorem fresh_bond {τ : A → R} (hτ : IsTrace τ) {S : Subalgebra R A} {e : A} {d : R}
    (hM : IsMarkov τ S e d) {x g u : A} (hx : x ∈ S) (hg : g ∈ S) (hu : u ∈ S) (hgu : g * u = 1) :
    d * τ (x * (g * e * u)) = τ x := by
  have hy : u * x * g ∈ S := S.mul_mem (S.mul_mem hu hx) hg
  calc d * τ (x * (g * e * u)) = d * τ (u * (x * g * e)) := by
        rw [show x * (g * e * u) = (x * g * e) * u by simp only [mul_assoc], hτ]
    _ = d * τ ((u * x * g) * e) := by simp only [mul_assoc]
    _ = τ (u * x * g) := hM _ hy
    _ = τ (x * (g * u)) := by rw [mul_assoc, hτ, mul_assoc]
    _ = τ x := by rw [hgu, mul_one]

/-- A tower of old-strand subalgebras with one fresh-strand bond per level. Level `k` has
subalgebra `S k`, cup–cap `e k ∈ S (k+1)` (Markov over `S k`), and braid `g k` with inverse
`u k` in `S k`. -/
structure FreshStrandForest (τ : A → R) (d : R) where
  S : ℕ → Subalgebra R A
  mono : ∀ k, S k ≤ S (k + 1)
  e : ℕ → A
  e_mem : ∀ k, e k ∈ S (k + 1)
  markov : ∀ k, IsMarkov τ (S k) (e k) d
  g : ℕ → A
  u : ℕ → A
  g_mem : ∀ k, g k ∈ S k
  u_mem : ∀ k, u k ∈ S k
  g_u : ∀ k, g k * u k = 1

namespace FreshStrandForest

variable {τ : A → R} {d : R} (F : FreshStrandForest τ d)

/-- Bond `k`: the cup–cap `e k` carried by the braid `g k`. -/
def bond (k : ℕ) : A := F.g k * F.e k * F.u k

/-- The product of the first `k` bonds. -/
def prod : ℕ → A
  | 0 => 1
  | k + 1 => prod k * F.bond k

theorem bond_mem (k : ℕ) : F.bond k ∈ F.S (k + 1) :=
  (F.S (k + 1)).mul_mem ((F.S (k + 1)).mul_mem (F.mono k (F.g_mem k)) (F.e_mem k))
    (F.mono k (F.u_mem k))

theorem S_mono {j k : ℕ} (h : j ≤ k) : F.S j ≤ F.S k := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans (F.mono _)

theorem prod_mem (k : ℕ) : F.prod k ∈ F.S k := by
  induction k with
  | zero => exact (F.S 0).one_mem
  | succ k ih => exact (F.S (k + 1)).mul_mem (F.mono k ih) (F.bond_mem k)

/-- **A strand forest has no cap.** For every `k` and every `x` on the first level,
`d ^ k · τ(x · P k) = τ(x)`: each fresh-strand bond contributes exactly one factor `d⁻¹`. -/
theorem forest_trace (hτ : IsTrace τ) {x : A} (hx : x ∈ F.S 0) (k : ℕ) :
    d ^ k * τ (x * F.prod k) = τ x := by
  induction k with
  | zero => simp [prod]
  | succ k ih =>
    have hxk : x * F.prod k ∈ F.S k :=
      (F.S k).mul_mem (F.S_mono (Nat.zero_le k) hx) (F.prod_mem k)
    have hb := fresh_bond hτ (F.markov k) hxk (F.g_mem k) (F.u_mem k) (F.g_u k)
    show d ^ (k + 1) * τ (x * (F.prod k * F.bond k)) = τ x
    calc d ^ (k + 1) * τ (x * (F.prod k * F.bond k))
        = d ^ k * (d * τ (x * F.prod k * (F.g k * F.e k * F.u k))) := by
          rw [pow_succ, ← mul_assoc x]; unfold bond; ring
      _ = τ x := by rw [hb, ih]

/-- **The star: no cap at three bonds.** One centre nucleon bonded to `k` neighbours, each bond
bringing a fresh strand: `d ^ k · τ(P k) = τ(1)` for every `k`, also `k ≥ 4`, where the centre
reuses one of its three strands. -/
theorem star_trace (hτ : IsTrace τ) (k : ℕ) : d ^ k * τ (F.prod k) = τ 1 := by
  simpa using F.forest_trace hτ (F.S 0).one_mem k

/-- Adding a fourth fresh-strand bond multiplies the trace by `d⁻¹` exactly as the first three
did: `d · τ(P 4) = τ(P 3)`. There is no saturation at the port cap. -/
theorem fourth_bond (hτ : IsTrace τ) : d * τ (F.prod 4) = τ (F.prod 3) := by
  have := fresh_bond hτ (F.markov 3) (F.prod_mem 3) (F.g_mem 3) (F.u_mem 3) (F.g_u 3)
  exact this

end FreshStrandForest

/-- **Non-vacuity.** The hypotheses are satisfiable: on `A = R` with `τ = id`, `S = ⊤`, `e = 1`,
`d = 1`, `g = u = 1`, every hypothesis holds. -/
def trivialForest : FreshStrandForest (R := R) (A := R) id 1 where
  S _ := ⊤
  mono _ := le_rfl
  e _ := 1
  e_mem _ := Subalgebra.one_mem _
  markov _ _ _ := by simp
  g _ := 1
  u _ := 1
  g_mem _ := Subalgebra.one_mem _
  u_mem _ := Subalgebra.one_mem _
  g_u _ := mul_one 1

end QOU.Nuclear.VacuumRingFreshStrand
