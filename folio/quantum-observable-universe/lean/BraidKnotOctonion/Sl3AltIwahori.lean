import BraidKnotOctonion.MurphyFirstRowIdeal
import HeckeTemperleyLieb.HeckeCarrierEquiv
import HeckeTemperleyLieb.Sl3AltFirstColumn
import BraidKnotOctonion.HeckeFirstRowInvariant

/-!
# From the skein presentation at `(q, qi)` to the Iwahori presentation at `Q = qi²`

Issue #13014, step 4 (2b). The `𝔰𝔩₃` tower is written in the skein presentation
`σ² = (q − qi)σ + q·qi`, where `Alt₄` is the `q`-antisymmetriser. The Murphy basis lives in the
Iwahori presentation `T² = (Q − 1)T + Q`, where `x₄` is the symmetriser. The map between them
sends `σ_i ↦ −q · T_i` with `Q = qi²`. It is the composite of two isomorphisms, each built over
any commutative ring with `q · qi = 1`:

* `signFlip`: `H(q, qi) ≃ H(qi, q)`, `σ_i ↦ −σ_i`. Swapping the two eigenvalues `q` and `−qi`
  of a generator is the sign twist; the braid and far-commutation relations are homogeneous of
  odd and even degree, so the sign passes through them.
* `QOU.SchurWeyl.carrierEquiv` at `c = q`, `d = qi`, `Q = qi²`: `σ_i ↦ q · T_i`.

Under the composite, `−qi · σ_i ↦ T_i`, so the antisymmetriser factor `1 − qi σ_i` goes to the
symmetriser factor `1 + T_i`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.Sl3AltIwahori

open QOU.SchurWeyl
open QOU.Hecke (IwahoriHecke)

variable (R : Type*) [CommRing R] (q qi : R) (n : ℕ)

/-- **The sign twist** `σ_i ↦ −σ_i`, from `H(q, qi)` to `H(qi, q)`. -/
noncomputable def signFlipHom : Hecke R q qi n →ₐ[R] Hecke R qi q n :=
  Hecke.lift R q qi n (fun i => -Hecke.σ R qi q n i)
    (by
      intro i
      rw [neg_mul_neg, Hecke.σ_quadratic]
      simp only [smul_neg]
      rw [show qi - q = -(q - qi) by ring, neg_smul, mul_comm qi q])
    (by
      intro i hi
      simp only [mul_neg, neg_mul]
      rw [Hecke.σ_braid])
    (by
      intro i j hij
      simp only [neg_mul_neg]
      exact Hecke.σ_commute R qi q n i j hij)

@[simp] theorem signFlipHom_σ (i : Fin n) :
    signFlipHom R q qi n (Hecke.σ R q qi n i) = -Hecke.σ R qi q n i := by
  simp [signFlipHom, Hecke.lift_σ]

/-- The sign twist is an isomorphism: it is its own inverse up to swapping the parameters. -/
noncomputable def signFlip : Hecke R q qi n ≃ₐ[R] Hecke R qi q n :=
  AlgEquiv.ofAlgHom (signFlipHom R q qi n) (signFlipHom R qi q n)
    (Hecke.hom_ext R qi q n fun i => by simp)
    (Hecke.hom_ext R q qi n fun i => by simp)

variable {q qi}

/-- **Skein at `(q, qi)` is Iwahori at `qi²`**, `σ_i ↦ −q · T_i`, over any commutative ring with
`q · qi = 1`. -/
noncomputable def toIwahoriSq (hqi : q * qi = 1) : Hecke R q qi n ≃ₐ[R] IwahoriHecke R (qi ^ 2) n :=
  (signFlip R q qi n).trans
    (carrierEquiv R qi q (qi ^ 2) q qi n
      (by linear_combination qi * hqi)
      (by linear_combination (q * qi) * hqi)
      (by linear_combination hqi))

theorem toIwahoriSq_σ (hqi : q * qi = 1) (i : Fin n) :
    toIwahoriSq R n hqi (Hecke.σ R q qi n i) = -(q • QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i) := by
  simp [toIwahoriSq, signFlip, carrierEquiv, toIwahori, Hecke.lift_σ]

