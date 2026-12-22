import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Candidate vertex words for the Yukawa vertex and the covariant derivative

Beans `qou-zefj` (Yukawa vertex word f f H) and `qou-huev` (covariant-derivative words).
Preregistered in `computations/probes/yukawa_covariant_vertex/PREREGISTRATION.md`.

Setting (generic, §7c): `S` a commutative ring of scalars, `A` an `S`-algebra, `h : S`, and
elements `s₀ s₁ : A` satisfying the quadratic Hecke relation `sᵢ * sᵢ = 1 + h • sᵢ`
(repo convention, `h = q − q⁻¹`). No braid relation, no order, no measured value is used.

## Results (all sorry-free)

* `jucysMurphy_two` : the tower element `J₂ = s₁ s₀² s₁` (the new strand passing once round the
  two old ones) equals `1 + h • (s₁ + s₁ s₀ s₁)`. So the covariant-derivative candidate
  `D = J₂ − 1` is exactly `h` times the `q`-Jucys–Murphy element: a derivative costs one power
  of `h`, to all orders.
* `chiralLines_mul_eq_zero` : with `q * qi = 1` and `h = q − qi`, the unnormalised left and right
  line projectors of one crossing, `Π_L = s + qi` and `Π_R = q − s`, multiply to zero.
* `pow_eight_sub_one` : `s⁸ − 1 = h • (s * (s⁶ + s⁴ + s² + 1))`.
* `yukawaSandwich_eq_smul` : the Yukawa candidate `Π_L(s₀) · s₁⁸ · Π_R(s₀)` (left line in, the
  Higgs `T(2,8)` word, right line out) equals `h • (Π_L(s₀) · s₁(s₁⁶ + s₁⁴ + s₁² + 1) · Π_R(s₀))`.
  The chirality flip through the Higgs word is divisible by `h`: it vanishes classically.

Reading only. That these elements ARE the Yukawa vertex and the covariant derivative is an
ansatz (owner, 2026-11-18: particle words are classes fixed by ansatz). Nothing here is wired.
The non-vanishing of the leading symbols is computed in the probe, not proved here.
-/

namespace QOU.StandardModel.YukawaCovariantVertexWords

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- The tower (Jucys–Murphy) element of the step `H₂ ⊂ H₃` is `1 + h • (s₁ + s₁ s₀ s₁)`. -/
theorem jucysMurphy_two (h : S) (s₀ s₁ : A)
    (h₀ : s₀ * s₀ = 1 + h • s₀) (h₁ : s₁ * s₁ = 1 + h • s₁) :
    s₁ * s₀ * s₀ * s₁ = 1 + h • (s₁ + s₁ * s₀ * s₁) := by
  calc s₁ * s₀ * s₀ * s₁ = s₁ * (s₀ * s₀) * s₁ := by noncomm_ring
    _ = s₁ * (1 + h • s₀) * s₁ := by rw [h₀]
    _ = s₁ * s₁ + h • (s₁ * s₀ * s₁) := by
        rw [mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc]
    _ = 1 + h • (s₁ + s₁ * s₀ * s₁) := by
        rw [h₁, smul_add, add_assoc]

/-- The left and right line projectors of one crossing multiply to zero. -/
theorem chiralLines_mul_eq_zero (q qi : S) (s : A) (hq : qi * q = 1)
    (hs : s * s = 1 + (q - qi) • s) :
    (s + qi • (1 : A)) * (q • (1 : A) - s) = 0 := by
  have e1 : (s + qi • (1 : A)) * (q • (1 : A) - s)
      = q • s - s * s + (q * qi) • (1 : A) - qi • s := by
    simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add,
      smul_smul]
    abel
  rw [e1, hs, mul_comm q qi, hq, sub_smul, one_smul]
  abel

