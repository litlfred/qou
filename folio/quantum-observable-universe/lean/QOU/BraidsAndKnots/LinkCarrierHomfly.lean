import QOU.BraidsAndKnots.LinkCarrier
import HeckeTemperleyLieb.HomflyMFW
import HeckeTemperleyLieb.OcneanuTracePolynomialCyclic

/-!
# HOMFLY is an invariant of braid closures

Bean `qou-r2uk` (existence half of `prop:skein-generation`, lickorish1997 Thm 15.2, on the
braid-closure model `QOU.LinkCarrier.BraidClosure`).

For `q · qi = 1` the generators of `H_{m+1}(q)` are units, so the braid group maps to the Hecke
units, `ρ m : Braid m →* (Hecke K q qi m)ˣ`.  Set

  `P(β) = v^{writhe β} · Hom_m(ptr(ρ β))`,

the HOMFLY polynomial of `HomflyMFW` read on braids instead of words.  It is invariant under the
three Markov moves:

* conjugation, because the trace polynomial is cyclic (`ptr_cyclic`);
* positive and negative stabilisation, by the degree shift of the Markov parameter
  (`Hom_X_mul`, `Hom_succ`) and `z · zinv = 1`.

So it descends to `BraidClosure` (`homflyClosure`), and it satisfies the HOMFLY skein relation
(`HomflyMFW.homfly_skein`).  This is the existence of the HOMFLYPT invariant on closed braids
over any commutative ring in which `q − qi` is a unit.  Identifying `BraidClosure` with links up to
isotopy is Alexander's and Markov's theorems (`AlexanderTheorem`, `MarkovTheorem`), which stay
cited (beans `qou-1js9`, `qou-37dd`).
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.OcneanuTraceAnyRing QOU.SchurWeyl.HomflyMFW LaurentPolynomial

variable {K : Type*} [CommRing K] (q qi zinv : K) (hqi : q * qi = 1)

/-- The Hecke representation of the braid group. -/
noncomputable def heckeRep (m : ℕ) : Braid m →* (Hecke K q qi m)ˣ :=
  lift (fun i => σUnit K q qi m hqi i)
    (fun i j h => by
      ext
      obtain ⟨j, hjlt⟩ := j
      simp only at h
      subst h
      exact Hecke.σ_braid K q qi m i hjlt)
    (fun i j h => by
      ext
      exact (Hecke.σ_commute K q qi m j i h).symm)

@[simp] theorem heckeRep_σ (m : ℕ) (i : Fin m) :
    (heckeRep q qi hqi m (σ i) : Hecke K q qi m) = Hecke.σ K q qi m i := by
  simp [heckeRep, σUnit]

theorem heckeRep_stab (m : ℕ) (b : Braid m) :
    (heckeRep q qi hqi (m + 1) (stab m b) : Hecke K q qi (m + 1))
      = heckeIncl K q qi m (heckeRep q qi hqi m b) := by
  have : (heckeRep q qi hqi (m + 1)).comp (stab m)
      = (Units.map (heckeIncl K q qi m).toMonoidHom).comp (heckeRep q qi hqi m) :=
    hom_ext fun i => by
      ext
      simp [heckeRep_σ, heckeIncl_σ]
  exact congrArg Units.val (DFunLike.congr_fun this b)

/-- **HOMFLY of a braid.** -/
noncomputable def homflyBraid (a : AnyBraid) : K[T;T⁻¹] :=
  T (Multiplicative.toAdd (writhe a.1 a.2)) *
    Hom zinv a.1 (ptr q qi a.1 (heckeRep q qi hqi a.1 a.2))

theorem homflyBraid_step (hz : (q - qi) * zinv = 1) {a b : AnyBraid} (h : MarkovStep a b) :
    homflyBraid q qi zinv hqi a = homflyBraid q qi zinv hqi b := by
  cases h with
  | conj m g b =>
      simp only [homflyBraid, writhe_conj]
      congr 2
      rw [_root_.map_mul, _root_.map_mul, _root_.map_inv, Units.val_mul, Units.val_mul,
        ptr_cyclic, ← mul_assoc, Units.inv_mul, one_mul]
  | stabPos m b =>
      simp only [homflyBraid]
      have hw : (heckeRep q qi hqi (m + 1) (stab m b * σlast m) : Hecke K q qi (m + 1))
          = heckeIncl K q qi m (heckeRep q qi hqi m b) * top q qi m := by
        rw [_root_.map_mul, Units.val_mul, heckeRep_stab, σlast, heckeRep_σ]
      rw [hw, ptr_incl_mul_top, Hom_X_mul, _root_.map_mul, writhe_stab_apply, σlast, writhe_σ,
        toAdd_mul, toAdd_ofAdd, T_add, mul_assoc, ← mul_assoc (T 1), ← T_add]
      norm_num
  | stabNeg m b =>
      simp only [homflyBraid]
      have hw : (heckeRep q qi hqi (m + 1) (stab m b * (σlast m)⁻¹) : Hecke K q qi (m + 1))
          = heckeIncl K q qi m (heckeRep q qi hqi m b) * top q qi m
            - (q - qi) • heckeIncl K q qi m (heckeRep q qi hqi m b) := by
        rw [_root_.map_mul, _root_.map_inv, Units.val_mul, heckeRep_stab, σlast]
        simp [heckeRep, σUnit, σInv, top, mul_sub]
      have hdeg := natDegree_ptr_le q qi m (heckeRep q qi hqi m b : Hecke K q qi m)
      rw [hw, map_sub, map_smul, ptr_incl_mul_top, ptr_incl, sub_eq_add_neg, Hom_add, ← neg_smul,
        Hom_smul, Hom_X_mul, Hom_succ zinv m _ hdeg, _root_.map_mul, _root_.map_inv,
        writhe_stab_apply, σlast, writhe_σ, toAdd_mul, toAdd_inv, toAdd_ofAdd]
      have hCD : LaurentPolynomial.C (-(q - qi)) * D zinv = T 1 - T (-1) := by
        rw [D, ← mul_assoc, ← map_mul, neg_mul, hz, map_neg, map_one]; ring
      rw [← mul_assoc (LaurentPolynomial.C _), hCD, ← add_mul,
        show T (-1) + (T 1 - T (-1)) = (T 1 : K[T;T⁻¹]) by ring, ← mul_assoc, ← T_add]
      norm_num

/-- **HOMFLY on braid closures.** -/
noncomputable def homflyClosure (hz : (q - qi) * zinv = 1) : BraidClosure → K[T;T⁻¹] :=
  Quot.lift (homflyBraid q qi zinv hqi) fun _ _ h => homflyBraid_step q qi zinv hqi hz h

theorem homflyClosure_close (hz : (q - qi) * zinv = 1) (a : AnyBraid) :
    homflyClosure q qi zinv hqi hz (close a) = homflyBraid q qi zinv hqi a := rfl

/-- Markov-equivalent braids have the same HOMFLY polynomial. -/
theorem homflyBraid_eq_of_markovEquiv (hz : (q - qi) * zinv = 1) {a b : AnyBraid}
    (h : MarkovEquiv a b) : homflyBraid q qi zinv hqi a = homflyBraid q qi zinv hqi b := by
  rw [← homflyClosure_close q qi zinv hqi hz, ← homflyClosure_close q qi zinv hqi hz,
    (close_eq_iff a b).mpr h]

end QOU.LinkCarrier
