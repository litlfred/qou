import BraidKnotOctonion.MassTraceMarkovClass
import BraidKnotOctonion.OcneanuMarkovTraceEveryZ
import HeckeTemperleyLieb.HeckeColimitFamilyTrace
import HeckeTemperleyLieb.HeckeSandwichReduces

set_option autoImplicit false

/-!
# The HOMFLY polynomial on braid classes, from the Ocneanu trace

`MassTraceMarkovClass` puts the one-variable (Jones) trace on braid classes. This file does the
same for the two-variable trace: any Markov trace on a braided tower, normalised by the writhe and
the strand count, is a function on Markov classes of braids. At the Ocneanu trace on the Hecke
colimit, which the corpus constructs at every Markov parameter `z`
(`SeminormalRep.ocneanuMarkovTraceEveryZ`), this is the HOMFLY polynomial of Jones (1987).

## Construction

* `genUnit T n` — the generator `g n` of the trace's tower, as a unit (its inverse is `ginv n`).
* `towerRep T m : BraidGroupN m →* Aˣ` — the braid group on `m + 1` strands acts through the
  generators, `σ_a ↦ g a`. The only obligation is the Artin relation, which is the far and braid
  fields of `BraidedTower`.
* `towerRep_mem` — the braid lands in the `m`-th algebra of the tower, so stabilisation at `g m`
  is the trace's own Markov rule.
* `towerRep_braidTower` — adding a strand does not change the image.
* `traceTot T` — the unnormalised functional `⟨m, β⟩ ↦ tr (towerRep β)` on the Artin tower.

## Theorems

* `traceTot_isScaledMarkov` — conjugation leaves the trace fixed, positive stabilisation scales it
  by `z`, negative by `z'`. These are the trace axioms `tr_mul_comm`, `markov`, `markov_inv`; no
  new trace identity is proved here.
* `homflyTot_isMarkovInvariant` — with units `c, d` solving `c·d·z = 1` and `d·z' = c`, the
  normalised functional `c^{writhe} · d^{level} · tr` respects both Markov moves
  (`IsScaledMarkov.normalise_isMarkovInvariant`).
* `homflyClass` — the induced function on braid classes.
* `homfly_skein` — the skein relation `c⁻¹ · P(β σ_a γ) − c · P(β σ_a⁻¹ γ) = h · P(β γ)` on any
  braid with a crossing of quadratic scalar `h` (`g² = h g + 1`).
* `homfly_one` — the trivial braid on one strand (the unknot) has value `1`.
* `homfly_unlink_two`, `homfly_hopf` — the two-component unlink has value `d` and the Hopf link
  `σ₀²` on two strands has value `c² · d · (h z + 1)`.
* `ocneanuHomflyClass`, `ocneanu_homfly_skein`, `ocneanu_homfly_hopf` — the instance at the
  colimit trace of any Markov trace family, with `h = q - qi`; at `ocneanuMarkovTraceEveryZ` this
  is the Ocneanu trace.
* `unknot_unlink_hopf_distinct` (non-vacuity) — over `ℚ` at `q = 2`, `c = 3` the normalising
  equations are solvable (`z = -3/16`, `d = -16/9`), the invariant takes the values `1`, `-16/9`,
  `-23/2` on the unknot, the two-component unlink and the Hopf link, so these three braids are in
  three different Markov classes.

## Scope

The classes are Markov classes of braids. That they correspond to isotopy classes of oriented links
is the Alexander–Markov theorem (`markov1936`, `birman1974` §2.2), cited and not used; this file
proves invariance under the two Markov moves, which is the algebraic half. The normalising
equations are hypotheses: eliminating `d` gives `c² = z' / z`, which need not have a root in a
general ring, and that is the square root in Jones' normalising factor.

## Base ring (§7c)

