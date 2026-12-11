import Mathlib.RepresentationTheory.Invariants
import Mathlib.RepresentationTheory.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Projection
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Algebra.CharP.Algebra
import QOU.Core.BringSpectralSunset

/-!
# The selection rule for triple overlaps, derived (Schur by averaging)

Owner ruling 2026-12-11 ("Formalise now"), block `prop:bring-spectral-sunset-selection`. The
older `QOU.Transcendental.Brings.SpectralSunset.TypedCut` carries the selection rule
`C_{abc} = 0` as a structure field. This module **derives** it.

## The argument

Ring first (`qou-lean-rules` §7c). Let `k` be a commutative ring in which `|G|` is invertible,
let a finite group `G` act linearly on three `k`-modules `Va, Vb, Vc`, and let
`T : Va × Vb × Vc → k` be a `G`-invariant trilinear form (for the sunset, `T(u, v, w) = ∫ u v w`,
invariant because the isometries preserve the measure). For the character criterion `k` is in
addition an integral domain of characteristic zero and `Va, Vb, Vc` are free of finite rank; a
field of characteristic zero with finite-dimensional spaces is the special case.

* `trilinear_eq_zero_of_invariants_bot`: if `(Va ⊗ Vb ⊗ Vc)^G = 0` then `T = 0`. Proof: `T`
  is a linear form on the tensor product; averaging over `G` does not change its value, and the
  average lands in the invariants.
* `trace_averageMap_tprod`: the trace of the averaging projection on `Va ⊗ Vb ⊗ Vc` is
  `|G|⁻¹ Σ_g χ_a(g) χ_b(g) χ_c(g)`; `finrank_invariants_tprod`: when the invariants and the
  kernel of the projection are free (automatic over a field), this is the rank of
  `(Va ⊗ Vb ⊗ Vc)^G`, the multiplicity `N` of the trivial type.
* `invariants_eq_bot_of_char_avg`, `trilinear_eq_zero_of_char_avg`: so `T = 0` whenever that
  character average vanishes. This is the "`N(ρ_a, ρ_b, ρ_c) = 0` forces `C_{abc} = 0`" half of
  the rule. The dimension count runs in the fraction field (`eq_zero_of_isIdempotentElem_trace`:
  an idempotent of trace zero on a free module of finite rank over a domain of characteristic
  zero is zero), so no field enters the statement.
* `trilinear_eq_zero_of_parity`: if a group element acts on `Va, Vb, Vc` by signs `ε_a, ε_b, ε_c`
  with `ε_a ε_b ε_c = −1`, then `T = 0`. This is the reflection-parity half.
* `integral_selection`: the same for `T(u, v, w) = ∫ u v w` on a commutative algebra of
  functions on which `G` acts by algebra automorphisms preserving the linear functional `∫`.
* `SchurTypedCut` / `SchurTypedCut.toTypedCut`: a typed cut whose triple products are the actual
  integrals `∫ φ_a φ_b φ_c` of modes lying in `G`-stable typed subspaces; its selection rule is
  a theorem, so the older `TypedCut` (and `sunset_by_type`) applies with no assumed field.

## What remains cited

That the isometry group `S₅ × C₂` of Bring's surface acts on `L²(B)` preserving the Riemannian
measure, and that the typed eigenspaces have characters `m·χ_ρ` for the character table of
`S₅` used in `BringTripleSelection.lean`, are inputs, not formalised (no Riemannian surface
`B` exists in Mathlib). Given them, `N(ρ_a, ρ_b, ρ_c) = 0` makes the character average of the
three typed subspaces vanish, which is the hypothesis `charAvg_forbidden`.
-/

namespace QOU.Brings.SchurSelection

open TensorProduct Representation

/-! ## Idempotents of trace zero

Over an integral domain of characteristic zero, an idempotent endomorphism of a free module of
finite rank with trace zero is zero. The rank of its image is computed in the fraction field,
where trace equals rank for a projection. -/

section Idempotent

variable {k : Type*} [CommRing k] [IsDomain k] [CharZero k]

