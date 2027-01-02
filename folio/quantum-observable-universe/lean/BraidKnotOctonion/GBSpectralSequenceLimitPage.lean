import QOU.BraidsAndKnots.GBSpectralSequenceConvergence
import MathlibExt.HochschildSeparableVanishing
import BraidKnotOctonion.HeckeWedderburnGeneral
import HeckeTemperleyLieb.HeckeMultiplicationRule
import HeckeTemperleyLieb.HeckeRegularRep

/-!
# `QOU.BraidKnot.FirstPage` — the limit page of a separable Hecke algebra

`GBSpectralSequenceConvergence` identifies the late pages of the length spectral sequence with the
graded pieces of Hochschild cohomology, computed by the coordinate complex `coordDiff`. This file
computes that limit when the algebra is separable.

* `exists_coordDiff_eq` — for a free algebra with a finite basis and a separability family, every
  cocycle of positive degree in the coordinate complex is a coboundary. The contracting homotopy is
  `s g (x₁, …, x_k) = Σ_i a_i g(b_i, x₁, …, x_k)`, and `d s + s d = id`
  (`valDiff_valHomotopy`).
* `PermLength.tableOf_stdBasis` — the presented Hecke algebra `H_{n+1}(R, q)`, in its standard
  basis `{T_w}`, has the structure constants `permHeckeC` of the filtered complex.
* `PermLength.hecke_limit_page` — for a separable `H_{n+1}(R, q)` the page `E_{r+1}^{p}` is zero in
  every positive cochain degree once `r` is large, and in degree `0` it is
  `(Z ∩ F^p) / (Z ∩ F^{p+1})`, with `Z` the centre.
* `PermLength.hecke_generic_limit_page` — the separability hypothesis holds when `H_{n+1}(R, q)`
  splits: `q` and every `1 − q^m`, `m ≠ 0`, are units, and the content power sums of different
  partitions differ by a unit. Over a field of characteristic zero the last condition is
  `QOU.SchurWeyl.contentPowSum_separates`.

The vanishing is a statement about the limit. The differentials on earlier pages need not vanish.

## Base ring (§7c)

Generic `[CommRing R]`; no field, no fraction.

LaTeX labels: `prop:spectral-sequence-collapse`, `cor:hecke-length-limit-page-vanishing`
-/

namespace QOU.BraidKnot

namespace FirstPage

open scoped BigOperators
open LengthFiltration
open MathlibExt.HochschildSeparableVanishing

section Homotopy

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {W : Type*} [Fintype W]
  (e : Module.Basis W R A)

/-- The structure constants of `A` in the basis `e`. -/
noncomputable def tableOf : W → W → W → R := fun u w v => e.repr (e u * e w) v

theorem sum_tableOf (u w : W) : ∑ v, tableOf e u w v • e v = e u * e w :=
  e.sum_repr (e u * e w)

/-- The `A`-valued cochain with coordinates `f`. -/
noncomputable def toVal {k : ℕ} (f : (Fin k → W) → W → R) (x : Fin k → W) : A :=
  ∑ v, f x v • e v

theorem toVal_injective {k : ℕ} {f g : (Fin k → W) → W → R} (h : toVal e f = toVal e g) :
    f = g := by
  funext x v
  have h1 := congrArg (fun a => e.repr a v) (congrFun h x)
  simp only [toVal, e.repr_sum_self] at h1
  exact h1

/-- The Hochschild coboundary on `A`-valued cochains of basis tuples. -/
noncomputable def valDiff {k : ℕ} (g : (Fin k → W) → A) (x : Fin (k + 1) → W) : A :=
  e (x 0) * g (Fin.tail x)
    + ∑ i : Fin k, (-1 : R) ^ (i.val + 1) •
        ∑ u, tableOf e (x i.castSucc) (x i.succ) u • g (faceWith (fun _ _ => u) i x)
    + (-1 : R) ^ (k + 1) • (g (Fin.init x) * e (x (Fin.last k)))

