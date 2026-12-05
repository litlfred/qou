import QOU.Core.QuantaleCut
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.RingTheory.Ideal.Maps
import QOU.Core.QStep

/-!
# QOU.Core.MassInRing — the canonical nucleon mass as a ring element

Bean `qou-5o1v` (constructive item 2.1), owner ruling 2026-11-27: *mass is valued in the
ring*. Absolute values, norms and logarithms enter only at the comparison step.

The canonical muon-anchored identity (`computations/canonical_mass.py`) in units of `m_e` is

  `m_μ/m_e = v / ℏ_q²`,  `ℏ_q = 1 − q⁻¹`,
  `F_Bor = tr_M(β_Bor) · [3]_q! / q³`,
  `m_p/m_e = 2 (m_μ/m_e · F_Bor − 6)`.

Here `v` is the hyperbolic volume `Vol(4₁)` and `tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶)/(h² + 4)`,
with `h = q − q⁻¹` (convention D, `BraidKnotOctonion/BorromeanMarkovTrace.lean`).

This file states all of it over an **arbitrary commutative ring** `F` containing `q` and a symbol
`v`; division is `Ring.inverse` (owner card 2026-12-04, "Generalize MassInRing"). The intended
instance is still `F = ℚ(q, v)`, where `Ring.inverse` is `⁻¹`. There are three results.

* `massProton_eq_affine`: `m_p/m_e = A(q)·v − 12`, where the slope `A(q) ∈ ℚ(q)` is explicit.
  All `q`-dependence is rational, and the one transcendental constant `v` enters linearly.
* `map_massProton`: any ring hom `φ : F →+* K` (evaluation at a point, an embedding into `ℝ`,
  reduction, …) commutes with the mass, provided each inverted quantity (`q`, `h² + 4`, `ℏ_q`) is
  a unit or zero (automatic over a field). So evaluating is applying a ring hom, and a
  comparison with data is a cut on the image.
* `trBor_bar`: `tr_M(β_Bor)` is invariant under `q ↦ q⁻¹` (`q` a unit or zero; automatic over a
  field).

**Alignment with the cut core (`QOU.Core.QuantaleCut`).** `NearMap` is a map of near systems,
and `LCut.map` pushes a cut along it, so `ev` and located `coev` are carried over.
* Ordered instance (Dedekind, surreal): `massCut a c` pushes a cut `c` for the volume through
  `x ↦ a·x − 12`, where `a = φ(A(q))` is the evaluated slope. It is located whenever `c` is
  (`massCut_locatedAt`).
* Adic instance (`h`-adic, Habiro, `p`-adic): `ringHomNearMap` pushes a tower cut along any
  ring hom that respects the ideal towers, so stagewise mass comparisons are maps of `LCut`s.

**The absolute value is dropped.** The Python facade writes `|tr_M|`. In the ring there is no
absolute value, so the sign is decided at comparison time. That is the point of the ruling.

**No numerical value appears**: no CODATA constant and no value of `q₀` or of `Vol(4₁)`. This
supersedes `QOU.Substrate.ProtonMassSubstrateIdentity`, which declares `F_Bor` as an `opaque`
real and proves a residual against CODATA values inside a theorem.
-/

namespace QOU.Core.MassInRing

variable {F : Type*} [CommRing F]

/-- `h = q − q⁻¹` (`Ring.inverse`). -/
noncomputable def hQ (q : F) : F := QOU.Core.QStep.stepTwo q (Ring.inverse q)
/-- `ℏ_q = 1 − q⁻¹` (`Ring.inverse`). -/
noncomputable def hbarQ (q : F) : F := QOU.Core.QStep.stepBwd (Ring.inverse q)

/-- `[3]_q! = [3]_q [2]_q [1]_q` with balanced `q`-integers `[2] = q + q⁻¹`, `[3] = q² + 1 + q⁻²`. -/
noncomputable def qFact3 (q : F) : F := (q ^ 2 + 1 + Ring.inverse q ^ 2) * (q + Ring.inverse q)

/-- `tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶)/(h² + 4)`. -/
noncomputable def trBor (q : F) : F :=
  (4 + hQ q ^ 2 - 3 * hQ q ^ 4 - hQ q ^ 6) * Ring.inverse (hQ q ^ 2 + 4)

/-- `F_Bor = tr_M(β_Bor) · [3]_q! / q³`, with no absolute value. -/
noncomputable def fBor (q : F) : F := trBor q * qFact3 q * Ring.inverse (q ^ 3)

