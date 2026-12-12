import BraidKnotOctonion.TraceQuotFrobeniusGram

/-!
# The Markov quotient `H_{n+1}(q)/rad ≅ TL_{n+1}` is a Frobenius algebra, self-dual through `τ`

`prop:markov-quotient-frobenius-self-duality`. Over a field `K` of characteristic zero, with
`q ∈ K` nonzero and not a root of unity, and the Markov trace `τ = wtrace` at
`z = q³/(q²+1)`:

1. the radical of the trace form is the part of `H_{n+1}(q)` supported on Wedderburn blocks
   with three or more rows (`TraceQuotGeneric.mem_rad_iff_twoRow_blocks_vanish`);
2. `H_{n+1}(q)/rad ≃ₐ[K] TL_{n+1}(q + q⁻¹)` (`JimboKernelGeneric.tlTraceQuotEquiv`);
3. the descended trace is symmetric and its form is non-degenerate
   (`TraceQuotFrobeniusGram.tlTrace_comm`, `tl_pairing_nondegenerate`);
4. new here: `Obs_τ(a) = τ(a · −)` is a `K`-linear isomorphism of `TL_{n+1}` onto its dual
   (`obsEquiv`), so every linear functional is `τ(a · −)` for exactly one `a`
   (`existsUnique_obs`).

The field hypothesis is used for the dimension count in item 4 (`finrank V* = finrank V`); the
cited items are already stated over a field.

-- Ref: [leitner2026] mass-endomorphism/hecke-radical-is-tl-kernel.md
-/

namespace QOU.MassTheory.MarkovQuotientFrobeniusSelfDuality

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep
open QOU.SchurWeyl.TraceQuotGeneric QOU.SchurWeyl.TraceQuotFrobeniusGram
open QOU.SchurWeyl.JimboKernelGeneric QOU.MathlibExt.TemperleyLieb
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient

variable {K : Type*} [Field K] [CharZero K]

