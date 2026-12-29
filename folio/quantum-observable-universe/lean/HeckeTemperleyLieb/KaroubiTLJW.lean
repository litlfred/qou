import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Jones–Wenzl idempotents in the Karoubi envelope of the Temperley–Lieb algebras

First milestones of the programme "Karoubi envelope of Temperley–Lieb ≃ Rep U_q(sl₂) at
generic `q`" (plan: `aether-colimit-2026-12-07/karoubi-plan.md`, milestones M1–M3).

Setting: `K` a commutative ring, `δ ∈ K`, `TL_{n+1}(δ) = TLFin K δ n` (`n` generators,
`n + 1` strands), `[k] = qint δ k` the Chebyshev numbers (`[2] = δ`; at `δ = q + q⁻¹`
these are the quantum integers), and `p_n = jw δ n` the Jones–Wenzl projector of
`TemperleyLiebMarkovNondegenerate`. Ring-first: every genericity hypothesis is
`IsUnit [k]`; no field and no division.

The category is `Karoubi (SingleObj (TL_{n+1}))`: the idempotent completion of the
one-object preadditive category whose endomorphism ring is `TL_{n+1}` (composition
`f ≫ g = g * f`, so algebra multiplication is composition in function order).

## Main statements

* **M1** `jwObj δ n hg`: the Jones–Wenzl projector `p_n` is an object of the Karoubi
  envelope, given `[k]` a unit for `1 ≤ k ≤ n + 1`.
* **M2** `jw_mul_mul_jw`: `p_n x p_n = ε(x) p_n` for every `x ∈ TL_{n+1}`, with `ε` the
  augmentation `eᵢ ↦ 0`; `augmentation_jw`: `ε(p_n) = 1`; and
  `endJWEquiv : End (jwObj δ n hg) ≃+* K` — `p_n` is a simple object in the strong sense
  that its endomorphism ring is the base ring.
* **M3** (the fusion rule `V₁ ⊗ V_n ≅ V_{n+1} ⊕ V_{n−1}`, inside `TL_{n+2}`):
  `ι(p_n) = p_{n+1} + r_n` with `r_n = ([n+1]/[n+2]) ι(p_n) e_{n+1} ι(p_n)` an idempotent
  orthogonal to `p_{n+1}` (`fusion_sum`, `rem_mul_rem`, `jw_mul_rem`, `rem_mul_jw`);
  `fusionBicone_isBilimit`: `ι(p_n) ≅ p_{n+1} ⊞ r_n` in the Karoubi envelope; and
  `remIsoCap : remObj ≅ capObj`, where the idempotent of `capObj` is
  `s_n = δ⁻¹ ι(Q) e_{n+1}` with `Q = ι(p_{n−1})` (`Q = 1` at `n = 0`)
  (`cap_eq`, `cap_eq_succ`): the strand picture `p_{n−1} ⊗ (normalised cup-cap)`.
  So the complement of `p_{n+1}` in `p_n ⊗ p_1` is the object `p_{n−1}` carried on two
  extra strands by a normalised cup-cap. Packaged: `fusionIso : ι(p_n) ≅ p_{n+1} ⊞ s_n`.
  Hypothesis: `[k]` a unit for `1 ≤ k ≤ n + 2`. `sandwich_succ` is the JW sandwich identity
  `e ι(p_{m+1}) e = ([m+3]/[m+2]) ι(ι(p_m)) e` with the explicit `Q`.
* **Non-vacuity**: `qint_bounds`, `isUnit_qint_succ` — over `ℚ` with `δ ≥ 2` (every real
  `q > 0`, `δ = q + q⁻¹`, here `q = 2`) every `[k]`, `k ≥ 1`, is a unit, so all hypotheses
  hold at every `n`; a closing `example` builds `fusionIso` at `δ = 5/2` for every `n`.

## Not proved here

`capObj` is isomorphic to `p_{n−1}` on `n` strands only in the full (rectangular)
Temperley–Lieb category, where the cup `n ⟶ n + 2` is a morphism. This file works one
strand count at a time, so the identification `s_n ≅ p_{n−1}` across strand counts is
milestone M4 of the plan. No monoidal structure, no comparison with `U_q(sl₂)`.

No empirical input. No `sorry`, no axiom.