/-- `s⁸ − 1` is divisible by `h` under the quadratic relation. -/
theorem pow_eight_sub_one (h : S) (s : A) (hs : s * s = 1 + h • s) :
    s ^ 8 - 1 = h • (s * (s ^ 6 + s ^ 4 + s ^ 2 + 1)) := by
  have hsq : s ^ 2 - 1 = h • s := by rw [sq, hs]; abel
  have : s ^ 8 - 1 = (s ^ 2 - 1) * (s ^ 6 + s ^ 4 + s ^ 2 + 1) := by noncomm_ring
  rw [this, hsq, smul_mul_assoc]

/-- The Yukawa sandwich `Π_L(s₀) · s₁⁸ · Π_R(s₀)` is `h` times an element of the algebra. -/
theorem yukawaSandwich_eq_smul (q qi : S) (s₀ s₁ : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) (h₁ : s₁ * s₁ = 1 + (q - qi) • s₁) :
    (s₀ + qi • (1 : A)) * s₁ ^ 8 * (q • (1 : A) - s₀)
      = (q - qi) • ((s₀ + qi • (1 : A)) * (s₁ * (s₁ ^ 6 + s₁ ^ 4 + s₁ ^ 2 + 1))
          * (q • (1 : A) - s₀)) := by
  have hz := chiralLines_mul_eq_zero q qi s₀ hq h₀
  have h8 : s₁ ^ 8 = 1 + (q - qi) • (s₁ * (s₁ ^ 6 + s₁ ^ 4 + s₁ ^ 2 + 1)) := by
    rw [← pow_eight_sub_one (q - qi) s₁ h₁]; abel
  rw [h8, mul_add, mul_one, add_mul, hz, zero_add, mul_smul_comm, smul_mul_assoc]

/-! ## Toward Derived: the covariance route for `D`

Premise (gauge covariance): a derivative on the new strand commutes with the old algebra. The tower element
commutes with `s₀` from the braid relation alone (no quadratic relation needed). With the cited
centraliser theorem (Jucys 1974, Murphy 1981, Okounkov–Vershik 1996: the centraliser of `H₂` in `H₃` is
spanned by `1, s₀, J₂, s₀J₂`; checked exactly at `q = 2` in `derivation_probe.py`), an element of the
centraliser that vanishes classically has the form `(c + d s₀)(J₂ − 1)`; `centraliser_classical_zero_form`
is that last algebra step. -/

theorem jucysMurphy_two_comm (s₀ s₁ : A) (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) :
    (s₁ * s₀ * s₀ * s₁) * s₀ = s₀ * (s₁ * s₀ * s₀ * s₁) := by
  calc (s₁ * s₀ * s₀ * s₁) * s₀ = s₁ * s₀ * (s₀ * s₁ * s₀) := by noncomm_ring
    _ = s₁ * s₀ * (s₁ * s₀ * s₁) := by rw [hb]
    _ = (s₁ * s₀ * s₁) * s₀ * s₁ := by noncomm_ring
    _ = (s₀ * s₁ * s₀) * s₀ * s₁ := by rw [hb]
    _ = s₀ * (s₁ * s₀ * s₀ * s₁) := by noncomm_ring

/-- A centraliser element `a + b s₀ + c J + d s₀ J` whose classical image `(a + c) + (b + d) s₀`
vanishes is `(c + d s₀)(J − 1)`. -/
theorem centraliser_classical_zero_form (a b c d : S) (s₀ J : A) (hac : a + c = 0)
    (hbd : b + d = 0) :
    a • (1 : A) + b • s₀ + c • J + d • (s₀ * J) = (c • (1 : A) + d • s₀) * (J - 1) := by
  have ha : a = -c := eq_neg_of_add_eq_zero_left hac
  have hb : b = -d := eq_neg_of_add_eq_zero_left hbd
  subst ha hb
  simp only [add_mul, smul_mul_assoc, one_mul, mul_sub, mul_one, neg_smul]
  abel

/-! ## The owner's Reading as a Conditional class (owner card 2026-12-13, "Y3 sandwich + JM element")