/-- An idempotent square matrix of trace zero over a domain of characteristic zero is zero. -/
theorem matrix_eq_zero_of_isIdempotent_trace {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι k) (hA : A * A = A) (htr : A.trace = 0) : A = 0 := by
  have hinj : Function.Injective (algebraMap k (FractionRing k)) :=
    IsFractionRing.injective k (FractionRing k)
  haveI : CharZero (FractionRing k) := charZero_of_injective_algebraMap hinj
  set B : Matrix ι ι (FractionRing k) := A.map (algebraMap k (FractionRing k)) with hBdef
  have hB : B * B = B := by rw [hBdef, ← Matrix.map_mul, hA]
  have htrB : B.trace = 0 := by
    have : B.trace = algebraMap k (FractionRing k) A.trace := by
      simp [hBdef, Matrix.trace, map_sum]
    rw [this, htr, map_zero]
  set f := Matrix.toLin' B with hfdef
  have hf : IsIdempotentElem f := by
    show f * f = f
    rw [Module.End.mul_eq_comp, hfdef, ← Matrix.toLin'_mul, hB]
  have htf : LinearMap.trace (FractionRing k) _ f = 0 := by
    rw [LinearMap.trace_eq_matrix_trace (FractionRing k) (Pi.basisFun (FractionRing k) ι),
      LinearMap.toMatrix_eq_toMatrix', hfdef, LinearMap.toMatrix'_toLin']
    exact htrB
  have hr := (LinearMap.IsIdempotentElem.isProj_range f hf).trace
  rw [htf] at hr
  have h0 : Module.finrank (FractionRing k) (LinearMap.range f) = 0 := by exact_mod_cast hr.symm
  have hf0 : f = 0 := LinearMap.range_eq_bot.mp (Submodule.finrank_eq_zero.mp h0)
  have hB0 : B = 0 := Matrix.toLin'.injective (by rw [← hfdef, hf0, map_zero])
  ext i j
  have := congr_fun (congr_fun hB0 i) j
  simp only [hBdef, Matrix.map_apply, Matrix.zero_apply] at this
  rw [Matrix.zero_apply]
  exact hinj (by rw [this, map_zero])

/-- An idempotent endomorphism of trace zero of a free module of finite rank over a domain of
characteristic zero is zero. -/
theorem eq_zero_of_isIdempotentElem_trace {M : Type*} [AddCommGroup M] [Module k M]
    [Module.Free k M] [Module.Finite k M] (P : M →ₗ[k] M) (hP : IsIdempotentElem P)
    (htr : LinearMap.trace k M P = 0) : P = 0 := by
  let b := Module.finBasis k M
  have hA : LinearMap.toMatrix b b P * LinearMap.toMatrix b b P = LinearMap.toMatrix b b P := by
    rw [← LinearMap.toMatrix_mul, hP.eq]
  have htrA : (LinearMap.toMatrix b b P).trace = 0 := by
    rw [← LinearMap.trace_eq_matrix_trace k b P]; exact htr
  exact (LinearMap.toMatrix b b).injective
    (by rw [matrix_eq_zero_of_isIdempotent_trace _ hA htrA, map_zero])

end Idempotent

variable {k G : Type*} [CommRing k] [Group G] [Fintype G]
variable {Va Vb Vc : Type*} [AddCommGroup Va] [Module k Va] [AddCommGroup Vb] [Module k Vb]
  [AddCommGroup Vc] [Module k Vc]

/-- The trilinear form as a linear form on `(Va ⊗ Vb) ⊗ Vc`. -/
noncomputable def lift3 (T : Va →ₗ[k] Vb →ₗ[k] Vc →ₗ[k] k) : (Va ⊗[k] Vb) ⊗[k] Vc →ₗ[k] k :=
  TensorProduct.lift (TensorProduct.lift T)

theorem lift3_tmul (T : Va →ₗ[k] Vb →ₗ[k] Vc →ₗ[k] k) (u : Va) (v : Vb) (w : Vc) :
    lift3 T ((u ⊗ₜ v) ⊗ₜ w) = T u v w := by
  simp [lift3]

/-- A trilinear form is `G`-invariant. -/
def IsInvariant (ρa : Representation k G Va) (ρb : Representation k G Vb)
    (ρc : Representation k G Vc) (T : Va →ₗ[k] Vb →ₗ[k] Vc →ₗ[k] k) : Prop :=
  ∀ g u v w, T (ρa g u) (ρb g v) (ρc g w) = T u v w

variable (ρa : Representation k G Va) (ρb : Representation k G Vb) (ρc : Representation k G Vc)

/-- The invariant form, read on the tensor product, is unchanged by `G`. -/
theorem lift3_invariant (T : Va →ₗ[k] Vb →ₗ[k] Vc →ₗ[k] k) (hT : IsInvariant ρa ρb ρc T)
    (g : G) (x : (Va ⊗[k] Vb) ⊗[k] Vc) : lift3 T (((ρa.tprod ρb).tprod ρc) g x) = lift3 T x := by
  have : (lift3 T).comp (((ρa.tprod ρb).tprod ρc) g) = lift3 T := by
    apply TensorProduct.ext_threefold
    intro u v w
    simp [Representation.tprod_apply, lift3_tmul, hT g u v w]
  exact LinearMap.congr_fun this x

/-- **Schur by averaging.** If the triple tensor product has no nonzero invariant vector, every
invariant trilinear form vanishes. Over any commutative ring in which `|G|` is invertible. -/
theorem trilinear_eq_zero_of_invariants_bot [Invertible (Fintype.card G : k)] (T : Va →ₗ[k] Vb →ₗ[k] Vc →ₗ[k] k)
    (hT : IsInvariant ρa ρb ρc T) (hinv : ((ρa.tprod ρb).tprod ρc).invariants = ⊥)
    (u : Va) (v : Vb) (w : Vc) : T u v w = 0 := by
  set ρ := (ρa.tprod ρb).tprod ρc
  set x : (Va ⊗[k] Vb) ⊗[k] Vc := (u ⊗ₜ v) ⊗ₜ w
  have hav : ρ.averageMap x = 0 := by
    have hm := ρ.averageMap_invariant x
    rw [hinv] at hm
    exact (Submodule.mem_bot k).mp hm
  have hval : lift3 T (ρ.averageMap x) = lift3 T x := by
    simp only [Representation.averageMap, GroupAlgebra.average, map_smul, map_sum,
      Representation.asAlgebraHom_single_one, Representation.asAlgebraHom_of,
      LinearMap.smul_apply, LinearMap.coeFn_sum, Finset.sum_apply]
    simp only [ρ, lift3_invariant ρa ρb ρc T hT, Finset.sum_const, Finset.card_univ]
    rw [nsmul_eq_mul, smul_eq_mul, ← mul_assoc, invOf_mul_self, one_mul]
  rw [← lift3_tmul T u v w, ← hval, hav, map_zero]

/-- **The trace of the averaging projection, from the characters**:
`tr(avg on Va ⊗ Vb ⊗ Vc) = |G|⁻¹ Σ_g χ_a(g) χ_b(g) χ_c(g)`, for free modules of finite rank over
a commutative ring in which `|G|` is invertible. -/
theorem trace_averageMap_tprod [Invertible (Fintype.card G : k)]
    [Module.Free k Va] [Module.Finite k Va] [Module.Free k Vb] [Module.Finite k Vb]
    [Module.Free k Vc] [Module.Finite k Vc] :
    LinearMap.trace k _ ((ρa.tprod ρb).tprod ρc).averageMap =
      ⅟(Fintype.card G : k) •
        ∑ g : G, LinearMap.trace k Va (ρa g) * LinearMap.trace k Vb (ρb g) *
          LinearMap.trace k Vc (ρc g) := by
  simp only [Representation.averageMap, GroupAlgebra.average, map_smul, map_sum,
    Representation.asAlgebraHom_of, Representation.tprod_apply, LinearMap.trace_tensorProduct']

/-- **The multiplicity of the trivial type in `Va ⊗ Vb ⊗ Vc`, from the characters.** The rank of
the invariants is the character average, when the invariants and the kernel of the averaging
projection are free of finite rank (named hypotheses; automatic over a field). -/
theorem finrank_invariants_tprod [Invertible (Fintype.card G : k)]
    [Module.Free k Va] [Module.Finite k Va] [Module.Free k Vb] [Module.Finite k Vb]
    [Module.Free k Vc] [Module.Finite k Vc]
    [Module.Free k ((ρa.tprod ρb).tprod ρc).invariants]
    [Module.Finite k ((ρa.tprod ρb).tprod ρc).invariants]
    [Module.Free k (LinearMap.ker ((ρa.tprod ρb).tprod ρc).averageMap)]
    [Module.Finite k (LinearMap.ker ((ρa.tprod ρb).tprod ρc).averageMap)] :
    (Module.finrank k ((ρa.tprod ρb).tprod ρc).invariants : k) =
      ⅟(Fintype.card G : k) •
        ∑ g : G, LinearMap.trace k Va (ρa g) * LinearMap.trace k Vb (ρb g) *
          LinearMap.trace k Vc (ρc g) := by
  rw [← ((ρa.tprod ρb).tprod ρc).isProj_averageMap.trace, trace_averageMap_tprod]

/-- **No invariants when the character average vanishes**, over an integral domain of
characteristic zero in which `|G|` is invertible, for free modules of finite rank. -/
theorem invariants_eq_bot_of_char_avg [IsDomain k] [CharZero k] [Invertible (Fintype.card G : k)]
    [Module.Free k Va] [Module.Finite k Va] [Module.Free k Vb] [Module.Finite k Vb]
    [Module.Free k Vc] [Module.Finite k Vc]
    (hN : ∑ g : G, LinearMap.trace k Va (ρa g) * LinearMap.trace k Vb (ρb g) *
          LinearMap.trace k Vc (ρc g) = 0) :
    ((ρa.tprod ρb).tprod ρc).invariants = ⊥ := by
  set ρ := (ρa.tprod ρb).tprod ρc with hρ
  have hP : ρ.averageMap = 0 := by
    apply eq_zero_of_isIdempotentElem_trace
    · exact ρ.isProj_averageMap.isIdempotentElem
    · rw [hρ, trace_averageMap_tprod, hN, smul_zero]
  rw [eq_bot_iff]
  intro x hx
  rw [Submodule.mem_bot, ← ρ.averageMap_id x hx, hP, LinearMap.zero_apply]

/-- **Selection by characters.** If `|G|⁻¹ Σ_g χ_a χ_b χ_c = 0` (the multiplicity `N` of the
trivial type in `Va ⊗ Vb ⊗ Vc` is zero), every invariant trilinear form vanishes. -/
theorem trilinear_eq_zero_of_char_avg [IsDomain k] [CharZero k]
    [Invertible (Fintype.card G : k)]
    [Module.Free k Va] [Module.Finite k Va] [Module.Free k Vb] [Module.Finite k Vb]
    [Module.Free k Vc] [Module.Finite k Vc]
    (T : Va →ₗ[k] Vb →ₗ[k] Vc →ₗ[k] k) (hT : IsInvariant ρa ρb ρc T)
    (hN : ∑ g : G, LinearMap.trace k Va (ρa g) * LinearMap.trace k Vb (ρb g) *
          LinearMap.trace k Vc (ρc g) = 0)
    (u : Va) (v : Vb) (w : Vc) : T u v w = 0 :=
  trilinear_eq_zero_of_invariants_bot ρa ρb ρc T hT
    (invariants_eq_bot_of_char_avg ρa ρb ρc hN) u v w

/-- **Selection by parity.** If one group element acts on the three spaces by signs whose product
is `−1`, every invariant trilinear form vanishes (over a commutative ring without zero divisors,
of characteristic zero). -/
theorem trilinear_eq_zero_of_parity [NoZeroDivisors k] [CharZero k] (T : Va →ₗ[k] Vb →ₗ[k] Vc →ₗ[k] k)
    (hT : IsInvariant ρa ρb ρc T) (c : G) (εa εb εc : k)
    (ha : ∀ u, ρa c u = εa • u) (hb : ∀ v, ρb c v = εb • v) (hc : ∀ w, ρc c w = εc • w)
    (hodd : εa * εb * εc = -1) (u : Va) (v : Vb) (w : Vc) : T u v w = 0 := by
  have h := hT c u v w
  rw [ha, hb, hc, map_smul, map_smul, map_smul] at h
  simp only [LinearMap.smul_apply, smul_eq_mul] at h
  have h2 : (2 : k) * T u v w = 0 := by linear_combination -h + T u v w * hodd
  have : (2 : k) ≠ 0 := by norm_num
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact absurd h3 this
  · exact h3

/-! ## Triple integrals on an algebra of functions -/

section Integral

variable {A : Type*} [CommRing A] [Algebra k A]

/-- The triple-overlap form `(u, v, w) ↦ ∫ u v w` on three subspaces of `A`. -/
noncomputable def tripleForm (I : A →ₗ[k] k) (Pa Pb Pc : Submodule k A) :
    Pa →ₗ[k] Pb →ₗ[k] Pc →ₗ[k] k :=
  LinearMap.mk₂ k (fun (u : Pa) (v : Pb) => I.comp ((LinearMap.mul k A ((u : A) * v)).comp Pc.subtype))
    (fun u u' v => by ext w; simp [add_mul])
    (fun r u v => by ext w; simp [smul_mul_assoc])
    (fun u v v' => by ext w; simp [mul_add])
    (fun r u v => by ext w; simp [mul_smul_comm])

theorem tripleForm_apply (I : A →ₗ[k] k) (Pa Pb Pc : Submodule k A) (u : Pa) (v : Pb) (w : Pc) :
    tripleForm I Pa Pb Pc u v w = I ((u : A) * v * w) := rfl

/-- **The selection rule for triple integrals.** `G` acts on `A` by algebra automorphisms
preserving `∫`; `Pa, Pb, Pc` are `G`-stable, with the restricted representations `ρa, ρb, ρc`.
If the character average of `ρa ⊗ ρb ⊗ ρc` vanishes, or a group element acts on them by signs
with product `−1`, then `∫ u v w = 0`. -/
theorem integral_selection [IsDomain k] [CharZero k] [Invertible (Fintype.card G : k)]
    (act : G →* (A ≃ₐ[k] A)) (I : A →ₗ[k] k)
    (hI : ∀ g x, I (act g x) = I x) (Pa Pb Pc : Submodule k A)
    [Module.Free k Pa] [Module.Finite k Pa] [Module.Free k Pb] [Module.Finite k Pb]
    [Module.Free k Pc] [Module.Finite k Pc]
    (ρa : Representation k G Pa) (ρb : Representation k G Pb) (ρc : Representation k G Pc)
    (hρa : ∀ g u, ((ρa g u : Pa) : A) = act g u) (hρb : ∀ g u, ((ρb g u : Pb) : A) = act g u)
    (hρc : ∀ g u, ((ρc g u : Pc) : A) = act g u)
    (hsel : (∑ g : G, LinearMap.trace k Pa (ρa g) * LinearMap.trace k Pb (ρb g) *
          LinearMap.trace k Pc (ρc g) = 0) ∨
      ∃ (c : G) (εa εb εc : k), (∀ u, ρa c u = εa • u) ∧ (∀ v, ρb c v = εb • v) ∧
        (∀ w, ρc c w = εc • w) ∧ εa * εb * εc = -1)
    (u : Pa) (v : Pb) (w : Pc) : I ((u : A) * v * w) = 0 := by
  have hT : IsInvariant ρa ρb ρc (tripleForm I Pa Pb Pc) := by
    intro g u v w
    simp only [tripleForm_apply, hρa, hρb, hρc, ← map_mul, hI]
  rw [← tripleForm_apply]
  rcases hsel with hN | ⟨c, εa, εb, εc, ha, hb, hc, hodd⟩
  · exact trilinear_eq_zero_of_char_avg ρa ρb ρc _ hT hN u v w
  · exact trilinear_eq_zero_of_parity ρa ρb ρc _ hT c εa εb εc ha hb hc hodd u v w

end Integral

/-! ## The typed cut with a derived selection rule -/

section Typed

open QOU.Brings.TripleSelection QOU.Transcendental.Brings.SpectralSunset

variable {A : Type*} [CommRing A] [Algebra k A]

/-- A typed cut whose triple products are the actual integrals `∫ φ_a φ_b φ_c`. Each mode `φ_a`
lies in the `G`-stable subspace `P (type a) (parity a)`, and the forbidden typed triples are
those whose character average vanishes or whose parities multiply to `−1` (`forbidden`). -/
structure SchurTypedCut (Λ : Type*) (k G A : Type*) [CommRing k] [Group G] [Fintype G]
    [CommRing A] [Algebra k A] where
  cut : Finset Λ
  weight : Λ → k
  type : Λ → Fin 7
  parity : Λ → Bool
  act : G →* (A ≃ₐ[k] A)
  I : A →ₗ[k] k
  I_inv : ∀ g x, I (act g x) = I x
  /-- The typed subspace of `A` (the `ρ^±` isotypic part of the cut). -/
  P : Fin 7 → Bool → Submodule k A
  /-- Each typed subspace is free of finite rank (finite-dimensional, over a field). -/
  P_free : ∀ t p, Module.Free k (P t p)
  P_finite : ∀ t p, Module.Finite k (P t p)
  ρ : ∀ t p, Representation k G (P t p)
  ρ_act : ∀ t p g u, ((ρ t p g u : P t p) : A) = act g u
  φ : Λ → A
  φ_mem : ∀ a, φ a ∈ P (type a) (parity a)
  /-- The two halves of the rule, for every forbidden typed triple. -/
  forbidden : ∀ ta tb tc pa pb pc, allowedParity ta tb tc pa pb pc = false →
    (∑ g : G, LinearMap.trace k _ (ρ ta pa g) * LinearMap.trace k _ (ρ tb pb g) *
        LinearMap.trace k _ (ρ tc pc g) = 0) ∨
      ∃ (c : G) (εa εb εc : k), (∀ u, ρ ta pa c u = εa • u) ∧ (∀ v, ρ tb pb c v = εb • v) ∧
        (∀ w, ρ tc pc c w = εc • w) ∧ εa * εb * εc = -1

/-- **The selection rule is a theorem**: `∫ φ_a φ_b φ_c = 0` on every forbidden typed triple. -/
theorem SchurTypedCut.selection [IsDomain k] [CharZero k] [Invertible (Fintype.card G : k)]
    {Λ : Type*} (D : SchurTypedCut Λ k G A) (a b c : Λ)
    (h : allowedParity (D.type a) (D.type b) (D.type c) (D.parity a) (D.parity b) (D.parity c)
      = false) : D.I (D.φ a * D.φ b * D.φ c) = 0 := by
  haveI := D.P_free (D.type a) (D.parity a)
  haveI := D.P_free (D.type b) (D.parity b)
  haveI := D.P_free (D.type c) (D.parity c)
  haveI := D.P_finite (D.type a) (D.parity a)
  haveI := D.P_finite (D.type b) (D.parity b)
  haveI := D.P_finite (D.type c) (D.parity c)
  exact integral_selection D.act D.I D.I_inv _ _ _ (D.ρ _ _) (D.ρ _ _) (D.ρ _ _)
    (D.ρ_act _ _) (D.ρ_act _ _) (D.ρ_act _ _) (D.forbidden _ _ _ _ _ _ h)
    ⟨D.φ a, D.φ_mem a⟩ ⟨D.φ b, D.φ_mem b⟩ ⟨D.φ c, D.φ_mem c⟩

/-- The older `TypedCut`, with `C_{abc} := ∫ φ_a φ_b φ_c` and its selection field discharged. -/
noncomputable def SchurTypedCut.toTypedCut [IsDomain k] [CharZero k]
    [Invertible (Fintype.card G : k)] {Λ : Type*} (D : SchurTypedCut Λ k G A) :
    TypedCut Λ k where
  cut := D.cut
  weight := D.weight
  type := D.type
  parity := D.parity
  C a b c := D.I (D.φ a * D.φ b * D.φ c)
  selection := D.selection

/-- **The block's statement on a cut.** The sunset `Σ w_a w_b w_c (∫ φ_a φ_b φ_c)²` regroups as
a sum of partial sunsets over the `14³` typed triples, each forbidden one being zero. -/
theorem schur_sunset_by_type [IsDomain k] [CharZero k] [Invertible (Fintype.card G : k)]
    {Λ : Type*} [DecidableEq Λ] (D : SchurTypedCut Λ k G A) :
    D.toTypedCut.sunset = ∑ ta : Fin 7 × Bool, ∑ tb : Fin 7 × Bool, ∑ tc : Fin 7 × Bool,
        D.toTypedCut.partial ta.1 tb.1 tc.1 ta.2 tb.2 tc.2 ∧
      ∀ ta tb tc pa pb pc, allowedParity ta tb tc pa pb pc = false →
        D.toTypedCut.partial ta tb tc pa pb pc = 0 :=
  ⟨sunset_by_type D.toTypedCut, fun _ _ _ _ _ _ h => partial_forbidden D.toTypedCut _ _ _ _ _ _ h⟩

end Typed

end QOU.Brings.SchurSelection
