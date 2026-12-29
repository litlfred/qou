import BraidKnotOctonion.BlockCenter
import BraidKnotOctonion.HeckeSpecialization
import HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge
import HeckeTemperleyLieb.HeckeRegularRep
import MathlibExt.SemilinearActionCenter
import QOU.BringsSurface.HqBiFiltration.BiFiltration

/-!
# The bar involution and the braid action on the cells `H_q^{(n,K)}`

`H` is the Hecke algebra `H_{n+1}(q)`, `bar` its bar involution (`T_i ↦ T_i⁻¹`, semilinear for an involution
`τ` of the scalars with `τ q = q⁻¹`). Over any commutative ring in which `q − q⁻¹` is not a zero divisor:

* `bar_mul_generator_iff`: `bar (T_i x) = T_i bar(x)` holds only for `x = 0`.
* `bar_conj_generators_iff`: `bar (T_i x T_i⁻¹) = T_i bar(x) T_i⁻¹` holds for all `i` exactly when `x` is central.
* `stratum_conj_iff`: on a stratum of a bi-filtration by a central idempotent `e`, bar commutes with conjugation by the
  generators exactly when every element of the stratum is `e z` with `z` central.

For a braid word `β` with mirror `β̄` (every crossing reversed): `bar (β x) = β̄ bar(x)` and
`bar (β x β⁻¹) = β̄ bar(x) β̄⁻¹`, for all `x` (`bar_braid_mul`, `bar_braid_conj`).

If moreover `[k]_Q`, `Q = q²`, is a unit for `1 ≤ k ≤ n + 1`, then `H` is the product of its blocks, and for the block of a
partition `λ` of `n + 1`:

* `block_conj_iff_scalar`: bar commutes with conjugation at an element of the block exactly when it is a multiple of `e_λ`.
* `block_conj_iff_row_or_column`: over a nontrivial ring, it does so on the whole block exactly when `λ` is one row or one column.
* `joint_galois_braid_cells`: the statements together.

A change of coefficients `T_w ↦ T_w` commutes with both actions (`heckeMap_braid_mul`, `heckeMap_braid_conj`).

LaTeX label: `thm:joint-galois-braid-cells`
-/

namespace QOU.BringsSurface.JointGaloisBraidCells

open HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge QOU.SchurWeyl QOU.AlgebraicSubstrate.HqBiFiltration

section Ring

variable {K : Type*} [CommRing K] {q qi : K} {n : ℕ}

/-- The action of a braid word on `H_{n+1}(q)`: the generator `σ_i` goes to the unit `T_i`. -/
def braidUnit (hqi : q * qi = 1) : FreeGroup (Fin n) →* (Hecke K q qi n)ˣ := FreeGroup.lift (Hecke.σUnit K q qi n hqi)

/-- The mirror word: every crossing `σ_i` is replaced by `σ_i⁻¹`. -/
def mirror : FreeGroup (Fin n) →* FreeGroup (Fin n) := FreeGroup.lift fun i => (FreeGroup.of i)⁻¹

/-- An element of `K` that is not a zero divisor is not a zero divisor on the free module `H_{n+1}(q)`. -/
theorem smul_eq_zero_hecke {c : K} (hc : c ∈ nonZeroDivisors K) (x : Hecke K q qi n) (h : c • x = 0) : x = 0 := by
  have hb := HeckeCoset.stdBasisAny q qi n
  apply hb.repr.injective
  ext w
  have h1 := congrArg (fun y => hb.repr y w) h
  simp only [map_smul, map_zero, Finsupp.smul_apply, Finsupp.zero_apply, smul_eq_mul] at h1
  rw [map_zero, Finsupp.zero_apply]
  exact (mem_nonZeroDivisors_iff.mp hc).1 _ h1

section Coefficients

variable {S : Type*} [CommRing S] (φ : K →+* S)