/-- `qi²` is invertible, with inverse `q²`. -/
def invertibleSq (hqi : q * qi = 1) : Invertible (qi ^ 2) :=
  ⟨q ^ 2, by linear_combination (q * qi + 1) * hqi, by linear_combination (q * qi + 1) * hqi⟩

/-! ### `Alt₄` goes to the product of the three symmetriser coset sums -/

section AltImage

open QOU.MassTheory.BridgeASl3Tower HeckeTemperleyLieb.Sl3AltFirstColumn

variable (q qi)

/-- The normalised skein generator `t_i = −qi · σ_i`, which goes to `T_i`. -/
noncomputable def t (i : Fin n) : Hecke R q qi n := (-qi) • Hecke.σ R q qi n i

/-- **`Alt₄` as a product of coset sums** in the normalised generators:
`Alt₄ = (1 + t₀ + t₁t₀ + t₂t₁t₀)(1 + t₁ + t₂t₁)(1 + t₂)`. -/
theorem alt4_eq_prod :
    alt4 q qi = (1 + t R q qi 3 0 + t R q qi 3 1 * t R q qi 3 0
        + t R q qi 3 2 * (t R q qi 3 1 * t R q qi 3 0))
      * ((1 + t R q qi 3 1 + t R q qi 3 2 * t R q qi 3 1) * (1 + t R q qi 3 2)) := by
  simp only [alt4, A123, F, t, smul_mul_assoc, mul_smul_comm, smul_smul, mul_add, add_mul,
    sub_mul, mul_sub, one_mul, mul_one, mul_assoc]
  module

variable {q qi}

theorem toIwahoriSq_t (hqi : q * qi = 1) (i : Fin n) :
    toIwahoriSq R n hqi (t R q qi n i) = QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i := by
  rw [t, map_smul, toIwahoriSq_σ, smul_neg, neg_smul, neg_neg, smul_smul,
    show qi * q = 1 by linear_combination hqi, one_smul]

theorem iota_t (m : ℕ) (i : Fin 3) :
    iota R q qi m (t R q qi 3 i) = t R q qi (m + 3) ⟨i, by omega⟩ := by
  rw [t, map_smul, iota_σ, t]

/-- The generator `T_k` of `H^Iw_{m+4}(qi²)` for `k < 3`. -/
noncomputable abbrev T3 (qi : R) (m : ℕ) (k : ℕ) (hk : k < m + 3 := by omega) :
    QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3) :=
  QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) ⟨k, hk⟩

/-- **The image of `Alt₄`** in the Iwahori presentation. -/
theorem toIwahoriSq_altAt (hqi : q * qi = 1) (m : ℕ) :
    toIwahoriSq R (m + 3) hqi (altAt R q qi m)
      = (1 + T3 R qi m 0 + T3 R qi m 1 * T3 R qi m 0 + T3 R qi m 2 * (T3 R qi m 1 * T3 R qi m 0))
        * ((1 + T3 R qi m 1 + T3 R qi m 2 * T3 R qi m 1) * (1 + T3 R qi m 2)) := by
  rw [← iota_alt4, alt4_eq_prod]
  simp only [map_mul, map_add, map_one, iota_t, toIwahoriSq_t]
  rfl

end AltImage

/-! ### Supports and the coefficient of `T_1` -/

section Support

open Equiv QOU.Hecke.TwBasis
open QOU.BraidKnot.HeckeMurphy (sw mul_sw_sw)
open QOU.BraidKnot.HeckeFirstRowInvariant (Rs_apply)

variable {R} {qi : R} {m : ℕ}

/-- `z` has no `T_u` coefficient outside `G`. -/
def SuppIn (G : Set (Perm (Fin (m + 3 + 1)))) (z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)) :
    Prop :=
  ∀ u, u ∉ G → orbitMap R (qi ^ 2) (m + 3) z u = 0

theorem orbit_σ_mul (i : Fin (m + 3)) (z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3))
    (u : Perm (Fin (m + 3 + 1))) :
    orbitMap R (qi ^ 2) (m + 3) (QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) i * z) u =
      if u i.castSucc < u i.succ then qi ^ 2 * orbitMap R (qi ^ 2) (m + 3) z (u * sw i)
      else orbitMap R (qi ^ 2) (m + 3) z (u * sw i)
        + (qi ^ 2 - 1) * orbitMap R (qi ^ 2) (m + 3) z u := by
  rw [orbitMap_mul, toEnd_σ, Rs_apply]

