/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.SternBrocotCut
import Mathlib.Data.PNat.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Rat.Floor


/-!
# QOU.Core.HomogeneousLawvereEudoxusSurreal — division-free Lawvere cuts, Eudoxus slopes, Stern–Brocot paths, and Conway-graded surreal jets

Unifies four constructive approaches to ratios, slopes, continued-fraction brackets, and
infinitesimal grades over an arbitrary strict ordered commutative ring
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, with zero `sorry`, zero `Coev`,
zero `[Field]` binders, and zero analytic or transcendental imports:

* **§1 (`HomogeneousCut R`, division-free Lawvere cuts).** Probe pairs `(p, q) : R × ℕ+`
  ordered by cross-multiplication `p * (s : R) ≤ r * (q : R)`. Lawvere's interval-soundness
  counit `ev` holds without forming `Frac(R)` or any `Quot`: `ofRingRatio (k * a) (k * b) =
  ofRingRatio a b` and `ofRatio ((k : R) * a) (k * b) = ofRatio a b` absorb common factors
  by extensionality of cuts, `ofRatio a b = ofRatio c d ↔ a * (d : R) = c * (b : R)`, Farey
  mediants `(a + c, b + d)` sit strictly between `(a, b)` and `(c, d)`, and `intToCutRat`
  maps `sternBrocotLimitHomogeneousCut w` onto `SternBrocotCut.limitCut w`.
* **§2 (`EudoxusSlope R`, almost-homomorphisms and Fekete soundness).** Functions `f : ℕ → R`
  satisfying `|f(m + n) - f m - f n| ≤ defect` for `1 ≤ m, 1 ≤ n`. Finite induction proves
  Fekete's cross-multiplied inequality
  `|(s : R) * f q - (q : R) * f s| ≤ ((q + s - 2 : ℕ) : R) * defect`,
  inducing the canonical functor `eudoxusToHomogeneousCut` with finite-scale resolution
  `WithinScale N (2 * f.defect)` at every `N : ℕ+` and zero `Coev`. Exact slope operations
  `add`, `neg`, `smul`, and `comp` (via odd extension to `ℤ`) equip slopes with ring-like
  arithmetic; `divSlope` resolves the Stern–Brocot genetic-addition counterexample of
  `SternBrocotCut` §3 (`1/3 + 1/3` lands on `(2, 3)` and refutes `(1, 2)` at stage `15`), and
  `beattySlope` bridges floor/Christoffel mechanical words `⌊n α⌋` to located cuts.
* **§3 (`ConwayLaurent R`, Conway-graded surreal ring and `ε`-separation vs `O(1)` collapse).**
  Equips `LaurentPolynomial R` (`ω = T 1`, `ε = T (-1)`, `ω * ε = 1`, hosting the 3-grade
  surreal jets `c₁ ω + c₀ + c₋₁ ε`) with the lexicographic Conway-leader order, proving
  `[CommRing]`, `[LinearOrder]`, and `[IsStrictOrderedRing]` with zero `[Field]`. Instantiating
  `HomogeneousCut` and `EudoxusSlope` over `ConwayLaurent R` proves that unquotiented cuts
  separate `x` from `x + ε`, whereas the classical `O(1)` Eudoxus equivalence relation
  identifies `n ↦ n (x + ε)` with `n ↦ n x` (`|(n : ConwayLaurent R) * ε| ≤ 1` for all `n`),
  collapsing `ε ↦ 0`.

No empirical value enters this file.

-- Ref: [lawvere1973] Lawvere, Rend. Sem. Mat. Fis. Milano 43 (1973) 135-166
-- Ref: [conway1976] Conway, On Numbers and Games (1976)
-- Ref: [gonshor1986] Gonshor, An Introduction to the Theory of Surreal Numbers, CUP (1986)
-- Ref: [alling1987] Alling, Foundations of Analysis over Surreal Number Fields, North-Holland (1987)
-/

set_option autoImplicit false

namespace QOU.Core
namespace HomogeneousLawvereEudoxusSurreal

open scoped BigOperators
open QOU.Core.LawvereCut
open QOU.Core.StagedSurrealLawvereCut
open QOU.Core.SternBrocotCut

/-! ## §1 Division-free homogeneous Lawvere cuts (`HomogeneousCut R`) -/

section HomogeneousCutSection

/-- Positive-denominator cast `(q : ℕ+)` is strictly positive in any strict ordered ring. -/
theorem pnat_cast_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : ℕ+) : (0 : R) < ((q : ℕ) : R) :=
  Nat.cast_pos.mpr q.pos