Generic `[CommRing R]` acting on a generic ring `A`; the scalars `c, d, z, z'` are units of `R`.
No field, no division, no square root. The Ocneanu instance is stated for any Markov trace family
over a commutative ring with `q * qi = 1`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403 — the Ocneanu trace and the HOMFLY polynomial.
-- Ref: [freyd-etal1985] https://doi.org/10.1090/S0273-0979-1985-15361-3 — the HOMFLY polynomial.
-- Ref: [markov1936] Markov's theorem: closures are isotopic iff the braids are Markov equivalent.
-- Ref: [birman1974] https://doi.org/10.1515/9781400881420 — §2.2, a proof of Markov's theorem.
-/

namespace QOU.Knot.HomflyMarkovClass

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.MarkovMoves QOU.MathlibExt.HeckeSandwichReduces
open QOU.MathlibExt.IwahoriHecke
open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.BraidTower QOU.IwahoriHecke.JonesNormalisation
open QOU.IwahoriHecke.TensorEmbed QOU.Torsion.MassTraceMarkovClass

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-! ## The braid group acts through the tower -/

/-- The generator `g n` as a unit; its inverse is `ginv n`. -/
def genUnit (n : ℕ) : Aˣ := ⟨T.g n, T.ginv n, T.mul_ginv n, T.ginv_mul n⟩

@[simp] theorem val_genUnit (n : ℕ) : ((genUnit T n : Aˣ) : A) = T.g n := rfl

@[simp] theorem val_genUnit_inv (n : ℕ) : (((genUnit T n)⁻¹ : Aˣ) : A) = T.ginv n := rfl

/-- **The Artin relations hold among the generators.** Equal indices are trivial, adjacent ones
are the braid field and distant ones the far field of `BraidedTower`. -/
theorem genUnit_artin [hbt : BraidedTower T] {m : ℕ} (a b : Fin m) :
    altProd (genUnit T a) (genUnit T b) (coxA m a b)
      = altProd (genUnit T b) (genUnit T a) (coxA m b a) := by
  by_cases hab : a = b
  · subst hab; rfl
  · have hba : b ≠ a := Ne.symm hab
    by_cases hadj : (a : ℕ) + 1 = (b : ℕ) ∨ (b : ℕ) + 1 = (a : ℕ)
    · rw [show coxA m a b = 3 from by simp [coxA, hab, hadj],
        show coxA m b a = 3 from by simp [coxA, hba, hadj.symm],
        altProd_three, altProd_three]
      refine Units.ext ?_
      simp only [Units.val_mul, val_genUnit]
      rcases hadj with h | h
      · have e := hbt.braid (a : ℕ)
        rw [h] at e
        rw [← mul_assoc, ← mul_assoc]
        exact e.symm
      · have e := hbt.braid (b : ℕ)
        rw [h] at e
        rw [← mul_assoc, ← mul_assoc]
        exact e
    · rw [show coxA m a b = 2 from by simp [coxA, hab, hadj],
        show coxA m b a = 2 from by
          simp only [coxA, if_neg hba]
          rw [if_neg (fun hc => hadj hc.symm)],
        altProd_two, altProd_two]
      refine Units.ext ?_
      simp only [Units.val_mul, val_genUnit]
      rcases lt_or_gt_of_ne (fun hc : (a : ℕ) = (b : ℕ) => hab (Fin.ext hc)) with h | h
      · exact (hbt.far (b : ℕ) (a : ℕ) (by omega)).symm
      · exact hbt.far (a : ℕ) (b : ℕ) (by omega)

/-- **The braid representation through the tower**: `B_{m+1} → Aˣ`, `σ_a ↦ g a`. -/
def towerRep [BraidedTower T] (m : ℕ) : BraidGroupN m →* Aˣ :=
  PresentedGroup.toGroup (f := fun a : Fin m => genUnit T a) (by
    rintro r ⟨a, b, rfl⟩
    rw [map_mul, map_inv, map_altProd, map_altProd]
    simp only [FreeGroup.lift_apply_of]
    rw [genUnit_artin T a b, mul_inv_cancel])

