import MathlibExt.PowersUpToTwist
import QOU.Transcendental.InformationTheory.RankOneKummer.Degree
import QOU.Transcendental.InformationTheory.RankOneKummer.DegreeUnique

/-!
# The Kummer filtration on `q`-local systems of rank one

Content block: [`prop:q-gl-kummer-filtration`](../../../../../../speculative-open-problems/q-geometric-langlands/q-gl-kummer-filtration.md).

A `q`-local system of rank one is a holomorphic function `f` without zeros on `ℂ ∖ {0}`, read as
the equation `s (q z) = f z * s z`. A gauge transformation `g`, a function of the same kind, sends
`f` to `g (q z) * f z * (g z)⁻¹`. The level-`n` sublocus consists of the systems that are gauge
equivalent to an `n`-th power.

Here the functions form the group `systems`, a subgroup of the maps `ℂˣ → ℂˣ`, and
`level_iff_dvd` proves that they have a degree in the sense of
`MathlibExt.PowersUpToTwist.TwistDegree`: `f z = z ^ k * exp (h z)`. So the algebra of that file
applies. The system `f` has level `n` exactly when `n` divides `k`, and the level-`n` sublocus is
contained in the level-`m` sublocus exactly when `m` divides `n`.

The orbits are the line bundles on the elliptic curve `ℂˣ / q ^ ℤ` when `|q| ≠ 1`, and `k` is the
degree up to sign. That identification is not used.

Archimedean step: T3 `level_iff_dvd`.
-/

namespace QOU.QGeometricLanglands.RankOne

open Complex MathlibExt.PowersUpToTwist