/-- Division-free transitivity of cross-multiplied order `(p', q') ≤ (p, q) ≤ (r, s)` on
`R × ℕ+`, cancelling `((q : ℕ) : R) > 0` without forming fractions. -/
theorem cross_le_trans {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p' p r : R} {q' q s : ℕ+}
    (h1 : p' * ((q : ℕ) : R) ≤ p * ((q' : ℕ) : R))
    (h2 : p * ((s : ℕ) : R) ≤ r * ((q : ℕ) : R)) :
    p' * ((s : ℕ) : R) ≤ r * ((q' : ℕ) : R) := by
  have hq : (0 : R) < ((q : ℕ) : R) := pnat_cast_pos q
  have hq' : (0 : R) ≤ ((q' : ℕ) : R) := le_of_lt (pnat_cast_pos q')
  have hs : (0 : R) ≤ ((s : ℕ) : R) := le_of_lt (pnat_cast_pos s)
  have hm1 : p' * ((q : ℕ) : R) * ((s : ℕ) : R) ≤ p * ((q' : ℕ) : R) * ((s : ℕ) : R) :=
    mul_le_mul_of_nonneg_right h1 hs
  have hm2 : p * ((s : ℕ) : R) * ((q' : ℕ) : R) ≤ r * ((q : ℕ) : R) * ((q' : ℕ) : R) :=
    mul_le_mul_of_nonneg_right h2 hq'
  have hcomb : p' * ((s : ℕ) : R) * ((q : ℕ) : R) ≤ r * ((q' : ℕ) : R) * ((q : ℕ) : R) := by
    calc p' * ((s : ℕ) : R) * ((q : ℕ) : R)
        = p' * ((q : ℕ) : R) * ((s : ℕ) : R) := by ring
      _ ≤ p * ((q' : ℕ) : R) * ((s : ℕ) : R) := hm1
      _ = p * ((s : ℕ) : R) * ((q' : ℕ) : R) := by ring
      _ ≤ r * ((q : ℕ) : R) * ((q' : ℕ) : R) := hm2
      _ = r * ((q' : ℕ) : R) * ((q : ℕ) : R) := by ring
  exact le_of_mul_le_mul_right hcomb hq

/-- **Division-Free Homogeneous Lawvere Cut (`HomogeneousCut R`):**
Lower and upper predicates on formal ratio probes `R × ℕ+` closed downward/upward under
cross-multiplication, equipped with Lawvere's interval-soundness counit
`ev : p * (s : R) ≤ r * (q : R)`. No field of fractions or quotient type is used. -/
@[ext]
structure HomogeneousCut (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Accepted lower probes `(p, q)` representing `p / q`. -/
  lower : R × ℕ+ → Prop
  /-- Accepted upper probes `(r, s)` representing `r / s`. -/
  upper : R × ℕ+ → Prop
  /-- Downward closure of lower probes under cross-multiplied order. -/
  lower_down : ∀ {p' p : R} {q' q : ℕ+},
    p' * ((q : ℕ) : R) ≤ p * ((q' : ℕ) : R) → lower (p, q) → lower (p', q')
  /-- Upward closure of upper probes under cross-multiplied order. -/
  upper_up : ∀ {r r' : R} {s s' : ℕ+},
    r * ((s' : ℕ) : R) ≤ r' * ((s : ℕ) : R) → upper (r, s) → upper (r', s')
  /-- Lawvere `ev`: cross-multiplied interval soundness. -/
  ev : ∀ {p r : R} {q s : ℕ+},
    lower (p, q) → upper (r, s) → p * ((s : ℕ) : R) ≤ r * ((q : ℕ) : R)

namespace HomogeneousCut

section GenericRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Finite-scale resolution `WithinScale N B` at positive denominator `N : ℕ+`:
accepted probes `(lo, N)` and `(hi, N)` satisfy `hi - lo ≤ B`, bounding the formal width by
`B / N` without division. -/
def WithinScale (c : HomogeneousCut R) (N : ℕ+) (B : R) : Prop :=
  ∃ lo hi : R, c.lower (lo, N) ∧ c.upper (hi, N) ∧ hi - lo ≤ B

/-- Monotonicity of `WithinScale` in the numerator defect bound `B`. -/
theorem WithinScale.mono {c : HomogeneousCut R} {N : ℕ+} {B B' : R}
    (h : c.WithinScale N B) (hle : B ≤ B') : c.WithinScale N B' := by
  rcases h with ⟨lo, hi, hlo, hhi, hsub⟩
  exact ⟨lo, hi, hlo, hhi, le_trans hsub hle⟩

/-- Whether a formal ratio `(a, b) : R × ℕ+` lies between all accepted lower and upper probes. -/
def ContainsRatio (c : HomogeneousCut R) (a : R) (b : ℕ+) : Prop :=
  (∀ (p : R) (q : ℕ+), c.lower (p, q) → p * ((b : ℕ) : R) ≤ a * ((q : ℕ) : R)) ∧
    (∀ (r : R) (s : ℕ+), c.upper (r, s) → a * ((s : ℕ) : R) ≤ r * ((b : ℕ) : R))

/-- Homogeneous cut of an arbitrary ring ratio `a / b` with `0 < b` in `R`, embedding
`Frac(R)` into `HomogeneousCut R` with zero `Quot` and zero `[Field]`. -/
def ofRingRatio (a b : R) (hb : 0 < b) : HomogeneousCut R where
  lower pq := pq.1 * b ≤ a * ((pq.2 : ℕ) : R)
  upper rs := a * ((rs.2 : ℕ) : R) ≤ rs.1 * b
  lower_down {p' p q' q} hle hlow := by
    have hq : (0 : R) < ((q : ℕ) : R) := pnat_cast_pos q
    have hq' : (0 : R) ≤ ((q' : ℕ) : R) := le_of_lt (pnat_cast_pos q')
    have hm1 : p' * ((q : ℕ) : R) * b ≤ p * ((q' : ℕ) : R) * b :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hb)
    have hm2 : p * b * ((q' : ℕ) : R) ≤ a * ((q : ℕ) : R) * ((q' : ℕ) : R) :=
      mul_le_mul_of_nonneg_right hlow hq'
    have hcomb : p' * b * ((q : ℕ) : R) ≤ a * ((q' : ℕ) : R) * ((q : ℕ) : R) := by
      calc p' * b * ((q : ℕ) : R)
          = p' * ((q : ℕ) : R) * b := by ring
        _ ≤ p * ((q' : ℕ) : R) * b := hm1
        _ = p * b * ((q' : ℕ) : R) := by ring
        _ ≤ a * ((q : ℕ) : R) * ((q' : ℕ) : R) := hm2
        _ = a * ((q' : ℕ) : R) * ((q : ℕ) : R) := by ring
    exact le_of_mul_le_mul_right hcomb hq
  upper_up {r r' s s'} hle hup := by
    have hs : (0 : R) < ((s : ℕ) : R) := pnat_cast_pos s
    have hs' : (0 : R) ≤ ((s' : ℕ) : R) := le_of_lt (pnat_cast_pos s')
    have hm1 : a * ((s : ℕ) : R) * ((s' : ℕ) : R) ≤ r * b * ((s' : ℕ) : R) :=
      mul_le_mul_of_nonneg_right hup hs'
    have hm2 : r * ((s' : ℕ) : R) * b ≤ r' * ((s : ℕ) : R) * b :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hb)
    have hcomb : a * ((s' : ℕ) : R) * ((s : ℕ) : R) ≤ r' * b * ((s : ℕ) : R) := by
      calc a * ((s' : ℕ) : R) * ((s : ℕ) : R)
          = a * ((s : ℕ) : R) * ((s' : ℕ) : R) := by ring
        _ ≤ r * b * ((s' : ℕ) : R) := hm1
        _ = r * ((s' : ℕ) : R) * b := by ring
        _ ≤ r' * ((s : ℕ) : R) * b := hm2
        _ = r' * b * ((s : ℕ) : R) := by ring
    exact le_of_mul_le_mul_right hcomb hs
  ev {p r q s} hlow hup := by
    have hq : (0 : R) ≤ ((q : ℕ) : R) := le_of_lt (pnat_cast_pos q)
    have hs : (0 : R) ≤ ((s : ℕ) : R) := le_of_lt (pnat_cast_pos s)
    have hm1 : p * b * ((s : ℕ) : R) ≤ a * ((q : ℕ) : R) * ((s : ℕ) : R) :=
      mul_le_mul_of_nonneg_right hlow hs
    have hm2 : a * ((s : ℕ) : R) * ((q : ℕ) : R) ≤ r * b * ((q : ℕ) : R) :=
      mul_le_mul_of_nonneg_right hup hq
    have hcomb : p * ((s : ℕ) : R) * b ≤ r * ((q : ℕ) : R) * b := by
      calc p * ((s : ℕ) : R) * b
          = p * b * ((s : ℕ) : R) := by ring
        _ ≤ a * ((q : ℕ) : R) * ((s : ℕ) : R) := hm1
        _ = a * ((s : ℕ) : R) * ((q : ℕ) : R) := by ring
        _ ≤ r * b * ((q : ℕ) : R) := hm2
        _ = r * ((q : ℕ) : R) * b := by ring
    exact le_of_mul_le_mul_right hcomb hb

/-- **Quotient-Free Cancellation for Ring Ratios:**
Scaling numerator and denominator by any positive ring element `0 < k` leaves `ofRingRatio`
definitionally equal as a `HomogeneousCut R`, absorbing `Frac(R)` equivalence into `Prop`
extensionality. -/
theorem ofRingRatio_mul_left (a b k : R) (hb : 0 < b) (hk : 0 < k) :
    ofRingRatio (k * a) (k * b) (mul_pos hk hb) = ofRingRatio a b hb := by
  ext ⟨p, q⟩
  · simp only [ofRingRatio]
    have h1 : p * (k * b) = k * (p * b) := by ring
    have h2 : k * a * ((q : ℕ) : R) = k * (a * ((q : ℕ) : R)) := by ring
    rw [h1, h2, mul_le_mul_iff_of_pos_left hk]
  · simp only [ofRingRatio]
    have h1 : k * a * ((q : ℕ) : R) = k * (a * ((q : ℕ) : R)) := by ring
    have h2 : p * (k * b) = k * (p * b) := by ring
    rw [h1, h2, mul_le_mul_iff_of_pos_left hk]

/-- Homogeneous cut of a formal ratio `(a, b) : R × ℕ+`. -/
def ofRatio (a : R) (b : ℕ+) : HomogeneousCut R :=
  ofRingRatio a ((b : ℕ) : R) (pnat_cast_pos b)

/-- Scaling `(a, b) : R × ℕ+` by `k : ℕ+` produces the identical `HomogeneousCut R`. -/
theorem ofRatio_mul_left (k : ℕ+) (a : R) (b : ℕ+) :
    ofRatio (((k : ℕ) : R) * a) (k * b) = ofRatio a b := by
  unfold ofRatio
  have hcast : (((k * b : ℕ+) : ℕ) : R) = ((k : ℕ) : R) * ((b : ℕ) : R) := by
    rw [PNat.mul_coe, Nat.cast_mul]
  ext ⟨p, q⟩
  · simp only [ofRingRatio, hcast]
    have h1 : p * (((k : ℕ) : R) * ((b : ℕ) : R)) = ((k : ℕ) : R) * (p * ((b : ℕ) : R)) := by ring
    have h2 : ((k : ℕ) : R) * a * ((q : ℕ) : R) = ((k : ℕ) : R) * (a * ((q : ℕ) : R)) := by ring
    rw [h1, h2, mul_le_mul_iff_of_pos_left (pnat_cast_pos k)]
  · simp only [ofRingRatio, hcast]
    have h1 : ((k : ℕ) : R) * a * ((q : ℕ) : R) = ((k : ℕ) : R) * (a * ((q : ℕ) : R)) := by ring
    have h2 : p * (((k : ℕ) : R) * ((b : ℕ) : R)) = ((k : ℕ) : R) * (p * ((b : ℕ) : R)) := by ring
    rw [h1, h2, mul_le_mul_iff_of_pos_left (pnat_cast_pos k)]

/-- **Faithful Cross-Multiplication Embedding (`ofRatio_eq_iff`):**
Two formal ratios `(a, b)` and `(c, d)` define the same `HomogeneousCut R` if and only if
their cross-products agree in `R`. -/
theorem ofRatio_eq_iff (a c : R) (b d : ℕ+) :
    ofRatio a b = ofRatio c d ↔ a * ((d : ℕ) : R) = c * ((b : ℕ) : R) := by
  constructor
  · intro heq
    have hlow_ab : (ofRatio a b).lower (a, b) := le_rfl
    have hup_ab : (ofRatio a b).upper (a, b) := le_rfl
    rw [heq] at hlow_ab hup_ab
    exact le_antisymm hlow_ab hup_ab
  · intro hcross
    have hb : (0 : R) < ((b : ℕ) : R) := pnat_cast_pos b
    have hd : (0 : R) < ((d : ℕ) : R) := pnat_cast_pos d
    ext ⟨p, q⟩
    · simp only [ofRatio, ofRingRatio]
      constructor
      · intro h
        have hm := mul_le_mul_of_nonneg_right h (le_of_lt hd)
        have hcomb : p * ((d : ℕ) : R) * ((b : ℕ) : R) ≤ c * ((q : ℕ) : R) * ((b : ℕ) : R) := by
          calc p * ((d : ℕ) : R) * ((b : ℕ) : R)
              = p * ((b : ℕ) : R) * ((d : ℕ) : R) := by ring
            _ ≤ a * ((q : ℕ) : R) * ((d : ℕ) : R) := hm
            _ = a * ((d : ℕ) : R) * ((q : ℕ) : R) := by ring
            _ = c * ((b : ℕ) : R) * ((q : ℕ) : R) := by rw [hcross]
            _ = c * ((q : ℕ) : R) * ((b : ℕ) : R) := by ring
        exact le_of_mul_le_mul_right hcomb hb
      · intro h
        have hm := mul_le_mul_of_nonneg_right h (le_of_lt hb)
        have hcomb : p * ((b : ℕ) : R) * ((d : ℕ) : R) ≤ a * ((q : ℕ) : R) * ((d : ℕ) : R) := by
          calc p * ((b : ℕ) : R) * ((d : ℕ) : R)
              = p * ((d : ℕ) : R) * ((b : ℕ) : R) := by ring
            _ ≤ c * ((q : ℕ) : R) * ((b : ℕ) : R) := hm
            _ = c * ((b : ℕ) : R) * ((q : ℕ) : R) := by ring
            _ = a * ((d : ℕ) : R) * ((q : ℕ) : R) := by rw [← hcross]
            _ = a * ((q : ℕ) : R) * ((d : ℕ) : R) := by ring
        exact le_of_mul_le_mul_right hcomb hd
    · simp only [ofRatio, ofRingRatio]
      constructor
      · intro h
        have hm := mul_le_mul_of_nonneg_right h (le_of_lt hd)
        have hcomb : c * ((q : ℕ) : R) * ((b : ℕ) : R) ≤ p * ((d : ℕ) : R) * ((b : ℕ) : R) := by
          calc c * ((q : ℕ) : R) * ((b : ℕ) : R)
              = c * ((b : ℕ) : R) * ((q : ℕ) : R) := by ring
            _ = a * ((d : ℕ) : R) * ((q : ℕ) : R) := by rw [← hcross]
            _ = a * ((q : ℕ) : R) * ((d : ℕ) : R) := by ring
            _ ≤ p * ((b : ℕ) : R) * ((d : ℕ) : R) := hm
            _ = p * ((d : ℕ) : R) * ((b : ℕ) : R) := by ring
        exact le_of_mul_le_mul_right hcomb hb
      · intro h
        have hm := mul_le_mul_of_nonneg_right h (le_of_lt hb)
        have hcomb : a * ((q : ℕ) : R) * ((d : ℕ) : R) ≤ p * ((b : ℕ) : R) * ((d : ℕ) : R) := by
          calc a * ((q : ℕ) : R) * ((d : ℕ) : R)
              = a * ((d : ℕ) : R) * ((q : ℕ) : R) := by ring
            _ = c * ((b : ℕ) : R) * ((q : ℕ) : R) := by rw [hcross]
            _ = c * ((q : ℕ) : R) * ((b : ℕ) : R) := by ring
            _ ≤ p * ((d : ℕ) : R) * ((b : ℕ) : R) := hm
            _ = p * ((b : ℕ) : R) * ((d : ℕ) : R) := by ring
        exact le_of_mul_le_mul_right hcomb hd

/-- `ofRatio a b` contains `(a, b)` and has zero numerator defect at denominator `b`. -/
theorem ofRatio_containsRatio (a : R) (b : ℕ+) : (ofRatio a b).ContainsRatio a b :=
  ⟨fun _ _ h => h, fun _ _ h => h⟩

/-- `ofRatio a b` has `WithinScale b 0` with zero `Coev`. -/
theorem ofRatio_withinScale_zero (a : R) (b : ℕ+) : (ofRatio a b).WithinScale b 0 :=
  ⟨a, a, le_rfl, le_rfl, by simp⟩

/-- Homogeneous cut of a ring element `x : R` (denominator `1 : ℕ+`). -/
def ofPoint (x : R) : HomogeneousCut R := ofRatio x 1

/-- `ofPoint` is injective on `R`: distinct ring elements determine distinct homogeneous cuts. -/
theorem ofPoint_eq_iff (x y : R) : ofPoint x = ofPoint y ↔ x = y := by
  unfold ofPoint
  rw [ofRatio_eq_iff]
  simp

/-- Homogeneous interval cut between formal ratios `(a, b)` and `(c, d)` with
`a * d ≤ c * b`. -/
def ofHomogeneousInterval (a : R) (b : ℕ+) (c : R) (d : ℕ+)
    (hle : a * ((d : ℕ) : R) ≤ c * ((b : ℕ) : R)) : HomogeneousCut R where
  lower pq := pq.1 * ((b : ℕ) : R) ≤ a * ((pq.2 : ℕ) : R)
  upper rs := c * ((rs.2 : ℕ) : R) ≤ rs.1 * ((d : ℕ) : R)
  lower_down h hlow := cross_le_trans h hlow
  upper_up h hup := cross_le_trans hup h
  ev hlow hup := cross_le_trans (cross_le_trans hlow hle) hup

/-- **Farey Mediant Strict Betweenness (`farey_mediant_strict_between`):**
Over any strict ordered commutative ring `R`, whenever `(a, b)` is strictly below `(c, d)` in
cross-multiplied order (`a * d < c * b`), the Farey mediant `(a + c, b + d)` lies strictly
between `(a, b)` and `(c, d)`. -/
theorem farey_mediant_strict_between {a c : R} {b d : ℕ+}
    (hlt : a * ((d : ℕ) : R) < c * ((b : ℕ) : R)) :
    a * (((b + d : ℕ+) : ℕ) : R) < (a + c) * ((b : ℕ) : R) ∧
      (a + c) * ((d : ℕ) : R) < c * (((b + d : ℕ+) : ℕ) : R) := by
  have hcast : (((b + d : ℕ+) : ℕ) : R) = ((b : ℕ) : R) + ((d : ℕ) : R) := by
    rw [PNat.add_coe, Nat.cast_add]
  rw [hcast]
  constructor
  · calc a * (((b : ℕ) : R) + ((d : ℕ) : R))
        = a * ((b : ℕ) : R) + a * ((d : ℕ) : R) := by ring
      _ < a * ((b : ℕ) : R) + c * ((b : ℕ) : R) := add_lt_add_of_le_of_lt le_rfl hlt
      _ = (a + c) * ((b : ℕ) : R) := by ring
  · calc (a + c) * ((d : ℕ) : R)
        = a * ((d : ℕ) : R) + c * ((d : ℕ) : R) := by ring
      _ < c * ((b : ℕ) : R) + c * ((d : ℕ) : R) := add_lt_add_of_lt_of_le hlt le_rfl
      _ = c * (((b : ℕ) : R) + ((d : ℕ) : R)) := by ring

end GenericRing

/-! ### Bridges to `Cut ℚ` and `SternBrocotCut` (`0 [Field]` binders) -/

/-- Canonical pushforward of an integer `HomogeneousCut ℤ` to `QOU.Core.LawvereCut.Cut ℚ`. -/
def intToCutRat (c : HomogeneousCut ℤ) : Cut ℚ where
  lower x := ∃ (p : ℤ) (q : ℕ+), x ≤ (p : ℚ) / ((q : ℕ) : ℚ) ∧ c.lower (p, q)
  upper y := ∃ (r : ℤ) (s : ℕ+), (r : ℚ) / ((s : ℕ) : ℚ) ≤ y ∧ c.upper (r, s)
  lower_down _ _ hxy := fun ⟨p, q, hp, hlow⟩ => ⟨p, q, le_trans hxy hp, hlow⟩
  upper_up _ _ hxy := fun ⟨r, s, hr, hup⟩ => ⟨r, s, le_trans hr hxy, hup⟩
  ev x y := fun ⟨p, q, hx, hlow⟩ ⟨r, s, hy, hup⟩ => by
    have hev : p * ((s : ℕ) : ℤ) ≤ r * ((q : ℕ) : ℤ) := c.ev hlow hup
    have hev_q : (p : ℚ) * ((s : ℕ) : ℚ) ≤ (r : ℚ) * ((q : ℕ) : ℚ) := by exact_mod_cast hev
    have hq_pos : (0 : ℚ) < ((q : ℕ) : ℚ) := Nat.cast_pos.mpr q.pos
    have hs_pos : (0 : ℚ) < ((s : ℕ) : ℚ) := Nat.cast_pos.mpr s.pos
    have hdiv : (p : ℚ) / ((q : ℕ) : ℚ) ≤ (r : ℚ) / ((s : ℕ) : ℚ) :=
      (div_le_div_iff₀ hq_pos hs_pos).mpr hev_q
    exact le_trans hx (le_trans hdiv hy)

/-- Finite-scale resolution `WithinScale N B` on `HomogeneousCut ℤ` maps directly to
`Cut.WithinResolution ((B : ℚ) / N)` on `Cut ℚ`. -/
theorem intToCutRat_withinResolution {c : HomogeneousCut ℤ} {N : ℕ+} {B : ℤ}
    (h : c.WithinScale N B) :
    c.intToCutRat.WithinResolution ((B : ℚ) / ((N : ℕ) : ℚ)) := by
  rcases h with ⟨lo, hi, hlo, hhi, hsub⟩
  have hN_pos : (0 : ℚ) < ((N : ℕ) : ℚ) := Nat.cast_pos.mpr N.pos
  refine ⟨(lo : ℚ) / ((N : ℕ) : ℚ), (hi : ℚ) / ((N : ℕ) : ℚ),
    ⟨lo, N, le_rfl, hlo⟩, ⟨hi, N, le_rfl, hhi⟩, ?_⟩
  rw [← sub_div]
  have hsub_q : (hi : ℚ) - (lo : ℚ) ≤ (B : ℚ) := by exact_mod_cast hsub
  exact div_le_div_of_nonneg_right hsub_q (le_of_lt hN_pos)

/-- If `c : HomogeneousCut ℤ` contains `(a, b)` in cross-multiplied form, `c.intToCutRat`
contains `(a : ℚ) / b`. -/
theorem intToCutRat_contains {c : HomogeneousCut ℤ} {a : ℤ} {b : ℕ+}
    (h : c.ContainsRatio a b) :
    c.intToCutRat.Contains ((a : ℚ) / ((b : ℕ) : ℚ)) := by
  have hb_pos : (0 : ℚ) < ((b : ℕ) : ℚ) := Nat.cast_pos.mpr b.pos
  constructor
  · rintro x ⟨p, q, hx, hlow⟩
    have hq_pos : (0 : ℚ) < ((q : ℕ) : ℚ) := Nat.cast_pos.mpr q.pos
    have hle : (p : ℚ) * ((b : ℕ) : ℚ) ≤ (a : ℚ) * ((q : ℕ) : ℚ) := by
      exact_mod_cast h.1 p q hlow
    exact le_trans hx ((div_le_div_iff₀ hq_pos hb_pos).mpr hle)
  · rintro y ⟨r, s, hy, hup⟩
    have hs_pos : (0 : ℚ) < ((s : ℕ) : ℚ) := Nat.cast_pos.mpr s.pos
    have hle : (a : ℚ) * ((s : ℕ) : ℚ) ≤ (r : ℚ) * ((b : ℕ) : ℚ) := by
      exact_mod_cast h.2 r s hup
    exact le_trans ((div_le_div_iff₀ hb_pos hs_pos).mpr hle) hy

/-- Lift any `Cut ℚ` to a `HomogeneousCut ℚ` via `(p, q) ↦ p / q`. -/
def ofCutRat (c : Cut ℚ) : HomogeneousCut ℚ where
  lower pq := c.lower (pq.1 / ((pq.2 : ℕ) : ℚ))
  upper rs := c.upper (rs.1 / ((rs.2 : ℕ) : ℚ))
  lower_down {p' p q' q} hle hlow := by
    have hq' : (0 : ℚ) < ((q' : ℕ) : ℚ) := Nat.cast_pos.mpr q'.pos
    have hq : (0 : ℚ) < ((q : ℕ) : ℚ) := Nat.cast_pos.mpr q.pos
    exact c.lower_down _ _ ((div_le_div_iff₀ hq' hq).mpr hle) hlow
  upper_up {r r' s s'} hle hup := by
    have hs : (0 : ℚ) < ((s : ℕ) : ℚ) := Nat.cast_pos.mpr s.pos
    have hs' : (0 : ℚ) < ((s' : ℕ) : ℚ) := Nat.cast_pos.mpr s'.pos
    exact c.upper_up _ _ ((div_le_div_iff₀ hs hs').mpr hle) hup
  ev {p r q s} hlow hup := by
    have hq : (0 : ℚ) < ((q : ℕ) : ℚ) := Nat.cast_pos.mpr q.pos
    have hs : (0 : ℚ) < ((s : ℕ) : ℚ) := Nat.cast_pos.mpr s.pos
    exact (div_le_div_iff₀ hq hs).mp (c.ev _ _ hlow hup)

/-- Restrict a `HomogeneousCut ℚ` to `Cut ℚ` along unit denominator `1 : ℕ+`. -/
def toCutRat (c : HomogeneousCut ℚ) : Cut ℚ where
  lower x := c.lower (x, 1)
  upper y := c.upper (y, 1)
  lower_down x x' hle hlow := c.lower_down (by simpa using hle) hlow
  upper_up y y' hle hup := c.upper_up (by simpa using hle) hup
  ev x y hlow hup := by simpa using c.ev hlow hup

/-- Section-retraction identity `(ofCutRat c).toCutRat = c` on `Cut ℚ`. -/
theorem toCutRat_ofCutRat (c : Cut ℚ) : (ofCutRat c).toCutRat = c := by
  cases c
  simp [toCutRat, ofCutRat]

/-- Division-free Stern–Brocot limit cut in `HomogeneousCut ℤ` for an infinite word
`w : ℕ → Bool`, defined directly over `ℤ × ℕ+` without `ℚ` division. -/
def sternBrocotLimitHomogeneousCut (w : ℕ → Bool) : HomogeneousCut ℤ where
  lower pq := ∃ N : ℕ,
    pq.1 * ((SternBrocotCut.nodeAt w N).d : ℤ) ≤
      ((SternBrocotCut.nodeAt w N).b : ℤ) * ((pq.2 : ℕ) : ℤ)
  upper rs := ∃ N : ℕ,
    ((SternBrocotCut.nodeAt w N).a : ℤ) * ((rs.2 : ℕ) : ℤ) ≤
      rs.1 * ((SternBrocotCut.nodeAt w N).c : ℤ)
  lower_down {p' p q' q} hle := fun ⟨N, hN⟩ => by
    obtain ⟨_, _, hd⟩ := SternBrocotCut.nodeAt_good w N
    let dPos : ℕ+ := ⟨(SternBrocotCut.nodeAt w N).d, hd⟩
    exact ⟨N, cross_le_trans (q := q) (s := dPos) hle hN⟩
  upper_up {r r' s s'} hle := fun ⟨N, hN⟩ => by
    obtain ⟨_, hc, _⟩ := SternBrocotCut.nodeAt_good w N
    let cPos : ℕ+ := ⟨(SternBrocotCut.nodeAt w N).c, hc⟩
    exact ⟨N, cross_le_trans (q' := cPos) (q := s) hN hle⟩
  ev {p r q s} := fun ⟨M, hM⟩ ⟨N, hN⟩ => by
    obtain ⟨_, _, hdM⟩ := SternBrocotCut.nodeAt_good w M
    obtain ⟨_, hcN, _⟩ := SternBrocotCut.nodeAt_good w N
    let dPos : ℕ+ := ⟨(SternBrocotCut.nodeAt w M).d, hdM⟩
    let cPos : ℕ+ := ⟨(SternBrocotCut.nodeAt w N).c, hcN⟩
    have hcross_q : ((SternBrocotCut.nodeAt w M).b : ℚ) / (SternBrocotCut.nodeAt w M).d ≤
        ((SternBrocotCut.nodeAt w N).a : ℚ) / (SternBrocotCut.nodeAt w N).c :=
      (SternBrocotCut.stagedCut w).cross_stage_ev M N
    have hdM_q : (0 : ℚ) < (SternBrocotCut.nodeAt w M).d := by exact_mod_cast hdM
    have hcN_q : (0 : ℚ) < (SternBrocotCut.nodeAt w N).c := by exact_mod_cast hcN
    have hbc_q : ((SternBrocotCut.nodeAt w M).b : ℚ) * (SternBrocotCut.nodeAt w N).c ≤
        ((SternBrocotCut.nodeAt w N).a : ℚ) * (SternBrocotCut.nodeAt w M).d :=
      (div_le_div_iff₀ hdM_q hcN_q).mp hcross_q
    have hbc : ((SternBrocotCut.nodeAt w M).b : ℤ) * ((cPos : ℕ) : ℤ) ≤
        ((SternBrocotCut.nodeAt w N).a : ℤ) * ((dPos : ℕ) : ℤ) := by exact_mod_cast hbc_q
    exact cross_le_trans (cross_le_trans (q := dPos) hM hbc) hN

/-- Unimodularity `a_N d_N - b_N c_N = 1` gives exact numerator defect `1` at scale `c_N d_N`
in `HomogeneousCut ℤ` for every Stern–Brocot stage `N`. -/
theorem sternBrocotLimitHomogeneousCut_withinScale (w : ℕ → Bool) (N : ℕ) :
    ∃ cd : ℕ+, N + 1 ≤ (cd : ℕ) ∧
      (sternBrocotLimitHomogeneousCut w).WithinScale cd 1 := by
  obtain ⟨hdet, hc, hd⟩ := SternBrocotCut.nodeAt_good w N
  let cd : ℕ+ := ⟨(SternBrocotCut.nodeAt w N).c * (SternBrocotCut.nodeAt w N).d,
    Nat.mul_pos hc hd⟩
  refine ⟨cd, SternBrocotCut.nodeAt_cd_prod w N,
    ((SternBrocotCut.nodeAt w N).b : ℤ) * ((SternBrocotCut.nodeAt w N).c : ℤ),
    ((SternBrocotCut.nodeAt w N).a : ℤ) * ((SternBrocotCut.nodeAt w N).d : ℤ),
    ⟨N, ?_⟩, ⟨N, ?_⟩, ?_⟩
  · change ((SternBrocotCut.nodeAt w N).b : ℤ) * ((SternBrocotCut.nodeAt w N).c : ℤ) *
        ((SternBrocotCut.nodeAt w N).d : ℤ) ≤
      ((SternBrocotCut.nodeAt w N).b : ℤ) * ((cd : ℕ) : ℤ)
    simp only [cd, PNat.mk_coe, Nat.cast_mul]
    exact le_of_eq (by ring)
  · change ((SternBrocotCut.nodeAt w N).a : ℤ) * ((cd : ℕ) : ℤ) ≤
      ((SternBrocotCut.nodeAt w N).a : ℤ) * ((SternBrocotCut.nodeAt w N).d : ℤ) *
        ((SternBrocotCut.nodeAt w N).c : ℤ)
    simp only [cd, PNat.mk_coe, Nat.cast_mul]
    exact le_of_eq (by ring)
  · have hdet_z : ((SternBrocotCut.nodeAt w N).a : ℤ) * (SternBrocotCut.nodeAt w N).d =
        ((SternBrocotCut.nodeAt w N).b : ℤ) * (SternBrocotCut.nodeAt w N).c + 1 := by
      exact_mod_cast hdet
    linarith

/-- **Exact Bridge to `SternBrocotCut.limitCut`:**
Pushing `sternBrocotLimitHomogeneousCut w : HomogeneousCut ℤ` to `Cut ℚ` recovers
`SternBrocotCut.limitCut w` identically. -/
theorem sternBrocotLimitHomogeneousCut_intToCutRat (w : ℕ → Bool) :
    (sternBrocotLimitHomogeneousCut w).intToCutRat = SternBrocotCut.limitCut w := by
  have hlow : (sternBrocotLimitHomogeneousCut w).intToCutRat.lower =
      (SternBrocotCut.limitCut w).lower := by
    ext x
    simp only [intToCutRat, sternBrocotLimitHomogeneousCut, SternBrocotCut.limitCut,
      SternBrocotCut.stagedCut, SternBrocotCut.Node.lo]
    constructor
    · rintro ⟨p, q, hx, N, hN⟩
      obtain ⟨_, _, hd⟩ := SternBrocotCut.nodeAt_good w N
      have hq_pos : (0 : ℚ) < ((q : ℕ) : ℚ) := Nat.cast_pos.mpr q.pos
      have hd_pos : (0 : ℚ) < (SternBrocotCut.nodeAt w N).d := by exact_mod_cast hd
      have hN_q : (p : ℚ) * (SternBrocotCut.nodeAt w N).d ≤
          ((SternBrocotCut.nodeAt w N).b : ℚ) * ((q : ℕ) : ℚ) := by exact_mod_cast hN
      exact ⟨N, le_trans hx ((div_le_div_iff₀ hq_pos hd_pos).mpr hN_q)⟩
    · rintro ⟨N, hN⟩
      obtain ⟨_, _, hd⟩ := SternBrocotCut.nodeAt_good w N
      exact ⟨(SternBrocotCut.nodeAt w N).b, ⟨(SternBrocotCut.nodeAt w N).d, hd⟩,
        by simpa using hN, N, by simp⟩
  have hup : (sternBrocotLimitHomogeneousCut w).intToCutRat.upper =
      (SternBrocotCut.limitCut w).upper := by
    ext y
    simp only [intToCutRat, sternBrocotLimitHomogeneousCut, SternBrocotCut.limitCut,
      SternBrocotCut.stagedCut, SternBrocotCut.Node.hi]
    constructor
    · rintro ⟨r, s, hy, N, hN⟩
      obtain ⟨_, hc, _⟩ := SternBrocotCut.nodeAt_good w N
      have hs_pos : (0 : ℚ) < ((s : ℕ) : ℚ) := Nat.cast_pos.mpr s.pos
      have hc_pos : (0 : ℚ) < (SternBrocotCut.nodeAt w N).c := by exact_mod_cast hc
      have hN_q : ((SternBrocotCut.nodeAt w N).a : ℚ) * ((s : ℕ) : ℚ) ≤
          (r : ℚ) * (SternBrocotCut.nodeAt w N).c := by exact_mod_cast hN
      exact ⟨N, le_trans ((div_le_div_iff₀ hc_pos hs_pos).mpr hN_q) hy⟩
    · rintro ⟨N, hN⟩
      obtain ⟨_, hc, _⟩ := SternBrocotCut.nodeAt_good w N
      exact ⟨(SternBrocotCut.nodeAt w N).a, ⟨(SternBrocotCut.nodeAt w N).c, hc⟩,
        by simpa using hN, N, by simp⟩
  cases h1 : (sternBrocotLimitHomogeneousCut w).intToCutRat
  cases h2 : SternBrocotCut.limitCut w
  rw [h1, h2] at hlow hup
  simp only at hlow hup
  subst hlow hup
  rfl

end HomogeneousCut

end HomogeneousCutSection

/-! ## §2 Eudoxus slopes (`EudoxusSlope R`), Fekete soundness, and Beatty/Christoffel cuts -/

section EudoxusSlopeSection

/-- **Eudoxus Almost-Linear Slope (`EudoxusSlope R`):**
A sequence `toFun : ℕ → R` over a strict ordered commutative ring `R` with explicit non-negative
additivity defect `|f(m + n) - f m - f n| ≤ defect` for all `1 ≤ m, 1 ≤ n`. -/
structure EudoxusSlope (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Underlying sequence `ℕ → R` sampled on positive integers. -/
  toFun : ℕ → R
  /-- Explicit bound on the failure of additivity. -/
  defect : R
  /-- Non-negativity of the defect bound. -/
  defect_nonneg : 0 ≤ defect
  /-- Almost-additivity on positive natural arguments. -/
  add_defect : ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → |toFun (m + n) - toFun m - toFun n| ≤ defect

instance {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    CoeFun (EudoxusSlope R) (fun _ => ℕ → R) :=
  ⟨EudoxusSlope.toFun⟩

namespace EudoxusSlope

section GenericSlope

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Finite-induction dilation bound:
`|f (k * m) - (k : R) * f m| ≤ ((k - 1 : ℕ) : R) * f.defect` for `1 ≤ k` and `1 ≤ m`. -/
theorem nat_mul_sub_le (f : EudoxusSlope R) {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) :
    |f (k * m) - (k : R) * f m| ≤ ((k - 1 : ℕ) : R) * f.defect := by
  induction k, hk using Nat.le_induction with
  | base =>
    simp
  | succ k hk1 ih =>
    have hkm : 1 ≤ k * m := le_trans hm (Nat.le_mul_of_pos_left m hk1)
    have hsplit : f ((k + 1) * m) - ((k + 1 : ℕ) : R) * f m =
        (f (k * m + m) - f (k * m) - f m) + (f (k * m) - (k : R) * f m) := by
      have hmul : (k + 1) * m = k * m + m := Nat.succ_mul k m
      rw [hmul, Nat.cast_add, Nat.cast_one]
      ring
    rw [hsplit]
    have htri := abs_add_le (f (k * m + m) - f (k * m) - f m) (f (k * m) - (k : R) * f m)
    have hstep := f.add_defect (k * m) m hkm hm
    have hsum : f.defect + ((k - 1 : ℕ) : R) * f.defect = ((k + 1 - 1 : ℕ) : R) * f.defect := by
      have hk_sub : ((k - 1 : ℕ) : R) + 1 = (k : R) := by
        exact_mod_cast Nat.sub_add_cancel hk1
      have hk_succ : (k + 1 - 1 : ℕ) = k := Nat.add_sub_cancel k 1
      rw [hk_succ, ← hk_sub]
      ring
    exact le_trans htri (by rw [← hsum]; exact add_le_add hstep ih)

/-- **Fekete Cross-Multiplied Soundness Inequality (`fekete_cross_sub_le`):**
For every `f : EudoxusSlope R` and `1 ≤ q, 1 ≤ s`,
`|(s : R) * f q - (q : R) * f s| ≤ ((q + s - 2 : ℕ) : R) * f.defect`,
proved by finite induction through the common multiple `f (s * q) = f (q * s)` with zero
division and zero `[Field]`. -/
theorem fekete_cross_sub_le (f : EudoxusSlope R) {q s : ℕ} (hq : 1 ≤ q) (hs : 1 ≤ s) :
    |(s : R) * f q - (q : R) * f s| ≤ ((q + s - 2 : ℕ) : R) * f.defect := by
  have h1 := f.nat_mul_sub_le hs hq
  have h2 := f.nat_mul_sub_le hq hs
  rw [Nat.mul_comm q s] at h2
  have hrewrite : (s : R) * f q - (q : R) * f s =
      (f (s * q) - (q : R) * f s) - (f (s * q) - (s : R) * f q) := by ring
  rw [hrewrite]
  have htri := abs_sub (f (s * q) - (q : R) * f s) (f (s * q) - (s : R) * f q)
  have hnat : (q - 1) + (s - 1) = q + s - 2 := by omega
  have hcast : ((q - 1 : ℕ) : R) * f.defect + ((s - 1 : ℕ) : R) * f.defect =
      ((q + s - 2 : ℕ) : R) * f.defect := by
    rw [← add_mul, ← Nat.cast_add, hnat]
  exact le_trans htri (by rw [← hcast]; exact add_le_add h2 h1)

/-- Cross-multiplied bracket soundness for `eudoxusToHomogeneousCut`:
for all `q, s : ℕ+`, `(f q - defect) * s ≤ (f s + defect) * q`. -/
theorem fekete_bracket_sound (f : EudoxusSlope R) (q s : ℕ+) :
    (f q - f.defect) * ((s : ℕ) : R) ≤ (f s + f.defect) * ((q : ℕ) : R) := by
  have hfek := (abs_le.mp (f.fekete_cross_sub_le q.pos s.pos)).2
  have hle_nat : ((q : ℕ) + (s : ℕ) - 2 : ℕ) ≤ (q : ℕ) + (s : ℕ) := Nat.sub_le _ _
  have hle_R : (((q : ℕ) + (s : ℕ) - 2 : ℕ) : R) ≤ ((q : ℕ) : R) + ((s : ℕ) : R) := by
    rw [← Nat.cast_add]
    exact Nat.cast_le.mpr hle_nat
  have hmul : (((q : ℕ) + (s : ℕ) - 2 : ℕ) : R) * f.defect ≤
      (((q : ℕ) : R) + ((s : ℕ) : R)) * f.defect :=
    mul_le_mul_of_nonneg_right hle_R f.defect_nonneg
  have hcomb : ((s : ℕ) : R) * f q - ((q : ℕ) : R) * f s ≤
      (((q : ℕ) : R) + ((s : ℕ) : R)) * f.defect := le_trans hfek hmul
  linarith

/-- **Canonical Functor `eudoxusToHomogeneousCut` (`0 Coev`, `0 [Field]`):**
Maps any `EudoxusSlope R` to a division-free `HomogeneousCut R` whose stage-`M` brackets are
`((f M - defect, M), (f M + defect, M))`. -/
def eudoxusToHomogeneousCut (f : EudoxusSlope R) : HomogeneousCut R where
  lower pq := ∃ M : ℕ+, pq.1 * ((M : ℕ) : R) ≤ (f M - f.defect) * ((pq.2 : ℕ) : R)
  upper rs := ∃ K : ℕ+, (f K + f.defect) * ((rs.2 : ℕ) : R) ≤ rs.1 * ((K : ℕ) : R)
  lower_down hle := fun ⟨M, hM⟩ => ⟨M, cross_le_trans hle hM⟩
  upper_up hle := fun ⟨K, hK⟩ => ⟨K, cross_le_trans hK hle⟩
  ev := fun ⟨M, hM⟩ ⟨K, hK⟩ =>
    cross_le_trans (cross_le_trans hM (f.fekete_bracket_sound M K)) hK

/-- **Constructive `2 * defect` Scale Resolution (`eudoxusToHomogeneousCut_withinScale`):**
At every positive denominator `N : ℕ+`, `eudoxusToHomogeneousCut f` satisfies
`WithinScale N (2 * f.defect)` with zero `Coev` and zero `[Field]`. -/
theorem eudoxusToHomogeneousCut_withinScale (f : EudoxusSlope R) (N : ℕ+) :
    (eudoxusToHomogeneousCut f).WithinScale N (2 * f.defect) :=
  ⟨f N - f.defect, f N + f.defect, ⟨N, le_rfl⟩, ⟨N, le_rfl⟩, by linarith⟩

/-- Exact linear Eudoxus slope `n ↦ (n : R) * x` with `defect = 0`. -/
def linear (x : R) : EudoxusSlope R where
  toFun n := (n : R) * x
  defect := 0
  defect_nonneg := le_rfl
  add_defect m n _ _ := by
    have h0 : ((m + n : ℕ) : R) * x - (m : R) * x - (n : R) * x = 0 := by
      rw [Nat.cast_add]; ring
    rw [h0, abs_zero]

/-- On an exact linear slope `linear x`, `eudoxusToHomogeneousCut` recovers `ofPoint x`. -/
theorem eudoxusToHomogeneousCut_linear (x : R) :
    eudoxusToHomogeneousCut (linear x) = HomogeneousCut.ofPoint x := by
  ext ⟨p, q⟩
  · simp only [eudoxusToHomogeneousCut, linear, HomogeneousCut.ofPoint,
      HomogeneousCut.ofRatio, HomogeneousCut.ofRingRatio, sub_zero, PNat.val_ofNat,
      Nat.cast_one, mul_one]
    constructor
    · rintro ⟨M, hM⟩
      have hM_pos : (0 : R) < ((M : ℕ) : R) := pnat_cast_pos M
      have hM' : p * ((M : ℕ) : R) ≤ x * ((q : ℕ) : R) * ((M : ℕ) : R) := by
        calc p * ((M : ℕ) : R)
            ≤ ((M : ℕ) : R) * x * ((q : ℕ) : R) := hM
          _ = x * ((q : ℕ) : R) * ((M : ℕ) : R) := by ring
      exact le_of_mul_le_mul_right hM' hM_pos
    · intro h
      exact ⟨1, by simpa using h⟩
  · simp only [eudoxusToHomogeneousCut, linear, HomogeneousCut.ofPoint,
      HomogeneousCut.ofRatio, HomogeneousCut.ofRingRatio, add_zero, PNat.val_ofNat,
      Nat.cast_one, mul_one]
    constructor
    · rintro ⟨K, hK⟩
      have hK_pos : (0 : R) < ((K : ℕ) : R) := pnat_cast_pos K
      have hK' : x * ((q : ℕ) : R) * ((K : ℕ) : R) ≤ p * ((K : ℕ) : R) := by
        calc x * ((q : ℕ) : R) * ((K : ℕ) : R)
            = ((K : ℕ) : R) * x * ((q : ℕ) : R) := by ring
          _ ≤ p * ((K : ℕ) : R) := hK
      exact le_of_mul_le_mul_right hK' hK_pos
    · intro h
      exact ⟨1, by simpa using h⟩

/-- Pointwise sum of two Eudoxus slopes (`defect = f.defect + g.defect`). -/
def add (f g : EudoxusSlope R) : EudoxusSlope R where
  toFun n := f n + g n
  defect := f.defect + g.defect
  defect_nonneg := add_nonneg f.defect_nonneg g.defect_nonneg
  add_defect m n hm hn := by
    have hsplit : (f (m + n) + g (m + n)) - (f m + g m) - (f n + g n) =
        (f (m + n) - f m - f n) + (g (m + n) - g m - g n) := by ring
    rw [hsplit]
    exact le_trans (abs_add_le _ _) (add_le_add (f.add_defect m n hm hn) (g.add_defect m n hm hn))

/-- Pointwise negation of an Eudoxus slope (`defect = f.defect`). -/
def neg (f : EudoxusSlope R) : EudoxusSlope R where
  toFun n := -f n
  defect := f.defect
  defect_nonneg := f.defect_nonneg
  add_defect m n hm hn := by
    have hneg : (-f (m + n)) - (-f m) - (-f n) = -(f (m + n) - f m - f n) := by ring
    rw [hneg, abs_neg]
    exact f.add_defect m n hm hn

/-- Scalar multiplication of an Eudoxus slope by `c : R` (`defect = |c| * f.defect`). -/
def smul (c : R) (f : EudoxusSlope R) : EudoxusSlope R where
  toFun n := c * f n
  defect := |c| * f.defect
  defect_nonneg := mul_nonneg (abs_nonneg c) f.defect_nonneg
  add_defect m n hm hn := by
    have hmul : c * f (m + n) - c * f m - c * f n = c * (f (m + n) - f m - f n) := by ring
    rw [hmul, abs_mul]
    exact mul_le_mul_of_nonneg_left (f.add_defect m n hm hn) (abs_nonneg c)

/-- Odd extension of an `EudoxusSlope R` from positive naturals to all integers `ℤ`
(`0 ↦ 0`, `+(n+1) ↦ f(n+1)`, `-(n+1) ↦ -f(n+1)`). -/
def oddExt (f : EudoxusSlope R) : ℤ → R
  | (0 : ℤ) => 0
  | Int.ofNat (n + 1) => f (n + 1)
  | Int.negSucc n => -f (n + 1)

@[simp]
theorem oddExt_zero (f : EudoxusSlope R) : f.oddExt 0 = 0 := rfl

theorem oddExt_nat_pos (f : EudoxusSlope R) {n : ℕ} (hn : 1 ≤ n) :
    f.oddExt (n : ℤ) = f n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rfl

theorem oddExt_neg (f : EudoxusSlope R) (z : ℤ) : f.oddExt (-z) = -f.oddExt z := by
  rcases z with (_ | n) | n
  · simp [oddExt]
  · rfl
  · have hneg : -(Int.negSucc n) = ((n + 1 : ℕ) : ℤ) := rfl
    rw [hneg, f.oddExt_nat_pos (by omega)]
    simp [oddExt]

theorem oddExt_sub_pos_lt (f : EudoxusSlope R) {m n : ℕ} (hm : 1 ≤ m) (hmn : m < n) :
    |f.oddExt ((m : ℤ) - (n : ℤ)) - f m + f n| ≤ f.defect := by
  have hk : 1 ≤ n - m := by omega
  have hsum : (n - m) + m = n := Nat.sub_add_cancel (le_of_lt hmn)
  have hz : (m : ℤ) - (n : ℤ) = -(((n - m : ℕ) : ℤ)) := by omega
  rw [hz, f.oddExt_neg, f.oddExt_nat_pos hk]
  have heq : -f (n - m) - f m + f n = f ((n - m) + m) - f (n - m) - f m := by
    rw [hsum]; ring
  rw [heq]
  exact f.add_defect (n - m) m hk hm

/-- The odd extension `f.oddExt : ℤ → R` preserves the exact same additivity defect `f.defect`
across all `x, y : ℤ`. -/
theorem oddExt_add_defect (f : EudoxusSlope R) (x y : ℤ) :
    |f.oddExt (x + y) - f.oddExt x - f.oddExt y| ≤ f.defect := by
  rcases lt_trichotomy x 0 with hx_neg | rfl | hx_pos
  · rcases lt_trichotomy y 0 with hy_neg | rfl | hy_pos
    · obtain ⟨m, hm, rfl⟩ : ∃ m : ℕ, 1 ≤ m ∧ x = -(m : ℤ) :=
        ⟨(-x).toNat, by omega, by omega⟩
      obtain ⟨n, hn, rfl⟩ : ∃ n : ℕ, 1 ≤ n ∧ y = -(n : ℤ) :=
        ⟨(-y).toNat, by omega, by omega⟩
      have hxy : -(m : ℤ) + -(n : ℤ) = -(((m + n : ℕ) : ℤ)) := by push_cast; ring
      rw [hxy, f.oddExt_neg, f.oddExt_neg, f.oddExt_neg,
        f.oddExt_nat_pos (by omega), f.oddExt_nat_pos hm, f.oddExt_nat_pos hn]
      have hneg : -f (m + n) - -f m - -f n = -(f (m + n) - f m - f n) := by ring
      rw [hneg, abs_neg]
      exact f.add_defect m n hm hn
    · simp [f.defect_nonneg]
    · obtain ⟨m, hm, rfl⟩ : ∃ m : ℕ, 1 ≤ m ∧ x = -(m : ℤ) :=
        ⟨(-x).toNat, by omega, by omega⟩
      obtain ⟨n, hn, rfl⟩ : ∃ n : ℕ, 1 ≤ n ∧ y = (n : ℤ) :=
        ⟨y.toNat, by omega, by omega⟩
      rcases lt_trichotomy n m with hnm | rfl | hmn
      · have h1 := f.oddExt_sub_pos_lt hn hnm
        have heq : f.oddExt (-(m : ℤ) + (n : ℤ)) - f.oddExt (-(m : ℤ)) - f.oddExt (n : ℤ) =
            f.oddExt ((n : ℤ) - (m : ℤ)) - f n + f m := by
          have hz : -(m : ℤ) + (n : ℤ) = (n : ℤ) - (m : ℤ) := by ring
          rw [hz, f.oddExt_neg, f.oddExt_nat_pos hm, f.oddExt_nat_pos hn]
          ring
        rwa [heq]
      · simp [f.oddExt_neg, f.defect_nonneg]
      · have hk : 1 ≤ n - m := by omega
        have hz : -(m : ℤ) + (n : ℤ) = ((n - m : ℕ) : ℤ) := by omega
        have hsum : m + (n - m) = n := Nat.add_sub_of_le (le_of_lt hmn)
        rw [hz, f.oddExt_nat_pos hk, f.oddExt_neg, f.oddExt_nat_pos hm, f.oddExt_nat_pos hn]
        have heq : f (n - m) - -f m - f n = -(f (m + (n - m)) - f m - f (n - m)) := by
          rw [hsum]; ring
        rw [heq, abs_neg]
        exact f.add_defect m (n - m) hm hk
  · simp [f.defect_nonneg]
  · rcases lt_trichotomy y 0 with hy_neg | rfl | hy_pos
    · obtain ⟨m, hm, rfl⟩ : ∃ m : ℕ, 1 ≤ m ∧ x = (m : ℤ) :=
        ⟨x.toNat, by omega, by omega⟩
      obtain ⟨n, hn, rfl⟩ : ∃ n : ℕ, 1 ≤ n ∧ y = -(n : ℤ) :=
        ⟨(-y).toNat, by omega, by omega⟩
      rcases lt_trichotomy m n with hmn | rfl | hnm
      · have h1 := f.oddExt_sub_pos_lt hm hmn
        have hz : (m : ℤ) + -(n : ℤ) = (m : ℤ) - (n : ℤ) := by ring
        rw [hz, f.oddExt_nat_pos hm, f.oddExt_neg, f.oddExt_nat_pos hn]
        have heq : f.oddExt ((m : ℤ) - (n : ℤ)) - f m - -f n =
            f.oddExt ((m : ℤ) - (n : ℤ)) - f m + f n := by ring
        rwa [heq]
      · simp [f.oddExt_neg, f.defect_nonneg]
      · have hk : 1 ≤ m - n := by omega
        have hz : (m : ℤ) + -(n : ℤ) = ((m - n : ℕ) : ℤ) := by omega
        have hsum : (m - n) + n = m := Nat.sub_add_cancel (le_of_lt hnm)
        rw [hz, f.oddExt_nat_pos hk, f.oddExt_nat_pos hm, f.oddExt_neg, f.oddExt_nat_pos hn]
        have heq : f (m - n) - f m - -f n = -(f ((m - n) + n) - f (m - n) - f n) := by
          rw [hsum]; ring
        rw [heq, abs_neg]
        exact f.add_defect (m - n) n hk hn
    · simp [f.defect_nonneg]
    · obtain ⟨m, hm, rfl⟩ : ∃ m : ℕ, 1 ≤ m ∧ x = (m : ℤ) :=
        ⟨x.toNat, by omega, by omega⟩
      obtain ⟨n, hn, rfl⟩ : ∃ n : ℕ, 1 ≤ n ∧ y = (n : ℤ) :=
        ⟨y.toNat, by omega, by omega⟩
      have hxy : (m : ℤ) + (n : ℤ) = ((m + n : ℕ) : ℤ) := by push_cast; rfl
      rw [hxy, f.oddExt_nat_pos (by omega), f.oddExt_nat_pos hm, f.oddExt_nat_pos hn]
      exact f.add_defect m n hm hn

/-- Linear growth bound `|f.oddExt z| ≤ (z.natAbs : R) * (|f 1| + f.defect)` for all `z : ℤ`. -/
theorem abs_oddExt_le (f : EudoxusSlope R) (z : ℤ) :
    |f.oddExt z| ≤ (z.natAbs : R) * (|f 1| + f.defect) := by
  suffices hnat : ∀ k : ℕ, |f.oddExt (k : ℤ)| ≤ (k : R) * (|f 1| + f.defect) by
    rcases Int.natAbs_eq z with hz | hz
    · conv_lhs => rw [hz]
      exact hnat z.natAbs
    · conv_lhs => rw [hz]
      rw [f.oddExt_neg, abs_neg]
      exact hnat z.natAbs
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    rcases k with _ | k
    · rw [Nat.zero_add, f.oddExt_nat_pos (le_refl 1), Nat.cast_one, one_mul]
      linarith [f.defect_nonneg]
    · have hk1 : 1 ≤ k + 1 := by omega
      have hstep := f.add_defect (k + 1) 1 hk1 (le_refl 1)
      rw [f.oddExt_nat_pos (by omega)]
      rw [f.oddExt_nat_pos hk1] at ih
      have hsplit : f (k + 1 + 1) = (f (k + 1 + 1) - f (k + 1) - f 1) + f (k + 1) + f 1 := by ring
      rw [hsplit]
      have htri1 := abs_add_le ((f (k + 1 + 1) - f (k + 1) - f 1) + f (k + 1)) (f 1)
      have htri2 := abs_add_le (f (k + 1 + 1) - f (k + 1) - f 1) (f (k + 1))
      have hcast : ((k + 1 + 1 : ℕ) : R) * (|f 1| + f.defect) =
          ((k + 1 : ℕ) : R) * (|f 1| + f.defect) + (|f 1| + f.defect) := by
        push_cast; ring
      linarith

/-- **Composition of Eudoxus Slopes (`comp`):**
Composes an `R`-valued slope `g : EudoxusSlope R` with an integer-valued slope
`f : EudoxusSlope ℤ` via `n ↦ g.oddExt (f n)` (giving multiplication of Eudoxus reals when
`R = ℤ`). -/
def comp (g : EudoxusSlope R) (f : EudoxusSlope ℤ) : EudoxusSlope R where
  toFun n := g.oddExt (f n)
  defect := 2 * g.defect + (f.defect.toNat : R) * (|g 1| + g.defect)
  defect_nonneg := add_nonneg (mul_nonneg (by norm_num) g.defect_nonneg)
    (mul_nonneg (Nat.cast_nonneg _) (add_nonneg (abs_nonneg _) g.defect_nonneg))
  add_defect m n hm hn := by
    set Δ : ℤ := f (m + n) - f m - f n
    have hfm : f (m + n) = (f m + f n) + Δ := by dsimp [Δ]; ring
    have hsplit : g.oddExt (f (m + n)) - g.oddExt (f m) - g.oddExt (f n) =
        (g.oddExt ((f m + f n) + Δ) - g.oddExt (f m + f n) - g.oddExt Δ) +
          (g.oddExt (f m + f n) - g.oddExt (f m) - g.oddExt (f n)) + g.oddExt Δ := by
      rw [hfm]; ring
    rw [hsplit]
    have h1 := g.oddExt_add_defect (f m + f n) Δ
    have h2 := g.oddExt_add_defect (f m) (f n)
    have h3 := g.abs_oddExt_le Δ
    have hΔ_abs : |Δ| ≤ f.defect := f.add_defect m n hm hn
    have hnat_le : Δ.natAbs ≤ f.defect.toNat := by
      have habs : (Δ.natAbs : ℤ) = |Δ| := Int.natCast_natAbs Δ
      have ht : (f.defect.toNat : ℤ) = f.defect := Int.toNat_of_nonneg f.defect_nonneg
      exact Int.ofNat_le.mp (by linarith)
    have hcast_le : (Δ.natAbs : R) ≤ (f.defect.toNat : R) := Nat.cast_le.mpr hnat_le
    have h3' : |g.oddExt Δ| ≤ (f.defect.toNat : R) * (|g 1| + g.defect) :=
      le_trans h3 (mul_le_mul_of_nonneg_right hcast_le (add_nonneg (abs_nonneg _) g.defect_nonneg))
    have htri1 := abs_add_le
      ((g.oddExt ((f m + f n) + Δ) - g.oddExt (f m + f n) - g.oddExt Δ) +
        (g.oddExt (f m + f n) - g.oddExt (f m) - g.oddExt (f n)))
      (g.oddExt Δ)
    have htri2 := abs_add_le
      (g.oddExt ((f m + f n) + Δ) - g.oddExt (f m + f n) - g.oddExt Δ)
      (g.oddExt (f m + f n) - g.oddExt (f m) - g.oddExt (f n))
    linarith

end GenericSlope

/-! ### Pure-integer rational slopes (`divSlope`) & resolution of `SternBrocotCut` §3 -/

/-- Pure-integer Euclidean-division Eudoxus slope `n ↦ ((n : ℤ) * a) / (b : ℤ)` for `(a, b) : ℤ × ℕ+`,
with `defect = 1` and zero `ℚ` or `[Field]` dependencies. -/
def divSlope (a : ℤ) (b : ℕ+) : EudoxusSlope ℤ where
  toFun n := ((n : ℤ) * a) / ((b : ℕ) : ℤ)
  defect := 1
  defect_nonneg := by norm_num
  add_defect m n _ _ := by
    have hb_pos : (0 : ℤ) < ((b : ℕ) : ℤ) := Nat.cast_pos.mpr b.pos
    have hb_ne : ((b : ℕ) : ℤ) ≠ 0 := ne_of_gt hb_pos
    set qm := ((m : ℤ) * a) / ((b : ℕ) : ℤ)
    set rm := ((m : ℤ) * a) % ((b : ℕ) : ℤ)
    set qn := ((n : ℤ) * a) / ((b : ℕ) : ℤ)
    set rn := ((n : ℤ) * a) % ((b : ℕ) : ℤ)
    set qmn := (((m + n : ℕ) : ℤ) * a) / ((b : ℕ) : ℤ)
    set rmn := (((m + n : ℕ) : ℤ) * a) % ((b : ℕ) : ℤ)
    have hm_eq : rm + ((b : ℕ) : ℤ) * qm = (m : ℤ) * a := Int.emod_add_mul_ediv _ _
    have hn_eq : rn + ((b : ℕ) : ℤ) * qn = (n : ℤ) * a := Int.emod_add_mul_ediv _ _
    have hmn_eq : rmn + ((b : ℕ) : ℤ) * qmn = ((m + n : ℕ) : ℤ) * a := Int.emod_add_mul_ediv _ _
    have hrm0 : 0 ≤ rm := Int.emod_nonneg _ hb_ne
    have hrm1 : rm < ((b : ℕ) : ℤ) := Int.emod_lt_of_pos _ hb_pos
    have hrn0 : 0 ≤ rn := Int.emod_nonneg _ hb_ne
    have hrn1 : rn < ((b : ℕ) : ℤ) := Int.emod_lt_of_pos _ hb_pos
    have hrmn0 : 0 ≤ rmn := Int.emod_nonneg _ hb_ne
    have hrmn1 : rmn < ((b : ℕ) : ℤ) := Int.emod_lt_of_pos _ hb_pos
    have hadd : ((m + n : ℕ) : ℤ) * a = (m : ℤ) * a + (n : ℤ) * a := by push_cast; ring
    have hrel : ((b : ℕ) : ℤ) * (qmn - qm - qn) = rm + rn - rmn := by linarith
    rw [abs_le]
    constructor
    · by_contra hlt
      have hle_neg : qmn - qm - qn ≤ -2 := by omega
      have hmul : ((b : ℕ) : ℤ) * (qmn - qm - qn) ≤ ((b : ℕ) : ℤ) * (-2) :=
        mul_le_mul_of_nonneg_left hle_neg (le_of_lt hb_pos)
      linarith
    · by_contra hgt
      have hge_two : 2 ≤ qmn - qm - qn := by omega
      have hmul : ((b : ℕ) : ℤ) * 2 ≤ ((b : ℕ) : ℤ) * (qmn - qm - qn) :=
        mul_le_mul_of_nonneg_left hge_two (le_of_lt hb_pos)
      linarith

/-- Pointwise addition of pure-integer Eudoxus slopes `(divSlope a₁ b₁).add (divSlope a₂ b₂)`
always contains the exact cross-multiplied sum `(a₁ b₂ + a₂ b₁, b₁ b₂)` in `HomogeneousCut ℤ`. -/
theorem divSlope_add_containsRatio (a₁ a₂ : ℤ) (b₁ b₂ : ℕ+) :
    (eudoxusToHomogeneousCut ((divSlope a₁ b₁).add (divSlope a₂ b₂))).ContainsRatio
      (a₁ * ((b₂ : ℕ) : ℤ) + a₂ * ((b₁ : ℕ) : ℤ)) (b₁ * b₂) := by
  have hb1_pos : (0 : ℤ) < ((b₁ : ℕ) : ℤ) := Nat.cast_pos.mpr b₁.pos
  have hb2_pos : (0 : ℤ) < ((b₂ : ℕ) : ℤ) := Nat.cast_pos.mpr b₂.pos
  have hcast : (((b₁ * b₂ : ℕ+) : ℕ) : ℤ) = ((b₁ : ℕ) : ℤ) * ((b₂ : ℕ) : ℤ) := by
    rw [PNat.mul_coe, Nat.cast_mul]
  constructor
  · intro p q ⟨M, hM⟩
    have hq1_le : (((M : ℕ) : ℤ) * a₁ / ((b₁ : ℕ) : ℤ)) * ((b₁ : ℕ) : ℤ) ≤ ((M : ℕ) : ℤ) * a₁ :=
      Int.ediv_mul_le _ (ne_of_gt hb1_pos)
    have hq2_le : (((M : ℕ) : ℤ) * a₂ / ((b₂ : ℕ) : ℤ)) * ((b₂ : ℕ) : ℤ) ≤ ((M : ℕ) : ℤ) * a₂ :=
      Int.ediv_mul_le _ (ne_of_gt hb2_pos)
    have hm1 := mul_le_mul_of_nonneg_right hq1_le (le_of_lt hb2_pos)
    have hm2 := mul_le_mul_of_nonneg_right hq2_le (le_of_lt hb1_pos)
    have hstage : ((divSlope a₁ b₁).add (divSlope a₂ b₂) M -
          ((divSlope a₁ b₁).add (divSlope a₂ b₂)).defect) * (((b₁ * b₂ : ℕ+) : ℕ) : ℤ) ≤
        (a₁ * ((b₂ : ℕ) : ℤ) + a₂ * ((b₁ : ℕ) : ℤ)) * ((M : ℕ) : ℤ) := by
      simp only [add, divSlope, hcast]
      nlinarith
    exact cross_le_trans hM hstage
  · intro r s ⟨K, hK⟩
    have hr1_lt := Int.emod_lt_of_pos (((K : ℕ) : ℤ) * a₁) hb1_pos
    have hr1_eq := Int.emod_add_mul_ediv (((K : ℕ) : ℤ) * a₁) ((b₁ : ℕ) : ℤ)
    have hr2_lt := Int.emod_lt_of_pos (((K : ℕ) : ℤ) * a₂) hb2_pos
    have hr2_eq := Int.emod_add_mul_ediv (((K : ℕ) : ℤ) * a₂) ((b₂ : ℕ) : ℤ)
    have hq1_ge : ((K : ℕ) : ℤ) * a₁ ≤
        (((K : ℕ) : ℤ) * a₁ / ((b₁ : ℕ) : ℤ) + 1) * ((b₁ : ℕ) : ℤ) := by nlinarith
    have hq2_ge : ((K : ℕ) : ℤ) * a₂ ≤
        (((K : ℕ) : ℤ) * a₂ / ((b₂ : ℕ) : ℤ) + 1) * ((b₂ : ℕ) : ℤ) := by nlinarith
    have hm1 := mul_le_mul_of_nonneg_right hq1_ge (le_of_lt hb2_pos)
    have hm2 := mul_le_mul_of_nonneg_right hq2_ge (le_of_lt hb1_pos)
    have hstage : (a₁ * ((b₂ : ℕ) : ℤ) + a₂ * ((b₁ : ℕ) : ℤ)) * ((K : ℕ) : ℤ) ≤
        ((divSlope a₁ b₁).add (divSlope a₂ b₂) K +
          ((divSlope a₁ b₁).add (divSlope a₂ b₂)).defect) * (((b₁ * b₂ : ℕ+) : ℕ) : ℤ) := by
      simp only [add, divSlope, hcast]
      nlinarith
    exact cross_le_trans hstage hK

/-- **Resolution of `SternBrocotCut` §3's Genetic-Addition Counterexample:**
Whereas Conway's genetic addition on Stern–Brocot parents sends `1/3 + 1/3` to the interval
`(1/3, 5/6)` whose Stern–Brocot-simplest rational is `1/2 ≠ 2/3`
(`SternBrocotCut.sternBrocot_genetic_sum_counterexample`), pointwise Eudoxus addition
`(divSlope 1 3).add (divSlope 1 3)` contains `(2, 3)` (`2/3`), accepts the lower probe
`(8, 15)` at stage `15`, and strictly refutes `(1, 2)` (`1/2`). -/
theorem eudoxus_resolves_sternBrocot_one_third_sum :
    let s₁₃ := divSlope 1 3
    let c := eudoxusToHomogeneousCut (s₁₃.add s₁₃)
    c.ContainsRatio 2 3 ∧
      c.lower (8, 15) ∧
      ¬ c.ContainsRatio 1 2 := by
  intro s₁₃ c
  have hcont69 : c.ContainsRatio 6 9 := by
    exact divSlope_add_containsRatio 1 1 3 3
  have hcont23 : c.ContainsRatio 2 3 := by
    constructor
    · intro p q hlow
      have h69 := hcont69.1 p q hlow
      simp only [PNat.val_ofNat, Nat.cast_ofNat] at h69 ⊢
      linarith
    · intro r s hup
      have h69 := hcont69.2 r s hup
      simp only [PNat.val_ofNat, Nat.cast_ofNat] at h69 ⊢
      linarith
  have hlow815 : c.lower (8, 15) := ⟨15, by decide⟩
  refine ⟨hcont23, hlow815, ?_⟩
  intro hbad
  have hle := hbad.1 8 15 hlow815
  simp only [PNat.val_ofNat, Nat.cast_ofNat] at hle
  omega

/-! ### Beatty / Christoffel floor-slope bridge (`beattySlope`) -/

/-- **Beatty / Christoffel Floor Slope (`beattySlope`):**
Over any floor ring `K` (`0 [Field]` binders), `n ↦ ⌊(n : K) * α⌋` defines an integer
`EudoxusSlope ℤ` with `defect = 1`. -/
def beattySlope {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [FloorRing K]
    (α : K) : EudoxusSlope ℤ where
  toFun n := ⌊(n : K) * α⌋
  defect := 1
  defect_nonneg := by norm_num
  add_defect m n _ _ := by
    set x : K := (m : K) * α
    set y : K := (n : K) * α
    have hxy : ((m + n : ℕ) : K) * α = x + y := by rw [Nat.cast_add]; ring
    rw [hxy]
    have h1 : ((⌊x⌋ + ⌊y⌋ : ℤ) : K) ≤ x + y := by
      rw [Int.cast_add]
      exact add_le_add (Int.floor_le x) (Int.floor_le y)
    have hlow : ⌊x⌋ + ⌊y⌋ ≤ ⌊x + y⌋ := Int.le_floor.mpr h1
    have h2 : x + y < ((⌊x⌋ + ⌊y⌋ + 1 : ℤ) : K) + 1 := by
      have hx := Int.lt_floor_add_one x
      have hy := Int.lt_floor_add_one y
      push_cast
      linarith
    have h3 : (⌊x + y⌋ : K) < ((⌊x⌋ + ⌊y⌋ + 1 : ℤ) : K) + 1 :=
      lt_of_le_of_lt (Int.floor_le (x + y)) h2
    have h3' : (⌊x + y⌋ : K) < ((⌊x⌋ + ⌊y⌋ + 2 : ℤ) : K) := by
      convert h3 using 1; push_cast; ring
    have hup_lt : ⌊x + y⌋ < ⌊x⌋ + ⌊y⌋ + 2 := Int.cast_lt.mp h3'
    rw [abs_le]
    omega

/-- **Christoffel Mechanical-Word Dichotomy (`beattySlope_superadditive_dichotomy`):**
For every `α : K` and `m, n : ℕ`, `⌊(m + n) α⌋ - ⌊m α⌋ - ⌊n α⌋` is either `0` or `1`,
so consecutive differences `⌊(n + 1) α⌋ - ⌊n α⌋` take only the two values `⌊α⌋` and `⌊α⌋ + 1`. -/
theorem beattySlope_superadditive_dichotomy {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [FloorRing K] (α : K) (m n : ℕ) :
    (beattySlope α (m + n) - beattySlope α m - beattySlope α n = 0 ∨
        beattySlope α (m + n) - beattySlope α m - beattySlope α n = 1) ∧
      (beattySlope α (n + 1) - beattySlope α n = ⌊α⌋ ∨
        beattySlope α (n + 1) - beattySlope α n = ⌊α⌋ + 1) := by
  have hsuper : ∀ a b : ℕ,
      beattySlope α (a + b) - beattySlope α a - beattySlope α b = 0 ∨
        beattySlope α (a + b) - beattySlope α a - beattySlope α b = 1 := by
    intro a b
    simp only [beattySlope]
    set x : K := (a : K) * α
    set y : K := (b : K) * α
    have hxy : ((a + b : ℕ) : K) * α = x + y := by rw [Nat.cast_add]; ring
    rw [hxy]
    have hlow : ⌊x⌋ + ⌊y⌋ ≤ ⌊x + y⌋ := Int.le_floor.mpr (by
      rw [Int.cast_add]; exact add_le_add (Int.floor_le x) (Int.floor_le y))
    have h3 : (⌊x + y⌋ : K) < ((⌊x⌋ + ⌊y⌋ + 2 : ℤ) : K) := by
      have hx := Int.lt_floor_add_one x
      have hy := Int.lt_floor_add_one y
      have hfl := Int.floor_le (x + y)
      push_cast; linarith
    have hup : ⌊x + y⌋ < ⌊x⌋ + ⌊y⌋ + 2 := Int.cast_lt.mp h3
    omega
  refine ⟨hsuper m n, ?_⟩
  have h1 := hsuper n 1
  have hb1 : beattySlope α 1 = ⌊α⌋ := by simp [beattySlope]
  rw [hb1] at h1
  rcases h1 with h0 | h1'
  · left; omega
  · right; omega

/-- Over `ℚ`, the Beatty slope of any `α : ℚ` pushes forward to a located `Cut ℚ` containing `α`
with zero `Coev`. -/
theorem beattySlope_rat_located (α : ℚ) :
    (eudoxusToHomogeneousCut (beattySlope α)).intToCutRat.Contains α ∧
      (eudoxusToHomogeneousCut (beattySlope α)).intToCutRat.Located := by
  refine ⟨?_, ?_⟩
  · constructor
    · rintro x ⟨p, q, hx, M, hM⟩
      have hM_pos : (0 : ℚ) < ((M : ℕ) : ℚ) := Nat.cast_pos.mpr M.pos
      have hq_pos : (0 : ℚ) < ((q : ℕ) : ℚ) := Nat.cast_pos.mpr q.pos
      have hfl : (⌊((M : ℕ) : ℚ) * α⌋ : ℚ) ≤ ((M : ℕ) : ℚ) * α := Int.floor_le _
      have hM_q : (p : ℚ) * ((M : ℕ) : ℚ) ≤
          ((⌊((M : ℕ) : ℚ) * α⌋ : ℚ) - 1) * ((q : ℕ) : ℚ) := by
        simpa [beattySlope] using (show (p : ℚ) * ((M : ℕ) : ℚ) ≤
          (((beattySlope α M - (beattySlope α).defect : ℤ) : ℚ)) * ((q : ℕ) : ℚ) by
            exact_mod_cast hM)
      have hmul : (p : ℚ) * ((M : ℕ) : ℚ) ≤ α * ((q : ℕ) : ℚ) * ((M : ℕ) : ℚ) := by nlinarith
      have hle : (p : ℚ) ≤ α * ((q : ℕ) : ℚ) := le_of_mul_le_mul_right hmul hM_pos
      exact le_trans hx ((div_le_iff₀ hq_pos).mpr hle)
    · rintro y ⟨r, s, hy, K, hK⟩
      have hK_pos : (0 : ℚ) < ((K : ℕ) : ℚ) := Nat.cast_pos.mpr K.pos
      have hs_pos : (0 : ℚ) < ((s : ℕ) : ℚ) := Nat.cast_pos.mpr s.pos
      have hfl : ((K : ℕ) : ℚ) * α < (⌊((K : ℕ) : ℚ) * α⌋ : ℚ) + 1 := Int.lt_floor_add_one _
      have hK_q : ((⌊((K : ℕ) : ℚ) * α⌋ : ℚ) + 1) * ((s : ℕ) : ℚ) ≤
          (r : ℚ) * ((K : ℕ) : ℚ) := by
        simpa [beattySlope] using (show
          (((beattySlope α K + (beattySlope α).defect : ℤ) : ℚ)) * ((s : ℕ) : ℚ) ≤
            (r : ℚ) * ((K : ℕ) : ℚ) by exact_mod_cast hK)
      have hmul : α * ((s : ℕ) : ℚ) * ((K : ℕ) : ℚ) ≤ (r : ℚ) * ((K : ℕ) : ℚ) := by nlinarith
      have hle : α * ((s : ℕ) : ℚ) ≤ (r : ℚ) := le_of_mul_le_mul_right hmul hK_pos
      exact le_trans ((le_div_iff₀ hs_pos).mpr hle) hy
  · intro ε hε
    have hε2 : 0 < ε / 2 := half_pos hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε2
    let Npos : ℕ+ := ⟨N + 1, Nat.succ_pos N⟩
    have hw := HomogeneousCut.intToCutRat_withinResolution
      (eudoxusToHomogeneousCut_withinScale (beattySlope α) Npos)
    refine hw.mono ?_
    change ((2 * (beattySlope α).defect : ℤ) : ℚ) / ((N + 1 : ℕ) : ℚ) ≤ ε
    simp only [beattySlope, mul_one, Int.cast_ofNat, Nat.cast_add, Nat.cast_one]
    have h2 : (2 : ℚ) / ((N : ℚ) + 1) = 2 * (1 / ((N : ℚ) + 1)) := by ring
    rw [h2]
    linarith

end EudoxusSlope

end EudoxusSlopeSection

/-! ## §3 Surreal Conway-graded ring (`ConwayLaurent R`), 3-grade jets, and `ε`-separation vs `O(1)` collapse -/

section SurrealConwayAlignment

/-- **Conway-Graded Surreal Laurent Ring (`ConwayLaurent R`):**
Type wrapper equipping `LaurentPolynomial R` (`R[ω, ω⁻¹]` with `ω = T 1`, `ε = T (-1)`,
`ω * ε = 1`) with the lexicographic Conway-leader linear order, hosting the 3-grade surreal
jets `c₁ ω + c₀ + c₋₁ ε`. -/
@[ext]
structure ConwayLaurent (R : Type*) [CommRing R] where
  /-- Underlying Laurent polynomial in `R[T; T⁻¹]`. -/
  toLaurent : LaurentPolynomial R

namespace ConwayLaurent

section RingStructure

variable {R : Type*} [CommRing R]

theorem toLaurent_injective : Function.Injective (ConwayLaurent.toLaurent (R := R)) := by
  intro x y h; cases x; cases y; cases h; rfl

noncomputable instance : Zero (ConwayLaurent R) := ⟨⟨0⟩⟩
noncomputable instance : One (ConwayLaurent R) := ⟨⟨1⟩⟩
noncomputable instance : Add (ConwayLaurent R) := ⟨fun x y => ⟨x.toLaurent + y.toLaurent⟩⟩
noncomputable instance : Neg (ConwayLaurent R) := ⟨fun x => ⟨-x.toLaurent⟩⟩
noncomputable instance : Sub (ConwayLaurent R) := ⟨fun x y => ⟨x.toLaurent - y.toLaurent⟩⟩
noncomputable instance : Mul (ConwayLaurent R) := ⟨fun x y => ⟨x.toLaurent * y.toLaurent⟩⟩
noncomputable instance : Pow (ConwayLaurent R) ℕ := ⟨fun x n => ⟨x.toLaurent ^ n⟩⟩
noncomputable instance : SMul ℕ (ConwayLaurent R) := ⟨fun n x => ⟨n • x.toLaurent⟩⟩
noncomputable instance : SMul ℤ (ConwayLaurent R) := ⟨fun z x => ⟨z • x.toLaurent⟩⟩
noncomputable instance : NatCast (ConwayLaurent R) := ⟨fun n => ⟨(n : LaurentPolynomial R)⟩⟩
noncomputable instance : IntCast (ConwayLaurent R) := ⟨fun z => ⟨(z : LaurentPolynomial R)⟩⟩

@[simp] theorem toLaurent_zero : (0 : ConwayLaurent R).toLaurent = 0 := rfl
@[simp] theorem toLaurent_one : (1 : ConwayLaurent R).toLaurent = 1 := rfl
@[simp] theorem toLaurent_add (x y : ConwayLaurent R) :
    (x + y).toLaurent = x.toLaurent + y.toLaurent := rfl
@[simp] theorem toLaurent_neg (x : ConwayLaurent R) : (-x).toLaurent = -x.toLaurent := rfl
@[simp] theorem toLaurent_sub (x y : ConwayLaurent R) :
    (x - y).toLaurent = x.toLaurent - y.toLaurent := rfl
@[simp] theorem toLaurent_mul (x y : ConwayLaurent R) :
    (x * y).toLaurent = x.toLaurent * y.toLaurent := rfl
@[simp] theorem toLaurent_natCast (n : ℕ) :
    ((n : ConwayLaurent R)).toLaurent = (n : LaurentPolynomial R) := rfl
@[simp] theorem toLaurent_intCast (z : ℤ) :
    ((z : ConwayLaurent R)).toLaurent = (z : LaurentPolynomial R) := rfl

noncomputable instance : CommRing (ConwayLaurent R) :=
  toLaurent_injective.commRing _
    rfl rfl (fun _ _ => rfl) (fun _ _ => rfl) (fun _ => rfl) (fun _ _ => rfl)
    (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl) (fun _ => rfl) (fun _ => rfl)

/-- Extract the coefficient at Conway grade `m : ℤ` (`ω^m`). -/
def coeff (f : ConwayLaurent R) (m : ℤ) : R := laurentCoeff f.toLaurent m

/-- Grade-`0` constant ring embedding `R →+* ConwayLaurent R`. -/
noncomputable def const : R →+* ConwayLaurent R where
  toFun r := ⟨LaurentPolynomial.C r⟩
  map_one' := by ext1; simp
  map_mul' a b := by ext1; simp
  map_zero' := by ext1; simp
  map_add' a b := by ext1; simp

/-- Conway infinite unit `ω = T 1` (grade `+1`). -/
noncomputable def omega : ConwayLaurent R := ⟨LaurentPolynomial.T 1⟩

/-- Conway infinitesimal unit `ε = T (-1) = ω⁻¹` (grade `-1`). -/
noncomputable def eps : ConwayLaurent R := ⟨LaurentPolynomial.T (-1)⟩

/-- Reciprocity `ω * ε = 1` inside `ConwayLaurent R` with zero `[Field]`. -/
theorem omega_mul_eps : (omega : ConwayLaurent R) * eps = 1 := by
  ext1
  simp only [toLaurent_mul, toLaurent_one, omega, eps, ← LaurentPolynomial.T_add]
  have hz : (1 : ℤ) + (-1) = 0 := by omega
  rw [hz, LaurentPolynomial.T_zero]

/-- **Explicit 3-Grade Surreal Jet (`surrealJet3`):**
`surrealJet3 c₁ c₀ cm1 = c₁ ω + c₀ + cm1 ε` inside `ConwayLaurent R`. -/
noncomputable def surrealJet3 (c₁ c₀ cm1 : R) : ConwayLaurent R :=
  const c₁ * omega + const c₀ + const cm1 * eps

@[simp] theorem coeff_zero (m : ℤ) : coeff (0 : ConwayLaurent R) m = 0 := rfl
@[simp] theorem coeff_add (f g : ConwayLaurent R) (m : ℤ) :
    coeff (f + g) m = coeff f m + coeff g m := rfl
@[simp] theorem coeff_sub (f g : ConwayLaurent R) (m : ℤ) :
    coeff (f - g) m = coeff f m - coeff g m := rfl
@[simp] theorem coeff_neg (f : ConwayLaurent R) (m : ℤ) :
    coeff (-f) m = -coeff f m := rfl

theorem ext_coeff {f g : ConwayLaurent R} (h : ∀ m : ℤ, coeff f m = coeff g m) : f = g := by
  ext1
  exact LaurentPolynomial.ext h

theorem mem_support_iff_coeff (f : ConwayLaurent R) (m : ℤ) :
    m ∈ f.toLaurent.coeff.support ↔ coeff f m ≠ 0 :=
  Finsupp.mem_support_iff

theorem coeff_const (r : R) (m : ℤ) : coeff (const r) m = if 0 = m then r else 0 :=
  laurentCoeff_C r m

theorem coeff_omega (m : ℤ) : coeff (omega : ConwayLaurent R) m = if 1 = m then 1 else 0 :=
  laurentCoeff_T 1 m

theorem coeff_eps (m : ℤ) : coeff (eps : ConwayLaurent R) m = if (-1 : ℤ) = m then 1 else 0 :=
  laurentCoeff_T (-1) m

theorem coeff_surrealJet3 (c₁ c₀ cm1 : R) (m : ℤ) :
    coeff (surrealJet3 c₁ c₀ cm1) m =
      (if 1 = m then c₁ else 0) + (if 0 = m then c₀ else 0) +
        (if (-1 : ℤ) = m then cm1 else 0) := by
  unfold surrealJet3
  simp only [coeff_add]
  change laurentCoeff (LaurentPolynomial.C c₁ * LaurentPolynomial.T 1) m +
      laurentCoeff (LaurentPolynomial.C c₀) m +
      laurentCoeff (LaurentPolynomial.C cm1 * LaurentPolynomial.T (-1)) m = _
  rw [laurentCoeff_C_mul_T, laurentCoeff_C, laurentCoeff_C_mul_T]

/-- Convolution formula for Laurent multiplication coefficients across `f.toLaurent.coeff.support`. -/
theorem coeff_mul_eq_sum_support (f g : ConwayLaurent R) (k : ℤ) :
    coeff (f * g) k = ∑ i ∈ f.toLaurent.coeff.support, coeff f i * coeff g (k - i) := by
  have hf : f.toLaurent =
      ∑ i ∈ f.toLaurent.coeff.support, LaurentPolynomial.C (coeff f i) * LaurentPolynomial.T i := by
    conv_lhs => rw [← AddMonoidAlgebra.sum_coeff_single f.toLaurent]
    unfold Finsupp.sum
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [LaurentPolynomial.single_eq_C_mul_T]
    rfl
  change laurentCoeff (f.toLaurent * g.toLaurent) k = _
  conv_lhs => rw [hf]
  rw [Finset.sum_mul, laurentCoeff_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hassoc : LaurentPolynomial.C (coeff f i) * LaurentPolynomial.T i * g.toLaurent =
      LaurentPolynomial.C (coeff f i) * (g.toLaurent * LaurentPolynomial.T i) := by ring
  rw [hassoc, laurentCoeff_C_mul, laurentCoeff_mul_T]
  rfl

/-- Conway leading exponent `ord_ω(f) ∈ ℤ` (`0` for `f = 0`, `max'(support)` for `f ≠ 0`). -/
def ordw (f : ConwayLaurent R) : ℤ :=
  if h : f.toLaurent.coeff.support.Nonempty then f.toLaurent.coeff.support.max' h else 0

/-- Conway leading coefficient `lc(f) ∈ R` (`0` for `f = 0`, `coeff f (ordw f)` for `f ≠ 0`). -/
def leadCoeff (f : ConwayLaurent R) : R :=
  if h : f.toLaurent.coeff.support.Nonempty then coeff f (f.toLaurent.coeff.support.max' h) else 0

theorem support_nonempty_iff {f : ConwayLaurent R} :
    f.toLaurent.coeff.support.Nonempty ↔ f ≠ 0 := by
  rw [Finsupp.support_nonempty_iff]
  exact ⟨fun h h0 => h (by rw [h0]; rfl),
    fun h h0 => h (by ext1; exact LaurentPolynomial.ext fun m => by rw [h0]; rfl)⟩

@[simp]
theorem leadCoeff_zero : leadCoeff (0 : ConwayLaurent R) = 0 := by
  unfold leadCoeff
  rw [dif_neg (by simp)]

theorem leadCoeff_eq_coeff_ordw {f : ConwayLaurent R} (hf : f ≠ 0) :
    leadCoeff f = coeff f (ordw f) := by
  have hne : f.toLaurent.coeff.support.Nonempty := support_nonempty_iff.mpr hf
  unfold leadCoeff ordw
  rw [dif_pos hne, dif_pos hne]

theorem leadCoeff_ne_zero_of_ne_zero {f : ConwayLaurent R} (hf : f ≠ 0) :
    leadCoeff f ≠ 0 := by
  have hne : f.toLaurent.coeff.support.Nonempty := support_nonempty_iff.mpr hf
  unfold leadCoeff
  rw [dif_pos hne]
  exact (mem_support_iff_coeff f _).mp (Finset.max'_mem _ hne)

theorem leadCoeff_neg (f : ConwayLaurent R) : leadCoeff (-f) = -leadCoeff f := by
  unfold leadCoeff
  have hsup : (-f).toLaurent.coeff.support = f.toLaurent.coeff.support := Finsupp.support_neg f.toLaurent.coeff
  by_cases h : f.toLaurent.coeff.support.Nonempty
  · have h' : (-f).toLaurent.coeff.support.Nonempty := hsup.symm ▸ h
    rw [dif_pos h', dif_pos h]
    have hmax : (-f).toLaurent.coeff.support.max' h' = f.toLaurent.coeff.support.max' h := by
      congr 1
    rw [hmax, coeff_neg]
  · have h' : ¬ (-f).toLaurent.coeff.support.Nonempty := fun hn => h (hsup ▸ hn)
    rw [dif_neg h', dif_neg h, neg_zero]

/-- **Top-Grade Identification Lemma (`ordw_and_leadCoeff_of_top`):**
Whenever `coeff f m ≠ 0` and every grade `k > m` vanishes, `ordw f = m` and
`leadCoeff f = coeff f m`. -/
theorem ordw_and_leadCoeff_of_top {f : ConwayLaurent R} {m : ℤ}
    (hm : coeff f m ≠ 0) (htop : ∀ k : ℤ, m < k → coeff f k = 0) :
    ordw f = m ∧ leadCoeff f = coeff f m := by
  have hmem : m ∈ f.toLaurent.coeff.support := (mem_support_iff_coeff f m).mpr hm
  have hne : f.toLaurent.coeff.support.Nonempty := ⟨m, hmem⟩
  have hmax : f.toLaurent.coeff.support.max' hne = m := by
    apply le_antisymm
    · refine Finset.max'_le _ _ _ fun k hk => ?_
      by_contra hlt
      exact (mem_support_iff_coeff f k).mp hk (htop k (lt_of_not_ge hlt))
    · exact Finset.le_max' _ m hmem
  unfold ordw leadCoeff
  rw [dif_pos hne, dif_pos hne, hmax]
  exact ⟨rfl, rfl⟩

theorem coeff_eq_zero_of_ordw_lt {f : ConwayLaurent R} (hf : f ≠ 0) {k : ℤ}
    (hk : ordw f < k) : coeff f k = 0 := by
  have hne : f.toLaurent.coeff.support.Nonempty := support_nonempty_iff.mpr hf
  unfold ordw at hk
  rw [dif_pos hne] at hk
  by_contra hnz
  have hmem : k ∈ f.toLaurent.coeff.support := (mem_support_iff_coeff f k).mpr hnz
  have hle := Finset.le_max' f.toLaurent.coeff.support k hmem
  omega

end RingStructure

section LinearOrderedStructure

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- Strict positivity cone of the Conway lexicographic order: `0 < lc(f)`. -/
def Pos (f : ConwayLaurent R) : Prop := 0 < leadCoeff f

instance : LE (ConwayLaurent R) := ⟨fun f g => f = g ∨ Pos (g - f)⟩
instance : LT (ConwayLaurent R) := ⟨fun f g => Pos (g - f)⟩

theorem le_def (f g : ConwayLaurent R) : f ≤ g ↔ f = g ∨ Pos (g - f) := Iff.rfl
theorem lt_def (f g : ConwayLaurent R) : f < g ↔ Pos (g - f) := Iff.rfl

theorem pos_of_top {f : ConwayLaurent R} {m : ℤ}
    (hm : 0 < coeff f m) (htop : ∀ k : ℤ, m < k → coeff f k = 0) : Pos f := by
  unfold Pos
  rw [(ordw_and_leadCoeff_of_top (ne_of_gt hm) htop).2]
  exact hm

theorem pos_irrefl : ¬ Pos (0 : ConwayLaurent R) := by
  unfold Pos; simp

end LinearOrderedStructure

section OrderedRingStructure

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem pos_trichotomy (f : ConwayLaurent R) : f = 0 ∨ Pos f ∨ Pos (-f) := by
  by_cases hf : f = 0
  · exact Or.inl hf
  · right
    have hnz := leadCoeff_ne_zero_of_ne_zero hf
    rcases lt_or_gt_of_ne hnz with hneg | hpos
    · right
      unfold Pos
      rw [leadCoeff_neg]
      linarith
    · left
      exact hpos

theorem pos_add {f g : ConwayLaurent R} (hf : Pos f) (hg : Pos g) : Pos (f + g) := by
  have hf0 : f ≠ 0 := by intro h; subst h; exact pos_irrefl hf
  have hg0 : g ≠ 0 := by intro h; subst h; exact pos_irrefl hg
  have hlc_f : 0 < coeff f (ordw f) := by
    unfold Pos at hf; rwa [leadCoeff_eq_coeff_ordw hf0] at hf
  have hlc_g : 0 < coeff g (ordw g) := by
    unfold Pos at hg; rwa [leadCoeff_eq_coeff_ordw hg0] at hg
  rcases lt_trichotomy (ordw f) (ordw g) with hlt | heq | hgt
  · refine pos_of_top (m := ordw g) ?_ ?_
    · rw [coeff_add, coeff_eq_zero_of_ordw_lt hf0 hlt, zero_add]
      exact hlc_g
    · intro k hk
      rw [coeff_add, coeff_eq_zero_of_ordw_lt hf0 (lt_trans hlt hk),
        coeff_eq_zero_of_ordw_lt hg0 hk, add_zero]
  · refine pos_of_top (m := ordw f) ?_ ?_
    · rw [coeff_add]
      exact add_pos hlc_f (heq.symm ▸ hlc_g)
    · intro k hk
      rw [coeff_add, coeff_eq_zero_of_ordw_lt hf0 hk,
        coeff_eq_zero_of_ordw_lt hg0 (heq ▸ hk), add_zero]
  · refine pos_of_top (m := ordw f) ?_ ?_
    · rw [coeff_add, coeff_eq_zero_of_ordw_lt hg0 hgt, add_zero]
      exact hlc_f
    · intro k hk
      rw [coeff_add, coeff_eq_zero_of_ordw_lt hf0 hk,
        coeff_eq_zero_of_ordw_lt hg0 (lt_trans hgt hk), add_zero]

/-- **Conway Valuation Multiplicativity (`ordw_mul_and_leadCoeff_mul`):**
Over any strict ordered commutative ring `R`, `ord_ω(f * g) = ord_ω(f) + ord_ω(g)` and
`lc(f * g) = lc(f) * lc(g)` for `f, g ≠ 0`. -/
theorem ordw_mul_and_leadCoeff_mul {f g : ConwayLaurent R} (hf : f ≠ 0) (hg : g ≠ 0) :
    ordw (f * g) = ordw f + ordw g ∧ leadCoeff (f * g) = leadCoeff f * leadCoeff g := by
  have hne_f := support_nonempty_iff.mpr hf
  have hcf_nz : coeff f (ordw f) ≠ 0 := by
    rw [← leadCoeff_eq_coeff_ordw hf]
    exact leadCoeff_ne_zero_of_ne_zero hf
  have hcg_nz : coeff g (ordw g) ≠ 0 := by
    rw [← leadCoeff_eq_coeff_ordw hg]
    exact leadCoeff_ne_zero_of_ne_zero hg
  have htop_val : coeff (f * g) (ordw f + ordw g) = coeff f (ordw f) * coeff g (ordw g) := by
    rw [coeff_mul_eq_sum_support]
    have hmem : ordw f ∈ f.toLaurent.coeff.support := (mem_support_iff_coeff f _).mpr hcf_nz
    rw [Finset.sum_eq_single (ordw f)]
    · simp
    · intro i hi hne_i
      have hi_le : i ≤ ordw f := by
        unfold ordw; rw [dif_pos hne_f]; exact Finset.le_max' _ i hi
      have hi_lt : i < ordw f := lt_of_le_of_ne hi_le hne_i
      have hgt : ordw g < ordw f + ordw g - i := by omega
      rw [coeff_eq_zero_of_ordw_lt hg hgt, mul_zero]
    · intro hnot; exact absurd hmem hnot
  have htop_zero : ∀ k : ℤ, ordw f + ordw g < k → coeff (f * g) k = 0 := by
    intro k hk
    rw [coeff_mul_eq_sum_support]
    refine Finset.sum_eq_zero fun i hi => ?_
    have hi_le : i ≤ ordw f := by
      unfold ordw; rw [dif_pos hne_f]; exact Finset.le_max' _ i hi
    have hgt : ordw g < k - i := by omega
    rw [coeff_eq_zero_of_ordw_lt hg hgt, mul_zero]
  have hprod_nz : coeff (f * g) (ordw f + ordw g) ≠ 0 := by
    rw [htop_val]
    exact mul_ne_zero hcf_nz hcg_nz
  have hres := ordw_and_leadCoeff_of_top hprod_nz htop_zero
  refine ⟨hres.1, ?_⟩
  rw [hres.2, htop_val, ← leadCoeff_eq_coeff_ordw hf, ← leadCoeff_eq_coeff_ordw hg]

theorem pos_mul {f g : ConwayLaurent R} (hf : Pos f) (hg : Pos g) : Pos (f * g) := by
  have hf0 : f ≠ 0 := by intro h; subst h; exact pos_irrefl hf
  have hg0 : g ≠ 0 := by intro h; subst h; exact pos_irrefl hg
  unfold Pos at hf hg ⊢
  rw [(ordw_mul_and_leadCoeff_mul hf0 hg0).2]
  exact mul_pos hf hg

noncomputable instance : LinearOrder (ConwayLaurent R) where
  le_refl f := Or.inl rfl
  le_trans a b c hab hbc := by
    rcases hab with rfl | hab'
    · exact hbc
    · rcases hbc with rfl | hbc'
      · exact Or.inr hab'
      · right
        have hsum : c - a = (c - b) + (b - a) := by ring
        rw [hsum]
        exact pos_add hbc' hab'
  lt_iff_le_not_ge a b := by
    rw [lt_def, le_def, le_def]
    constructor
    · intro hab
      refine ⟨Or.inr hab, ?_⟩
      rintro (rfl | hba)
      · rw [sub_self] at hab; exact pos_irrefl hab
      · have h0 : (b - a) + (a - b) = 0 := by ring
        have hp := pos_add hab hba
        rw [h0] at hp
        exact pos_irrefl hp
    · rintro ⟨rfl | hab, hnot⟩
      · exact absurd (Or.inl rfl) hnot
      · exact hab
  le_antisymm a b hab hba := by
    rcases hab with rfl | hab'
    · rfl
    · rcases hba with rfl | hba'
      · rfl
      · have h0 : (b - a) + (a - b) = 0 := by ring
        have hp := pos_add hab' hba'
        rw [h0] at hp
        exact False.elim (pos_irrefl hp)
  le_total a b := by
    rcases pos_trichotomy (b - a) with h0 | hpos | hneg
    · left; exact Or.inl (sub_eq_zero.mp h0).symm
    · left; exact Or.inr hpos
    · right
      have hba : a - b = -(b - a) := by ring
      exact Or.inr (hba ▸ hneg)
  toDecidableLE a b :=
    decidable_of_iff (¬ (b - a).toLaurent.coeff.support.Nonempty ∨ 0 < leadCoeff (b - a))
      (by rw [le_def, Pos, support_nonempty_iff, not_ne_iff, sub_eq_zero, eq_comm])

instance : IsOrderedAddMonoid (ConwayLaurent R) where
  add_le_add_left a b hab c := by
    rcases hab with rfl | hab'
    · exact Or.inl rfl
    · right
      have heq : (b + c) - (a + c) = b - a := by ring
      rwa [heq]

instance : ZeroLEOneClass (ConwayLaurent R) where
  zero_le_one := by
    right
    rw [sub_zero]
    refine pos_of_top (m := 0) ?_ ?_
    · change 0 < laurentCoeff (LaurentPolynomial.C (1 : R)) 0
      rw [laurentCoeff_C, if_pos rfl]
      exact zero_lt_one
    · intro k hk
      change laurentCoeff (LaurentPolynomial.C (1 : R)) k = 0
      rw [laurentCoeff_C, if_neg (by omega)]

instance : Nontrivial (ConwayLaurent R) where
  exists_pair_ne := ⟨0, 1, fun h => by
    have h1 : coeff (0 : ConwayLaurent R) 0 = coeff (1 : ConwayLaurent R) 0 := by rw [h]
    change (0 : R) = laurentCoeff (LaurentPolynomial.C (1 : R)) 0 at h1
    rw [laurentCoeff_C, if_pos rfl] at h1
    exact zero_ne_one h1⟩

instance : IsStrictOrderedRing (ConwayLaurent R) :=
  IsStrictOrderedRing.of_mul_pos fun a b ha hb => by
    rw [lt_def, sub_zero] at ha hb ⊢
    exact pos_mul ha hb

/-- Infinitesimal `ε = ω⁻¹` is strictly positive in `ConwayLaurent R`. -/
theorem eps_pos : (0 : ConwayLaurent R) < eps := by
  rw [lt_def, sub_zero]
  refine pos_of_top (m := -1) ?_ ?_
  · rw [coeff_eps, if_pos rfl]; exact zero_lt_one
  · intro k hk; rw [coeff_eps, if_neg (by omega)]

/-- Every positive base-ring constant `0 < r` strictly dominates `ε` (`ε` is infinitesimal). -/
theorem eps_lt_const {r : R} (hr : 0 < r) : (eps : ConwayLaurent R) < const r := by
  rw [lt_def]
  refine pos_of_top (m := 0) ?_ ?_
  · rw [coeff_sub, coeff_const, coeff_eps, if_pos rfl, if_neg (by omega), sub_zero]
    exact hr
  · intro k hk
    rw [coeff_sub, coeff_const, coeff_eps, if_neg (by omega), if_neg (by omega), sub_zero]

/-- Infinite leader `ω` strictly dominates every base-ring constant `const r`. -/
theorem const_lt_omega (r : R) : const r < (omega : ConwayLaurent R) := by
  rw [lt_def]
  refine pos_of_top (m := 1) ?_ ?_
  · rw [coeff_sub, coeff_omega, coeff_const, if_pos rfl, if_neg (by omega), sub_zero]
    exact zero_lt_one
  · intro k hk
    rw [coeff_sub, coeff_omega, coeff_const, if_neg (by omega), if_neg (by omega), sub_zero]

/-- **Exact 3-Grade Lexicographic Order Theorem (`surrealJet3_lt_iff`):**
On 3-grade surreal jets `a₁ ω + a₀ + am1 ε` and `b₁ ω + b₀ + bm1 ε`, the Conway order is the
exact lexicographic order on `(c₁, c₀, cm1)`. -/
theorem surrealJet3_lt_iff (a₁ a₀ am1 b₁ b₀ bm1 : R) :
    surrealJet3 a₁ a₀ am1 < surrealJet3 b₁ b₀ bm1 ↔
      a₁ < b₁ ∨ (a₁ = b₁ ∧ a₀ < b₀) ∨ (a₁ = b₁ ∧ a₀ = b₀ ∧ am1 < bm1) := by
  rw [lt_def]
  have hcoeff : ∀ m : ℤ,
      coeff (surrealJet3 b₁ b₀ bm1 - surrealJet3 a₁ a₀ am1) m =
        (if 1 = m then b₁ - a₁ else 0) + (if 0 = m then b₀ - a₀ else 0) +
          (if (-1 : ℤ) = m then bm1 - am1 else 0) := by
    intro m
    rw [coeff_sub, coeff_surrealJet3, coeff_surrealJet3]
    split_ifs <;> ring
  constructor
  · intro hpos
    rcases lt_trichotomy a₁ b₁ with h1 | rfl | h1
    · exact Or.inl h1
    · rcases lt_trichotomy a₀ b₀ with h0 | rfl | h0
      · exact Or.inr (Or.inl ⟨rfl, h0⟩)
      · rcases lt_trichotomy am1 bm1 with hm1 | rfl | hm1
        · exact Or.inr (Or.inr ⟨rfl, rfl, hm1⟩)
        · rw [sub_self] at hpos; exact False.elim (pos_irrefl hpos)
        · have hneg : Pos (surrealJet3 a₁ a₀ am1 - surrealJet3 a₁ a₀ bm1) := by
            refine pos_of_top (m := -1) ?_ ?_
            · rw [coeff_sub, coeff_surrealJet3, coeff_surrealJet3]
              simp only [if_neg (show (1 : ℤ) ≠ -1 by omega),
                if_neg (show (0 : ℤ) ≠ -1 by omega), ite_true]
              linarith
            · intro k hk
              rw [coeff_sub, coeff_surrealJet3, coeff_surrealJet3]
              simp [if_neg (show (-1 : ℤ) ≠ k by omega), sub_self]
          have h0 := pos_add hpos hneg
          have hz : (surrealJet3 a₁ a₀ bm1 - surrealJet3 a₁ a₀ am1) +
              (surrealJet3 a₁ a₀ am1 - surrealJet3 a₁ a₀ bm1) = 0 := by ring
          rw [hz] at h0; exact False.elim (pos_irrefl h0)
      · have hneg : Pos (surrealJet3 a₁ a₀ am1 - surrealJet3 a₁ b₀ bm1) := by
          refine pos_of_top (m := 0) ?_ ?_
          · rw [coeff_sub, coeff_surrealJet3, coeff_surrealJet3]
            simp only [if_neg (show (1 : ℤ) ≠ 0 by omega), ite_true,
              if_neg (show (-1 : ℤ) ≠ 0 by omega)]
            linarith
          · intro k hk
            rw [coeff_sub, coeff_surrealJet3, coeff_surrealJet3]
            simp [if_neg (show (0 : ℤ) ≠ k by omega),
              if_neg (show (-1 : ℤ) ≠ k by omega), sub_self]
        have h0 := pos_add hpos hneg
        have hz : (surrealJet3 a₁ b₀ bm1 - surrealJet3 a₁ a₀ am1) +
            (surrealJet3 a₁ a₀ am1 - surrealJet3 a₁ b₀ bm1) = 0 := by ring
        rw [hz] at h0; exact False.elim (pos_irrefl h0)
    · have hneg : Pos (surrealJet3 a₁ a₀ am1 - surrealJet3 b₁ b₀ bm1) := by
        refine pos_of_top (m := 1) ?_ ?_
        · rw [coeff_sub, coeff_surrealJet3, coeff_surrealJet3]
          simp only [ite_true, if_neg (show (0 : ℤ) ≠ 1 by omega),
            if_neg (show (-1 : ℤ) ≠ 1 by omega)]
          linarith
        · intro k hk
          rw [coeff_sub, coeff_surrealJet3, coeff_surrealJet3]
          simp [if_neg (show (1 : ℤ) ≠ k by omega),
            if_neg (show (0 : ℤ) ≠ k by omega),
            if_neg (show (-1 : ℤ) ≠ k by omega)]
      have h0 := pos_add hpos hneg
      have hz : (surrealJet3 b₁ b₀ bm1 - surrealJet3 a₁ a₀ am1) +
          (surrealJet3 a₁ a₀ am1 - surrealJet3 b₁ b₀ bm1) = 0 := by ring
      rw [hz] at h0; exact False.elim (pos_irrefl h0)
  · rintro (h1 | ⟨rfl, h0⟩ | ⟨rfl, rfl, hm1⟩)
    · refine pos_of_top (m := 1) ?_ ?_
      · rw [hcoeff 1]; simp; linarith
      · intro k hk; rw [hcoeff k]
        simp [if_neg (show (1 : ℤ) ≠ k by omega),
          if_neg (show (0 : ℤ) ≠ k by omega),
          if_neg (show (-1 : ℤ) ≠ k by omega)]
    · refine pos_of_top (m := 0) ?_ ?_
      · rw [hcoeff 0]; simp; linarith
      · intro k hk; rw [hcoeff k]
        simp [if_neg (show (0 : ℤ) ≠ k by omega),
          if_neg (show (-1 : ℤ) ≠ k by omega)]
    · refine pos_of_top (m := -1) ?_ ?_
      · rw [hcoeff (-1)]; simp; linarith
      · intro k hk; rw [hcoeff k]
        simp [if_neg (show (-1 : ℤ) ≠ k by omega)]

/-- Classical `O(1)` Eudoxus equivalence relation on `EudoxusSlope S`:
two slopes are `O(1)`-equivalent when their difference is bounded by a natural integer `B : ℕ`. -/
def EudoxusO1Equiv {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (f g : EudoxusSlope S) : Prop :=
  ∃ B : ℕ, ∀ n : ℕ, 1 ≤ n → |f n - g n| ≤ (B : S)

/-- `EudoxusO1Equiv` is an equivalence relation over every strict ordered commutative ring. -/
theorem eudoxusO1Equiv_equivalence {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] : Equivalence (EudoxusO1Equiv (S := S)) where
  refl _ := ⟨0, fun _ _ => by simp⟩
  symm := fun ⟨B, hB⟩ => ⟨B, fun n hn => by rw [abs_sub_comm]; exact hB n hn⟩
  trans {f g h} := fun ⟨B₁, h1⟩ ⟨B₂, h2⟩ => ⟨B₁ + B₂, fun n hn => by
    have hsplit : f n - h n = (f n - g n) + (g n - h n) := by ring
    rw [hsplit, Nat.cast_add]
    exact le_trans (abs_add_le _ _) (add_le_add (h1 n hn) (h2 n hn))⟩

/-- Every natural multiple `(n : ConwayLaurent R) * ε` has Conway order `< 1` (`|n ε| ≤ 1`). -/
theorem nat_mul_eps_abs_le_one (n : ℕ) :
    |(n : ConwayLaurent R) * eps| ≤ (1 : ConwayLaurent R) := by
  have hnonneg : (0 : ConwayLaurent R) ≤ (n : ConwayLaurent R) * eps :=
    mul_nonneg (Nat.cast_nonneg n) (le_of_lt eps_pos)
  rw [abs_of_nonneg hnonneg]
  right
  refine pos_of_top (m := 0) ?_ ?_
  · have hcast : ((n : ConwayLaurent R)) = const (n : R) := by
      ext1; simp [const]
    rw [hcast]
    change 0 < laurentCoeff (LaurentPolynomial.C (1 : R)) 0 -
      laurentCoeff (LaurentPolynomial.C (n : R) * LaurentPolynomial.T (-1)) 0
    rw [laurentCoeff_C, laurentCoeff_C_mul_T, if_pos rfl, if_neg (by omega), sub_zero]
    exact zero_lt_one
  · intro k hk
    have hcast : ((n : ConwayLaurent R)) = const (n : R) := by
      ext1; simp [const]
    rw [hcast]
    change laurentCoeff (LaurentPolynomial.C (1 : R)) k -
      laurentCoeff (LaurentPolynomial.C (n : R) * LaurentPolynomial.T (-1)) k = 0
    rw [laurentCoeff_C, laurentCoeff_C_mul_T, if_neg (by omega), if_neg (by omega), sub_zero]

/-- **Surreal Cut Separation vs Classical `O(1)` Eudoxus Collapse
(`surreal_cut_separates_while_o1_quotient_collapses`):**
Over `ConwayLaurent R`:
1. Unquotiented `HomogeneousCut.ofPoint` strictly separates `x` from `x + ε` (with explicit
   witness probe `(x + ε, 1)` accepted for `x + ε` and rejected for `x`).
2. Unquotiented `EudoxusSlope.eudoxusToHomogeneousCut` strictly separates `linear x` from
   `linear (x + ε)`.
3. By contrast, the classical `O(1)` Eudoxus quotient `EudoxusO1Equiv` identifies
   `linear (x + ε)` with `linear x` (and `linear ε` with `linear 0`), collapsing `ε ↦ 0`. -/
theorem surreal_cut_separates_while_o1_quotient_collapses (x : ConwayLaurent R) :
    (HomogeneousCut.ofPoint (x + eps)).lower (x + eps, 1) ∧
      ¬ (HomogeneousCut.ofPoint x).lower (x + eps, 1) ∧
      HomogeneousCut.ofPoint x ≠ HomogeneousCut.ofPoint (x + eps) ∧
      EudoxusSlope.eudoxusToHomogeneousCut (EudoxusSlope.linear x) ≠
        EudoxusSlope.eudoxusToHomogeneousCut (EudoxusSlope.linear (x + eps)) ∧
      EudoxusO1Equiv (EudoxusSlope.linear (x + eps)) (EudoxusSlope.linear x) ∧
      EudoxusO1Equiv (EudoxusSlope.linear (eps : ConwayLaurent R))
        (EudoxusSlope.linear (0 : ConwayLaurent R)) := by
  have hlt : x < x + eps := lt_add_of_pos_right x eps_pos
  have hne : x ≠ x + eps := ne_of_lt hlt
  have hlow_xeps : (HomogeneousCut.ofPoint (x + eps)).lower (x + eps, 1) := by
    simp [HomogeneousCut.ofPoint, HomogeneousCut.ofRatio, HomogeneousCut.ofRingRatio]
  have hnot_low_x : ¬ (HomogeneousCut.ofPoint x).lower (x + eps, 1) := by
    simp only [HomogeneousCut.ofPoint, HomogeneousCut.ofRatio, HomogeneousCut.ofRingRatio,
      PNat.val_ofNat, Nat.cast_one, mul_one]
    exact not_le_of_gt hlt
  have hcut_ne : HomogeneousCut.ofPoint x ≠ HomogeneousCut.ofPoint (x + eps) :=
    mt (HomogeneousCut.ofPoint_eq_iff x (x + eps)).mp hne
  have heud_ne : EudoxusSlope.eudoxusToHomogeneousCut (EudoxusSlope.linear x) ≠
      EudoxusSlope.eudoxusToHomogeneousCut (EudoxusSlope.linear (x + eps)) := by
    rw [EudoxusSlope.eudoxusToHomogeneousCut_linear,
      EudoxusSlope.eudoxusToHomogeneousCut_linear]
    exact hcut_ne
  have ho1_x : EudoxusO1Equiv (EudoxusSlope.linear (x + eps)) (EudoxusSlope.linear x) := by
    refine ⟨1, fun n _ => ?_⟩
    simp only [EudoxusSlope.linear, Nat.cast_one]
    have hdiff : (n : ConwayLaurent R) * (x + eps) - (n : ConwayLaurent R) * x =
        (n : ConwayLaurent R) * eps := by ring
    rw [hdiff]
    exact nat_mul_eps_abs_le_one n
  have ho1_0 : EudoxusO1Equiv (EudoxusSlope.linear (eps : ConwayLaurent R))
      (EudoxusSlope.linear (0 : ConwayLaurent R)) := by
    simpa using (show EudoxusO1Equiv (EudoxusSlope.linear ((0 : ConwayLaurent R) + eps))
      (EudoxusSlope.linear (0 : ConwayLaurent R)) from by
        refine ⟨1, fun n _ => ?_⟩
        simp only [EudoxusSlope.linear, zero_add, mul_zero, sub_zero, Nat.cast_one]
        exact nat_mul_eps_abs_le_one n)
  exact ⟨hlow_xeps, hnot_low_x, hcut_ne, heud_ne, ho1_x, ho1_0⟩

end OrderedRingStructure

end ConwayLaurent

end SurrealConwayAlignment

/-! ## Bundled statement of `thm:homogeneous-lawvere-eudoxus-surreal-cuts` -/

section HomogeneousLawvereEudoxusSurrealBundle

/-- **`thm:homogeneous-lawvere-eudoxus-surreal-cuts`, items 1–3**, over every strict ordered
commutative ring `R`:
1. ratio cuts are invariant under positive rescaling (`C(ka : kb) = C(a : b)`), `C(a, b) = C(c, d)`
   iff `a d = c b`, the Farey mediant lies strictly between, and over `ℤ` the homogeneous
   Stern–Brocot limit cut pushes forward to the located Stern–Brocot cut over `ℚ`;
2. Fekete's cross-multiplied bound, the `2D` stage gap of `E(f)`, the defects of `f + g`, `-f`,
   `c f`, the containment `(a₁ b₂ + a₂ b₁, b₁ b₂) ∈ E(s_{a₁,b₁} + s_{a₂,b₂})`, the `1/3 + 1/3`
   resolution, the Beatty dichotomy over any floor ring, and the located Beatty cut over `ℚ`;
3. `R[ω, ω⁻¹]` is a strict ordered commutative ring with `ord_ω` additive and leading coefficients
   multiplicative, `0 < ε < r < ω`, exact lexicographic comparison of three-grade jets,
   `E(n ↦ n x) = C(x, 1)`, and separation of `x` from `x + ε` by unquotiented cuts while the
   `O(1)` Eudoxus quotient collapses `ε`. -/
theorem homogeneous_lawvere_eudoxus_surreal_cuts
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    -- Item 1
    ((∀ (a b k : R) (hb : 0 < b) (hk : 0 < k),
        HomogeneousCut.ofRingRatio (k * a) (k * b) (mul_pos hk hb) =
          HomogeneousCut.ofRingRatio a b hb) ∧
      (∀ (a c : R) (b d : ℕ+),
        HomogeneousCut.ofRatio a b = HomogeneousCut.ofRatio c d ↔
          a * ((d : ℕ) : R) = c * ((b : ℕ) : R)) ∧
      (∀ {a c : R} {b d : ℕ+}, a * ((d : ℕ) : R) < c * ((b : ℕ) : R) →
        a * (((b + d : ℕ+) : ℕ) : R) < (a + c) * ((b : ℕ) : R) ∧
          (a + c) * ((d : ℕ) : R) < c * (((b + d : ℕ+) : ℕ) : R)) ∧
      (∀ w : ℕ → Bool, (HomogeneousCut.sternBrocotLimitHomogeneousCut w).intToCutRat =
        SternBrocotCut.limitCut w)) ∧
    -- Item 2
    ((∀ (f : EudoxusSlope R) {q s : ℕ}, 1 ≤ q → 1 ≤ s →
        |(s : R) * f q - (q : R) * f s| ≤ ((q + s - 2 : ℕ) : R) * f.defect) ∧
      (∀ (f : EudoxusSlope R) (N : ℕ+),
        (EudoxusSlope.eudoxusToHomogeneousCut f).WithinScale N (2 * f.defect)) ∧
      (∀ f g : EudoxusSlope R, (f.add g).defect = f.defect + g.defect ∧
        (∀ n, (f.add g) n = f n + g n)) ∧
      (∀ f : EudoxusSlope R, f.neg.defect = f.defect ∧ ∀ n, f.neg n = -f n) ∧
      (∀ (c : R) (f : EudoxusSlope R), (f.smul c).defect = |c| * f.defect ∧
        ∀ n, (f.smul c) n = c * f n) ∧
      (∀ (g : EudoxusSlope R) (f : EudoxusSlope ℤ) (n : ℕ), (g.comp f) n = g.oddExt (f n)) ∧
      (∀ (a₁ a₂ : ℤ) (b₁ b₂ : ℕ+),
        (EudoxusSlope.eudoxusToHomogeneousCut
            ((EudoxusSlope.divSlope a₁ b₁).add (EudoxusSlope.divSlope a₂ b₂))).ContainsRatio
          (a₁ * ((b₂ : ℕ) : ℤ) + a₂ * ((b₁ : ℕ) : ℤ)) (b₁ * b₂)) ∧
      (let s₁₃ := EudoxusSlope.divSlope 1 3
        let c := EudoxusSlope.eudoxusToHomogeneousCut (s₁₃.add s₁₃)
        c.ContainsRatio 2 3 ∧ c.lower (8, 15) ∧ ¬ c.ContainsRatio 1 2) ∧
      (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [FloorRing K]
          (α : K) (m n : ℕ),
        (EudoxusSlope.beattySlope α (m + n) - EudoxusSlope.beattySlope α m -
              EudoxusSlope.beattySlope α n = 0 ∨
            EudoxusSlope.beattySlope α (m + n) - EudoxusSlope.beattySlope α m -
              EudoxusSlope.beattySlope α n = 1) ∧
          (EudoxusSlope.beattySlope α (n + 1) - EudoxusSlope.beattySlope α n = ⌊α⌋ ∨
            EudoxusSlope.beattySlope α (n + 1) - EudoxusSlope.beattySlope α n = ⌊α⌋ + 1)) ∧
      (∀ α : ℚ,
        (EudoxusSlope.eudoxusToHomogeneousCut (EudoxusSlope.beattySlope α)).intToCutRat.Contains α ∧
          (EudoxusSlope.eudoxusToHomogeneousCut
            (EudoxusSlope.beattySlope α)).intToCutRat.Located)) ∧
    -- Item 3
    (IsStrictOrderedRing (ConwayLaurent R) ∧
      (∀ {f g : ConwayLaurent R}, f ≠ 0 → g ≠ 0 →
        ConwayLaurent.ordw (f * g) = ConwayLaurent.ordw f + ConwayLaurent.ordw g ∧
          ConwayLaurent.leadCoeff (f * g) =
            ConwayLaurent.leadCoeff f * ConwayLaurent.leadCoeff g) ∧
      (0 : ConwayLaurent R) < ConwayLaurent.eps ∧
      (∀ {r : R}, 0 < r → (ConwayLaurent.eps : ConwayLaurent R) < ConwayLaurent.const r) ∧
      (∀ r : R, ConwayLaurent.const r < (ConwayLaurent.omega : ConwayLaurent R)) ∧
      (∀ a₁ a₀ am1 b₁ b₀ bm1 : R,
        ConwayLaurent.surrealJet3 a₁ a₀ am1 < ConwayLaurent.surrealJet3 b₁ b₀ bm1 ↔
          a₁ < b₁ ∨ (a₁ = b₁ ∧ a₀ < b₀) ∨ (a₁ = b₁ ∧ a₀ = b₀ ∧ am1 < bm1)) ∧
      (∀ x : ConwayLaurent R,
        EudoxusSlope.eudoxusToHomogeneousCut (EudoxusSlope.linear x) =
          HomogeneousCut.ofPoint x) ∧
      (∀ x : ConwayLaurent R,
        (HomogeneousCut.ofPoint (x + ConwayLaurent.eps)).lower (x + ConwayLaurent.eps, 1) ∧
          ¬ (HomogeneousCut.ofPoint x).lower (x + ConwayLaurent.eps, 1) ∧
          HomogeneousCut.ofPoint x ≠ HomogeneousCut.ofPoint (x + ConwayLaurent.eps) ∧
          EudoxusSlope.eudoxusToHomogeneousCut (EudoxusSlope.linear x) ≠
            EudoxusSlope.eudoxusToHomogeneousCut
              (EudoxusSlope.linear (x + ConwayLaurent.eps)) ∧
          ConwayLaurent.EudoxusO1Equiv (EudoxusSlope.linear (x + ConwayLaurent.eps))
            (EudoxusSlope.linear x) ∧
          ConwayLaurent.EudoxusO1Equiv
            (EudoxusSlope.linear (ConwayLaurent.eps : ConwayLaurent R))
            (EudoxusSlope.linear (0 : ConwayLaurent R)))) :=
  ⟨⟨HomogeneousCut.ofRingRatio_mul_left, HomogeneousCut.ofRatio_eq_iff,
      fun h => HomogeneousCut.farey_mediant_strict_between h,
      HomogeneousCut.sternBrocotLimitHomogeneousCut_intToCutRat⟩,
    ⟨fun f _ _ hq hs => f.fekete_cross_sub_le hq hs,
      EudoxusSlope.eudoxusToHomogeneousCut_withinScale,
      fun _ _ => ⟨rfl, fun _ => rfl⟩, fun _ => ⟨rfl, fun _ => rfl⟩,
      fun _ _ => ⟨rfl, fun _ => rfl⟩, fun _ _ _ => rfl,
      EudoxusSlope.divSlope_add_containsRatio,
      EudoxusSlope.eudoxus_resolves_sternBrocot_one_third_sum,
      fun α m n => EudoxusSlope.beattySlope_superadditive_dichotomy α m n,
      EudoxusSlope.beattySlope_rat_located⟩,
    ⟨inferInstance, fun hf hg => ConwayLaurent.ordw_mul_and_leadCoeff_mul hf hg,
      ConwayLaurent.eps_pos, fun hr => ConwayLaurent.eps_lt_const hr,
      ConwayLaurent.const_lt_omega, ConwayLaurent.surrealJet3_lt_iff,
      EudoxusSlope.eudoxusToHomogeneousCut_linear,
      ConwayLaurent.surreal_cut_separates_while_o1_quotient_collapses⟩⟩

end HomogeneousLawvereEudoxusSurrealBundle

end HomogeneousLawvereEudoxusSurreal
end QOU.Core
