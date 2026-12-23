import HeckeTemperleyLieb.Sl3JimboTower
import HeckeTemperleyLieb.RTL.JonesWenzl

/-!
# Jimbo's `𝔤𝔩₂` generator is `q − e` with `e` a Temperley–Lieb generator

On the function module `V = ((Fin 2)^{n+1} → R)` (`Sl3JimboTower.V`, no matrices), let `jEnd k` be
Jimbo's generator at the sites `k, k+1` and `cup k = q − jEnd k`. With `q qi = 1`:

* `cup_sq`: `cup k² = (q + qi) cup k`, from the Hecke quadratic (any `d`);
* `cup_up`, `cup_down`: `e_k e_{k+1} e_k = e_k` and `e_{k+1} e_k e_{k+1} = e_{k+1}`, special to
  `d = 2` (no three colours are distinct), checked on the three sites by cases, as `jEnd_braid`;
* `cup_far`: far commutation;
* **`tlRel_cupTL`**: `cupTL k = cup (k − 1)` satisfies all Temperley–Lieb relations with loop
  `q + qi` on `1, …, n`. So the Jones–Wenzl idempotents `RTL.JW.p (q + qi) (cupTL …)` live in
  Jimbo's representation.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.Sl3JimboTower

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower

variable {R : Type*} [CommRing R] (q qi : R) {n : ℕ}

/-- `e_k = q − Ř_k` on `(R²)^{⊗(n+1)}`. -/
def cup (k : Fin n) : Module.End R (V R n 2) := q • 1 - jEnd R q qi 2 k

variable {q qi}

theorem cup_apply (k : Fin n) (f : V R n 2) (c : ColorConfig n 2) :
    cup q qi k f c = q * f c - (jimboDiag q qi (c k.castSucc) (c k.succ) * f c +
      (if c k.castSucc = c k.succ then 0 else f (swapAt k c))) := by
  simp [cup, jEnd_apply]

/-- **The loop.** `e² = (q + qi) e`. -/
theorem cup_sq (hqi : q * qi = 1) (k : Fin n) :
    cup q qi k * cup q qi k = (q + qi) • cup q qi k := by
  have h := jEnd_quadratic (R := R) (q := q) (qi := qi) (n := n) (d := 2) hqi k
  simp only [cup, sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, h, hqi]
  rw [show (q + qi) • (q • (1 : Module.End R (V R n 2)) - jEnd R q qi 2 k) =
    (q * q + 1) • 1 - (q + qi) • jEnd R q qi 2 k by
      rw [smul_sub, smul_smul, show (q + qi) * q = q * q + 1 by linear_combination hqi]]
  module

/-- Far commutation. -/
theorem cup_far (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    cup q qi i * cup q qi j = cup q qi j * cup q qi i := by
  have hc := jEnd_far (R := R) (q := q) (qi := qi) (d := 2) i j h
  simp only [cup, sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, hc]
  module

set_option maxHeartbeats 4000000 in
/-- **Temperley–Lieb, first cubic relation**, `d = 2`. -/
theorem cup_up (hqi : q * qi = 1) (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    cup q qi i * cup q qi ⟨(i : ℕ) + 1, hi⟩ * cup q qi i = cup q qi i := by
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [← tri_self i hi c]
  generalize c i.castSucc = a
  generalize c i.succ = b
  generalize c (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ = e
  simp only [Module.End.mul_apply, cup_apply, tri_apply0, tri_apply1, tri_apply1', tri_apply2,
    swapAt_tri0, swapAt_tri1]
  fin_cases a <;> fin_cases b <;> fin_cases e <;> simp [jimboDiag] <;> grind

set_option maxHeartbeats 4000000 in
/-- **Temperley–Lieb, second cubic relation**, `d = 2`. -/
theorem cup_down (hqi : q * qi = 1) (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    cup q qi ⟨(i : ℕ) + 1, hi⟩ * cup q qi i * cup q qi ⟨(i : ℕ) + 1, hi⟩ =
      cup q qi ⟨(i : ℕ) + 1, hi⟩ := by
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [← tri_self i hi c]
  generalize c i.castSucc = a
  generalize c i.succ = b
  generalize c (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ = e
  simp only [Module.End.mul_apply, cup_apply, tri_apply0, tri_apply1, tri_apply1', tri_apply2,
    swapAt_tri0, swapAt_tri1]
  fin_cases a <;> fin_cases b <;> fin_cases e <;> simp [jimboDiag] <;> grind

variable (q qi) in
/-- The Temperley–Lieb generators `e 1, …, e n` on `(R²)^{⊗(n+1)}`: `e k = cup (k − 1)`, `0`
outside that range (never used). -/
noncomputable def cupTL (k : ℕ) : Module.End R (V R n 2) :=
  if h : 1 ≤ k ∧ k ≤ n then cup q qi ⟨k - 1, by omega⟩ else 0

theorem cupTL_succ (a : Fin n) : cupTL (n := n) q qi (a + 1) = cup q qi a := by
  rw [cupTL, dif_pos ⟨by omega, by omega⟩]; rfl

/-- **Jimbo's `𝔤𝔩₂` generators give the Temperley–Lieb relations** with loop `q + qi`, on
`(R²)^{⊗(n+1)}` for every `n`. -/
theorem tlRel_cupTL (hqi : q * qi = 1) : RTL.JW.TLRelUpTo (q + qi) (cupTL (n := n) q qi) n where
  sq i h1 h2 := by rw [cupTL, dif_pos ⟨h1, h2⟩]; exact cup_sq hqi _
  up i h1 h2 := by
    have hlt : ((⟨i - 1, by omega⟩ : Fin n) : ℕ) + 1 < n := by simp only; omega
    have := cup_up hqi (⟨i - 1, by omega⟩ : Fin n) hlt
    have e0 : cupTL (n := n) q qi i = cup q qi ⟨i - 1, by omega⟩ := by
      rw [cupTL, dif_pos ⟨h1, by omega⟩]
    have e1 : cupTL (n := n) q qi (i + 1) = cup q qi ⟨i - 1 + 1, hlt⟩ := by
      rw [cupTL, dif_pos ⟨by omega, h2⟩]; congr 2; omega
    rw [e0, e1]; exact this
  down i h1 h2 := by
    have hlt : ((⟨i - 1, by omega⟩ : Fin n) : ℕ) + 1 < n := by simp only; omega
    have := cup_down hqi (⟨i - 1, by omega⟩ : Fin n) hlt
    have e0 : cupTL (n := n) q qi i = cup q qi ⟨i - 1, by omega⟩ := by
      rw [cupTL, dif_pos ⟨h1, by omega⟩]
    have e1 : cupTL (n := n) q qi (i + 1) = cup q qi ⟨i - 1 + 1, hlt⟩ := by
      rw [cupTL, dif_pos ⟨by omega, h2⟩]; congr 2; omega
    rw [e0, e1]; exact this
  far i j h1 h2 h3 := by
    rw [cupTL, dif_pos ⟨h1, by omega⟩, cupTL, dif_pos ⟨by omega, h3⟩]
    exact (cup_far _ _ (by simp; omega)).symm

end HeckeTemperleyLieb.Sl3JimboTower
