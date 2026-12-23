import QOU.BraidsAndKnots.LinkCarrierHomfly
import BraidKnotOctonion.HomflyConnectedSum

set_option autoImplicit false

/-!
# HOMFLY of a braid split along one shared strand

For a braid `a` on `m + 1` strands and a braid `b` on `k + 1` strands, `split a b` is the braid on
`m + k + 1` strands that runs through `a` on the strands `0, …, m` and then through `b` on the
strands `m, …, m + k`. The HOMFLY-PT polynomial `homflyBraid` multiplies:

  `P(split a b) = P(a) · P(b)`   (`homflyBraid_split`),

over every commutative ring `K` with `q · qi = 1`. Nothing else is inverted: the value of the
Markov parameter is the variable of `K[X]`.

The trace law comes from `HomflyConnectedSum.tr_towerRep_csum`, applied to the Ocneanu trace over
`K[X]` at the parameter `X`; there the trace of a braid is its trace polynomial `ptr`
(`tr_towerRep_toCox`). The factor `Hom` that turns the trace polynomial into the HOMFLY-PT
polynomial is multiplicative on polynomials whose degree is at most the level (`Hom_mul`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeColimit
open QOU.SchurWeyl.OcneanuTraceAnyRing QOU.SchurWeyl.HomflyMFW LaurentPolynomial
open QOU.SchurWeyl.HeckeColimitFamilyTrace
open QOU.MathlibExt.IwahoriHecke QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.BraidTower
open QOU.IwahoriHecke.TensorEmbed QOU.Torsion.MassTraceMarkovClass
open QOU.Knot.HomflyMarkovClass QOU.Knot.HomflyConnectedSum

/-! ## The split braid -/

/-- `a` on the strands `0, …, m` of `m + k + 1`. -/
def left (m k : ℕ) : Braid m →* Braid (m + k) :=
  lift (fun i => σ (i.castAdd k)) (fun _ _ h => σ_braid _ _ (by simpa using h))
    (fun _ _ h => σ_comm _ _ (by simpa using h))

/-- `b` on the strands `m, …, m + k` of `m + k + 1`. -/
def right (m k : ℕ) : Braid k →* Braid (m + k) :=
  lift (fun i => σ (i.natAdd m)) (fun _ _ h => σ_braid _ _ (by simp; omega))
    (fun _ _ h => σ_comm _ _ (by simp; omega))

@[simp] theorem left_σ (m k : ℕ) (i : Fin m) : left m k (σ i) = σ (i.castAdd k) := lift_σ _ _ _ _

@[simp] theorem right_σ (m k : ℕ) (i : Fin k) : right m k (σ i) = σ (i.natAdd m) := lift_σ _ _ _ _

/-- **The braid split along one shared strand.** -/
def split {m k : ℕ} (a : Braid m) (b : Braid k) : Braid (m + k) := left m k a * right m k b

theorem writhe_split {m k : ℕ} (a : Braid m) (b : Braid k) :
    writhe (m + k) (split a b) = writhe m a * writhe k b := by
  have h1 : (writhe (m + k)).comp (left m k) = writhe m := hom_ext fun i => by simp
  have h2 : (writhe (m + k)).comp (right m k) = writhe k := hom_ext fun i => by simp
  rw [split, _root_.map_mul, ← h1, ← h2]; rfl

/-! ## The two presentations of the braid group -/

/-- The braid group of the link carrier in the Coxeter presentation of the trace towers. -/
def toCox (m : ℕ) : Braid m →* BraidGroupN m :=
  lift (fun i => braidGen (coxA m) i)
    (fun i j h => by
      have e := braidGen_braid (coxA m) i j
      have hij : i ≠ j := fun e => by subst e; omega
      rw [show coxA m i j = 3 by simp [coxA, hij, h], show coxA m j i = 3 by
        simp [coxA, hij.symm, h], altProd_three, altProd_three] at e
      simpa [mul_assoc] using e)
    (fun i j h => by
      have e := braidGen_braid (coxA m) i j
      have hij : i ≠ j := fun e => by subst e; omega
      have h1 : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := by omega
      have h2 : ¬ (j.val + 1 = i.val ∨ i.val + 1 = j.val) := by omega
      rwa [show coxA m i j = 2 by simp [coxA, hij, h1], show coxA m j i = 2 by
        simp [coxA, hij.symm, h2], altProd_two, altProd_two] at e)

@[simp] theorem toCox_σ (m : ℕ) (i : Fin m) : toCox m (σ i) = braidGen (coxA m) i := lift_σ _ _ _ _

theorem toCox_split {m k : ℕ} (a : Braid m) (b : Braid k) :
    toCox (m + k) (split a b) = csum (toCox m a) (toCox k b) := by
  have h1 : (toCox (m + k)).comp (left m k) = (braidLeft m k).comp (toCox m) :=
    hom_ext fun i => by simp
  have h2 : (toCox (m + k)).comp (right m k) = (braidRight m k).comp (toCox k) :=
    hom_ext fun i => by simp
  rw [split, _root_.map_mul, csum]
  exact congrArg₂ _ (DFunLike.congr_fun h1 a) (DFunLike.congr_fun h2 b)

/-! ## The trace polynomial of a split braid -/

variable {K : Type*} [CommRing K] (q qi zinv : K) (hqi : q * qi = 1)

section trace

attribute [local instance] algKX

include hqi in
lemma C_mul_C : (Polynomial.C q : Polynomial K) * Polynomial.C qi = 1 := by rw [← map_mul, hqi, map_one]

/-- The Ocneanu trace over `K[X]` at the Markov parameter `X`. -/
noncomputable abbrev trX := ocneanuMarkovTraceAt
  (ocneanuTraceFamily (Polynomial.C q) (Polynomial.C qi) (Polynomial.X : Polynomial K)) (C_mul_C q qi hqi)

/-- **The trace of a braid at the parameter `X` is its trace polynomial.** -/
theorem tr_towerRep_toCox (m : ℕ) (b : Braid m) :
    (trX q qi hqi).tr ((towerRep (trX q qi hqi) m (toCox m b) : _ˣ) : _) =
      ptr q qi m (heckeRep q qi hqi m b) := by
  have h : (towerRep (trX q qi hqi) m).comp (toCox m) =
      (Units.map ((ofLimₐ (Polynomial K) (Polynomial.C q) (Polynomial.C qi) m).toMonoidHom.comp
        (bc q qi m).toMonoidHom)).comp (heckeRep q qi hqi m) :=
    hom_ext fun i => by
      refine Units.ext ?_
      simp only [MonoidHom.comp_apply, toCox_σ, towerRep_braidGen, Units.coe_map,
        MonoidHom.coe_comp, Function.comp_apply, heckeRep_σ]
      show gLim _ _ _ _ = ofLimₐ _ _ _ m (bc q qi m (Hecke.σ K q qi m i))
      rw [bc_σ, gLim_eq _ _ _ i.val m i.isLt]
  have e := congrArg Units.val (DFunLike.congr_fun h b)
  change ((towerRep (trX q qi hqi) m (toCox m b) : _ˣ) : _) =
    ofLimₐ _ _ _ m (bc q qi m (heckeRep q qi hqi m b)) at e
  rw [e, ocneanuMarkovTraceAt_tr_ofLim]
  exact tr_bc q qi m _

/-- **The trace polynomial multiplies on a split braid.** -/
theorem ptr_split {m k : ℕ} (a : Braid m) (b : Braid k) :
    ptr q qi (m + k) (heckeRep q qi hqi (m + k) (split a b)) =
      ptr q qi m (heckeRep q qi hqi m a) * ptr q qi k (heckeRep q qi hqi k b) := by
  rw [← tr_towerRep_toCox, ← tr_towerRep_toCox, ← tr_towerRep_toCox, toCox_split]
  exact tr_towerRep_csum _ _ _

end trace

/-! ## The HOMFLY-PT polynomial of a split braid -/

theorem Hom_sum {ι : Type*} (s : Finset ι) (n : ℕ) (f : ι → Polynomial K) :
    Hom zinv n (∑ i ∈ s, f i) = ∑ i ∈ s, Hom zinv n (f i) :=
  map_sum (AddMonoidHom.mk' (Hom zinv n) (Hom_add zinv n)) f s

theorem Hom_monomial {n i : ℕ} (hi : i ≤ n) (c : K) :
    Hom zinv n (Polynomial.monomial i c) = C c * D zinv ^ (n - i) * T (-(i : ℤ)) := by
  rw [Hom, Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [Polynomial.coeff_monomial, hj.symm]
  · intro h
    exact absurd (Finset.mem_range.2 (by omega)) h

/-- **`Hom` multiplies** on polynomials whose degree is at most the level. -/
theorem Hom_mul {m k : ℕ} {p r : Polynomial K} (hp : p.natDegree ≤ m) (hr : r.natDegree ≤ k) :
    Hom zinv (m + k) (p * r) = Hom zinv m p * Hom zinv k r := by
  have ep := p.as_sum_range' (m + 1) (by omega)
  have er := r.as_sum_range' (k + 1) (by omega)
  conv_lhs => rw [ep, er]
  conv_rhs => rw [ep, er]
  rw [Finset.sum_mul_sum, Hom_sum, Hom_sum, Hom_sum, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [Hom_sum]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hi' : i ≤ m := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
  have hj' : j ≤ k := Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)
  rw [Polynomial.monomial_mul_monomial, Hom_monomial zinv (by omega), Hom_monomial zinv hi',
    Hom_monomial zinv hj', show m + k - (i + j) = (m - i) + (k - j) by omega, pow_add, map_mul,
    show (-((i + j : ℕ) : ℤ)) = -(i : ℤ) + -(j : ℤ) by push_cast; ring, T_add]
  ring

/-- **The HOMFLY-PT polynomial multiplies on a braid split along one shared strand.** -/
theorem homflyBraid_split {m k : ℕ} (a : Braid m) (b : Braid k) :
    homflyBraid q qi zinv hqi ⟨m + k, split a b⟩ =
      homflyBraid q qi zinv hqi ⟨m, a⟩ * homflyBraid q qi zinv hqi ⟨k, b⟩ := by
  simp only [homflyBraid]
  rw [ptr_split, Hom_mul zinv (natDegree_ptr_le q qi m _) (natDegree_ptr_le q qi k _),
    writhe_split, toAdd_mul, T_add]
  ring

/-- The trivial braid on one strand has polynomial `1`. -/
theorem homflyBraid_one : homflyBraid q qi zinv hqi ⟨0, 1⟩ = 1 := by
  have h : ptr q qi 0 (heckeRep q qi hqi 0 1) = 1 := by
    rw [← tr_towerRep_toCox, _root_.map_one (toCox 0), _root_.map_one (towerRep _ 0), Units.val_one]
    exact (trX q qi hqi).tr_one
  rw [_root_.map_one, Units.val_one] at h
  simp [homflyBraid, h, Hom]

/-- **The skein relation**: `v⁻¹ P(a σᵢ b) − v P(a σᵢ⁻¹ b) = (q − qi) P(a b)`, `v = T 1`. -/
theorem homflyBraid_skein {m : ℕ} (a b : Braid m) (i : Fin m) :
    T (-1) * homflyBraid q qi zinv hqi ⟨m, a * σ i * b⟩
        - T 1 * homflyBraid q qi zinv hqi ⟨m, a * (σ i)⁻¹ * b⟩
      = C (q - qi) * homflyBraid q qi zinv hqi ⟨m, a * b⟩ := by
  set A : Hecke K q qi m := (heckeRep q qi hqi m a : Hecke K q qi m)
  set B : Hecke K q qi m := (heckeRep q qi hqi m b : Hecke K q qi m)
  have h1 : ((heckeRep q qi hqi m (a * σ i * b) : _ˣ) : Hecke K q qi m) =
      A * Hecke.σ K q qi m i * B := by
    rw [_root_.map_mul, _root_.map_mul, Units.val_mul, Units.val_mul, heckeRep_σ]
  have h2 : ((heckeRep q qi hqi m (a * (σ i)⁻¹ * b) : _ˣ) : Hecke K q qi m) =
      A * Hecke.σ K q qi m i * B - (q - qi) • (A * B) := by
    rw [_root_.map_mul, _root_.map_mul, _root_.map_inv, Units.val_mul, Units.val_mul]
    have : (((heckeRep q qi hqi m (σ i))⁻¹ : _ˣ) : Hecke K q qi m) =
        Hecke.σ K q qi m i - (q - qi) • 1 := by
      simp [heckeRep, σUnit, σInv]
    rw [this, mul_sub, sub_mul, mul_smul_comm, mul_one, smul_mul_assoc]
  have h0 : ((heckeRep q qi hqi m (a * b) : _ˣ) : Hecke K q qi m) = A * B := by
    rw [_root_.map_mul, Units.val_mul]
  simp only [homflyBraid]
  rw [h1, h2, h0, map_sub, map_smul, sub_eq_add_neg (ptr q qi m _), Hom_add, ← neg_smul, Hom_smul,
    map_neg]
  simp only [_root_.map_mul, _root_.map_inv, writhe_σ, toAdd_mul, toAdd_inv, toAdd_ofAdd, T_add]
  have e : (T (-1) : K[T;T⁻¹]) * T 1 = 1 := by rw [← T_add]; simp
  linear_combination (C (q - qi) * T (Multiplicative.toAdd (writhe m a)) *
    T (Multiplicative.toAdd (writhe m b)) * Hom zinv m (ptr q qi m (A * B))) * e

end QOU.LinkCarrier
