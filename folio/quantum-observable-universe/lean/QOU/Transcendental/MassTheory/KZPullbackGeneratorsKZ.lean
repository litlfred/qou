import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.MassTheory.KZPullbackHypothesis

/-!
# `KZPullbackGeneratorsKZ` — the `n = 3` KZ pull-back input, tied to the KZ monodromy

Owner ruling 2026-12-03/04 (issue #11169, bean `qou-undc`): strengthen `KZPullbackGenerators`.
That class asks only that each generator be conjugate to *some* element satisfying the Hecke
quadratic, which is equivalent to the quadratic itself (`KZPullbackGenerators.iff_quad`). The class
here names the actual comparison object: the monodromy of the `𝔰𝔩₂` Knizhnik–Zamolodchikov
connection on `V^{⊗3}`, `V = ℂ²`, at the real coupling `κ(t) = t / (2πi)`, `q = e^t`, through the
corpus's Kohno assembly:

    kzGen3 c t j = kzHeckeRep 2 c t (σ_j) = e^{2πiκc} · θ_κ(σ_j),      j = 0, 1,

where `θ_κ = kzBraidRep permRep κ c` is the KZ holonomy representation of `B₃`
(`QOU.Mass.KZHolonomy.kzBraidRep`).

**The hypothesis.** A ring map `φ : A → End(V^{⊗3})` carries each of the two Artin generators of
the substrate tower (tower indices `ι 0`, `ι 1`) to a conjugate of the corresponding KZ generator.
The coupling `t` is an input (`t = ln q₀` at the pin); nothing here derives it.

**What is derived (sorry-free).**
* `kzGen3_quad`: each KZ generator satisfies `K² = (q − q⁻¹)K + 1`, `q = e^t` (from the Hecke
  relation through the algebra map `kzHeckeRep`).
* `kzGen3_braid`: the two KZ generators satisfy the braid relation.
* `image_quad`: under the class, every `φ (T.g (ι j))` satisfies the same quadratic.
* `image_braid_of_common`: if the two conjugators can be taken equal (option C of `qou-undc`), the
  images satisfy the braid relation. With distinct conjugators this is not available, which is
  why the braid relation stays a separate input in `heckeMonodromy_of_kz`.

**What is not claimed.** No instance for the substrate tower is given; constructing a framework
connection whose monodromy realises `φ` is the open content (bean `qou-d0qq`). The class is
inhabited by the KZ tower itself (`φ` the identity on the KZ image), so it is not vacuous in the
sense of `KZPullbackGenerators`: what it constrains is which tower `T` and which `φ`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Theorem 1.2.8 and Remark 1.3.14 — KZ monodromy factors through `H_n(q)`; held copy `library/kohno1987-aif`.
-/

namespace QOU.Mass.KZPullbackKZ

open QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.MathlibExt.OcneanuTrace QOU.Mass.KZHolonomy
open QOU.MathlibExt.Braid

-- The operator norm used by `KohnoAssembly` to make `kzBraidRep` land in matrices.
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- `End(V^{⊗3})`, `V = ℂ²`, as matrices indexed by `Fin 3 → Fin 2`. -/
abbrev KZMat3 : Type := Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ

/-- The `j`-th KZ monodromy generator on three strands at coupling `κ(t)`, through `H₃(e^t)`. -/
noncomputable def kzGen3 (c : ℂ) (t : ℝ) (j : Fin 2) : KZMat3 :=
  kzHeckeRep 2 c t (Hecke.σ ℂ (qOf t) (qOf t)⁻¹ 2 j)

theorem kzGen3_eq (c : ℂ) (t : ℝ) (j : Fin 2) :
    kzGen3 c t j = kzScale c t • ((kzBraidRep permRep (kappa t) c (σ j) :
      (Matrix (Fin (2 + 1) → Fin 2) (Fin (2 + 1) → Fin 2) ℂ)ˣ) :
      Matrix (Fin (2 + 1) → Fin 2) (Fin (2 + 1) → Fin 2) ℂ) :=
  kzHeckeRep_σ c t j

/-- **The KZ generators satisfy the Hecke quadratic**, `q = e^t`. -/
theorem kzGen3_quad (c : ℂ) (t : ℝ) (j : Fin 2) :
    kzGen3 c t j * kzGen3 c t j = (qOf t - (qOf t)⁻¹) • kzGen3 c t j + 1 := by
  have h := Hecke.σ_quadratic_qou (K := ℂ) (q := qOf t) (qi := (qOf t)⁻¹) (n := 2)
    (mul_inv_cancel₀ (qOf_ne_zero t)) j
  have h' := congrArg (kzHeckeRep 2 c t) h
  simpa only [kzGen3, map_mul, map_add, map_smul, map_one] using h'

/-- **The two KZ generators satisfy the braid relation.** -/
theorem kzGen3_braid (c : ℂ) (t : ℝ) :
    kzGen3 c t 0 * kzGen3 c t 1 * kzGen3 c t 0 = kzGen3 c t 1 * kzGen3 c t 0 * kzGen3 c t 1 := by
  have h := Hecke.σ_braid (K := ℂ) (q := qOf t) (qi := (qOf t)⁻¹) (n := 2) 0 (by norm_num)
  have h' := congrArg (kzHeckeRep 2 c t) h
  simpa only [kzGen3, map_mul] using h'

/-- **Dependent conjecture (`n = 3`, strengthened).** A ring map `φ` sends each Artin generator of
the substrate tower to a conjugate of the KZ monodromy generator at coupling `κ(t)`. -/
class KZPullbackGeneratorsKZ {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ) (t : ℝ) : Prop where
  /-- Each generator's image is conjugate to the KZ monodromy generator. -/
  conj_kz : ∀ j : Fin 2, ∃ u : KZMat3ˣ, φ (T.g (ι j)) = ↑u * kzGen3 c t j * ↑u⁻¹

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ) (t : ℝ)

/-- **Derived:** each generator image satisfies the Hecke quadratic with `q = e^t`. -/
theorem image_quad [KZPullbackGeneratorsKZ T φ ι c t] (j : Fin 2) :
    φ (T.g (ι j)) * φ (T.g (ι j)) = (qOf t - (qOf t)⁻¹) • φ (T.g (ι j)) + 1 := by
  obtain ⟨u, hu⟩ := KZPullbackGeneratorsKZ.conj_kz (T := T) (φ := φ) (ι := ι) (c := c) (t := t) j
  rw [hu]
  exact KZPullbackGenerators.quad_of_conj (kzGen3_quad c t j) u

/-- **Option C made precise:** with one conjugator for both generators, the images braid. -/
theorem image_braid_of_common (u : KZMat3ˣ)
    (h0 : φ (T.g (ι 0)) = ↑u * kzGen3 c t 0 * ↑u⁻¹)
    (h1 : φ (T.g (ι 1)) = ↑u * kzGen3 c t 1 * ↑u⁻¹) :
    φ (T.g (ι 0)) * φ (T.g (ι 1)) * φ (T.g (ι 0)) =
      φ (T.g (ι 1)) * φ (T.g (ι 0)) * φ (T.g (ι 1)) := by
  rw [h0, h1]
  exact KZPullbackGenerators.common_unit_conj_braid (kzGen3_braid c t) u

end QOU.Mass.KZPullbackKZ