/-- A change of coefficients sends the image of a braid word to the image of the same word. -/
theorem heckeMap_braidUnit (hqi : q * qi = 1) (hqi' : φ q * φ qi = 1) (w : FreeGroup (Fin n)) :
    Units.map (HeckeSpecialization.heckeMap φ q qi n : Hecke K q qi n →* Hecke S (φ q) (φ qi) n) (braidUnit hqi w) =
      braidUnit hqi' w := by
  have h : (Units.map (HeckeSpecialization.heckeMap φ q qi n : Hecke K q qi n →* Hecke S (φ q) (φ qi) n)).comp
      (braidUnit hqi) = braidUnit hqi' := by
    ext i
    simp only [MonoidHom.comp_apply, braidUnit, FreeGroup.lift_apply_of]
    exact HeckeSpecialization.heckeMap_σ φ q qi n i
  exact DFunLike.congr_fun h w

/-- **Coefficients, multiplication.** A map of coefficients `K → S`, applied to the coefficients of the `T_w`, commutes
with multiplication by every braid word. -/
theorem heckeMap_braid_mul (hqi : q * qi = 1) (hqi' : φ q * φ qi = 1) (w : FreeGroup (Fin n)) (x : Hecke K q qi n) :
    HeckeSpecialization.heckeMap φ q qi n (braidUnit hqi w * x) =
      (braidUnit hqi' w : Hecke S (φ q) (φ qi) n) * HeckeSpecialization.heckeMap φ q qi n x := by
  rw [map_mul, ← heckeMap_braidUnit φ hqi hqi' w]
  rfl

/-- **Coefficients, conjugation.** It also commutes with conjugation by every braid word. -/
theorem heckeMap_braid_conj (hqi : q * qi = 1) (hqi' : φ q * φ qi = 1) (w : FreeGroup (Fin n)) (x : Hecke K q qi n) :
    HeckeSpecialization.heckeMap φ q qi n (braidUnit hqi w * x * ↑(braidUnit hqi w)⁻¹) =
      braidUnit hqi' w * HeckeSpecialization.heckeMap φ q qi n x * ↑(braidUnit hqi' w)⁻¹ := by
  rw [← heckeMap_braidUnit φ hqi hqi' w]
  exact SemilinearActionCenter.map_unit_conj _ _ x

end Coefficients

variable (hqi : q * qi = 1) (τ : K →+* K) (hτ : Function.Involutive τ) (hτq : τ q = qi) (hτqi : τ qi = q)

theorem sigma_mul_self (i : Fin n) :
    (Hecke.σUnit K q qi n hqi i : Hecke K q qi n) * Hecke.σUnit K q qi n hqi i =
      (q - qi) • (Hecke.σUnit K q qi n hqi i : Hecke K q qi n) + 1 :=
  Hecke.σ_quadratic_qou K q qi n hqi i

/-- Bar sends the image of a braid word to the image of its mirror. -/
theorem bar_braidUnit (w : FreeGroup (Fin n)) :
    Units.map (heckeBarRingHom hqi τ hτq hτqi n : Hecke K q qi n →* Hecke K q qi n) (braidUnit hqi w) =
      braidUnit hqi (mirror w) := by
  have h : (Units.map (heckeBarRingHom hqi τ hτq hτqi n : Hecke K q qi n →* Hecke K q qi n)).comp (braidUnit hqi) =
      (braidUnit hqi).comp mirror := by
    ext i
    simp only [MonoidHom.comp_apply, braidUnit, mirror, FreeGroup.lift_apply_of, map_inv]
    exact hecke_bar_ring_hom_sigma hqi τ hτq hτqi n i
  exact DFunLike.congr_fun h w

/-- **The general law for multiplication:** `bar (β x) = β̄ bar(x)`, with `β̄` the mirror of `β`. -/
theorem bar_braid_mul (w : FreeGroup (Fin n)) (x : Hecke K q qi n) :
    heckeBarRingHom hqi τ hτq hτqi n (braidUnit hqi w * x) =
      braidUnit hqi (mirror w) * heckeBarRingHom hqi τ hτq hτqi n x := by
  rw [map_mul, ← bar_braidUnit hqi τ hτq hτqi w]
  rfl

/-- **The general law for conjugation:** `bar (β x β⁻¹) = β̄ bar(x) β̄⁻¹`. -/
theorem bar_braid_conj (w : FreeGroup (Fin n)) (x : Hecke K q qi n) :
    heckeBarRingHom hqi τ hτq hτqi n (braidUnit hqi w * x * ↑(braidUnit hqi w)⁻¹) =
      braidUnit hqi (mirror w) * heckeBarRingHom hqi τ hτq hτqi n x * ↑(braidUnit hqi (mirror w))⁻¹ := by
  rw [← bar_braidUnit hqi τ hτq hτqi w]
  exact SemilinearActionCenter.map_unit_conj _ _ x

include hτ

/-- **Multiplication.** `bar (T_i x) = T_i bar(x)` holds only at `x = 0`. -/
theorem bar_mul_generator_iff (hc : q - qi ∈ nonZeroDivisors K) (i : Fin n) (x : Hecke K q qi n) :
    heckeBarRingHom hqi τ hτq hτqi n (Hecke.σ K q qi n i * x) =
      Hecke.σ K q qi n i * heckeBarRingHom hqi τ hτq hτqi n x ↔ x = 0 :=
  SemilinearActionCenter.mul_commutes_iff _ (q - qi)
    (hecke_bar_ring_hom_involutive hqi τ hτ hτq hτqi n).injective (smul_eq_zero_hecke hc)
    (u := Hecke.σUnit K q qi n hqi i) (hecke_bar_ring_hom_sigma hqi τ hτq hτqi n i)
    (sigma_mul_self hqi i) x

/-- **Conjugation.** `bar (T_i x T_i⁻¹) = T_i bar(x) T_i⁻¹` holds for every `i` exactly when `x` is central. -/
theorem bar_conj_generators_iff (hc : q - qi ∈ nonZeroDivisors K) (x : Hecke K q qi n) :
    (∀ i, heckeBarRingHom hqi τ hτq hτqi n (Hecke.σ K q qi n i * x * Hecke.σInv K q qi n i) =
      Hecke.σ K q qi n i * heckeBarRingHom hqi τ hτq hτqi n x * Hecke.σInv K q qi n i) ↔
      x ∈ Subalgebra.center K (Hecke K q qi n) :=
  SemilinearActionCenter.conj_commutes_iff _ (Hecke.σUnit K q qi n hqi) (q - qi)
    (hecke_bar_ring_hom_involutive hqi τ hτ hτq hτqi n).injective (smul_eq_zero_hecke hc)
    (hecke_bar_ring_hom_sigma hqi τ hτq hτqi n) (sigma_mul_self hqi)
    (HeckeInclusion.adjoin_range_σ_eq_top K q qi n) x

/-- **The strata.** For a bi-filtration by a central idempotent `e` with any depth filtration: bar commutes with
conjugation by the generators on the stratum `H_q^{(m,K)}` exactly when every element of the stratum is
`e z` with `z` central. -/
theorem stratum_conj_iff (hc : q - qi ∈ nonZeroDivisors K) (F : BiFiltration (Hecke K q qi n))
    (he : F.e ∈ Subalgebra.center K (Hecke K q qi n)) (m : ℕ) :
    (∀ x ∈ F.stratum m, ∀ i,
      heckeBarRingHom hqi τ hτq hτqi n (Hecke.σ K q qi n i * x * Hecke.σInv K q qi n i) =
        Hecke.σ K q qi n i * heckeBarRingHom hqi τ hτq hτqi n x * Hecke.σInv K q qi n i) ↔
      ∀ x ∈ F.stratum m, ∃ z ∈ Subalgebra.center K (Hecke K q qi n), x = F.e * z :=
  forall₂_congr fun x hx =>
    (bar_conj_generators_iff hqi τ hτ hτq hτqi hc x).trans
      (SemilinearActionCenter.mem_center_iff_exists he hx.2 F.e_idem)

/-- **Multiplication on the strata.** Bar commutes with multiplication by a generator on a stratum only when the
stratum has no nonzero element. -/
theorem stratum_mul_iff (hc : q - qi ∈ nonZeroDivisors K) (F : BiFiltration (Hecke K q qi n)) (m : ℕ) (i : Fin n) :
    (∀ x ∈ F.stratum m, heckeBarRingHom hqi τ hτq hτqi n (Hecke.σ K q qi n i * x) =
      Hecke.σ K q qi n i * heckeBarRingHom hqi τ hτq hτqi n x) ↔ ∀ x ∈ F.stratum m, x = 0 :=
  forall₂_congr fun x _ => bar_mul_generator_iff hqi τ hτ hτq hτqi hc i x

end Ring

section Blocks

open QOU.SchurWeyl.UniformSplitting QOU.SchurWeyl.HashBlock QOU.Mathlib

variable {K : Type*} [CommRing K] {q : Kˣ} {n : ℕ} (h : QIntUnits q (n + 1))
  (τ : K →+* K) (hτ : Function.Involutive τ) (hτq : τ q = (q⁻¹ : Kˣ)) (hτqi : τ (q⁻¹ : Kˣ) = q)
  (hc : (q : K) - (q⁻¹ : Kˣ) ∈ nonZeroDivisors K)

include hτ hc

/-- **One element of the block.** Bar commutes with conjugation by every generator at `x` exactly when `x` is a multiple
of `e_λ`. -/
theorem block_conj_iff_scalar {lam : Nat.Partition (n + 1)} {x : Hecke K q (q⁻¹ : Kˣ) n}
    (hx : blockIdem h lam * x * blockIdem h lam = x) :
    (∀ i, heckeBarRingHom (mul_inv_q q) τ hτq hτqi n (Hecke.σ K q (q⁻¹ : Kˣ) n i * x * Hecke.σInv K q (q⁻¹ : Kˣ) n i) =
      Hecke.σ K q (q⁻¹ : Kˣ) n i * heckeBarRingHom (mul_inv_q q) τ hτq hτqi n x * Hecke.σInv K q (q⁻¹ : Kˣ) n i) ↔
      ∃ c : K, x = c • blockIdem h lam :=
  (bar_conj_generators_iff _ τ hτ hτq hτqi hc x).trans (BlockCenter.block_mem_center_iff_scalar h hx)

/-- **The whole block.** Bar commutes with conjugation by the generators on all of `e_λ H` exactly when `λ` is one row
or one column. -/
theorem block_conj_iff_row_or_column [Nontrivial K] (lam : Nat.Partition (n + 1)) :
    (∀ x, blockIdem h lam * x * blockIdem h lam = x → ∀ i,
      heckeBarRingHom (mul_inv_q q) τ hτq hτqi n (Hecke.σ K q (q⁻¹ : Kˣ) n i * x * Hecke.σInv K q (q⁻¹ : Kˣ) n i) =
        Hecke.σ K q (q⁻¹ : Kˣ) n i * heckeBarRingHom (mul_inv_q q) τ hτq hτqi n x * Hecke.σInv K q (q⁻¹ : Kˣ) n i) ↔
      (1, 0) ∉ partitionShape lam ∨ (0, 1) ∉ partitionShape lam :=
  (forall₂_congr fun x _ => bar_conj_generators_iff _ τ hτ hτq hτqi hc x).trans
    (BlockCenter.block_central_iff_row_or_column h lam)

/-- **The joint action on the cells of the Hecke algebra.** For the bar involution and the braid action:
(1) `bar (β x) = β̄ bar(x)`; (2) `bar (β x β⁻¹) = β̄ bar(x) β̄⁻¹`; (3) `bar` commutes with multiplication by a generator only
at `0`; (4) on the block of `λ`, `bar` commutes with conjugation by the generators at `x` exactly when `x` is a multiple of `e_λ`; (5) this holds
on the whole block exactly when `λ` is one row or one column; (6) for a ring homomorphism `φ` from `K`, the map `T_w ↦ T_w`,
`φ` on coefficients, commutes with multiplication and conjugation by every braid word; (7) any map `g` that sends a central `x` to a central
element commutes at `x` with conjugation by every braid word. -/
theorem joint_galois_braid_cells [Nontrivial K] :
    (∀ (w : FreeGroup (Fin n)) (x : Hecke K q (q⁻¹ : Kˣ) n),
      heckeBarRingHom (mul_inv_q q) τ hτq hτqi n (braidUnit (mul_inv_q q) w * x) =
        braidUnit (mul_inv_q q) (mirror w) * heckeBarRingHom (mul_inv_q q) τ hτq hτqi n x) ∧
    (∀ (w : FreeGroup (Fin n)) (x : Hecke K q (q⁻¹ : Kˣ) n),
      heckeBarRingHom (mul_inv_q q) τ hτq hτqi n (braidUnit (mul_inv_q q) w * x * ↑(braidUnit (mul_inv_q q) w)⁻¹) =
        braidUnit (mul_inv_q q) (mirror w) * heckeBarRingHom (mul_inv_q q) τ hτq hτqi n x *
          ↑(braidUnit (mul_inv_q q) (mirror w))⁻¹) ∧
    (∀ (i : Fin n) (x : Hecke K q (q⁻¹ : Kˣ) n),
      heckeBarRingHom (mul_inv_q q) τ hτq hτqi n (Hecke.σ K q (q⁻¹ : Kˣ) n i * x) =
        Hecke.σ K q (q⁻¹ : Kˣ) n i * heckeBarRingHom (mul_inv_q q) τ hτq hτqi n x ↔ x = 0) ∧
    (∀ (lam : Nat.Partition (n + 1)) (x : Hecke K q (q⁻¹ : Kˣ) n), blockIdem h lam * x * blockIdem h lam = x →
      ((∀ i, heckeBarRingHom (mul_inv_q q) τ hτq hτqi n
          (Hecke.σ K q (q⁻¹ : Kˣ) n i * x * Hecke.σInv K q (q⁻¹ : Kˣ) n i) =
        Hecke.σ K q (q⁻¹ : Kˣ) n i * heckeBarRingHom (mul_inv_q q) τ hτq hτqi n x * Hecke.σInv K q (q⁻¹ : Kˣ) n i) ↔
        ∃ c : K, x = c • blockIdem h lam)) ∧
    (∀ lam : Nat.Partition (n + 1),
      (∀ x, blockIdem h lam * x * blockIdem h lam = x → ∀ i,
        heckeBarRingHom (mul_inv_q q) τ hτq hτqi n (Hecke.σ K q (q⁻¹ : Kˣ) n i * x * Hecke.σInv K q (q⁻¹ : Kˣ) n i) =
          Hecke.σ K q (q⁻¹ : Kˣ) n i * heckeBarRingHom (mul_inv_q q) τ hτq hτqi n x * Hecke.σInv K q (q⁻¹ : Kˣ) n i) ↔
        (1, 0) ∉ partitionShape lam ∨ (0, 1) ∉ partitionShape lam) ∧
    (∀ {S : Type*} [CommRing S] (φ : K →+* S) (hφ : φ q * φ (q⁻¹ : Kˣ) = 1) (w : FreeGroup (Fin n))
        (x : Hecke K q (q⁻¹ : Kˣ) n),
      HeckeSpecialization.heckeMap φ q (q⁻¹ : Kˣ) n (braidUnit (mul_inv_q q) w * x) =
          braidUnit hφ w * HeckeSpecialization.heckeMap φ q (q⁻¹ : Kˣ) n x ∧
        HeckeSpecialization.heckeMap φ q (q⁻¹ : Kˣ) n
            (braidUnit (mul_inv_q q) w * x * ↑(braidUnit (mul_inv_q q) w)⁻¹) =
          braidUnit hφ w * HeckeSpecialization.heckeMap φ q (q⁻¹ : Kˣ) n x * ↑(braidUnit hφ w)⁻¹) ∧
    (∀ (g : Hecke K q (q⁻¹ : Kˣ) n → Hecke K q (q⁻¹ : Kˣ) n) (w : FreeGroup (Fin n)),
      ∀ x ∈ Subalgebra.center K (Hecke K q (q⁻¹ : Kˣ) n), g x ∈ Subalgebra.center K (Hecke K q (q⁻¹ : Kˣ) n) →
        g (braidUnit (mul_inv_q q) w * x * ↑(braidUnit (mul_inv_q q) w)⁻¹) =
          braidUnit (mul_inv_q q) w * g x * ↑(braidUnit (mul_inv_q q) w)⁻¹) :=
  ⟨bar_braid_mul _ τ hτq hτqi, bar_braid_conj _ τ hτq hτqi, bar_mul_generator_iff _ τ hτ hτq hτqi hc,
    fun _ _ hx => block_conj_iff_scalar h τ hτ hτq hτqi hc hx,
    block_conj_iff_row_or_column h τ hτ hτq hτqi hc,
    fun φ hφ w x => ⟨heckeMap_braid_mul φ _ hφ w x, heckeMap_braid_conj φ _ hφ w x⟩,
    fun g _ _ hx hg => SemilinearActionCenter.conj_commutes_of_mem_center g hx hg _⟩

end Blocks

end QOU.BringsSurface.JointGaloisBraidCells