theorem SuppIn.add {G : Set (Perm (Fin (m + 3 + 1)))}
    {y z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)} (hy : SuppIn G y) (hz : SuppIn G z) :
    SuppIn G (y + z) := fun u hu => by
  rw [map_add, Finsupp.add_apply, hy u hu, hz u hu, add_zero]

theorem SuppIn.σ_mul {G : Set (Perm (Fin (m + 3 + 1)))} (i : Fin (m + 3))
    (hG : ∀ u, u ∉ G → u * sw i ∉ G)
    {z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)} (hz : SuppIn G z) :
    SuppIn G (QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) i * z) := fun u hu => by
  rw [orbit_σ_mul, hz _ (hG u hu), hz u hu]
  simp

theorem SuppIn.one {G : Set (Perm (Fin (m + 3 + 1)))} (h1 : (1 : Perm (Fin (m + 3 + 1))) ∈ G) :
    SuppIn G (1 : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)) := fun u hu => by
  have hne : (1 : Perm (Fin (m + 3 + 1))) ≠ u := fun h => hu (h ▸ h1)
  rw [orbitMap_apply, map_one, Module.End.one_apply, Finsupp.single_apply, if_neg hne]

/-- The permutations fixing every label below `j`. -/
def Fix (m j : ℕ) : Set (Perm (Fin (m + 3 + 1))) := {u | ∀ a : Fin (m + 3 + 1), (a : ℕ) < j → u a = a}

theorem not_mem_Fix_mul_sw {j : ℕ} (i : Fin (m + 3)) (hij : j ≤ (i : ℕ))
    (u : Perm (Fin (m + 3 + 1))) (hu : u ∉ Fix m j) : u * sw i ∉ Fix m j := by
  intro h
  apply hu
  intro a ha
  have := h a ha
  rwa [Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne (by simp [Fin.ext_iff]; omega)
    (by simp [Fin.ext_iff]; omega)] at this

theorem not_mem_young_mul_sw (i : Fin (m + 3)) (hi : (i : ℕ) < 3)
    (u : Perm (Fin (m + 3 + 1)))
    (hu : u ∉ QOU.BraidKnot.CompositionYoung.youngOfComp
      (QOU.BraidKnot.MurphyFirstRowIdeal.cFirst m)) :
    u * sw i ∉ QOU.BraidKnot.CompositionYoung.youngOfComp
      (QOU.BraidKnot.MurphyFirstRowIdeal.cFirst m) := by
  intro h
  apply hu
  have hs : sw i ∈ QOU.BraidKnot.CompositionYoung.youngOfComp
      (QOU.BraidKnot.MurphyFirstRowIdeal.cFirst m) :=
    QOU.BraidKnot.CompositionMurphy.mem_youngOfComp_sw.2 (by
      have hpos := QOU.BraidKnot.MurphyFirstRowIdeal.cFirst_length_pos m
      have e1 := QOU.BraidKnot.MurphyFirstRowIdeal.index_eq_zero_of_lt _ hpos i.castSucc
        (by rw [QOU.BraidKnot.MurphyFirstRowIdeal.cFirst_blocksFun_zero]; simp; omega)
      have e2 := QOU.BraidKnot.MurphyFirstRowIdeal.index_eq_zero_of_lt _ hpos i.succ
        (by rw [QOU.BraidKnot.MurphyFirstRowIdeal.cFirst_blocksFun_zero]; simp; omega)
      exact Fin.ext (e1.trans e2.symm))
  have := mul_mem h hs
  rwa [mul_sw_sw] at this

end Support

/-! ### `Alt₄ ↦ x₄` -/