-- Ref: [jones1983] Index for subfactors; [wenzl1987] On sequences of projections;
-- [kauffman-lins1994] Temperley–Lieb recoupling theory, ch. 3; [chen-przytycki2008].
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.KaroubiTLJW

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

variable {K : Type*} [CommRing K] (δ : K)

/-! ## Idempotents of a ring as objects of the Karoubi envelope of `SingleObj` -/

section Generic

variable {A : Type*} [Ring A]

/-- An idempotent `p` of a ring `A` as an object of `Karoubi (SingleObj A)`. -/
def idemObj (p : A) (hp : p * p = p) : Karoubi (SingleObj A) :=
  ⟨SingleObj.star A, p, hp⟩

@[simp] theorem idemObj_p (p : A) (hp : p * p = p) : (idemObj p hp).p = p := rfl

/-- A morphism `idemObj p ⟶ idemObj q` is an element `f` with `q f p = f`. -/
def idemHom {p q : A} (hp : p * p = p) (hq : q * q = q) (f : A) (hf : q * f * p = f) :
    idemObj p hp ⟶ idemObj q hq :=
  ⟨f, by
    rw [SingleObj.comp_as_mul, SingleObj.comp_as_mul]
    exact hf⟩

@[simp] theorem idemHom_f {p q : A} (hp : p * p = p) (hq : q * q = q) (f : A)
    (hf : q * f * p = f) : (idemHom hp hq f hf).f = f := rfl

theorem comp_f_mul {P Q R : Karoubi (SingleObj A)} (f : P ⟶ Q) (g : Q ⟶ R) :
    (f ≫ g).f = g.f * f.f := rfl

theorem id_f_eq {P : Karoubi (SingleObj A)} : (𝟙 P : P ⟶ P).f = P.p := rfl

/-- Every morphism `f : idemObj p ⟶ idemObj q` satisfies `q f p = f`. -/
theorem hom_sandwich {p q : A} {hp : p * p = p} {hq : q * q = q}
    (f : idemObj p hp ⟶ idemObj q hq) : q * f.f * p = f.f := by
  have h := f.comm
  rw [SingleObj.comp_as_mul, SingleObj.comp_as_mul] at h
  exact h

/-- Murray–von Neumann: if `xy = r`, `yx = s` and `xyx = x`, the idempotents `r` and `s`
are isomorphic in the Karoubi envelope. -/
def mvnIso {r s : A} (hr : r * r = r) (hs : s * s = s) (x y : A) (hxy : x * y = r)
    (hyx : y * x = s) (hxyx : x * y * x = x) : idemObj r hr ≅ idemObj s hs :=
  have h2 : x * (y * x) = x := by rw [← mul_assoc, hxyx]
  have h3 : ∀ z, x * (y * (x * z)) = x * z := fun z => by
    rw [← mul_assoc y, ← mul_assoc, h2]
  { hom := idemHom hr hs (y * x * y) (by
      rw [← hxy, ← hyx]; simp only [mul_assoc, h3])
    inv := idemHom hs hr x (by
      rw [← hxy, ← hyx]; simp only [mul_assoc, h2])
    hom_inv_id := by
      apply Karoubi.hom_ext
      rw [comp_f_mul, idemHom_f, idemHom_f, id_f_eq, idemObj_p]
      simp only [mul_assoc, h3]
      exact hxy
    inv_hom_id := by
      apply Karoubi.hom_ext
      rw [comp_f_mul, idemHom_f, idemHom_f, id_f_eq, idemObj_p]
      simp only [mul_assoc, h2]
      exact hyx }

theorem add_f {P Q : Karoubi (SingleObj A)} (f g : P ⟶ Q) : (f + g).f = f.f + g.f := rfl