`YukawaCovariantReading` carries the identification as hypotheses: which element of the Hecke
algebra the paper reads as the Yukawa vertex and which as the covariant derivative. That these
ARE the physical vertices is an ansatz (N-table Readings); the class has no instance asserting
physics. The theorems below derive, from the Reading plus the quadratic relation alone, that the
connected part of each of the four SM dimension-six class words is divisible by `h³`. They give a
lower bound on the order in `h`; that the bound is attained (nonzero leading symbol) is measured
exactly in the probe and is not proved here. -/

/-- The Reading: Yukawa vertex = `Π_L(s₀) s₁⁸ Π_R(s₀)`, covariant derivative = `J₂ − 1`. -/
class YukawaCovariantReading (S A : Type*) [CommRing S] [Ring A] [Algebra S A] where
  q : S
  qi : S
  s₀ : A
  s₁ : A
  hq : qi * q = 1
  hecke₀ : s₀ * s₀ = 1 + (q - qi) • s₀
  hecke₁ : s₁ * s₁ = 1 + (q - qi) • s₁
  /-- The element read as the Yukawa vertex `f f H`. -/
  yukawa : A
  /-- The element read as the covariant derivative `D`. -/
  covD : A
  yukawa_eq : yukawa = (s₀ + qi • (1 : A)) * s₁ ^ 8 * (q • (1 : A) - s₀)
  covD_eq : covD = s₁ * s₀ * s₀ * s₁ - 1

namespace YukawaCovariantReading

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A] [R : YukawaCovariantReading S A]

/-- Departure of a Higgs leg `s⁸` from its classical value `1`. -/
def higgsLeg (s : A) : A := s ^ 8 - 1

/-- Departure of the chiral photon letter `V = s₀ s₁⁻¹ = s₀ (s₁ − h)` from `s₀ s₁`. -/
def photonLeg : A := -((R.q - R.qi) • R.s₀)

theorem yukawa_dvd : ∃ x : A, R.yukawa = (R.q - R.qi) • x :=
  ⟨_, by rw [R.yukawa_eq]; exact yukawaSandwich_eq_smul R.q R.qi R.s₀ R.s₁ R.hq R.hecke₀ R.hecke₁⟩

theorem covD_eq_smul : R.covD = (R.q - R.qi) • (R.s₁ + R.s₁ * R.s₀ * R.s₁) := by
  rw [R.covD_eq, jucysMurphy_two (R.q - R.qi) R.s₀ R.s₁ R.hecke₀ R.hecke₁]; abel

theorem higgsLeg_dvd (s : A) (hs : s * s = 1 + (R.q - R.qi) • s) :
    ∃ x : A, higgsLeg s = (R.q - R.qi) • x :=
  ⟨_, pow_eight_sub_one _ s hs⟩

omit R in
private theorem triple {a b c x y z : A} (k : S) (ha : a = k • x) (hb : b = k • y)
    (hc : c = k • z) : a * b * c = (k ^ 3) • (x * y * z) := by
  rw [ha, hb, hc]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc]
  congr 1; ring

/-- `ψ²H³`: Yukawa vertex with two further Higgs legs; connected part divisible by `h³`. -/
theorem psi2H3_dvd : ∃ x : A,
    R.yukawa * higgsLeg R.s₁ * higgsLeg R.s₀ = ((R.q - R.qi) ^ 3) • x := by
  obtain ⟨a, ha⟩ := yukawa_dvd (R := R)
  obtain ⟨b, hb⟩ := higgsLeg_dvd R.s₁ R.hecke₁
  obtain ⟨c, hc⟩ := higgsLeg_dvd R.s₀ R.hecke₀
  exact ⟨_, triple _ ha hb hc⟩

/-- `ψ²XH`: Yukawa vertex with two photon legs; connected part divisible by `h³`. -/
theorem psi2XH_dvd : ∃ x : A,
    R.yukawa * (photonLeg (S := S) : A) * (photonLeg (S := S) : A) = ((R.q - R.qi) ^ 3) • x := by
  obtain ⟨a, ha⟩ := yukawa_dvd (R := R)
  have hv : (photonLeg (S := S) : A) = (R.q - R.qi) • (-R.s₀) := by simp [photonLeg]
  exact ⟨_, triple _ ha hv hv⟩