/-- The descended trace on `H_n/rad` is `K`-linear. -/
noncomputable def quotTraceLin {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n) →ₗ[K] K where
  toFun := quotTrace (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
  map_add' x y := by
    induction x using Quotient.inductionOn with
    | h a =>
      induction y using Quotient.inductionOn with
      | h b => exact map_add (wtrace q hq0 hq2 n) a b
  map_smul' c x := by
    rw [Algebra.smul_def, RingHom.id_apply, smul_eq_mul]
    induction x using Quotient.inductionOn with
    | h a =>
      change wtrace q hq0 hq2 n (algebraMap K (Hecke K q q⁻¹ n) c * a)
        = c * wtrace q hq0 hq2 n a
      rw [← Algebra.smul_def, map_smul, smul_eq_mul]

/-- The descended trace on `TL_{n+1}(q + q⁻¹)`, as a `K`-linear functional. -/
noncomputable def tlTraceLin {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) : TLFin K (q + q⁻¹) n →ₗ[K] K :=
  (quotTraceLin hq0 hq2 n).comp (tlTraceQuotEquiv hq0 hq2 n).toLinearMap

theorem tlTraceLin_apply {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : TLFin K (q + q⁻¹) n) :
    tlTraceLin hq0 hq2 n x = tlTrace hq0 hq2 n x := rfl

/-- **The observation frame** `Obs_τ(a) = τ(a · −)`, a `K`-linear map from `TL_{n+1}` to its
`K`-linear dual. -/
noncomputable def obs {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    TLFin K (q + q⁻¹) n →ₗ[K] Module.Dual K (TLFin K (q + q⁻¹) n) :=
  LinearMap.mk₂ K (fun x y => tlTraceLin hq0 hq2 n (x * y))
    (fun x x' y => by simp only [add_mul, map_add])
    (fun c x y => by simp only [smul_mul_assoc, map_smul])
    (fun x y y' => by simp only [mul_add, map_add])
    (fun c x y => by simp only [mul_smul_comm, map_smul])

theorem obs_apply {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x y : TLFin K (q + q⁻¹) n) :
    obs hq0 hq2 n x y = tlTrace hq0 hq2 n (x * y) := rfl

instance instFiniteTL {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    Module.Finite K (TLFin K (q + q⁻¹) n) :=
  Module.Finite.equiv
    ((tlTraceQuotEquiv hq0 hq2 n).trans (traceQuotEquiv hq0 hq2 n)).toLinearEquiv.symm

theorem obs_injective {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) : Function.Injective (obs hq0 hq2 n) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  by_contra hne
  obtain ⟨y, hy⟩ := tl_pairing_nondegenerate hq0 hq2 n x hne
  exact hy (by rw [← obs_apply, hx]; rfl)

/-- **Frobenius self-duality.** `Obs_τ` is a `K`-linear isomorphism of `TL_{n+1}(q + q⁻¹)` onto
its dual: every linear functional is `τ(a · −)` for exactly one `a`. -/
noncomputable def obsEquiv {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    TLFin K (q + q⁻¹) n ≃ₗ[K] Module.Dual K (TLFin K (q + q⁻¹) n) :=
  haveI := instFiniteTL hq0 hq2 n
  LinearMap.linearEquivOfInjective (obs hq0 hq2 n) (obs_injective hq0 hq2 n)
    (Subspace.dual_finrank_eq).symm

/-- **Every functional is a unique trace functional.** For each `K`-linear `f` on
`TL_{n+1}(q + q⁻¹)` there is exactly one `a` with `f = τ(a · −)`. -/
theorem existsUnique_obs {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (f : Module.Dual K (TLFin K (q + q⁻¹) n)) :
    ∃! a : TLFin K (q + q⁻¹) n, ∀ y, f y = tlTrace hq0 hq2 n (a * y) := by
  refine ⟨(obsEquiv hq0 hq2 n).symm f, fun y => ?_, fun a ha => ?_⟩
  · have h : obs hq0 hq2 n ((obsEquiv hq0 hq2 n).symm f) = f :=
      (obsEquiv hq0 hq2 n).apply_symm_apply f
    rw [← obs_apply, h]
  · apply obs_injective hq0 hq2 n
    have h : obs hq0 hq2 n ((obsEquiv hq0 hq2 n).symm f) = f :=
      (obsEquiv hq0 hq2 n).apply_symm_apply f
    rw [h]
    ext y
    exact (ha y).symm

/-- **The Markov trace at `z = q³/(q²+1)` and its Frobenius quotient.** Let `K` be a field of
characteristic zero and `q ∈ K` nonzero and not a root of unity; `Hecke K q q⁻¹ n` is the Hecke
algebra on `n` generators (`H_{n+1}(q)`), `wtrace` its Markov trace at `z = q³/(q²+1)`.
1. an element lies in the radical of the trace form exactly when it acts as zero on every
   Wedderburn block with at most two rows, i.e. the radical is the part with three or more rows;
2. `H_{n+1}(q)/rad ≃ₐ[K] TL_{n+1}(q + q⁻¹)`;
3. the descended trace on `TL_{n+1}` is symmetric;
4. the descended trace form is non-degenerate;
5. `a ↦ τ(a · −)` is a bijection of `TL_{n+1}` onto its `K`-linear dual. -/
theorem markov_quotient_frobenius_self_duality {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (∀ x : Hecke K q q⁻¹ n, (∀ b, wtrace q hq0 hq2 n (x * b) = 0)
        ↔ ∀ (d : YoungDiagram) (hd : d.cells.card = n + 1), d.rowLen 2 = 0 →
            seminormalRep q hq0 hq2 n hd x = 0)
    ∧ Nonempty (TraceQuot (wtrace q hq0 hq2 n) (wtrace_cyclic q hq0 hq2 n)
        ≃ₐ[K] TLFin K (q + q⁻¹) n)
    ∧ (∀ x y : TLFin K (q + q⁻¹) n, tlTrace hq0 hq2 n (x * y) = tlTrace hq0 hq2 n (y * x))
    ∧ (∀ x : TLFin K (q + q⁻¹) n, x ≠ 0 → ∃ y, tlTrace hq0 hq2 n (x * y) ≠ 0)
    ∧ (∀ f : Module.Dual K (TLFin K (q + q⁻¹) n),
        ∃! a : TLFin K (q + q⁻¹) n, ∀ y, f y = tlTrace hq0 hq2 n (a * y)) :=
  ⟨mem_rad_iff_twoRow_blocks_vanish hq0 hq2 n, ⟨(tlTraceQuotEquiv hq0 hq2 n).symm⟩,
    tlTrace_comm hq0 hq2 n, tl_pairing_nondegenerate hq0 hq2 n, existsUnique_obs hq0 hq2 n⟩

end QOU.MassTheory.MarkovQuotientFrobeniusSelfDuality