/-- **Orthogonal decomposition.** If `p = a + b` with `a`, `b` orthogonal idempotents, then
`p ≅ a ⊞ b` in the Karoubi envelope: the evident bicone is a bilimit. -/
def orthBicone {p a b : A} (hp : p * p = p) (ha : a * a = a) (hb : b * b = b)
    (hsum : p = a + b) (hab : a * b = 0) (hba : b * a = 0) :
    BinaryBicone (idemObj a ha) (idemObj b hb) :=
  have hap : a * p = a := by rw [hsum, mul_add, ha, hab, add_zero]
  have hpa : p * a = a := by rw [hsum, add_mul, ha, hba, add_zero]
  have hbp : b * p = b := by rw [hsum, mul_add, hb, hba, zero_add]
  have hpb : p * b = b := by rw [hsum, add_mul, hb, hab, zero_add]
  { pt := idemObj p hp
    fst := idemHom hp ha a (by rw [ha, hap])
    snd := idemHom hp hb b (by rw [hb, hbp])
    inl := idemHom ha hp a (by rw [hpa, ha])
    inr := idemHom hb hp b (by rw [hpb, hb])
    inl_fst := by apply Karoubi.hom_ext; exact ha
    inl_snd := by apply Karoubi.hom_ext; exact hba
    inr_fst := by apply Karoubi.hom_ext; exact hab
    inr_snd := by apply Karoubi.hom_ext; exact hb }

theorem orthBicone_pt {p a b : A} (hp : p * p = p) (ha : a * a = a) (hb : b * b = b)
    (hsum : p = a + b) (hab : a * b = 0) (hba : b * a = 0) :
    (orthBicone hp ha hb hsum hab hba).pt = idemObj p hp := rfl

theorem orthBicone_total {p a b : A} (hp : p * p = p) (ha : a * a = a) (hb : b * b = b)
    (hsum : p = a + b) (hab : a * b = 0) (hba : b * a = 0) :
    (orthBicone hp ha hb hsum hab hba).fst ≫ (orthBicone hp ha hb hsum hab hba).inl +
      (orthBicone hp ha hb hsum hab hba).snd ≫ (orthBicone hp ha hb hsum hab hba).inr =
      𝟙 (orthBicone hp ha hb hsum hab hba).pt := by
  apply Karoubi.hom_ext
  rw [add_f, comp_f_mul, comp_f_mul]
  show a * a + b * b = p
  rw [ha, hb, hsum]

/-- The orthogonal-decomposition bicone is a biproduct bicone. -/
def orthBicone_isBilimit {p a b : A} (hp : p * p = p) (ha : a * a = a) (hb : b * b = b)
    (hsum : p = a + b) (hab : a * b = 0) (hba : b * a = 0) :
    (orthBicone hp ha hb hsum hab hba).IsBilimit :=
  isBinaryBilimitOfTotal _ (orthBicone_total hp ha hb hsum hab hba)

end Generic

/-! ## M1–M2: the Jones–Wenzl object and its endomorphism ring -/

section JW

variable {δ}

/-- The augmentation `ε : TL_{n+1} → K`, `eᵢ ↦ 0`. -/
noncomputable abbrev aug (n : ℕ) : TLFin K δ n →ₐ[K] K := augmentation K δ (adjFin (n := n))

theorem jw_idem (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) : jw δ n * jw δ n = jw δ n :=
  (jw_spec_of_isUnit δ n hg).2.2.1