/-- `H⁴D²`: two covariant derivatives and a Higgs leg; connected part divisible by `h³`. -/
theorem H4D2_dvd : ∃ x : A,
    R.covD * R.covD * higgsLeg R.s₀ = ((R.q - R.qi) ^ 3) • x := by
  obtain ⟨c, hc⟩ := higgsLeg_dvd R.s₀ R.hecke₀
  exact ⟨_, triple _ covD_eq_smul covD_eq_smul hc⟩

/-- `ψ²H²D`: covariant derivative, Higgs leg, photon leg; connected part divisible by `h³`. -/
theorem psi2H2D_dvd : ∃ x : A,
    R.covD * higgsLeg R.s₀ * (photonLeg (S := S) : A) = ((R.q - R.qi) ^ 3) • x := by
  obtain ⟨c, hc⟩ := higgsLeg_dvd R.s₀ R.hecke₀
  have hv : (photonLeg (S := S) : A) = (R.q - R.qi) • (-R.s₀) := by simp [photonLeg]
  exact ⟨_, triple _ covD_eq_smul hc hv⟩

end YukawaCovariantReading

/-! ## Both premises from the tower itself (owner, 2026-12-13: "work all tractable")

**Covariance of `D` from the tower.** `fullTwist_three`: the full twist of three strands is the full twist of
two strands times the tower element, `Δ₃² = Δ₂² · J₂`. `fullTwist_comm_a`: `Δ₃²` commutes with `s₀` (braid
relation only; with `s₁` by the mirror computation). So `J₂ = Δ₂⁻² Δ₃²` is the ratio of the full twists of
two consecutive tower levels, each central in its own level, and its commuting with the old strand is a
consequence, not a premise (`jucysMurphy_two_comm` above is the direct check).

**The chirality split from one crossing.** `lineL_eigen`, `lineR_eigen`: `Π_L = s + q⁻¹` and `Π_R = q − s`
are the eigen-projectors of the crossing for its two eigenvalues `q` and `−q⁻¹`. `lineIdempotent_classify`:
over a domain of scalars, with `1, s` independent, `2 ≠ 0` and `[2] = q + q⁻¹` a unit, the only
idempotents `a + b s` with `b ≠ 0` are `Π_L/[2]` and `Π_R/[2]`. So the grading is forced by the crossing; only which eigenvalue is
called "left" is a label.

**Okounkov–Vershik count for `H₂ ⊂ H₃`.** `centraliser_H2_in_H3`: given that the six reduced words form a
basis, every element commuting with `s₀` lies in the span of `1, s₀, J₂, s₀J₂` (needs `h` a unit). -/

section TowerPremises


/-- Full twist of three strands is the twist of two strands times the tower element. -/
theorem fullTwist_three (a b : A) (hb : a * b * a = b * a * b) :
    (a * b * a) * (a * b * a) = (a * a) * (b * a * a * b) := by
  calc (a * b * a) * (a * b * a) = (a * b * a) * (b * a * b) := by rw [hb]
    _ = a * (b * a * b) * a * b := by noncomm_ring
    _ = a * (a * b * a) * a * b := by rw [hb]
    _ = (a * a) * (b * a * a * b) := by noncomm_ring

theorem fullTwist_comm_a (a b : A) (hb : a * b * a = b * a * b) :
    (a * b * a) * (a * b * a) * a = a * ((a * b * a) * (a * b * a)) := by
  have e : (a * b * a) * a = b * ((a * b * a)) := by
    calc (a * b * a) * a = (a * b) * (a * a) := by noncomm_ring
      _ = a * b * a * a := by noncomm_ring
      _ = b * a * b * a := by rw [hb]
      _ = b * (a * b * a) := by noncomm_ring
  have e2 : (a * b * a) * b = a * (a * b * a) := by
    calc (a * b * a) * b = a * (b * a * b) := by noncomm_ring
      _ = a * (a * b * a) := by rw [hb]
  calc (a * b * a) * (a * b * a) * a = (a * b * a) * ((a * b * a) * a) := by noncomm_ring
    _ = (a * b * a) * (b * (a * b * a)) := by rw [e]
    _ = ((a * b * a) * b) * (a * b * a) := by noncomm_ring
    _ = (a * (a * b * a)) * (a * b * a) := by rw [e2]
    _ = a * ((a * b * a) * (a * b * a)) := by noncomm_ring