/-- `m_μ / m_e = v / ℏ_q²`. -/
noncomputable def massMuon (q v : F) : F := v * Ring.inverse (hbarQ q ^ 2)

/-- `m_p / m_e = 2 (m_μ/m_e · F_Bor − 6)`. -/
noncomputable def massProton (q v : F) : F := 2 * (massMuon q v * fBor q - 6)

/-- The slope `A(q) = 2 · tr_M(β_Bor) · [3]_q! / (q³ ℏ_q²)`, an element of `ℚ(q)`. -/
noncomputable def protonSlope (q : F) : F :=
  2 * trBor q * qFact3 q * Ring.inverse (q ^ 3 * hbarQ q ^ 2)

/-- **Mass is affine in the volume, with rational slope.** `m_p/m_e = A(q)·v − 12`. -/
theorem massProton_eq_affine (q v : F) : massProton q v = protonSlope q * v - 12 := by
  unfold massProton massMuon fBor protonSlope
  rw [Ring.mul_inverse_rev]
  ring

/-- `(x⁻¹)⁻¹ = x` when `x` is a unit or zero (always, over a field). -/
private theorem inverse_inverse_of {x : F} (hx : IsUnit x ∨ x = 0) :
    Ring.inverse (Ring.inverse x) = x := by
  rcases hx with ⟨u, rfl⟩ | rfl
  · simp [Ring.inverse_unit]
  · simp

/-- `h(q⁻¹) = −h(q)` (`q` a unit or zero; automatic over a field). -/
theorem hQ_inv (q : F) (hq : IsUnit q ∨ q = 0) : hQ (Ring.inverse q) = -hQ q := by
  unfold hQ
  rw [inverse_inverse_of hq]
  ring

/-- **Bar symmetry.** `tr_M(β_Bor)` is invariant under `q ↦ q⁻¹` (it is even in `h`). -/
theorem trBor_bar (q : F) (hq : IsUnit q ∨ q = 0) : trBor (Ring.inverse q) = trBor q := by
  unfold trBor
  rw [hQ_inv q hq]
  ring_nf

/-- `[3]_q!` is bar-invariant. -/
theorem qFact3_bar (q : F) (hq : IsUnit q ∨ q = 0) : qFact3 (Ring.inverse q) = qFact3 q := by
  unfold qFact3
  rw [inverse_inverse_of hq]
  ring

section Evaluation

variable {K : Type*} [CommRing K]

/-- A ring hom commutes with `Ring.inverse` at a unit or at zero (always, between fields). -/
private theorem map_inverse_of (φ : F →+* K) {x : F} (hx : IsUnit x ∨ x = 0) :
    φ (Ring.inverse x) = Ring.inverse (φ x) := by
  rcases hx with hu | rfl
  · have h1 : φ x * φ (Ring.inverse x) = 1 := by
      rw [← map_mul, Ring.mul_inverse_cancel _ hu, map_one]
    have hφ : IsUnit (φ x) := hu.map φ
    calc φ (Ring.inverse x) = Ring.inverse (φ x) * (φ x * φ (Ring.inverse x)) := by
          rw [← mul_assoc, Ring.inverse_mul_cancel _ hφ, one_mul]
      _ = Ring.inverse (φ x) := by rw [h1, mul_one]
  · simp

private theorem unitOrZero_mul {x y : F} (hx : IsUnit x ∨ x = 0) (hy : IsUnit y ∨ y = 0) :
    IsUnit (x * y) ∨ x * y = 0 := by
  rcases hx with hx | rfl
  · rcases hy with hy | rfl
    · exact Or.inl (hx.mul hy)
    · exact Or.inr (mul_zero _)
  · exact Or.inr (zero_mul _)

private theorem unitOrZero_pow {x : F} (hx : IsUnit x ∨ x = 0) (n : ℕ) :
    IsUnit (x ^ n) ∨ x ^ n = 0 := by
  induction n with
  | zero => exact Or.inl (by simp)
  | succ n ih => rw [pow_succ]; exact unitOrZero_mul ih hx