/-- `ε(p_n) = 1`: `1 − p_n` lies in the ideal generated by the `eᵢ`. -/
theorem augmentation_jw (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    aug n (jw δ n) = 1 := by
  have h := aug_eq_zero_of_mem_genIdeal (jw_spec_of_isUnit δ n hg).2.2.2.1
  rw [map_sub, map_one] at h
  exact (sub_eq_zero.mp h).symm

/-- **M2, the corner is the base ring.** `p_n x p_n = ε(x) p_n` for every `x ∈ TL_{n+1}`. -/
theorem jw_mul_mul_jw (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (x : TLFin K δ n) :
    jw δ n * x * jw δ n = aug n x • jw δ n := by
  rw [mul_eq_aug_smul (jw_spec_of_isUnit δ n hg).1 x, smul_mul_assoc, jw_idem n hg]

variable (δ) in
/-- **M1.** The Jones–Wenzl projector `p_n` as an object of the Karoubi envelope of
`TL_{n+1}`. -/
noncomputable def jwObj (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    Karoubi (SingleObj (TLFin K δ n)) :=
  idemObj (jw δ n) (jw_idem n hg)

/-- Every endomorphism of `p_n` is `ε(f) p_n`. -/
theorem endJW_eq_smul (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1)))
    (f : jwObj δ n hg ⟶ jwObj δ n hg) : f.f = aug n f.f • jw δ n := by
  have h := hom_sandwich f
  rw [jw_mul_mul_jw n hg] at h
  exact h.symm

variable (δ) in
/-- The scalar endomorphism `c p_n` of `p_n`. -/
noncomputable def scalarEnd (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (c : K) :
    jwObj δ n hg ⟶ jwObj δ n hg :=
  idemHom _ _ (c • jw δ n) (by
    rw [mul_smul_comm, smul_mul_assoc, jw_idem n hg, jw_idem n hg])

variable (δ) in
/-- **M2.** `End(p_n) ≅ K` as rings, in the Karoubi envelope of `TL_{n+1}`, whenever
`[1], …, [n+1]` are units. -/
noncomputable def endJWEquiv (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    End (jwObj δ n hg) ≃+* K where
  toFun f := aug n f.asHom.f
  invFun c := .of (scalarEnd δ n hg c)
  left_inv f := by
    apply End.ext
    apply Karoubi.hom_ext
    exact (endJW_eq_smul n hg f.asHom).symm
  right_inv c := by
    show aug n (c • jw δ n) = c
    rw [map_smul, augmentation_jw n hg, smul_eq_mul, mul_one]
  map_mul' f g := by
    change aug n ((g.asHom ≫ f.asHom).f) = aug n f.asHom.f * aug n g.asHom.f
    rw [comp_f_mul]
    exact map_mul _ _ _
  map_add' f g := by
    show aug n ((f.asHom.f : TLFin K δ n) + (g.asHom.f : TLFin K δ n)) = aug n f.asHom.f + aug n g.asHom.f
    rw [map_add]

end JW

/-! ## M3: the fusion rule `p_n ⊗ p_1 ≅ p_{n+1} ⊕ (p_{n−1} ⊗ cup-cap)` inside `TL_{n+2}` -/

section Fusion

variable {δ}

/-- `ι(p_n) ∈ TL_{n+2}`: the projector `p_n` with one extra free strand, i.e. `p_n ⊗ p_1`. -/
noncomputable abbrev iP (n : ℕ) : TLFin K δ (n + 1) := incl δ n (jw δ n)

/-- The new generator `e_{n+1}` (`Fin.last n`) of `TL_{n+2}`. -/
noncomputable abbrev gL (n : ℕ) : TLFin K δ (n + 1) := e K δ adjFin (Fin.last n)

/-- The Wenzl coefficient `[n+1]/[n+2]`, as `[n+1]·[n+2]⁻¹` with the ring inverse. -/
noncomputable abbrev cW (n : ℕ) : K := qint δ (n + 1) * Ring.inverse (qint δ (n + 2))

/-- The complement `r_n = ([n+1]/[n+2]) ι(p_n) e_{n+1} ι(p_n)` of `p_{n+1}` in `ι(p_n)`. -/
noncomputable def rem (n : ℕ) : TLFin K δ (n + 1) := cW (δ := δ) n • (iP n * gL n * iP n)

/-- The cap idempotent `s_n = ([n+1]/([n+2] δ)) e_{n+1} ι(p_n) e_{n+1}`. -/
noncomputable def capI (n : ℕ) : TLFin K δ (n + 1) :=
  (cW (δ := δ) n * Ring.inverse δ) • (gL n * iP n * gL n)

/-- The Murray–von Neumann partial isometries `x = ι(p_n) e_{n+1}` and
`y = ([n+1]/([n+2] δ)) e_{n+1} ι(p_n)`. -/
noncomputable def xF (n : ℕ) : TLFin K δ (n + 1) := iP n * gL n

noncomputable def yF (n : ℕ) : TLFin K δ (n + 1) :=
  (cW (δ := δ) n * Ring.inverse δ) • (gL n * iP n)

variable (n : ℕ) (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1)))
include hg

theorem hg_le : ∀ k ≤ n, IsUnit (qint δ (k + 1)) := fun k hk => hg k (by omega)

theorem iP_idem : iP (δ := δ) n * iP n = iP n := by
  rw [← map_mul, jw_idem n (hg_le n hg)]

theorem inv_delta_mul : Ring.inverse δ * δ = 1 := by
  have h := hg 1 (by omega)
  rw [show (1 : ℕ) + 1 = 2 from rfl, qint_two] at h
  exact Ring.inverse_mul_cancel _ h

/-- The JW key identity at level `n`, unpacked from `JWSpec`. -/
theorem key_exists : ∃ Q : TLFin K δ n, Commute (incl δ n Q) (gL n) ∧ jw δ n * Q = jw δ n ∧
    Q * jw δ n = jw δ n ∧ gL n * (iP n * gL n) =
      (qint δ (n + 2) * Ring.inverse (qint δ (n + 1))) • (incl δ n Q * gL n) :=
  (jw_spec_of_isUnit δ n (hg_le n hg)).2.2.2.2

theorem cW_mul_mu : cW (δ := δ) n * (qint δ (n + 2) * Ring.inverse (qint δ (n + 1))) = 1 := by
  have e1 := Ring.mul_inverse_cancel _ (hg n (by omega))
  have e2 := Ring.mul_inverse_cancel _ (hg (n + 1) le_rfl)
  simp only [cW]
  linear_combination (qint δ (n + 2) * Ring.inverse (qint δ (n + 2))) * e1 + e2

omit hg in
theorem xg_gx : iP (δ := δ) n * gL n * (gL n * iP n) = δ • (iP n * gL n * iP n) := by
  have hs : gL (δ := δ) n * gL n = δ • gL n := e_sq' δ _
  calc iP (δ := δ) n * gL n * (gL n * iP n) = iP n * (gL n * gL n) * iP n := by
        simp only [mul_assoc]
    _ = δ • (iP n * gL n * iP n) := by rw [hs, mul_smul_comm, smul_mul_assoc]

theorem xF_mul_yF : xF (δ := δ) n * yF n = rem n := by
  have hd := inv_delta_mul n hg
  rw [xF, yF, rem, mul_smul_comm, xg_gx n, smul_smul, mul_assoc, hd, mul_one]

theorem yF_mul_xF : yF (δ := δ) n * xF n = capI n := by
  rw [xF, yF, capI, smul_mul_assoc]
  congr 1
  calc gL (δ := δ) n * iP n * (iP n * gL n) = gL n * (iP n * iP n) * gL n := by
        simp only [mul_assoc]
    _ = gL n * iP n * gL n := by rw [iP_idem n hg]

theorem pgp_pg : ∃ μ : K, cW (δ := δ) n * μ = 1 ∧
    iP (δ := δ) n * gL n * iP n * (iP n * gL n) = μ • (iP n * gL n) := by
  obtain ⟨Q, -, hPQ, -, hkey⟩ := key_exists n hg
  have hPQ' : iP (δ := δ) n * incl δ n Q = iP n := by rw [← map_mul, hPQ]
  refine ⟨_, cW_mul_mu n hg, ?_⟩
  calc iP (δ := δ) n * gL n * iP n * (iP n * gL n)
      = iP n * (gL n * ((iP n * iP n) * gL n)) := by simp only [mul_assoc]
    _ = _ := by
      rw [iP_idem n hg, hkey, mul_smul_comm, ← mul_assoc, hPQ']

theorem xyx : xF (δ := δ) n * yF n * xF n = xF n := by
  obtain ⟨μ, hcμ, h⟩ := pgp_pg n hg
  rw [xF_mul_yF n hg, rem, xF, smul_mul_assoc, h, smul_smul, hcμ, one_smul]

theorem rem_idem : rem (δ := δ) n * rem n = rem n := by
  rw [← xF_mul_yF n hg, ← mul_assoc, xyx n hg]

theorem capI_idem : capI (δ := δ) n * capI n = capI n := by
  rw [← yF_mul_xF n hg, mul_assoc, ← mul_assoc (xF n), xyx n hg]

omit hg in
/-- **Fusion, the sum.** `ι(p_n) = p_{n+1} + r_n` (Wenzl's recursion). -/
theorem fusion_sum : iP (δ := δ) n = jw δ (n + 1) + rem n := by
  rw [jw_succ_inverse, rem]; abel

theorem iP_mul_rem : iP (δ := δ) n * rem n = rem n := by
  rw [← xF_mul_yF n hg, xF, ← mul_assoc, ← mul_assoc, iP_idem n hg]

theorem rem_mul_iP : rem (δ := δ) n * iP n = rem n := by
  rw [← xF_mul_yF n hg, yF, mul_assoc, smul_mul_assoc, mul_assoc (gL n), iP_idem n hg]

/-- `p_{n+1} r_n = 0`. -/
theorem jw_mul_rem : jw δ (n + 1) * rem n = 0 := by
  have h : jw δ (n + 1) = iP n - rem n := by rw [fusion_sum n]; abel
  rw [h, sub_mul, iP_mul_rem n hg, rem_idem n hg, sub_self]

/-- `r_n p_{n+1} = 0`. -/
theorem rem_mul_jw : rem (δ := δ) n * jw δ (n + 1) = 0 := by
  have h : jw δ (n + 1) = iP n - rem n := by rw [fusion_sum n]; abel
  rw [h, mul_sub, rem_mul_iP n hg, rem_idem n hg, sub_self]

variable (δ) in
/-- The object `ι(p_n) = p_n ⊗ p_1` of the Karoubi envelope of `TL_{n+2}`. -/
noncomputable def iPObj : Karoubi (SingleObj (TLFin K δ (n + 1))) := idemObj (iP n) (iP_idem n hg)

variable (δ) in
/-- The complement `r_n` as an object of the Karoubi envelope of `TL_{n+2}`. -/
noncomputable def remObj : Karoubi (SingleObj (TLFin K δ (n + 1))) := idemObj (rem n) (rem_idem n hg)

variable (δ) in
/-- The cap object `s_n = δ⁻¹ ι(Q) e_{n+1}` (`Q = ι(p_{n−1})`): `p_{n−1} ⊗` normalised cup-cap. -/
noncomputable def capObj : Karoubi (SingleObj (TLFin K δ (n + 1))) :=
  idemObj (capI n) (capI_idem n hg)

variable (δ) in
/-- The bicone `p_{n+1} ← ι(p_n) → r_n`. -/
noncomputable def fusionBicone : BinaryBicone (jwObj δ (n + 1) hg) (remObj δ n hg) :=
  orthBicone (iP_idem n hg) (jw_idem (n + 1) hg) (rem_idem n hg) (fusion_sum n)
    (jw_mul_rem n hg) (rem_mul_jw n hg)

theorem fusionBicone_pt : (fusionBicone δ n hg).pt = iPObj δ n hg := rfl

/-- **M3, fusion.** `ι(p_n) ≅ p_{n+1} ⊞ r_n` in the Karoubi envelope of `TL_{n+2}`: the
bicone is a biproduct. -/
noncomputable def fusionBicone_isBilimit : (fusionBicone δ n hg).IsBilimit :=
  orthBicone_isBilimit _ _ _ _ _ _

variable (δ) in
/-- **M3, the complement.** `r_n ≅ s_n` (Murray–von Neumann, via `x = ι(p_n) e_{n+1}`). -/
noncomputable def remIsoCap : remObj δ n hg ≅ capObj δ n hg :=
  mvnIso _ _ (xF n) (yF n) (xF_mul_yF n hg) (yF_mul_xF n hg) (xyx n hg)

variable (δ) in
/-- The bicone `p_{n+1} ← ι(p_n) → s_n`, transported along `remIsoCap`. -/
noncomputable def fusionBiconeCap : BinaryBicone (jwObj δ (n + 1) hg) (capObj δ n hg) where
  pt := iPObj δ n hg
  fst := (fusionBicone δ n hg).fst
  snd := (fusionBicone δ n hg).snd ≫ (remIsoCap δ n hg).hom
  inl := (fusionBicone δ n hg).inl
  inr := (remIsoCap δ n hg).inv ≫ (fusionBicone δ n hg).inr
  inl_fst := (fusionBicone δ n hg).inl_fst
  inl_snd := by rw [← Category.assoc, (fusionBicone δ n hg).inl_snd, Limits.zero_comp]
  inr_fst := by rw [Category.assoc, (fusionBicone δ n hg).inr_fst, Limits.comp_zero]
  inr_snd := by
    rw [Category.assoc, ← Category.assoc (fusionBicone δ n hg).inr,
      (fusionBicone δ n hg).inr_snd, Category.id_comp, Iso.inv_hom_id]

/-- The transported bicone is a biproduct bicone. -/
noncomputable def fusionBiconeCap_isBilimit : (fusionBiconeCap δ n hg).IsBilimit :=
  isBinaryBilimitOfTotal _ (by
    simp only [fusionBiconeCap, Category.assoc, Iso.hom_inv_id_assoc]
    exact orthBicone_total _ _ _ _ _ _)

instance fusionHasBiprod : HasBinaryBiproduct (jwObj δ (n + 1) hg) (capObj δ n hg) :=
  HasBinaryBiproduct.mk ⟨_, fusionBiconeCap_isBilimit n hg⟩

variable (δ) in
/-- **M3, the fusion rule.** In the Karoubi envelope of `TL_{n+2}`,
`p_n ⊗ p_1 ≅ p_{n+1} ⊞ (p_{n−1} ⊗ δ⁻¹ cup-cap)`. -/
noncomputable def fusionIso : iPObj δ n hg ≅ jwObj δ (n + 1) hg ⊞ capObj δ n hg :=
  biprod.uniqueUpToIso _ _ (fusionBiconeCap_isBilimit n hg)

/-- **The cap object is `p_{n−1} ⊗ (δ⁻¹ cup-cap)`** for the `Q` of the JW specification. -/
theorem cap_eq_of_key (Q : TLFin K δ n) (hkey : gL n * (iP n * gL n) =
      (qint δ (n + 2) * Ring.inverse (qint δ (n + 1))) • (incl δ n Q * gL n)) :
    capI n = Ring.inverse δ • (incl δ n Q * gL n) := by
  rw [capI, mul_assoc (gL n), hkey, smul_smul, mul_comm (cW n), mul_assoc, cW_mul_mu n hg,
    mul_one]

theorem cap_eq : ∃ Q : TLFin K δ n, jw δ n * Q = jw δ n ∧ Q * jw δ n = jw δ n ∧
    capI n = Ring.inverse δ • (incl δ n Q * gL n) := by
  obtain ⟨Q, -, h1, h2, hkey⟩ := key_exists n hg
  exact ⟨Q, h1, h2, cap_eq_of_key n hg Q hkey⟩

end Fusion

section FusionExplicit

variable {δ}

/-- **The sandwich identity with explicit `Q`.** At level `m + 1`,
`e_{m+2} ι(p_{m+1}) e_{m+2} = ([m+3]/[m+2]) ι(ι(p_m)) e_{m+2}`. -/
theorem sandwich_succ (m : ℕ) (hg : ∀ k ≤ m + 1, IsUnit (qint δ (k + 1))) :
    gL (m + 1) * (iP (m + 1) * gL (m + 1)) =
      (qint δ (m + 1 + 2) * Ring.inverse (qint δ (m + 1 + 1))) •
        (incl δ (m + 1) (iP m) * gL (m + 1)) := by
  have hιPP : iP (δ := δ) m * iP m = iP m := by
    rw [← map_mul, jw_idem m (fun k hk => hg k (by omega))]
  have hc : incl δ (m + 1) (iP m) * gL (m + 1) = gL (m + 1) * incl δ (m + 1) (iP m) :=
    (incl_incl_commute δ m (jw δ m)).eq
  have hgι : incl δ (m + 1) (gL m) = e K δ adjFin (Fin.castSucc (Fin.last m)) := incl_e _ _ _
  have hA : gL (m + 1) * (incl δ (m + 1) (iP m) * gL (m + 1)) =
      δ • (incl δ (m + 1) (iP m) * gL (m + 1)) := by
    rw [hc, ← mul_assoc, e_sq', smul_mul_assoc]
  have hB : gL (m + 1) * (incl δ (m + 1) (iP m * gL m * iP m) * gL (m + 1)) =
      incl δ (m + 1) (iP m) * gL (m + 1) := by
    rw [map_mul, map_mul, hgι]
    calc gL (m + 1) * (incl δ (m + 1) (iP m) * e K δ adjFin (Fin.castSucc (Fin.last m))
            * incl δ (m + 1) (iP m) * gL (m + 1))
        = incl δ (m + 1) (iP m) * (gL (m + 1) * e K δ adjFin (Fin.castSucc (Fin.last m))
            * gL (m + 1)) * incl δ (m + 1) (iP m) := by
          simp only [mul_assoc]; rw [← mul_assoc (gL (m + 1)), ← hc, mul_assoc, hc]
      _ = incl δ (m + 1) (iP m) * gL (m + 1) := by
          rw [last_adj, mul_assoc, ← hc, ← mul_assoc, ← map_mul, hιPP]
  have hδc : δ - cW (δ := δ) m =
      qint δ (m + 1 + 2) * Ring.inverse (qint δ (m + 1 + 1)) := by
    have e2 := Ring.mul_inverse_cancel _ (hg (m + 1) le_rfl)
    rw [show qint δ (m + 1 + 2) = δ * qint δ (m + 1 + 1) - qint δ (m + 1) from rfl]
    simp only [cW]
    linear_combination -δ * e2
  rw [iP, jw_succ_inverse, map_sub, map_smul, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
    hA, hB, ← hδc, sub_smul]

/-- **The cap object, explicitly.** At level `m + 1`,
`s_{m+1} = δ⁻¹ · ι(ι(p_m)) · e_{m+2}`: the projector `p_m` on the first `m + 1` strands,
tensored with the normalised cup-cap `δ⁻¹ e` on the last two. -/
theorem cap_eq_succ (m : ℕ) (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1))) :
    capI (δ := δ) (m + 1) = Ring.inverse δ • (incl δ (m + 1) (iP m) * gL (m + 1)) :=
  cap_eq_of_key (m + 1) hg (iP m) (sandwich_succ m (fun k hk => hg k (by omega)))

/-- At level `0` (`Q = 1`): `s_0 = δ⁻¹ e_1`. -/
theorem cap_eq_zero (hg : ∀ k ≤ 0 + 1, IsUnit (qint δ (k + 1))) :
    capI (δ := δ) 0 = Ring.inverse δ • gL 0 := by
  have h := cap_eq_of_key 0 hg 1 (by
    rw [map_one, one_mul, iP, jw, map_one, one_mul, e_sq', qint_two, qint_one, Ring.inverse_one,
      mul_one])
  rw [h, map_one, one_mul]

end FusionExplicit

/-! ## Non-vacuity: the hypotheses hold at every real `q > 0`, i.e. `δ = q + q⁻¹ ≥ 2`

Checked over `ℚ` with `δ ≥ 2` (e.g. `δ = 5/2`, `q = 2`): every `[k]`, `k ≥ 1`, is `≥ k`, so
it is a unit, and all of M1–M3 apply at every `n`. -/

section NonVacuity

theorem qint_bounds (δ : ℚ) (hδ : 2 ≤ δ) :
    ∀ k : ℕ, (k : ℚ) ≤ qint δ k ∧ qint δ k + 1 ≤ qint δ (k + 1) := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    have h3 : ((k + 1 : ℕ) : ℚ) ≤ qint δ (k + 1) := by push_cast; linarith
    refine ⟨h3, ?_⟩
    rw [show qint δ (k + 1 + 1) = δ * qint δ (k + 1) - qint δ k from rfl]
    have h0 : (0 : ℚ) ≤ qint δ (k + 1) := le_trans (by positivity) h3
    nlinarith

theorem isUnit_qint_succ (δ : ℚ) (hδ : 2 ≤ δ) (k : ℕ) : IsUnit (qint δ (k + 1)) := by
  refine (ne_of_gt ?_).isUnit
  have := (qint_bounds δ hδ (k + 1)).1
  push_cast at this
  linarith [(Nat.cast_nonneg k : (0 : ℚ) ≤ k)]

/-- **Non-vacuity.** At `δ = 5/2` (`q = 2`) every Jones–Wenzl object exists, and so do the
fusion isomorphisms. -/
noncomputable example (n : ℕ) :
    iPObj (5 / 2 : ℚ) n (fun k _ => isUnit_qint_succ _ (by norm_num) k) ≅
      jwObj (5 / 2 : ℚ) (n + 1) (fun k _ => isUnit_qint_succ _ (by norm_num) k) ⊞
        capObj (5 / 2 : ℚ) n (fun k _ => isUnit_qint_succ _ (by norm_num) k) :=
  fusionIso _ n _

end NonVacuity

end QOU.HeckeTemperleyLieb.KaroubiTLJW