/-- The `q`-local systems of rank one: maps `ℂˣ → ℂˣ` that are holomorphic. -/
def systems : Subgroup (ℂˣ → ℂˣ) where
  carrier := {f | ∃ F : ℂ → ℂ, DifferentiableOn ℂ F {0}ᶜ ∧ ∀ z : ℂˣ, F z = f z}
  one_mem' := ⟨fun _ => 1, differentiableOn_const _, fun _ => rfl⟩
  mul_mem' := fun ⟨F, hF, e⟩ ⟨G, hG, e'⟩ =>
    ⟨fun z => F z * G z, hF.mul hG, fun z => by beta_reduce; rw [e, e']; rfl⟩
  inv_mem' := fun {f} ⟨F, hF, e⟩ =>
    ⟨fun z => (F z)⁻¹, hF.inv fun z hz => by
      rw [show z = (Units.mk0 z hz : ℂˣ) from rfl, e]; exact (f _).ne_zero,
      fun z => by beta_reduce; rw [e]; exact (Units.val_inv_eq_inv_val _).symm⟩

/-- The exponentials `exp (h z)` with `h` holomorphic on `ℂ ∖ {0}`. -/
def exponentials : Subgroup systems where
  carrier := {f | ∃ h : ℂ → ℂ, DifferentiableOn ℂ h {0}ᶜ ∧
    ∀ z : ℂˣ, ((f.1 z : ℂˣ) : ℂ) = exp (h z)}
  one_mem' := ⟨fun _ => 0, differentiableOn_const _, fun _ => exp_zero.symm⟩
  mul_mem' := fun ⟨h, hh, e⟩ ⟨h', hh', e'⟩ =>
    ⟨fun z => h z + h' z, hh.add hh', fun z => by rw [exp_add, ← e, ← e']; rfl⟩
  inv_mem' := fun ⟨h, hh, e⟩ =>
    ⟨fun z => -h z, hh.neg, fun z => by
      rw [exp_neg, ← e]; exact Units.val_inv_eq_inv_val _⟩

/-- The shift `f ↦ f (q z)`. -/
def shift (q : ℂˣ) : systems →* systems where
  toFun f := ⟨fun z => f.1 (q * z), by
    obtain ⟨F, hF, e⟩ := f.2
    refine ⟨fun z => F (q * z), hF.comp (differentiableOn_id.const_mul _) fun z hz =>
      mul_ne_zero q.ne_zero hz, fun z => ?_⟩
    beta_reduce
    rw [← Units.val_mul, e]⟩
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The system `z`. -/
def coordinate : systems := ⟨fun z => z, id, differentiableOn_id, fun _ => rfl⟩

-- Ref: [baranovsky-ginzburg1996] (gauge classes of `q`-difference equations and bundles)
/-- **The Kummer filtration in rank one.** Every system is `z ^ k * exp (h z)` with a unique integer
`k`. It is gauge equivalent to an `n`-th power exactly when `n` divides `k`, and the systems of
level `n` all have level `m` exactly when `m` divides `n`. -/
theorem level_iff_dvd (q : ℂˣ) :
    (∀ f, ∃! k : ℤ, ∃ d ∈ exponentials, f = coordinate ^ k * d) ∧
    (∀ n : ℕ, n ≠ 0 → ∀ (k : ℤ), ∀ d ∈ exponentials,
      IsPowerUpToTwist (shift q) n (coordinate ^ k * d) ↔ (n : ℤ) ∣ k) ∧
    ∀ m n : ℕ, m ≠ 0 → n ≠ 0 →
      ((∀ f, IsPowerUpToTwist (shift q) n f → IsPowerUpToTwist (shift q) m f) ↔ m ∣ n) := by
  refine TwistDegree.degree_and_levels (D := exponentials) ?_
  exact {
    exists_eq f := by
      obtain ⟨F, hF, e⟩ := f.2
      obtain ⟨k, h, hh, e'⟩ := exists_zpow_mul_exp hF fun z hz => by
        rw [show z = (Units.mk0 z hz : ℂˣ) from rfl, e]; exact (f.1 _).ne_zero
      refine ⟨k, (coordinate ^ k)⁻¹ * f, ⟨h, hh, fun z => ?_⟩, by rw [mul_inv_cancel_left]⟩
      have h1 : ((((coordinate ^ k)⁻¹ * f : systems) : ℂˣ → ℂˣ) z) = (z ^ k)⁻¹ * f.1 z := rfl
      rw [h1, Units.val_mul, ← e, e' z z.ne_zero, Units.val_inv_eq_inv_val,
        Units.val_zpow_eq_zpow_val, inv_mul_cancel_left₀ (zpow_ne_zero k z.ne_zero)]
    eq_zero k := fun ⟨h, hh, e⟩ => eq_zero_of_zpow_eq_exp hh fun z hz => by
      have h1 := e (Units.mk0 z hz)
      have h2 : ((coordinate ^ k : systems) : ℂˣ → ℂˣ) (Units.mk0 z hz) = Units.mk0 z hz ^ k := rfl
      rwa [h2, Units.val_zpow_eq_zpow_val] at h1
    exists_pow n hn d := fun ⟨h, hh, e⟩ => by
      have hn' : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hn
      refine ⟨⟨fun z => Units.mk0 (exp (h z / n)) (exp_ne_zero _), fun z => exp (h z / n),
        (hh.div_const _).cexp, fun _ => rfl⟩, ⟨fun z => h z / n, hh.div_const _, fun _ => rfl⟩, ?_⟩
      refine Subtype.ext (funext fun z => Units.ext ?_)
      rw [e]
      change exp (h z / n) ^ n = _
      rw [← exp_nat_mul, mul_div_cancel₀ _ hn']
    map_mem d := fun ⟨h, hh, e⟩ =>
      ⟨fun z => h (q * z), hh.comp (differentiableOn_id.const_mul _) fun z hz =>
        mul_ne_zero q.ne_zero hz, fun z => e (q * z)⟩
    map_div_mem := ⟨fun _ => log q, differentiableOn_const _, fun z => by
      rw [exp_log q.ne_zero]
      change ((q * z * z⁻¹ : ℂˣ) : ℂ) = q
      rw [mul_inv_cancel_right]⟩ }

/-- **The perpetual obstruction in rank one.** A system of degree `k ≠ 0` has a level only for the divisors of `k`. So the set of
its levels is finite, and it fails every level above `|k|`. A system has every level exactly when its degree is `0`. -/
theorem perpetual_obstruction (q : ℂˣ) (k : ℤ) (d : systems) (hd : d ∈ exponentials) :
    (k ≠ 0 → {n : ℕ | n ≠ 0 ∧ IsPowerUpToTwist (shift q) n (coordinate ^ k * d)}.Finite ∧
      ∀ n : ℕ, k.natAbs < n → ¬ IsPowerUpToTwist (shift q) n (coordinate ^ k * d)) ∧
    ((∀ n : ℕ, n ≠ 0 → IsPowerUpToTwist (shift q) n (coordinate ^ k * d)) ↔ k = 0) := by
  have key := (level_iff_dvd q).2.1
  have big : k ≠ 0 → ∀ n : ℕ, k.natAbs < n → ¬ IsPowerUpToTwist (shift q) n (coordinate ^ k * d) := fun hk n hn h =>
    absurd (Nat.le_of_dvd (Int.natAbs_pos.2 hk) (Int.natCast_dvd.1 ((key n (by omega) k d hd).1 h))) (by omega)
  refine ⟨fun hk => ⟨(Set.finite_Iic k.natAbs).subset fun n hn => not_lt.1 fun h => big hk n h hn.2, big hk⟩,
    fun h => ?_, fun h n hn => (key n hn k d hd).2 (h ▸ dvd_zero _)⟩
  by_contra hk
  exact big hk (k.natAbs + 1) (by omega) (h _ (by omega))

end QOU.QGeometricLanglands.RankOne