/-- The ring-hom images of the building blocks. -/
private theorem map_blocks (φ : F →+* K) (q : F) (hq : IsUnit q ∨ q = 0)
    (hh : IsUnit (hQ q ^ 2 + 4) ∨ hQ q ^ 2 + 4 = 0) :
    φ (hQ q) = hQ (φ q) ∧ φ (hbarQ q) = hbarQ (φ q) ∧ φ (trBor q) = trBor (φ q) ∧
      φ (qFact3 q) = qFact3 (φ q) ∧ φ (Ring.inverse (q ^ 3)) = Ring.inverse (φ q ^ 3) := by
  have hφq := map_inverse_of φ hq
  have hhQ : φ (hQ q) = hQ (φ q) := by
    simp only [hQ, QOU.Core.QStep.stepTwo, map_sub, hφq]
  have hb : φ (hbarQ q) = hbarQ (φ q) := by
    simp only [hbarQ, QOU.Core.QStep.stepBwd, map_sub, map_one, hφq]
  have hh4 : φ (Ring.inverse (hQ q ^ 2 + 4)) = Ring.inverse (hQ (φ q) ^ 2 + 4) := by
    rw [map_inverse_of φ hh, map_add, map_pow, hhQ, map_ofNat]
  refine ⟨hhQ, hb, ?_, ?_, ?_⟩
  · unfold trBor
    rw [map_mul, hh4]
    simp only [map_sub, map_add, map_mul, map_pow, map_ofNat, hhQ]
  · simp only [qFact3, map_mul, map_add, map_pow, map_one, hφq]
  · rw [map_inverse_of φ (unitOrZero_pow hq 3), map_pow]

/-- **Evaluation is a ring hom.** Any `φ : F →+* K` sends the ring-valued mass to the mass
computed from `φ q` and `φ v`, when `q`, `h² + 4` and `ℏ_q` are each a unit or zero (automatic
when `F` is a field). -/
theorem map_massProton (φ : F →+* K) (q v : F) (hq : IsUnit q ∨ q = 0)
    (hh : IsUnit (hQ q ^ 2 + 4) ∨ hQ q ^ 2 + 4 = 0) (hb : IsUnit (hbarQ q) ∨ hbarQ q = 0) :
    φ (massProton q v) = massProton (φ q) (φ v) := by
  obtain ⟨_, hbq, htr, hqf, hq3⟩ := map_blocks φ q hq hh
  have hb2 : φ (Ring.inverse (hbarQ q ^ 2)) = Ring.inverse (hbarQ (φ q) ^ 2) := by
    rw [map_inverse_of φ (unitOrZero_pow hb 2), map_pow, hbq]
  simp only [massProton, massMuon, fBor, map_mul, map_sub, map_ofNat, htr, hqf, hq3, hb2]

theorem map_protonSlope (φ : F →+* K) (q : F) (hq : IsUnit q ∨ q = 0)
    (hh : IsUnit (hQ q ^ 2 + 4) ∨ hQ q ^ 2 + 4 = 0) (hb : IsUnit (hbarQ q) ∨ hbarQ q = 0) :
    φ (protonSlope q) = protonSlope (φ q) := by
  obtain ⟨_, hbq, htr, hqf, _⟩ := map_blocks φ q hq hh
  have hd : φ (Ring.inverse (q ^ 3 * hbarQ q ^ 2)) = Ring.inverse (φ q ^ 3 * hbarQ (φ q) ^ 2) := by
    rw [map_inverse_of φ (unitOrZero_mul (unitOrZero_pow hq 3) (unitOrZero_pow hb 2)), map_mul,
      map_pow, map_pow, hbq]
  simp only [protonSlope, map_mul, map_ofNat, htr, hqf, hd]

end Evaluation

/-! ### Alignment with the quantale cut core -/

open QOU.Core.LawvereCut

section Transport

variable {V W X Y : Type*} [Preorder V] [Resolution V] [Preorder W] [Resolution W]

/-- A map of near systems: a point map `f` and a resolution map `g` that send `near ε` to
`near (g ε)`, with `g` sub-multiplicative for `comb`. -/
structure NearMap (N : NearSystem V X) (M : NearSystem W Y) where
  f : X → Y
  g : V → W
  near_map : ∀ {ε : V} {x y : X}, N.near ε x y → M.near (g ε) (f x) (f y)
  g_comb : ∀ ε δ : V, g (Resolution.comb ε δ) ≤ Resolution.comb (g ε) (g δ)