@[simp] theorem towerRep_braidGen [BraidedTower T] {m : ℕ} (a : Fin m) :
    towerRep T m (braidGen (coxA m) a) = genUnit T a :=
  PresentedGroup.toGroup.of _

/-- **The tower square commutes**: adding a strand to the braid does not change its image. -/
theorem towerRep_braidTower [BraidedTower T] {m : ℕ} (β : BraidGroupN m) :
    towerRep T (m + 1) (braidTower β) = towerRep T m β := by
  have h : (towerRep T (m + 1)).comp (braidTower (m := m)) = towerRep T m := by
    refine PresentedGroup.ext (fun a => ?_)
    rw [MonoidHom.comp_apply,
      show (PresentedGroup.of a : BraidGroupN m) = braidGen (coxA m) a from rfl,
      braidTower_gen, towerRep_braidGen, towerRep_braidGen]
    rfl
  rw [← h, MonoidHom.comp_apply]

/-- The units whose value and inverse both lie in the `m`-th algebra of the tower. -/
def levelUnits (m : ℕ) : Subgroup Aˣ where
  carrier := {u | (u : A) ∈ T.H m ∧ ((u⁻¹ : Aˣ) : A) ∈ T.H m}
  one_mem' := ⟨(T.H m).one_mem, by simp only [inv_one, Units.val_one]; exact (T.H m).one_mem⟩
  mul_mem' := by
    rintro u v ⟨hu, hu'⟩ ⟨hv, hv'⟩
    refine ⟨by simpa using (T.H m).mul_mem hu hv, ?_⟩
    rw [mul_inv_rev, Units.val_mul]
    exact (T.H m).mul_mem hv' hu'
  inv_mem' := by
    rintro u ⟨hu, hu'⟩
    exact ⟨hu', by simp only [inv_inv]; exact hu⟩

/-- **A braid on `m + 1` strands lands in the `m`-th algebra.** The generators `g a`, `a < m`,
lie in `H (a + 1) ⊆ H m`. -/
theorem towerRep_mem [BraidedTower T] {m : ℕ} (β : BraidGroupN m) :
    ((towerRep T m β : Aˣ) : A) ∈ T.H m := by
  have hle : Subgroup.closure (Set.range (PresentedGroup.of (rels := artinRels (coxA m))))
      ≤ (levelUnits T m).comap (towerRep T m) := by
    rw [Subgroup.closure_le]
    rintro _ ⟨a, rfl⟩
    have ha : (a : ℕ) + 1 ≤ m := a.isLt
    have e : towerRep T m (PresentedGroup.of a) = genUnit T a := PresentedGroup.toGroup.of _
    show towerRep T m (PresentedGroup.of a) ∈ levelUnits T m
    rw [e]
    exact ⟨T.H_mono ha (T.g_mem a), T.H_mono ha (T.ginv_mem a)⟩
  have hβ : β ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := artinRels (coxA m)))) := by
    rw [PresentedGroup.closure_range_of]; trivial
  exact (hle hβ).1

/-! ## The trace on the Artin tower is a scaled Markov functional -/

/-- The unnormalised trace `⟨m, β⟩ ↦ tr β` on the tower of braid groups. -/
def traceTot [BraidedTower T] (p : Tot BraidGroupN) : R :=
  T.tr ((towerRep T p.1 p.2 : Aˣ) : A)

