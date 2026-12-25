import QOU.BraidsAndKnots.LinkCarrier
import QOU.MassTheory.MTower.CableTrap

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Hecke / Ocneanu Markov trace on `LinkCarrier.Braid m`

Register: `computations/probes/mtower/briefs/f14f_b3_bridge_hecke_register.md` (item 3).

Reuses `QOU.MTower.CableTrap` unchanged: `HeckeGens s h` (generators `s 1, s 2, …` with far commutation, braid and
Hecke relation `sᵢ² = h sᵢ + 1`), the subalgebras `S s k = ⟨s 1, …, s (k−1)⟩` and `MarkovTower s z` (a trace `τ`
with Ocneanu conditional expectations, `E k (a sₖ b) = z (a b)` for `a, b ∈ S s k`).

* `heckeUnit`: `sᵢ` is a unit with inverse `sᵢ − h`.
* `toHecke m : Braid m →* Aˣ`, `σᵢ ↦ s (i + 1)`; `toHecke_stab` (compatible with adding a strand) and
  `toHecke_mem` (the image lies in `S s (m + 1)`).
* `MarkovTower.toMarkovTrace`: `tr_m b = τ (toHecke m b)` is a `LinkCarrier.MarkovTrace` with `z₊ = z`,
  `z₋ = z − h`.
* `heckeInv_eq_of_markovEquiv`: for every corpus Markov tower and units `λ, μ` with `λ z μ = 1 = λ⁻¹ (z − h) μ`,
  the normalised Hecke invariant is constant on Markov classes, hence a function on `BraidClosure` — a link
  invariant, by Markov's theorem (`GeomBraid.markovTheorem_linkTypes`).
-/

namespace QOU.LinkCarrier

open QOU.MTower.CableTrap

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {s : ℕ → A} {h z : K}

/-- `sᵢ` (`i ≥ 1`) is invertible, with inverse `sᵢ − h`. -/
def heckeUnit (G : HeckeGens s h) (i : ℕ) (hi : 1 ≤ i) : Aˣ where
  val := s i
  inv := s i - algebraMap K A h
  val_inv := by
    rw [mul_sub, G.hecke i hi, Algebra.smul_def, ← Algebra.commutes]; abel
  inv_val := by
    rw [sub_mul, G.hecke i hi, Algebra.smul_def]; abel

@[simp] theorem heckeUnit_val (G : HeckeGens s h) (i : ℕ) (hi : 1 ≤ i) :
    ((heckeUnit G i hi : Aˣ) : A) = s i := rfl

@[simp] theorem heckeUnit_inv (G : HeckeGens s h) (i : ℕ) (hi : 1 ≤ i) :
    (((heckeUnit G i hi)⁻¹ : Aˣ) : A) = s i - algebraMap K A h := rfl

/-- The braid representation `σᵢ ↦ s (i + 1)`. -/
def toHecke (G : HeckeGens s h) (m : ℕ) : Braid m →* Aˣ :=
  lift (fun i => heckeUnit G (i.val + 1) (Nat.le_add_left 1 _))
    (fun i j hij => Units.ext (by
      simp only [Units.val_mul, heckeUnit_val]
      rw [← hij]; exact G.braid _ (Nat.le_add_left 1 _)))
    (fun i j hij => Units.ext (by
      simp only [Units.val_mul, heckeUnit_val]
      exact G.far _ _ (Nat.le_add_left 1 _) (by omega)))

@[simp] theorem toHecke_σ (G : HeckeGens s h) {m : ℕ} (i : Fin m) :
    ((toHecke G m (σ i) : Aˣ) : A) = s (i.val + 1) := by
  rw [toHecke, lift_σ]; rfl

@[simp] theorem toHecke_σ_inv (G : HeckeGens s h) {m : ℕ} (i : Fin m) :
    (((toHecke G m (σ i))⁻¹ : Aˣ) : A) = s (i.val + 1) - algebraMap K A h := by
  rw [toHecke, lift_σ]; rfl

theorem toHecke_stab (G : HeckeGens s h) (m : ℕ) : (toHecke G (m + 1)).comp (stab m) = toHecke G m :=
  hom_ext fun i => Units.ext (by rw [MonoidHom.comp_apply, stab_σ, toHecke_σ, toHecke_σ]; rfl)