/-- Push a Lawvere cut along a map of near systems. -/
def _root_.QOU.Core.LawvereCut.LCut.map {N : NearSystem V X} {M : NearSystem W Y}
    (Φ : NearMap N M) (c : LCut N) :
    LCut M where
  approx w y := ∃ ε x, c.approx ε x ∧ Φ.f x = y ∧ Φ.g ε ≤ w
  ev := by
    rintro w w' a b ⟨ε, x, hx, rfl, hε⟩ ⟨δ, z, hz, rfl, hδ⟩
    exact M.mono ((Φ.g_comb ε δ).trans (Resolution.comb_mono hε hδ)) (Φ.near_map (c.ev hx hz))

/-- Locatedness transfers whenever every admissible target resolution dominates the image of an
admissible source resolution. -/
theorem _root_.QOU.Core.LawvereCut.LCut.map_locatedAt {N : NearSystem V X}
    {M : NearSystem W Y} (Φ : NearMap N M)
    {c : LCut N} {pos : V → Prop} {pos' : W → Prop} (hc : c.LocatedAt pos)
    (hg : ∀ w, pos' w → ∃ ε, pos ε ∧ Φ.g ε ≤ w) : (c.map Φ).LocatedAt pos' := by
  intro w hw
  obtain ⟨ε, hε, hle⟩ := hg w hw
  obtain ⟨x, hx⟩ := hc ε hε
  exact ⟨Φ.f x, ε, x, hx, rfl, hle⟩

end Transport

section OrderedMass

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The affine map `x ↦ a·x + b` is `|a|`-Lipschitz for `ordNear`. -/
def affineNearMap (a b : K) : NearMap (ordNear K) (ordNear K) where
  f x := a * x + b
  g ε := |a| * ε
  near_map {ε x y} h := by
    show |a * x + b - (a * y + b)| ≤ |a| * ε
    rw [show a * x + b - (a * y + b) = a * (x - y) by ring, abs_mul]
    exact mul_le_mul_of_nonneg_left h (abs_nonneg a)
  g_comb ε δ := le_of_eq (mul_add _ _ _)

/-- **The mass as a Dedekind/surreal cut.** With `a = φ(A(q))` the evaluated slope and `c` a
cut for the volume, `m_p/m_e = a·v − 12` is the pushed cut. -/
def massCut (a : K) (c : LCut (ordNear K)) : LCut (ordNear K) :=
  c.map (affineNearMap a (-12))

/-- The mass cut is located whenever the volume cut is (the slope `a` a unit or zero;
automatic over a field). -/
theorem massCut_locatedAt (a : K) (ha : IsUnit a ∨ a = 0) {c : LCut (ordNear K)}
    (hc : c.LocatedAt (fun ε => 0 < ε)) : (massCut a c).LocatedAt (fun ε => 0 < ε) := by
  refine LCut.map_locatedAt (affineNearMap a (-12)) hc ?_
  intro w hw
  rcases ha with hu | ha
  · have hau : IsUnit |a| := by
      rcases abs_choice a with h | h <;> rw [h]
      · exact hu
      · exact hu.neg
    have ha0 : 0 < |a| := abs_pos.mpr hu.ne_zero
    have e := Ring.mul_inverse_cancel _ hau
    have hinv : 0 < Ring.inverse |a| := by
      by_contra h
      push_neg at h
      nlinarith
    refine ⟨w * Ring.inverse |a|, mul_pos hw hinv, le_of_eq ?_⟩
    show |a| * (w * Ring.inverse |a|) = w
    linear_combination w * e
  · exact ⟨1, one_pos, by simp [affineNearMap, ha, hw.le]⟩

end OrderedMass

section AdicMass

variable {R S : Type*} [CommRing R] [CommRing S]

/-- A ring hom respecting ideal towers is a map of adic near systems (resolution unchanged).
For towers that form an error filtration, `QOU.Core.Error.ErrorFiltration.nearMap` is this
map, and `depth_le_depth_map` says it does not decrease error depth. -/
def ringHomNearMap (ψ : R →+* S) (I : ℕ → Ideal R) (hI : Antitone I)
    (J : ℕ → Ideal S) (hJ : Antitone J) (hIJ : ∀ n, I n ≤ Ideal.comap ψ (J n)) :
    NearMap (adicNear I hI) (adicNear J hJ) where
  f := ψ
  g := id
  near_map {ε x y} h := by
    show ψ x - ψ y ∈ J ε.n
    have h' : ψ (x - y) ∈ J ε.n := hIJ ε.n h
    simpa only [map_sub] using h'
  g_comb _ _ := le_refl _

end AdicMass

end QOU.Core.MassInRing