theorem toVal_coordDiff {k : ℕ} (f : (Fin k → W) → W → R) :
    toVal e (coordDiff (tableOf e) f) = valDiff e (toVal e f) := by
  funext x
  have h1 : e (x 0) * toVal e f (Fin.tail x)
      = ∑ v, (∑ z, tableOf e (x 0) z v * f (Fin.tail x) z) • e v := by
    simp only [toVal, Finset.mul_sum, mul_smul_comm, ← sum_tableOf, Finset.smul_sum,
      Finset.sum_smul, smul_smul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [mul_comm]
  have h3 : toVal e f (Fin.init x) * e (x (Fin.last k))
      = ∑ v, (∑ z, f (Fin.init x) z * tableOf e z (x (Fin.last k)) v) • e v := by
    simp only [toVal, Finset.sum_mul, smul_mul_assoc, ← sum_tableOf, Finset.smul_sum,
      Finset.sum_smul, smul_smul]
    rw [Finset.sum_comm]
  unfold valDiff
  rw [h1, h3]
  simp only [toVal, coordDiff, add_smul, Finset.sum_add_distrib, Finset.sum_smul,
    Finset.smul_sum, smul_smul, Finset.mul_sum]
  congr 2
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm

/-- `y ↦ g(y, x₁, …, x_k)`, extended linearly from the basis. -/
noncomputable def slot {k : ℕ} (g : (Fin (k + 1) → W) → A) (x : Fin k → W) : A →ₗ[R] A :=
  e.constr R fun w => g (Fin.cons w x)

omit [Fintype W] in
theorem slot_basis {k : ℕ} (g : (Fin (k + 1) → W) → A) (x : Fin k → W) (w : W) :
    slot e g x (e w) = g (Fin.cons w x) := e.constr_basis R _ w

theorem slot_mul {k : ℕ} (g : (Fin (k + 1) → W) → A) (x : Fin k → W) (w z : W) :
    slot e g x (e w * e z) = ∑ u, tableOf e w z u • g (Fin.cons u x) := by
  rw [← sum_tableOf, map_sum]
  simp only [map_smul, slot_basis]

omit [Fintype W] in
theorem faceWith_cons_zero {k : ℕ} (u w : W) (x : Fin (k + 1) → W) :
    faceWith (fun _ _ => u) (0 : Fin (k + 1)) (Fin.cons w x : Fin (k + 2) → W)
      = Fin.cons u (Fin.tail x) := by
  funext m
  rw [faceWith_apply]
  refine Fin.cases ?_ (fun m => ?_) m <;> simp [Fin.tail]

omit [Fintype W] in
theorem faceWith_cons_succ {k : ℕ} (u w : W) (i : Fin k) (x : Fin (k + 1) → W) :
    faceWith (fun _ _ => u) i.succ (Fin.cons w x : Fin (k + 2) → W)
      = Fin.cons w (faceWith (fun _ _ => u) i x) := by
  funext m
  rw [faceWith_apply]
  refine Fin.cases ?_ (fun m => ?_) m
  · simp
  · simp only [Fin.cons_succ, faceWith_apply, Fin.val_succ, Nat.add_lt_add_iff_right,
      Nat.add_right_cancel_iff, ← Fin.succ_castSucc]

/-- The coboundary with its first slot extended linearly. -/
theorem slot_valDiff {k : ℕ} (g : (Fin (k + 1) → W) → A) (x : Fin (k + 1) → W) (y : A) :
    slot e (valDiff e g) x y = y * g x - slot e g (Fin.tail x) (y * e (x 0))
      + ∑ i : Fin k, (-1 : R) ^ (i.val + 2) •
          ∑ u, tableOf e (x i.castSucc) (x i.succ) u
            • slot e g (faceWith (fun _ _ => u) i x) y
      + (-1 : R) ^ (k + 2) • (slot e g (Fin.init x) y * e (x (Fin.last k))) := by
  set F : A →ₗ[R] A := (LinearMap.mulRight R (g x))
      - (slot e g (Fin.tail x)).comp (LinearMap.mulRight R (e (x 0)))
      + ∑ i : Fin k, (-1 : R) ^ (i.val + 2) •
          ∑ u, tableOf e (x i.castSucc) (x i.succ) u
            • slot e g (faceWith (fun _ _ => u) i x)
      + (-1 : R) ^ (k + 2) • (LinearMap.mulRight R (e (x (Fin.last k)))).comp
          (slot e g (Fin.init x)) with hF
  have key : slot e (valDiff e g) x = F := by
    refine e.ext fun w => ?_
    rw [slot_basis, hF]
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.comp_apply,
      LinearMap.mulRight_apply, FunLike.coe_sum, Finset.sum_apply, LinearMap.sum_apply, LinearMap.smul_apply,
      slot_basis, slot_mul]
    unfold valDiff
    rw [Fin.sum_univ_succ]
    simp only [faceWith_cons_zero, faceWith_cons_succ, Fin.cons_zero, Fin.tail_cons,
      Fin.castSucc_zero, Fin.succ_zero_eq_one, ← Fin.succ_castSucc, Fin.cons_succ,
      Fin.val_zero, Fin.val_succ, zero_add, pow_one, neg_smul, one_smul]
    have hinit : Fin.init (Fin.cons w x : Fin (k + 2) → W)
        = (Fin.cons w (Fin.init x) : Fin (k + 1) → W) := by
      funext m
      refine Fin.cases rfl (fun m => ?_) m
      show (Fin.cons w x : Fin (k + 2) → W) m.succ.castSucc = _
      rw [← Fin.succ_castSucc, Fin.cons_succ, Fin.cons_succ]
      rfl
    have hl : (Fin.cons w x : Fin (k + 2) → W) (Fin.last (k + 1)) = x (Fin.last k) := by
      rw [← Fin.succ_last, Fin.cons_succ]
    have h1 : (Fin.cons w x : Fin (k + 2) → W) 1 = x 0 := by
      rw [← Fin.succ_zero_eq_one, Fin.cons_succ]
    rw [hinit, hl, h1]
    abel
  rw [key, hF]
  simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.comp_apply,
    LinearMap.mulRight_apply, FunLike.coe_sum, Finset.sum_apply, LinearMap.sum_apply, LinearMap.smul_apply]