/-- Decide a comparison or an inequality between values of an explicit product of adjacent
transpositions of `Fin (m + 4)`, uniformly in `m`. -/
local macro "permcalc" : tactic => `(tactic| (simp only [QOU.BraidKnot.HeckeMurphy.sw,
  Equiv.Perm.mul_apply, Equiv.Perm.one_apply, Equiv.swap_apply_def, Fin.castSucc_mk, Fin.succ_mk,
  Fin.mk.injEq, Fin.mk_lt_mk, ne_eq, OfNat.ofNat_ne_one, one_ne_zero, Nat.reduceEqDiff,
  reduceIte, Nat.succ_ne_self, Nat.lt_irrefl] <;> first | decide | omega | simp))

section AltX

open Equiv QOU.Hecke.TwBasis
open QOU.BraidKnot.HeckeMurphy (sw mul_sw_sw)
open QOU.BraidKnot.CompositionYoung (youngOfComp)
open QOU.BraidKnot.MurphyFirstRowIdeal (cFirst)
open QOU.MassTheory.BridgeASl3Tower

variable {R} {q qi : R} {m : ℕ}

theorem one_mem_Fix (j : ℕ) : (1 : Perm (Fin (m + 3 + 1))) ∈ Fix m j := fun _ _ => rfl

theorem orbit_zero_of_fix {j : ℕ} {z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)}
    (hz : SuppIn (Fix m j) z) (u : Perm (Fin (m + 3 + 1))) (a : Fin (m + 3 + 1))
    (ha : (a : ℕ) < j) (hu : u a ≠ a) : orbitMap R (qi ^ 2) (m + 3) z u = 0 :=
  hz u fun h => hu (h a ha)

/-- **The image of `Alt₄` is exactly `x₄`**, over any commutative ring with `q · qi = 1`. -/
theorem toIwahoriSq_altAt_eq (hqi : q * qi = 1) (m : ℕ) :
    toIwahoriSq R (m + 3) hqi (altAt R q qi m)
      = QOU.BraidKnot.CompositionMurphy.xComp R (qi ^ 2) (cFirst m) := by
  letI : Invertible (qi ^ 2) := invertibleSq R hqi
  set T : ∀ k : ℕ, k < 3 → QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3) :=
    fun k hk => QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) ⟨k, by omega⟩ with hT
  set Z := (1 : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)) + T 2 (by omega) * 1 with hZdef
  set Y := Z + T 1 (by omega) * Z + T 2 (by omega) * (T 1 (by omega) * Z) with hYdef
  set P := toIwahoriSq R (m + 3) hqi (altAt R q qi m) with hPdef
  have hP : P = Y + T 0 (by omega) * Y + T 1 (by omega) * (T 0 (by omega) * Y)
      + T 2 (by omega) * (T 1 (by omega) * (T 0 (by omega) * Y)) := by
    rw [hPdef, toIwahoriSq_altAt]
    simp only [hYdef, hZdef, hT, T3, add_mul, one_mul, mul_one, mul_assoc]
  -- supports
  have sZ2 : SuppIn (Fix m 2) Z :=
    (SuppIn.one (one_mem_Fix 2)).add
      ((SuppIn.one (one_mem_Fix 2)).σ_mul _ (not_mem_Fix_mul_sw _ (by simp)))
  have sY1 : SuppIn (Fix m 1) Y := by
    have sZ1 : SuppIn (Fix m 1) Z := fun u hu => sZ2 u fun h => hu fun a ha => h a (by omega)
    exact (sZ1.add (sZ1.σ_mul _ (not_mem_Fix_mul_sw _ (by simp)))).add
      ((sZ1.σ_mul _ (not_mem_Fix_mul_sw _ (by simp))).σ_mul _ (not_mem_Fix_mul_sw _ (by simp)))
  have hSc : ∀ k (hk : k < 3), ∀ u, u ∉ (youngOfComp (cFirst m) : Set _) →
      u * sw (⟨k, by omega⟩ : Fin (m + 3)) ∉ (youngOfComp (cFirst m) : Set _) :=
    fun k hk u hu => not_mem_young_mul_sw _ (by simp; omega) u hu
  have s1 : SuppIn (youngOfComp (cFirst m) : Set _) (1 : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)) :=
    SuppIn.one (one_mem _)
  have sZ : SuppIn (youngOfComp (cFirst m) : Set _) Z := s1.add (s1.σ_mul _ (hSc 2 (by omega)))
  have sY : SuppIn (youngOfComp (cFirst m) : Set _) Y :=
    (sZ.add (sZ.σ_mul _ (hSc 1 (by omega)))).add
      ((sZ.σ_mul _ (hSc 1 (by omega))).σ_mul _ (hSc 2 (by omega)))
  have sP : SuppIn (youngOfComp (cFirst m) : Set _) P := by
    rw [hP]
    exact ((sY.add (sY.σ_mul _ (hSc 0 (by omega)))).add
      ((sY.σ_mul _ (hSc 0 (by omega))).σ_mul _ (hSc 1 (by omega)))).add
      (((sY.σ_mul _ (hSc 0 (by omega))).σ_mul _ (hSc 1 (by omega))).σ_mul _ (hSc 2 (by omega)))
  -- the coefficient of `T_1`
  have cZ : orbitMap R (qi ^ 2) (m + 3) Z 1 = 1 := by
    rw [hZdef, map_add, Finsupp.add_apply, orbit_σ_mul]
    simp [Fin.lt_def]
  have cY : orbitMap R (qi ^ 2) (m + 3) Y 1 = 1 := by
    have t1 : orbitMap R (qi ^ 2) (m + 3) (T 1 (by omega) * Z) 1 = 0 := by
      simp only [hT]
      rw [orbit_σ_mul, if_pos (by permcalc),
        orbit_zero_of_fix sZ2 _ ⟨1, by omega⟩ (by simp) (by permcalc), mul_zero]
    have t2 : orbitMap R (qi ^ 2) (m + 3) (T 2 (by omega) * (T 1 (by omega) * Z)) 1 = 0 := by
      simp only [hT]
      rw [orbit_σ_mul, if_pos (by permcalc), orbit_σ_mul, if_pos (by permcalc),
        orbit_zero_of_fix sZ2 _ ⟨1, by omega⟩ (by simp) (by permcalc), mul_zero, mul_zero]
    rw [hYdef, map_add, map_add, Finsupp.add_apply, Finsupp.add_apply, cZ, t1, t2]
    simp
  have cP : orbitMap R (qi ^ 2) (m + 3) P 1 = 1 := by
    have t1 : orbitMap R (qi ^ 2) (m + 3) (T 0 (by omega) * Y) 1 = 0 := by
      simp only [hT]
      rw [orbit_σ_mul, if_pos (by permcalc),
        orbit_zero_of_fix sY1 _ ⟨0, by omega⟩ (by simp) (by permcalc), mul_zero]
    have t2 : orbitMap R (qi ^ 2) (m + 3) (T 1 (by omega) * (T 0 (by omega) * Y)) 1 = 0 := by
      simp only [hT]
      rw [orbit_σ_mul, if_pos (by permcalc), orbit_σ_mul, if_pos (by permcalc),
        orbit_zero_of_fix sY1 _ ⟨0, by omega⟩ (by simp) (by permcalc), mul_zero, mul_zero]
    have t3 : orbitMap R (qi ^ 2) (m + 3)
        (T 2 (by omega) * (T 1 (by omega) * (T 0 (by omega) * Y))) 1 = 0 := by
      simp only [hT]
      rw [orbit_σ_mul, if_pos (by permcalc), orbit_σ_mul, if_pos (by permcalc),
        orbit_σ_mul, if_pos (by permcalc),
        orbit_zero_of_fix sY1 _ ⟨0, by omega⟩ (by simp) (by permcalc), mul_zero, mul_zero,
        mul_zero]
    rw [hP, map_add, map_add, map_add, Finsupp.add_apply, Finsupp.add_apply, Finsupp.add_apply,
      cY, t1, t2, t3]
    simp
  -- right invariance of `P`, from `Alt₄ · (σᵢ + qi) = 0`
  have hR : ∀ i : Fin (m + 3), (i : ℕ) < 3 →
      P * QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) i = qi ^ 2 • P := by
    intro i hi
    have h0 := alt4_absorb (q := q) (qi := qi) hqi ⟨i, hi⟩
    have h1 := congrArg
      (fun x => toIwahoriSq R (m + 3) hqi (HeckeTemperleyLieb.Sl3AltFirstColumn.iota R q qi m x)) h0
    simp only [map_mul, map_add, map_smul, map_one, map_zero,
      HeckeTemperleyLieb.Sl3AltFirstColumn.iota_alt4,
      HeckeTemperleyLieb.Sl3AltFirstColumn.iota_σ, toIwahoriSq_σ] at h1
    rw [← hPdef] at h1
    have hi' : (⟨((⟨i, hi⟩ : Fin 3) : ℕ), by omega⟩ : Fin (m + 3)) = i := Fin.ext rfl
    rw [hi', mul_add, mul_neg, mul_smul_comm, mul_smul_comm, mul_one, neg_add_eq_zero] at h1
    calc P * QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) i
        = (qi * q) • (P * QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) i) := by
          rw [mul_comm qi q, hqi, one_smul]
      _ = qi ^ 2 • P := by rw [mul_smul, h1, smul_smul, ← sq]
  -- `hstar P` is left invariant, supported on `S₄`, with `T_1`-coefficient `1`
  have horb : ∀ (z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)) (u : Perm (Fin (m + 3 + 1))),
      orbitMap R (qi ^ 2) (m + 3) (QOU.BraidKnot.HeckeStarRing.hstar R (qi ^ 2) (m + 3) z) u
        = orbitMap R (qi ^ 2) (m + 3) z u⁻¹ := by
    intro z u
    have hlin := (basisTwOfField R (qi ^ 2) (m + 3)).ext
      (f₁ := (Finsupp.lapply u) ∘ₗ (orbitMap R (qi ^ 2) (m + 3)) ∘ₗ
        QOU.BraidKnot.MurphySpanning.starLin R (qi ^ 2))
      (f₂ := (Finsupp.lapply u⁻¹) ∘ₗ (orbitMap R (qi ^ 2) (m + 3))) (fun w => by
        simp only [LinearMap.coe_comp, Function.comp_apply, coe_basisTwOfField,
          QOU.BraidKnot.MurphySpanning.starLin, LinearMap.coe_mk, AddHom.coe_mk,
          QOU.BraidKnot.HeckeStarRing.hstar_Tw, orbitMap_Tw, Finsupp.lapply_apply,
          Finsupp.single_apply]
        congr 1
        exact propext inv_eq_iff_eq_inv)
    exact LinearMap.congr_fun hlin z
  have hL : ∀ i : Fin (m + 3), (i : ℕ) < 3 →
      QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) i
        * QOU.BraidKnot.HeckeStarRing.hstar R (qi ^ 2) (m + 3) P
        = qi ^ 2 • QOU.BraidKnot.HeckeStarRing.hstar R (qi ^ 2) (m + 3) P := by
    intro i hi
    rw [← QOU.BraidKnot.HeckeStarRing.hstar_σ (K := R) (q := qi ^ 2) i,
      ← QOU.BraidKnot.HeckeStarRing.hstar_mul, hR i hi, QOU.BraidKnot.HeckeStarRing.hstar_smul]
  have hS : ∀ u, u ∉ youngOfComp (cFirst m) → orbitMap R (qi ^ 2) (m + 3)
      (QOU.BraidKnot.HeckeStarRing.hstar R (qi ^ 2) (m + 3) P) u = 0 := by
    intro u hu
    rw [horb]
    exact sP _ (fun h => hu (by simpa using inv_mem h))
  have key := QOU.BraidKnot.HeckeFirstRowInvariant.eq_smul_xFirst_of_eigen (qi ^ 2)
    (QOU.BraidKnot.HeckeStarRing.hstar R (qi ^ 2) (m + 3) P) hL hS
  rw [horb, inv_one, cP, one_smul] at key
  calc P = QOU.BraidKnot.HeckeStarRing.hstar R (qi ^ 2) (m + 3)
        (QOU.BraidKnot.HeckeStarRing.hstar R (qi ^ 2) (m + 3) P) :=
          (QOU.BraidKnot.HeckeStarRing.hstar_hstar P).symm
    _ = _ := by rw [key, QOU.BraidKnot.MurphySpanning.hstar_xComp]
end AltX

/-! ### The kernel of `H → H/⟨Alt₄⟩` is the preimage of `H · x₄ · H` -/

section Kernel

open QOU.MassTheory.BridgeASl3Tower
open QOU.BraidKnot.MurphyFirstRowIdeal (idealFirst cFirst)

variable {R} {q qi : R}

theorem idealFirst_mul_mem {m : ℕ}
    (a b : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)) {z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)}
    (hz : z ∈ idealFirst R (qi ^ 2) m) : a * z * b ∈ idealFirst R (qi ^ 2) m := by
  induction hz using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨X, Y, rfl⟩ := hy
      exact Submodule.subset_span ⟨a * X, Y * b, by simp only [mul_assoc]⟩
  | zero => simp
  | add y w _ _ hy hw => simpa [mul_add, add_mul] using Submodule.add_mem _ hy hw
  | smul c y _ hy => simpa [mul_smul_comm, smul_mul_assoc] using Submodule.smul_mem _ c hy

/-- **`ker (H_{m+4} → H_{m+4}/⟨Alt₄⟩)` is the preimage of `H · x₄ · H`** under the isomorphism
`σ ↦ −q · T`, over any commutative ring with `q · qi = 1`. -/
theorem toA2_eq_zero_iff (hqi : q * qi = 1) (m : ℕ) (x : Hecke R q qi (m + 3)) :
    toA2 R q qi m x = 0 ↔
      toIwahoriSq R (m + 3) hqi x ∈ idealFirst R (qi ^ 2) m := by
  set Φ := toIwahoriSq R (m + 3) hqi
  have hx4 : Φ (altAt R q qi m) ∈ idealFirst R (qi ^ 2) m := by
    rw [toIwahoriSq_altAt_eq]
    exact Submodule.subset_span ⟨1, 1, by simp⟩
  constructor
  · intro hx
    let I : TwoSidedIdeal (Hecke R q qi (m + 3)) :=
      TwoSidedIdeal.mk' {y | Φ y ∈ idealFirst R (qi ^ 2) m}
        (by simp)
        (fun {a b} ha hb => by simpa using (idealFirst R (qi ^ 2) m).add_mem ha hb)
        (fun {a} ha => by simpa using (idealFirst R (qi ^ 2) m).neg_mem ha)
        (fun {a b} hb => by simpa using idealFirst_mul_mem (Φ a) 1 hb)
        (fun {a b} ha => by simpa using idealFirst_mul_mem 1 (Φ b) ha)
    have hmem : ∀ y, y ∈ I ↔ Φ y ∈ idealFirst R (qi ^ 2) m := fun y =>
      TwoSidedIdeal.mem_mk' _ _ _ _ _ _ y
    let f := I.ringCon.mk'
    have hw : ∀ ⦃a b⦄, A2Rel R q qi m a b → f a = f b := by
      rintro a b ⟨⟩
      exact (RingCon.eq _).2 ((TwoSidedIdeal.rel_iff I _ _).2 (by simpa [hmem] using hx4))
    have hg := RingQuot.lift_mkRingHom_apply f hw x
    have hx' : RingQuot.mkRingHom (A2Rel R q qi m) x = 0 := by
      rw [← RingQuot.mkAlgHom_coe R]
      exact hx
    rw [hx', map_zero] at hg
    have hf : f x = f 0 := by rw [← hg, map_zero]
    have : I.ringCon x 0 := (RingCon.eq _).1 hf
    rw [← hmem]
    exact (TwoSidedIdeal.mem_iff I x).2 this
  · intro hx
    have key : ∀ z, z ∈ idealFirst R (qi ^ 2) m → toA2 R q qi m (Φ.symm z) = 0 := by
      intro z hz
      induction hz using Submodule.span_induction with
      | mem y hy =>
          obtain ⟨X, Y, rfl⟩ := hy
          have : Φ.symm (QOU.BraidKnot.CompositionMurphy.xComp R (qi ^ 2) (cFirst m))
              = altAt R q qi m := by
            rw [AlgEquiv.symm_apply_eq, toIwahoriSq_altAt_eq]
          simp only [map_mul, this, toA2_alt, mul_zero, zero_mul]
      | zero => simp
      | add y w _ _ hy hw => rw [map_add, map_add, hy, hw, add_zero]
      | smul c y _ hy => rw [map_smul, map_smul, hy, smul_zero]
    simpa using key _ hx

end Kernel

end QOU.BraidKnot.Sl3AltIwahori