/-- Eigen-relations of the two line projectors. -/
theorem lineL_eigen (q qi : S) (s : A) (hq : qi * q = 1) (hs : s * s = 1 + (q - qi) • s) :
    s * (s + qi • (1 : A)) = q • (s + qi • (1 : A)) := by
  rw [mul_add, hs, mul_smul_comm, mul_one, smul_add, smul_smul, mul_comm q qi, hq, one_smul, sub_smul]
  abel

theorem lineR_eigen (q qi : S) (s : A) (hq : qi * q = 1) (hs : s * s = 1 + (q - qi) • s) :
    s * (q • (1 : A) - s) = -(qi • (q • (1 : A) - s)) := by
  rw [mul_sub, hs, mul_smul_comm, mul_one, smul_sub, smul_smul, hq, one_smul, sub_smul]
  abel

/-- Uniqueness: a nontrivial idempotent in the span of `1, s` is one of the two line projectors.
Ring-first (§7c): `q` is a unit with inverse `qi`, `[2] = q + qi` is a unit, and the scalars form a
domain; over a field this is the statement with `qi = q⁻¹` and `Ring.inverse = (·)⁻¹`. -/
theorem lineIdempotent_classify {K : Type*} [CommRing K] [IsDomain K] [Algebra K A]
    (q qi : K) (s : A) (hq : qi * q = 1)
    (h2 : IsUnit (q + qi)) (htwo : (2 : K) ≠ 0)
    (hs : s * s = 1 + (q - qi) • s)
    (hind : ∀ x y : K, x • (1 : A) + y • s = 0 → x = 0 ∧ y = 0)
    (a b : K) (hb0 : b ≠ 0) (he : (a • (1 : A) + b • s) * (a • (1 : A) + b • s) = a • (1 : A) + b • s) :
    (a = qi * Ring.inverse (q + qi) ∧ b = Ring.inverse (q + qi)) ∨
      (a = q * Ring.inverse (q + qi) ∧ b = -Ring.inverse (q + qi)) := by
  have key : (a * a + b * b - a) • (1 : A) + (2 * a * b + b * b * (q - qi) - b) • s = 0 := by
    have : (a • (1 : A) + b • s) * (a • (1 : A) + b • s)
        = (a * a + b * b) • (1 : A) + (2 * a * b + b * b * (q - qi)) • s := by
      simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hs, smul_add,
        smul_smul]
      module
    rw [this] at he
    rw [← sub_eq_zero] at he
    rw [← he]; module
  obtain ⟨e1, e2⟩ := hind _ _ key
  have hu : (q + qi) * Ring.inverse (q + qi) = 1 := Ring.mul_inverse_cancel _ h2
  have h2a : 2 * a = 1 - b * (q - qi) := by
    have : b * (2 * a + b * (q - qi) - 1) = 0 := by linear_combination e2
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hb0
    · linear_combination h
  have hsq : (b * (q + qi) - 1) * (b * (q + qi) + 1) = 0 := by
    linear_combination (4 : K) * e1 - (2 * a - 1 - b * (q - qi)) * h2a + 4 * b * b * hq
  rcases mul_eq_zero.mp hsq with h | h
  · left
    refine ⟨?_, by linear_combination (-b) * hu + Ring.inverse (q + qi) * h⟩
    have h0 : 2 * (a * (q + qi) - qi) = 0 := by
      linear_combination (q + qi) * h2a - (q - qi) * h
    rcases mul_eq_zero.mp h0 with h' | h'
    · exact absurd h' htwo
    · linear_combination (-a) * hu + Ring.inverse (q + qi) * h'
  · right
    refine ⟨?_, by linear_combination (-b) * hu + Ring.inverse (q + qi) * h⟩
    have h0 : 2 * (a * (q + qi) - q) = 0 := by
      linear_combination (q + qi) * h2a - (q - qi) * h
    rcases mul_eq_zero.mp h0 with h' | h'
    · exact absurd h' htwo
    · linear_combination (-a) * hu + Ring.inverse (q + qi) * h'

