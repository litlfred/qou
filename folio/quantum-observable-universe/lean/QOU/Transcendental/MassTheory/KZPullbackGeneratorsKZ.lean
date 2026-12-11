import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ.ImageQuad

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
(`KZHolonomy.kzBraidRep`).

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

The earlier steps of this file are a chain of modules under `KZPullbackGeneratorsKZ/`, one
archimedean step each (issue #12834).

Archimedean step: T1 image_braid_of_common
-/

namespace QOU.Mass.KZPullbackKZ

open QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.MathlibExt.OcneanuTrace _root_.KZHolonomy
open QOU.MathlibExt.Braid

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ) (t : ℝ)
/-- **Option C made precise:** with one conjugator for both generators, the images braid. -/
theorem image_braid_of_common (u : KZMat3ˣ)
    (h0 : φ (T.g (ι 0)) = ↑u * kzGen3 c t 0 * ↑u⁻¹)
    (h1 : φ (T.g (ι 1)) = ↑u * kzGen3 c t 1 * ↑u⁻¹) :
    φ (T.g (ι 0)) * φ (T.g (ι 1)) * φ (T.g (ι 0)) =
      φ (T.g (ι 1)) * φ (T.g (ι 0)) * φ (T.g (ι 1)) := by
  rw [h0, h1]
  exact KZPullbackGenerators.common_unit_conj_braid (kzGen3_braid c t) u

end QOU.Mass.KZPullbackKZ