/-- **Conjugation fixes the trace; stabilisation scales it by `z` or `z'`.** -/
theorem traceTot_isScaledMarkov [BraidedTower T] (zU zU' : Rˣ) (hz : (zU : R) = T.z)
    (hz' : (zU' : R) = T.zinv) :
    IsScaledMarkov artinTower (traceTot T) zU zU' where
  conj n x y := by
    simp only [traceTot, map_mul, Units.val_mul]
    exact T.tr_mul_comm _ _
  stab n x := by
    simp only [traceTot, map_mul, Units.val_mul, artinTower]
    rw [towerRep_braidTower, show (Fin.last n : Fin (n + 1)) = ⟨n, by omega⟩ from rfl,
      towerRep_braidGen, val_genUnit, T.markov n _ (towerRep_mem T x), hz]
  stabInv n x := by
    simp only [traceTot, map_mul, map_inv, Units.val_mul, artinTower]
    rw [towerRep_braidTower, show (Fin.last n : Fin (n + 1)) = ⟨n, by omega⟩ from rfl,
      towerRep_braidGen, val_genUnit_inv, T.markov_inv n _ (towerRep_mem T x), hz']

/-! ## Normalisation: the HOMFLY functional -/

/-- **The writhe framing of the Artin tower.** -/
def writheFraming : Framing artinTower where
  w n := writhe (coxA n) coxA_symm
  w_incl n x := by
    have h := braidWritheZ_braidTower x
    simp only [braidWritheZ] at h
    exact h
  w_gen n := writhe_braidGen (coxA (n + 1)) coxA_symm (Fin.last n)

/-- **The HOMFLY functional** `c^{writhe} · d^{level} · tr` on the tower of braid groups. -/
def homflyTot [BraidedTower T] (c d : Rˣ) : Tot BraidGroupN → R :=
  normalise writheFraming c d (traceTot T)

/-- **Both Markov moves leave the HOMFLY functional unchanged**, whenever `c·d·z = 1` and
`d·z' = c`. -/
theorem homflyTot_isMarkovInvariant [BraidedTower T] (zU zU' c d : Rˣ) (hz : (zU : R) = T.z)
    (hz' : (zU' : R) = T.zinv) (hcd : c * d * zU = 1) (hdc : d * zU' = c) :
    IsMarkovInvariant artinTower (homflyTot T c d) :=
  (traceTot_isScaledMarkov T zU zU' hz hz').normalise_isMarkovInvariant writheFraming hcd hdc

/-- **The HOMFLY polynomial on braid classes.** -/
def homflyClass [BraidedTower T] (zU zU' c d : Rˣ) (hz : (zU : R) = T.z)
    (hz' : (zU' : R) = T.zinv) (hcd : c * d * zU = 1) (hdc : d * zU' = c) : BraidClass → R :=
  (homflyTot_isMarkovInvariant T zU zU' c d hz hz' hcd hdc).lift

@[simp] theorem homflyClass_classOf [BraidedTower T] (zU zU' c d : Rˣ) (hz : (zU : R) = T.z)
    (hz' : (zU' : R) = T.zinv) (hcd : c * d * zU = 1) (hdc : d * zU' = c) {m : ℕ}
    (β : BraidGroupN m) :
    homflyClass T zU zU' c d hz hz' hcd hdc (classOf artinTower ⟨m, β⟩)
      = homflyTot T c d ⟨m, β⟩ := rfl

/-- **Markov-equivalent braids have equal HOMFLY values**, across strand numbers. -/
theorem homfly_eq_of_markovEquiv [BraidedTower T] (zU zU' c d : Rˣ) (hz : (zU : R) = T.z)
    (hz' : (zU' : R) = T.zinv) (hcd : c * d * zU = 1) (hdc : d * zU' = c)
    {p p' : Tot BraidGroupN} (h : MarkovEquiv artinTower p p') :
    homflyTot T c d p = homflyTot T c d p' :=
  (homflyTot_isMarkovInvariant T zU zU' c d hz hz' hcd hdc).descends h

theorem homflyTot_apply [BraidedTower T] (c d : Rˣ) (m : ℕ) (β : BraidGroupN m) :
    homflyTot T c d ⟨m, β⟩
      = ((c ^ braidWritheZ β * d ^ m : Rˣ) : R) * T.tr ((towerRep T m β : Aˣ) : A) := rfl

/-! ## The skein relation -/

/-- **The HOMFLY skein relation.** If the crossing `g a` satisfies `g a² = h · g a + 1`, then
`c⁻¹ · P(β σ_a γ) − c · P(β σ_a⁻¹ γ) = h · P(β γ)`. -/
theorem homfly_skein [BraidedTower T] (c d : Rˣ) {m : ℕ} (β γ : BraidGroupN m) (a : Fin m)
    (h : R) (hq : T.g a * T.g a = h • T.g a + 1) :
    ((c⁻¹ : Rˣ) : R) * homflyTot T c d ⟨m, β * braidGen (coxA m) a * γ⟩
      - (c : R) * homflyTot T c d ⟨m, β * (braidGen (coxA m) a)⁻¹ * γ⟩
      = h * homflyTot T c d ⟨m, β * γ⟩ := by
  have hginv := T.gen_inv_eq_of_quadratic a h hq
  have hwp : braidWritheZ (β * braidGen (coxA m) a * γ) = braidWritheZ (β * γ) + 1 := by
    rw [braidWritheZ_mul, braidWritheZ_mul, braidWritheZ_mul, braidWritheZ_gen]; ring
  have hwm : braidWritheZ (β * (braidGen (coxA m) a)⁻¹ * γ) = braidWritheZ (β * γ) - 1 := by
    rw [braidWritheZ_mul, braidWritheZ_mul, braidWritheZ_mul, braidWritheZ_inv,
      braidWritheZ_gen]; ring
  rw [homflyTot_apply, homflyTot_apply, homflyTot_apply, hwp, hwm, zpow_add_one, zpow_sub_one]
  simp only [map_mul, map_inv, Units.val_mul, towerRep_braidGen, val_genUnit, val_genUnit_inv]
  set X : A := ((towerRep T m β : Aˣ) : A)
  set Y : A := ((towerRep T m γ : Aˣ) : A)
  have htr : T.tr (X * T.ginv a * Y) = T.tr (X * T.g a * Y) - h * T.tr (X * Y) := by
    rw [hginv, mul_sub, sub_mul, map_sub, mul_smul_comm, mul_one, smul_mul_assoc, map_smul,
      smul_eq_mul]
  rw [htr]
  have hc : ((c⁻¹ : Rˣ) : R) * (c : R) = 1 := by simp
  linear_combination
    ((c ^ braidWritheZ (β * γ) : Rˣ) : R) * ((d ^ m : Rˣ) : R) * h * T.tr (X * Y) * hc

/-! ## Values on small links -/

/-- **The unknot.** The trivial braid on one strand has HOMFLY value `1`. -/
theorem homfly_one [BraidedTower T] (c d : Rˣ) :
    homflyTot T c d ⟨0, 1⟩ = 1 := by
  simp [homflyTot_apply, braidWritheZ, T.tr_one]

/-- **The two-component unlink.** The trivial braid on two strands has HOMFLY value `d`. -/
theorem homfly_unlink_two [BraidedTower T] (c d : Rˣ) :
    homflyTot T c d ⟨1, 1⟩ = d := by
  simp [homflyTot_apply, braidWritheZ, T.tr_one]

/-- **The Hopf link** `σ₀²` on two strands has HOMFLY value `c² · d · (h · z + 1)` when the crossing
satisfies `g₀² = h · g₀ + 1`. -/
theorem homfly_hopf [BraidedTower T] (c d : Rˣ) (h : R) (hq : T.g 0 * T.g 0 = h • T.g 0 + 1) :
    homflyTot T c d ⟨1, braidGen (coxA 1) 0 * braidGen (coxA 1) 0⟩
      = (c : R) ^ 2 * d * (h * T.z + 1) := by
  have hw : braidWritheZ (braidGen (coxA 1) (0 : Fin 1) * braidGen (coxA 1) 0) = 2 := by
    rw [braidWritheZ_mul, braidWritheZ_gen]; rfl
  have hz : T.tr (T.g 0) = T.z := by
    have := T.markov 0 1 (T.H 0).one_mem
    rwa [one_mul, T.tr_one, mul_one] at this
  rw [homflyTot_apply, hw, map_mul, towerRep_braidGen]
  simp only [Units.val_mul, val_genUnit, Fin.val_zero]
  rw [hq, map_add, map_smul, hz, T.tr_one, smul_eq_mul]
  rw [pow_one, show (c ^ (2 : ℤ) : Rˣ) = c ^ (2 : ℕ) from zpow_ofNat c 2,
    Units.val_pow_eq_pow_val]

/-! ## The Ocneanu instance -/

section Ocneanu

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitFamilyTrace

variable {K : Type*} [CommRing K] {q qi z : K}
  (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)

/-- The colimit generators satisfy `g² = (q - qi) g + 1`. -/
theorem ocneanu_quad (n : ℕ) :
    (ocneanuMarkovTraceAt U hqi).g n * (ocneanuMarkovTraceAt U hqi).g n
      = (q - qi) • (ocneanuMarkovTraceAt U hqi).g n + 1 := by
  have h := gLim_quadratic K q qi n
  rw [hqi, one_smul] at h
  exact h

/-- **The HOMFLY polynomial of a braid class, from the colimit trace of a Markov trace family.**
At `U = SeminormalRep.ocneanuMarkovTraceEveryZ q … z` this is the Ocneanu trace. The negative
Markov parameter is `z - (q - qi)`, forced by the quadratic relation. -/
noncomputable def ocneanuHomflyClass (zU zU' c d : Kˣ) (hz : (zU : K) = z) (hz' : (zU' : K) = z - (q - qi))
    (hcd : c * d * zU = 1) (hdc : d * zU' = c) : BraidClass → K :=
  homflyClass (ocneanuMarkovTraceAt U hqi) zU zU' c d hz hz' hcd hdc

/-- **The Ocneanu skein relation**: `c⁻¹ P₊ − c P₋ = (q − qi) P₀`. -/
theorem ocneanu_homfly_skein (c d : Kˣ) {m : ℕ} (β γ : BraidGroupN m) (a : Fin m) :
    ((c⁻¹ : Kˣ) : K) * homflyTot (ocneanuMarkovTraceAt U hqi) c d ⟨m, β * braidGen (coxA m) a * γ⟩
      - (c : K) * homflyTot (ocneanuMarkovTraceAt U hqi) c d
          ⟨m, β * (braidGen (coxA m) a)⁻¹ * γ⟩
      = (q - qi) * homflyTot (ocneanuMarkovTraceAt U hqi) c d ⟨m, β * γ⟩ :=
  homfly_skein _ c d β γ a (q - qi) (ocneanu_quad U hqi a)

/-- **The Hopf link at the Ocneanu trace**: `c² · d · ((q − qi) z + 1)`. -/
theorem ocneanu_homfly_hopf (c d : Kˣ) :
    homflyTot (ocneanuMarkovTraceAt U hqi) c d ⟨1, braidGen (coxA 1) 0 * braidGen (coxA 1) 0⟩
      = (c : K) ^ 2 * d * ((q - qi) * z + 1) :=
  homfly_hopf _ c d (q - qi) (ocneanu_quad U hqi 0)

end Ocneanu

/-! ## Non-vacuity: the invariant separates three braid classes

Over `ℚ` at `q = 2`, take `c = 3`. The two normalising equations then fix
`z = -3/16`, `z' = -27/16` and `d = -16/9`, and the Ocneanu trace exists at that `z`
(`ocneanuMarkovTraceEveryZ`). The unknot, the two-component unlink and the Hopf link get the
values `1`, `-16/9` and `-23/2`. They are pairwise distinct, so the three braids lie in three
different Markov classes. -/

section NonVacuity

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimitFamilyTrace

theorem two_notRootOfUnity' : GenericParameter.NotRootOfUnity (2 : ℚ) :=
  fun m hm => (one_lt_pow₀ (by norm_num : (1 : ℚ) < 2) (by omega)).ne'

theorem four_zpow_ne_one (k : ℤ) (hk : k ≠ 0) : ((2 : ℚ) ^ 2) ^ k ≠ 1 :=
  fun h => hk ((zpow_eq_one_iff_right₀ (by norm_num) (by norm_num)).mp h)

/-- The Ocneanu trace family over `ℚ` at `q = 2`, `z = -3/16`. -/
noncomputable def famQ : HeckeCoset.MarkovTraceFamily ℚ 2 2⁻¹ (-3 / 16) :=
  SeminormalRep.ocneanuMarkovTraceEveryZ (2 : ℚ) (by norm_num) two_notRootOfUnity'
    four_zpow_ne_one (-3 / 16)

theorem hqiQ : (2 : ℚ) * 2⁻¹ = 1 := by norm_num

/-- The trace used for the witness. -/
noncomputable abbrev trQ := ocneanuMarkovTraceAt famQ hqiQ

/-- `c = 3`. -/
def cQ : ℚˣ := Units.mk0 3 (by norm_num)
/-- `d = -16/9`. -/
def dQ : ℚˣ := Units.mk0 (-16 / 9) (by norm_num)
/-- `z = -3/16`. -/
def zQ : ℚˣ := Units.mk0 (-3 / 16) (by norm_num)
/-- `z' = z - (q - q⁻¹) = -27/16`. -/
def zQ' : ℚˣ := Units.mk0 (-27 / 16) (by norm_num)

theorem hzQ : (zQ : ℚ) = (trQ).z := rfl

theorem hzQ' : (zQ' : ℚ) = (trQ).zinv := by
  show (-27 / 16 : ℚ) = -3 / 16 - (2 - 2⁻¹)
  norm_num

theorem hcdQ : cQ * dQ * zQ = 1 := by
  ext; simp only [cQ, dQ, zQ, Units.val_mul, Units.val_mk0, Units.val_one]; norm_num

theorem hdcQ : dQ * zQ' = cQ := by
  ext; simp only [cQ, dQ, zQ', Units.val_mul, Units.val_mk0]; norm_num

/-- **The normalisation is solvable here**, so the Ocneanu HOMFLY polynomial is a Markov
invariant over `ℚ`. -/
theorem homflyQ_isMarkovInvariant : IsMarkovInvariant artinTower (homflyTot trQ cQ dQ) :=
  homflyTot_isMarkovInvariant trQ zQ zQ' cQ dQ hzQ hzQ' hcdQ hdcQ

theorem homflyQ_unknot : homflyTot trQ cQ dQ ⟨0, 1⟩ = 1 := homfly_one _ _ _

theorem homflyQ_unlink : homflyTot trQ cQ dQ ⟨1, 1⟩ = -16 / 9 := by
  rw [homfly_unlink_two]; rfl

theorem homflyQ_hopf :
    homflyTot trQ cQ dQ ⟨1, braidGen (coxA 1) 0 * braidGen (coxA 1) 0⟩ = -23 / 2 := by
  rw [ocneanu_homfly_hopf famQ hqiQ cQ dQ]
  simp only [cQ, dQ, Units.val_mk0]
  norm_num

/-- **The unknot, the two-component unlink and the Hopf link are in three different Markov
classes**, distinguished by the Ocneanu HOMFLY polynomial. -/
theorem unknot_unlink_hopf_distinct :
    ¬ MarkovEquiv artinTower ⟨0, 1⟩ ⟨1, 1⟩ ∧
    ¬ MarkovEquiv artinTower ⟨0, 1⟩ ⟨1, braidGen (coxA 1) 0 * braidGen (coxA 1) 0⟩ ∧
    ¬ MarkovEquiv artinTower ⟨1, 1⟩ ⟨1, braidGen (coxA 1) 0 * braidGen (coxA 1) 0⟩ := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩ <;>
  · have e := homflyQ_isMarkovInvariant.descends h
    simp only [homflyQ_unknot, homflyQ_unlink, homflyQ_hopf] at e
    norm_num at e

end NonVacuity

end QOU.Knot.HomflyMarkovClass