variable {K : Type*} [CommRing K] [Algebra K A]

/-- Centraliser of `a` in `H₃`, given the six-word basis: spanned by `1, a, J₂, a J₂`.
Ring-first (§7c): `h` is a unit of the scalar ring (over a field, `h ≠ 0`). -/
theorem centraliser_H2_in_H3 (h : K) (hh : IsUnit h) (a b : A)
    (ha : a * a = 1 + h • a) (hb : b * b = 1 + h • b) (hbr : a * b * a = b * a * b)
    (hind : ∀ k0 k1 k2 k3 k4 k5 : K,
      k0 • (1 : A) + k1 • a + k2 • b + k3 • (a * b) + k4 • (b * a) + k5 • (a * b * a) = 0 →
        k0 = 0 ∧ k1 = 0 ∧ k2 = 0 ∧ k3 = 0 ∧ k4 = 0 ∧ k5 = 0)
    (c0 c1 c2 c3 c4 c5 : K)
    (hc : (c0 • (1 : A) + c1 • a + c2 • b + c3 • (a * b) + c4 • (b * a) + c5 • (a * b * a)) * a
        = a * (c0 • (1 : A) + c1 • a + c2 • b + c3 • (a * b) + c4 • (b * a) + c5 • (a * b * a))) :
    ∃ α β γ δ : K,
      c0 • (1 : A) + c1 • a + c2 • b + c3 • (a * b) + c4 • (b * a) + c5 • (a * b * a)
        = α • (1 : A) + β • a + γ • (b * a * a * b) + δ • (a * (b * a * a * b)) := by
  -- commutator in normal form
  have key : (0 : K) • (1 : A) + (0 : K) • a + (c4 - c3) • b + (c5 - c2 - h * c3) • (a * b)
      + (c2 + h * c4 - c5) • (b * a) + (c3 - c4) • (a * b * a) = 0 := by
    have e1 : b * a * a = b + h • (b * a) := by
      rw [mul_assoc, ha, mul_add, mul_one, mul_smul_comm]
    have e2 : a * b * a * a = a * b + h • (a * b * a) := by
      rw [mul_assoc (a * b), ha, mul_add, mul_one, mul_smul_comm]
    have e3 : a * (a * b) = b + h • (a * b) := by
      rw [← mul_assoc, ha, add_mul, one_mul, smul_mul_assoc]
    have e4 : a * (a * b * a) = b * a + h • (a * b * a) := by
      rw [show a * (a * b * a) = (a * a) * (b * a) by noncomm_ring, ha, add_mul, one_mul,
        smul_mul_assoc, ← mul_assoc]
    have L : (c0 • (1 : A) + c1 • a + c2 • b + c3 • (a * b) + c4 • (b * a) + c5 • (a * b * a)) * a
        = c0 • a + c1 • (1 + h • a) + c2 • (b * a) + c3 • (a * b * a) + c4 • (b + h • (b * a))
          + c5 • (a * b + h • (a * b * a)) := by
      rw [← ha, ← e1, ← e2]; simp only [add_mul, smul_mul_assoc, one_mul]
    have R : a * (c0 • (1 : A) + c1 • a + c2 • b + c3 • (a * b) + c4 • (b * a) + c5 • (a * b * a))
        = c0 • a + c1 • (1 + h • a) + c2 • (a * b) + c3 • (b + h • (a * b)) + c4 • (a * b * a)
          + c5 • (b * a + h • (a * b * a)) := by
      rw [← ha, ← e3, ← e4]; simp only [mul_add, mul_smul_comm, mul_one, mul_assoc]
    rw [L, R] at hc
    rw [← sub_eq_zero] at hc
    rw [← hc]; module
  obtain ⟨-, -, k2, k3, k4, k5⟩ := hind _ _ _ _ _ _ key
  have J : b * a * a * b = 1 + h • b + h • (a * b * a) := by
    rw [mul_assoc b a a, ha, mul_add, mul_one, mul_smul_comm, add_mul, hb, smul_mul_assoc, hbr]
  have aJ : a * (b * a * a * b) = a + h • (a * b) + h • (b * a) + (h * h) • (a * b * a) := by
    rw [J, mul_add, mul_add, mul_one, mul_smul_comm, mul_smul_comm,
      show a * (a * b * a) = (a * a) * (b * a) by noncomm_ring, ha, add_mul, one_mul,
      smul_mul_assoc, ← mul_assoc]
    module
  have hu : h * Ring.inverse h = 1 := Ring.mul_inverse_cancel h hh
  refine ⟨c0 - c2 * Ring.inverse h, c1 - c3 * Ring.inverse h, c2 * Ring.inverse h,
    c3 * Ring.inverse h, ?_⟩
  rw [aJ, J]
  have hc4 : c4 = c3 := by linear_combination k2
  have hc5 : c5 = c2 + h * c3 := by linear_combination k3
  rw [hc4, hc5]
  have u2 : h * (c2 * Ring.inverse h) = c2 := by linear_combination c2 * hu
  have u3 : h * (c3 * Ring.inverse h) = c3 := by linear_combination c3 * hu
  set g := c2 * Ring.inverse h; set d := c3 * Ring.inverse h
  rw [← u2, ← u3]
  module