variable {ι : Type*} [Fintype ι] (a b : ι → A)

/-- The contracting homotopy `s g (x₁, …, x_k) = Σ_i a_i g(b_i, x₁, …, x_k)`. -/
noncomputable def valHomotopy {k : ℕ} (g : (Fin (k + 1) → W) → A) (x : Fin k → W) : A :=
  ∑ i, a i * slot e g x (b i)

variable {a b}

theorem valDiff_valHomotopy (h : IsSeparabilityFamily (R := R) a b) {k : ℕ}
    (g : (Fin (k + 1) → W) → A) (x : Fin (k + 1) → W) :
    valDiff e (valHomotopy e a b g) x + valHomotopy e a b (valDiff e g) x = g x := by
  have h1 : ∑ i, a i * (b i * g x) = g x := by
    simp only [← mul_assoc, ← Finset.sum_mul, h.sum_mul, one_mul]
  have h2 : ∑ i, a i * slot e g (Fin.tail x) (b i * e (x 0))
      = e (x 0) * ∑ i, a i * slot e g (Fin.tail x) (b i) := by
    rw [Finset.mul_sum]
    exact (h.sum_mul_map (slot e g (Fin.tail x)) (e (x 0))).symm
  have h3 : ∑ i, a i * ∑ j : Fin k, (-1 : R) ^ (j.val + 2) •
        ∑ u, tableOf e (x j.castSucc) (x j.succ) u
          • slot e g (faceWith (fun _ _ => u) j x) (b i)
      = -∑ j : Fin k, (-1 : R) ^ (j.val + 1) • ∑ u, tableOf e (x j.castSucc) (x j.succ) u
          • ∑ i, a i * slot e g (faceWith (fun _ _ => u) j x) (b i) := by
    simp only [Finset.mul_sum, Finset.smul_sum, mul_smul_comm, ← Finset.sum_neg_distrib]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun i _ => ?_
    rw [pow_succ _ (j.val + 1), mul_neg_one, neg_smul]
  have h4 : ∑ i, a i * ((-1 : R) ^ (k + 2) • (slot e g (Fin.init x) (b i) * e (x (Fin.last k))))
      = -((-1 : R) ^ (k + 1) •
          ((∑ i, a i * slot e g (Fin.init x) (b i)) * e (x (Fin.last k)))) := by
    rw [Finset.sum_mul, Finset.smul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [pow_succ _ (k + 1), mul_neg_one, neg_smul, mul_neg, mul_smul_comm, mul_assoc]
  have hs : valHomotopy e a b (valDiff e g) x
      = g x - e (x 0) * valHomotopy e a b g (Fin.tail x)
        + -∑ j : Fin k, (-1 : R) ^ (j.val + 1) • ∑ u, tableOf e (x j.castSucc) (x j.succ) u
          • valHomotopy e a b g (faceWith (fun _ _ => u) j x)
        + -((-1 : R) ^ (k + 1) •
          (valHomotopy e a b g (Fin.init x) * e (x (Fin.last k)))) := by
    unfold valHomotopy
    simp only [slot_valDiff, mul_add, mul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib]
    rw [h1, h2, h3, h4]
  rw [hs, valDiff]
  abel

/-- **Cocycles of positive degree are coboundaries**, in the coordinates of the filtered complex. -/
theorem exists_coordDiff_eq (h : IsSeparabilityFamily (R := R) a b) {k : ℕ}
    (f : (Fin (k + 1) → W) → W → R) (hf : coordDiff (tableOf e) f = 0) :
    ∃ w : (Fin k → W) → W → R, coordDiff (tableOf e) w = f := by
  have hv : valDiff e (toVal e f) = 0 := by
    rw [← toVal_coordDiff, hf]; funext x; simp [toVal]
  refine ⟨fun x v => e.repr (valHomotopy e a b (toVal e f) x) v, toVal_injective e ?_⟩
  have hw : toVal e (fun x v => e.repr (valHomotopy e a b (toVal e f) x) v)
      = valHomotopy e a b (toVal e f) := by
    funext x; exact e.sum_repr _
  rw [toVal_coordDiff, hw]
  funext x
  have := valDiff_valHomotopy e h (toVal e f) x
  rw [hv] at this
  rw [← this]
  simp [valHomotopy, slot]

/-- **Degree `0`**: a `0`-cochain is a cocycle iff its value is central. -/
theorem coordDiff_eq_zero_iff_center (f : (Fin 0 → W) → W → R) :
    coordDiff (tableOf e) f = 0 ↔ toVal e f Fin.elim0 ∈ Subalgebra.center R A := by
  have hx : ∀ x : Fin 0 → W, x = Fin.elim0 := fun x => Subsingleton.elim _ _
  have h1 : coordDiff (tableOf e) f = 0 ↔ valDiff e (toVal e f) = 0 := by
    rw [← toVal_coordDiff]
    refine ⟨fun h => ?_, fun h => toVal_injective e ?_⟩
    · rw [h]; funext x; simp [toVal]
    · rw [h]; funext x; simp [toVal]
  have h2 : ∀ x : Fin 1 → W, valDiff e (toVal e f) x
      = e (x 0) * toVal e f Fin.elim0 - toVal e f Fin.elim0 * e (x 0) := by
    intro x
    unfold valDiff
    rw [hx (Fin.tail x), hx (Fin.init x)]
    simp [sub_eq_add_neg]
  rw [h1, Subalgebra.mem_center_iff]
  constructor
  · intro h y
    have hb : ∀ w, e w * toVal e f Fin.elim0 = toVal e f Fin.elim0 * e w := fun w => by
      have := congrFun h fun _ => w
      rw [h2] at this
      exact sub_eq_zero.1 this
    have : LinearMap.mulRight R (toVal e f Fin.elim0) = LinearMap.mulLeft R (toVal e f Fin.elim0) :=
      e.ext hb
    exact LinearMap.congr_fun this y
  · intro h
    funext x
    rw [h2, h, sub_self]
    rfl

end Homotopy

/-! ## The Hecke algebra: the presentation has the structure constants `permHeckeC` -/

namespace PermLength

open Equiv QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset

variable {R : Type*} [CommRing R]

theorem gen_mul_stdBasis_up (q qi : R) (n : ℕ) (i : Fin n) (w : Perm (Fin (n + 1)))
    (hl : invCount (adj i * w) = invCount w + 1) :
    stdBasisAny q qi n (adj i) * stdBasisAny q qi n w = stdBasisAny q qi n (adj i * w) := by
  have hlt : w⁻¹ i.castSucc < w⁻¹ i.succ := by
    rcases lt_trichotomy (w⁻¹ i.castSucc) (w⁻¹ i.succ) with h | h | h
    · exact h
    · exact absurd (w⁻¹.injective h) (Fin.castSucc_lt_succ (i := i)).ne
    · have := invCount_adj_mul_of_gt i w h
      omega
  have hi : stdBasisAny q qi n (adj i) = Hecke.σ R q qi n i := by
    have := σ_mul_stdElt_of_lt (K := R) (q := q) (qi := qi) n 1 i
      (by simp)
    rw [stdElt_one, mul_one, mul_one] at this
    rw [stdBasisAny_apply, this]; rfl
  rw [hi, stdBasisAny_apply, stdBasisAny_apply, σ_mul_stdElt_of_lt n w i hlt]; rfl

theorem gen_mul_stdBasis_down (q qi : R) (hqi : q * qi = 1) (n : ℕ) (i : Fin n)
    (w : Perm (Fin (n + 1))) (hl : invCount (adj i * w) + 1 = invCount w) :
    stdBasisAny q qi n (adj i) * stdBasisAny q qi n w
      = (q - qi) • stdBasisAny q qi n w + stdBasisAny q qi n (adj i * w) := by
  have hlt : w⁻¹ i.succ < w⁻¹ i.castSucc := by
    rcases lt_trichotomy (w⁻¹ i.castSucc) (w⁻¹ i.succ) with h | h | h
    · have := invCount_adj_mul_of_lt i w h
      omega
    · exact absurd (w⁻¹.injective h) (Fin.castSucc_lt_succ (i := i)).ne
    · exact h
  have hi : stdBasisAny q qi n (adj i) = Hecke.σ R q qi n i := by
    have := σ_mul_stdElt_of_lt (K := R) (q := q) (qi := qi) n 1 i
      (by simp)
    rw [stdElt_one, mul_one, mul_one] at this
    rw [stdBasisAny_apply, this]; rfl
  rw [hi, stdBasisAny_apply, stdBasisAny_apply, σ_mul_stdElt_of_gt n w i hlt, hqi, one_smul]; rfl

/-- **The presented Hecke algebra has the structure constants of the filtered complex**: in the
standard basis `{T_w}` the table of `H_{n+1}(R, q)` is `permHeckeC n (q − q⁻¹)`. -/
theorem tableOf_stdBasis (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    tableOf (stdBasisAny q qi n) = permHeckeC n (q - qi) := by
  set e := stdBasisAny q qi n with he
  have hassoc : ∀ i b d v, ∑ z, tableOf e i b z * tableOf e z d v
      = ∑ z, tableOf e b d z * tableOf e i z v := by
    intro i b d v
    have h1 : ∑ z, tableOf e i b z * tableOf e z d v = e.repr (e i * e b * e d) v := by
      rw [← sum_tableOf e i b, Finset.sum_mul, map_sum, Finsupp.finset_sum_apply]
      simp only [smul_mul_assoc, map_smul, Finsupp.smul_apply, smul_eq_mul, tableOf]
    have h2 : ∑ z, tableOf e b d z * tableOf e i z v = e.repr (e i * (e b * e d)) v := by
      rw [← sum_tableOf e b d, Finset.mul_sum, map_sum, Finsupp.finset_sum_apply]
      simp only [mul_smul_comm, map_smul, Finsupp.smul_apply, smul_eq_mul, tableOf]
    rw [h1, h2, mul_assoc]
  have hsingle : ∀ w v, e.repr (e w) v = if v = w then 1 else 0 := by
    intro w v
    rw [e.repr_self, Finsupp.single_apply]
    exact if_congr eq_comm rfl rfl
  refine permHeckeC_unique n (q - qi) _ ⟨fun w v => ?_, fun i w v hl => ?_, fun i w v hl => ?_,
    fun i b d v _ => hassoc _ b d v⟩
  · have h1 : e (permLengthData n).one = 1 := by
      rw [he, stdBasisAny_apply]; exact stdElt_one n
    rw [tableOf, h1, one_mul, hsingle]
  · rw [tableOf, he]
    rw [show stdBasisAny q qi n ((permLengthData n).gen i) * stdBasisAny q qi n w = _ from
      gen_mul_stdBasis_up q qi n i w hl, ← he, hsingle]
    rfl
  · rw [tableOf, he]
    rw [show stdBasisAny q qi n ((permLengthData n).gen i) * stdBasisAny q qi n w = _ from
      gen_mul_stdBasis_down q qi hqi n i w hl, ← he, map_add, map_smul, Finsupp.add_apply,
      Finsupp.smul_apply, hsingle, hsingle, smul_eq_mul, mul_ite, mul_one, mul_zero]
    rfl

/-- **The split Hecke algebra is separable**, over any commutative ring. -/
theorem exists_isSeparabilityFamily_hecke (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hpart : ∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    ∃ a b : (Σ lam : Nat.Partition (n + 1),
        QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam)) → Hecke R q qi n,
      IsSeparabilityFamily (R := R) a b :=
  exists_isSeparabilityFamily_of_algEquiv
    ((AlgEquiv.piCongrRight fun lam : Nat.Partition (n + 1) =>
        LinearMap.toMatrixAlgEquiv' (R := R)
          (n := QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam))).trans
      (heckeWedderburnOf q qi hqi hq2 n hpart).symm)

/-- **The limit page of a separable Hecke algebra.** Suppose `H_{n+1}(R, q)` has a separability
family, and let `N = n(n+1)/2`, `p ≥ −N`.
1. In cochain degree `k + 1` every cocycle is a coboundary.
2. In cochain degree `k + 1`, for `r ≥ (k + 3) N`, the numerator of `E_{r+1}^{p}` lies in the
   denominator, so the page is zero.
3. In cochain degree `0`, for `r ≥ 2N`, the numerator is the centre intersected with `F^p` and the
   denominator is the centre intersected with `F^{p+1}`. -/
theorem hecke_limit_page (q qi : R) (hqi : q * qi = 1) (n : ℕ)
    {ι : Type*} [Fintype ι] {a b : ι → Hecke R q qi n}
    (hsep : IsSeparabilityFamily (R := R) a b) :
    (∀ (k : ℕ) (f : (Fin (k + 1) → Perm (Fin (n + 1))) → Perm (Fin (n + 1)) → R),
      coordDiff (permHeckeC n (q - qi)) f = 0 →
        ∃ w, coordDiff (permHeckeC n (q - qi)) w = f) ∧
    (∀ (k : ℕ) (p : ℤ), -((n * (n + 1) / 2 : ℕ) : ℤ) ≤ p → ∀ r : ℕ,
      (k + 1 + 2) * (n * (n + 1) / 2) ≤ r →
      ∀ x, ZrH (permLengthData n).zlen (permHeckeC n (q - qi)) (r + 1) p (k + 1) x →
        ErDenom (permLengthData n).zlen (permHeckeC n (q - qi)) r p k x) ∧
    (∀ (p : ℤ), -((n * (n + 1) / 2 : ℕ) : ℤ) ≤ p → ∀ r : ℕ,
      (0 + 2) * (n * (n + 1) / 2) ≤ r →
      ∀ x : (Fin 0 → Perm (Fin (n + 1))) → Perm (Fin (n + 1)) → R,
        (ZrH (permLengthData n).zlen (permHeckeC n (q - qi)) (r + 1) p 0 x ↔
          InF (permLengthData n).zlen p x ∧
            toVal (stdBasisAny q qi n) x Fin.elim0 ∈ Subalgebra.center R (Hecke R q qi n)) ∧
        (ZrH (permLengthData n).zlen (permHeckeC n (q - qi)) r (p + 1) 0 x ↔
          InF (permLengthData n).zlen (p + 1) x ∧
            toVal (stdBasisAny q qi n) x Fin.elim0 ∈ Subalgebra.center R (Hecke R q qi n))) := by
  have hex : ∀ (k : ℕ) (f : (Fin (k + 1) → Perm (Fin (n + 1))) → Perm (Fin (n + 1)) → R),
      coordDiff (permHeckeC n (q - qi)) f = 0 →
        ∃ w, coordDiff (permHeckeC n (q - qi)) w = f := by
    intro k f hf
    rw [← tableOf_stdBasis q qi hqi n] at hf ⊢
    exact exists_coordDiff_eq _ hsep f hf
  refine ⟨hex, fun k p hp r hr x hx => ?_, fun p hp r hr x => ?_⟩
  · obtain ⟨h1, h2, -⟩ := perm_hecke_convergence n (q - qi) p hp (k + 1) r hr
    obtain ⟨hxF, hx0⟩ := (h1 x).1 hx
    obtain ⟨w, hw⟩ := hex k x hx0
    refine (h2 k rfl x hxF).2 ⟨0, fun _ _ _ => rfl, ?_, w, ?_⟩
    · exact (coordDiffHom (permHeckeC n (q - qi)) (k + 1)).map_zero
    · rw [hw, add_zero]
  · obtain ⟨h1, -, h3⟩ := perm_hecke_convergence n (q - qi) p hp 0 r hr
    rw [h1 x, h3 x, ← tableOf_stdBasis q qi hqi n, coordDiff_eq_zero_iff_center]
    exact ⟨Iff.rfl, Iff.rfl⟩

/-- **The limit page of the length spectral sequence of a split Hecke algebra.** The conclusion of
`hecke_limit_page`, with separability proved: `q` and every `1 − q^m`, `m ≠ 0`, are units, and for
different partitions some content power sum differs by a unit. -/
theorem hecke_generic_limit_page (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hpart : ∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) (k : ℕ) (p : ℤ)
    (hp : -((n * (n + 1) / 2 : ℕ) : ℤ) ≤ p) (r : ℕ)
    (hr : (k + 1 + 2) * (n * (n + 1) / 2) ≤ r)
    (x : (Fin (k + 1) → Perm (Fin (n + 1))) → Perm (Fin (n + 1)) → R)
    (hx : ZrH (permLengthData n).zlen (permHeckeC n (q - qi)) (r + 1) p (k + 1) x) :
    ErDenom (permLengthData n).zlen (permHeckeC n (q - qi)) r p k x := by
  obtain ⟨a, b, h⟩ := exists_isSeparabilityFamily_hecke q qi hqi hq2 n hpart
  exact (hecke_limit_page q qi hqi n h).2.1 k p hp r hr x hx

end PermLength

end FirstPage

end QOU.BraidKnot