theorem toHecke_stab_apply (G : HeckeGens s h) (m : ℕ) (b : Braid m) :
    toHecke G (m + 1) (stab m b) = toHecke G m b :=
  DFunLike.congr_fun (toHecke_stab G m) b

/-- The image of `Braid m`, and of inverses, lies in `S s (m + 1)`. -/
theorem toHecke_mem (G : HeckeGens s h) (m : ℕ) (b : Braid m) :
    ((toHecke G m b : Aˣ) : A) ∈ S (K := K) s (m + 1) ∧ (((toHecke G m b)⁻¹ : Aˣ) : A) ∈ S (K := K) s (m + 1) := by
  induction b using QuotientGroup.induction_on with
  | H x =>
    induction x using FreeGroup.induction_on with
    | one => simp only [QuotientGroup.mk_one, map_one, inv_one, Units.val_one]; exact ⟨one_mem _, one_mem _⟩
    | of i =>
      have hi : (i.val + 1) < m + 1 := by omega
      have hs : s (i.val + 1) ∈ S (K := K) s (m + 1) := s_mem (Nat.le_add_left 1 _) hi
      rw [show (QuotientGroup.mk (FreeGroup.of i) : Braid m) = σ i from rfl, toHecke_σ_inv, toHecke_σ]
      exact ⟨hs, sub_mem hs (Subalgebra.algebraMap_mem _ h)⟩
    | inv_of x ih =>
      rw [QuotientGroup.mk_inv, map_inv, inv_inv]
      exact ⟨ih.2, ih.1⟩
    | mul x y hx hy =>
      rw [QuotientGroup.mk_mul, map_mul, mul_inv_rev, Units.val_mul, Units.val_mul]
      exact ⟨mul_mem hx.1 hy.1, mul_mem hy.2 hx.2⟩

/-- **The Hecke / Ocneanu Markov trace on the braid groups**, from any corpus Markov tower. -/
def toMarkovTrace (G : HeckeGens s h) (M : MarkovTower s z) : MarkovTrace K where
  tr m b := M.τ ((toHecke G m b : Aˣ) : A)
  conj m g b := by
    simp only [map_mul, map_inv, Units.val_mul]
    rw [M.cyc, ← mul_assoc, Units.inv_mul, one_mul]
  zp := z
  zm := z - h
  stab_pos m b := by
    simp only [map_mul, toHecke_stab_apply, σlast, Units.val_mul, toHecke_σ, Fin.val_last]
    have hx := (toHecke_mem G m b).1
    have e := M.markov (m + 1) _ 1 hx (one_mem _)
    rw [mul_one, mul_one] at e
    rw [← M.tauE (m + 1), e, map_smul, smul_eq_mul]
  stab_neg m b := by
    simp only [map_mul, map_inv, toHecke_stab_apply, σlast, Units.val_mul, toHecke_σ_inv, Fin.val_last]
    have hx := (toHecke_mem G m b).1
    have e := M.markov (m + 1) _ 1 hx (one_mem _)
    rw [mul_one, mul_one] at e
    rw [mul_sub, map_sub, ← M.tauE (m + 1) (_ * s (m + 1)), e, map_smul, smul_eq_mul,
      ← Algebra.commutes, ← Algebra.smul_def, map_smul, smul_eq_mul]
    ring

/-- **Every corpus Markov tower gives a function on `BraidClosure`**: the normalised Hecke invariant is constant on
Markov classes. -/
theorem heckeInv_eq_of_markovEquiv (G : HeckeGens s h) (M : MarkovTower s z) (lam mu : Kˣ)
    (h1 : (lam : K) * z * mu = 1) (h2 : ((lam⁻¹ : Kˣ) : K) * (z - h) * mu = 1) {a b : AnyBraid}
    (hab : MarkovEquiv a b) :
    (toMarkovTrace G M).inv lam mu a = (toMarkovTrace G M).inv lam mu b :=
  (toMarkovTrace G M).inv_eq_of_markovEquiv lam mu h1 h2 hab

end QOU.LinkCarrier