end TowerPremises

/-! ## All strand counts: covariance and order `h` of the tower element

`towerJM s k` is the strand `k + 1` passing once round strands `0, …, k` (`towerJM s 1 = J₂`).
`towerJM_comm_old`: it commutes with every old generator `s i`, `i < k`, from the braid and
far-commutation relations alone. `towerJM_eq_one_add_smul`: it is `1 + h • x` for every `k`. -/

section AllStrands

variable {A : Type*} [Ring A]

/-- Tower (Jucys–Murphy) elements: `L 0 = s₀²`, `L (k+1) = s_{k+1} L k s_{k+1}`; `L k` is the strand
`k + 1` passing once round strands `0, …, k` (so `L 1 = J₂`). -/
def towerJM (s : ℕ → A) : ℕ → A
  | 0 => s 0 * s 0
  | k + 1 => s (k + 1) * towerJM s k * s (k + 1)

theorem towerJM_comm_far (s : ℕ → A)
    (far : ∀ i j, i + 2 ≤ j → s i * s j = s j * s i) :
    ∀ j m, j + 2 ≤ m → towerJM s j * s m = s m * towerJM s j := by
  intro j
  induction j with
  | zero =>
    intro m hm
    simp only [towerJM]
    have h := far 0 m hm
    calc s 0 * s 0 * s m = s 0 * (s 0 * s m) := by noncomm_ring
      _ = s 0 * (s m * s 0) := by rw [h]
      _ = (s 0 * s m) * s 0 := by noncomm_ring
      _ = s m * (s 0 * s 0) := by rw [h]; noncomm_ring
  | succ k ih =>
    intro m hm
    simp only [towerJM]
    have h1 := far (k + 1) m hm
    have h2 := ih m (by omega)
    calc s (k + 1) * towerJM s k * s (k + 1) * s m
        = s (k + 1) * towerJM s k * (s (k + 1) * s m) := by noncomm_ring
      _ = s (k + 1) * (towerJM s k * s m) * s (k + 1) := by rw [h1]; noncomm_ring
      _ = (s (k + 1) * s m) * towerJM s k * s (k + 1) := by rw [h2]; noncomm_ring
      _ = s m * (s (k + 1) * towerJM s k * s (k + 1)) := by rw [h1]; noncomm_ring

/-- Gauge covariance of the covariant-derivative word at every strand count: `L k` commutes with every
generator `s i`, `i < k`, of the old level (braid and far-commutation relations only). -/
theorem towerJM_comm_old (s : ℕ → A)
    (braid : ∀ i, s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1))
    (far : ∀ i j, i + 2 ≤ j → s i * s j = s j * s i) :
    ∀ k i, i < k → towerJM s k * s i = s i * towerJM s k := by
  intro k
  induction k with
  | zero => intro i hi; omega
  | succ k ih =>
    intro i hi
    simp only [towerJM]
    rcases Nat.lt_or_ge i k with hik | hik
    · have h1 := far i (k + 1) (by omega)
      have h2 := ih i hik
      calc s (k + 1) * towerJM s k * s (k + 1) * s i
          = s (k + 1) * towerJM s k * (s i * s (k + 1)) := by rw [h1]; noncomm_ring
        _ = s (k + 1) * (towerJM s k * s i) * s (k + 1) := by noncomm_ring
        _ = (s (k + 1) * s i) * towerJM s k * s (k + 1) := by rw [h2]; noncomm_ring
        _ = s i * (s (k + 1) * towerJM s k * s (k + 1)) := by rw [← h1]; noncomm_ring
    · have hik' : i = k := by omega
      subst hik'
      cases i with
      | zero =>
        simp only [towerJM]
        have hb := braid 0
        calc s 1 * (s 0 * s 0) * s 1 * s 0 = s 1 * s 0 * (s 0 * s 1 * s 0) := by noncomm_ring
          _ = s 1 * s 0 * (s 1 * s 0 * s 1) := by rw [hb]
          _ = (s 1 * s 0 * s 1) * s 0 * s 1 := by noncomm_ring
          _ = (s 0 * s 1 * s 0) * s 0 * s 1 := by rw [hb]
          _ = s 0 * (s 1 * (s 0 * s 0) * s 1) := by noncomm_ring
      | succ j =>
        -- L (j+2) s_{j+1} = s_{j+1} L (j+2), with L (j+1) = s_{j+1} L j s_{j+1}
        simp only [towerJM]
        have hb := braid (j + 1)
        have hf := towerJM_comm_far s far j (j + 2) (by omega)
        calc s (j + 1 + 1) * (s (j + 1) * towerJM s j * s (j + 1)) * s (j + 1 + 1) * s (j + 1)
            = s (j + 2) * s (j + 1) * towerJM s j * (s (j + 1) * s (j + 2) * s (j + 1)) := by
              noncomm_ring
          _ = s (j + 2) * s (j + 1) * towerJM s j * (s (j + 2) * s (j + 1) * s (j + 2)) := by
              rw [hb]
          _ = s (j + 2) * s (j + 1) * (towerJM s j * s (j + 2)) * s (j + 1) * s (j + 2) := by
              noncomm_ring
          _ = (s (j + 2) * s (j + 1) * s (j + 2)) * towerJM s j * s (j + 1) * s (j + 2) := by
              rw [hf]; noncomm_ring
          _ = (s (j + 1) * s (j + 2) * s (j + 1)) * towerJM s j * s (j + 1) * s (j + 2) := by
              rw [hb]
          _ = s (j + 1) * (s (j + 1 + 1) * (s (j + 1) * towerJM s j * s (j + 1)) * s (j + 1 + 1)) := by
              noncomm_ring

/-- Every tower element departs from `1` at order `h`: `L k = 1 + h • x`. -/
theorem towerJM_eq_one_add_smul {S : Type*} [CommRing S] [Algebra S A] (h : S) (s : ℕ → A)
    (quad : ∀ i, s i * s i = 1 + h • s i) : ∀ k, ∃ x : A, towerJM s k = 1 + h • x := by
  intro k
  induction k with
  | zero => exact ⟨s 0, by simp only [towerJM]; exact quad 0⟩
  | succ k ih =>
    obtain ⟨x, hx⟩ := ih
    refine ⟨s (k + 1) + s (k + 1) * x * s (k + 1), ?_⟩
    simp only [towerJM]
    rw [hx, mul_add, add_mul, mul_one, quad, mul_smul_comm, smul_mul_assoc, smul_add, add_assoc]

end AllStrands

end QOU.StandardModel.YukawaCovariantVertexWords
