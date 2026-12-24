import MathlibExt.KashiwaraOperators

/-!
# Stable submodules of integrable modules

A submodule `N` of an integrable module that is stable under all `E i` and `F i` is integrable
(`sub`). If `N` is the sum of its weight parts, then the Kashiwara operators of `N` are the
restrictions of the Kashiwara operators of the module (`fT_sub`, `eT_sub`), because the string
decomposition of a vector is unique.

-- Ref: [kashiwara1991] M. Kashiwara, On crystal bases of the q-analogue of universal enveloping
--   algebras, Duke Math. J. 63 (1991)
-/

set_option autoImplicit false

namespace QuantumStrings.Integrable

open UqSl2Mod QuantumWeight Finset Sl2

variable {R M I Λ : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup Λ]
  {q : Rˣ} {d : I → ℕ} {α : I → Λ} {h : I → Λ →+ ℤ} {V : Λ → Submodule R M} {E F : I → M →ₗ[R] M}
  {N : Submodule R M}

theorem pow_restrict {f : M →ₗ[R] M} (hf : ∀ x ∈ N, f x ∈ N) (n : ℕ) (x : N) :
    (((f.restrict hf) ^ n) x : M) = (f ^ n) x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, ← ih]; rfl

theorem divPow_restrict (q : Rˣ) {f : M →ₗ[R] M} (hf : ∀ x ∈ N, f x ∈ N) (n : ℕ) (x : N) :
    (divPow q (f.restrict hf) n x : M) = divPow q f n x := by
  rw [divPow, divPow, LinearMap.smul_apply, LinearMap.smul_apply, Submodule.coe_smul,
      pow_restrict hf]

theorem sum_divPow_restrict (q : Rˣ) {f : M →ₗ[R] M} (hf : ∀ x ∈ N, f x ∈ N) (u : ℕ →₀ N) (g : ℕ →
    ℕ) :
    ((u.sum fun n x => divPow q (f.restrict hf) (g n) x : N) : M) =
      (u.mapRange N.subtype (map_zero _)).sum fun n x => divPow q f (g n) x := by
  rw [Finsupp.sum_mapRange_index fun n => map_zero _]
  exact (map_finsuppSum N.subtype u _).trans (Finsupp.sum_congr fun n _ =>
    divPow_restrict q hf (g n) _)

/-- A stable submodule of an integrable module is integrable. -/
theorem sub (H : Integrable q d α h V E F) (hE : ∀ i, ∀ x ∈ N, E i x ∈ N)
    (hF : ∀ i, ∀ x ∈ N, F i x ∈ N) : Integrable q d α h (fun μ => (V μ).comap N.subtype)
      (fun i => (E i).restrict (hE i)) (fun i => (F i).restrict (hF i)) where
  cartan := H.cartan
  unit := H.unit
  E_mem hx := H.E_mem hx
  F_mem hx := H.F_mem hx
  E_F hx := Subtype.ext (H.E_F hx)
  E_nil i x := (H.E_nil i x).imp fun n hn => Subtype.ext ((pow_restrict (hE i) n x).trans hn)
  F_nil i x := (H.F_nil i x).imp fun n hn => Subtype.ext ((pow_restrict (hF i) n x).trans hn)

omit [AddCommGroup Λ] in
/-- The weight spaces of a graded submodule. -/
theorem sub_isInternal [DecidableEq Λ] (hV : DirectSum.IsInternal V) (hN : N ≤ ⨆ μ, N ⊓ V μ) :
    DirectSum.IsInternal fun μ => (V μ).comap N.subtype := by
  refine DirectSum.isInternal_submodule_of_iSupIndep_of_iSup_eq_top ?_ ?_
  · intro μ
    refine Submodule.disjoint_def.2 fun x h1 h2 => Subtype.ext ?_
    refine Submodule.disjoint_def.1 (hV.submodule_iSupIndep μ) x h1 ?_
    exact (iSup₂_le fun ν hν => Submodule.comap_mono (f := N.subtype)
      (le_iSup₂_of_le ν hν le_rfl) :
        ⨆ ν, ⨆ (_ : ν ≠ μ), (V ν).comap N.subtype ≤ (⨆ ν, ⨆ (_ : ν ≠ μ), V ν).comap N.subtype) h2
  · refine Submodule.map_injective_of_injective N.subtype_injective ?_
    rw [Submodule.map_iSup, Submodule.map_subtype_top]
    simp only [Submodule.map_comap_subtype]
    exact le_antisymm (iSup_le fun _ => inf_le_left) hN

variable [DecidableEq Λ]

omit [DecidableEq Λ] in
theorem strings_sub (H : Integrable q d α h V E F) (hE : ∀ i, ∀ x ∈ N, E i x ∈ N)
    (hF : ∀ i, ∀ x ∈ N, F i x ∈ N) (i : I) {μ : Λ} (x : N) (hx : (x : M) ∈ V μ) :
    ∃ u : ℕ →₀ N, IsDivStrings (fun μ => (V μ).comap N.subtype) (fun i => (E i).restrict (hE i))
        (fun i => (F i).restrict (hF i)) q d α i μ u x ∧
      IsDivStrings V E F q d α i μ (u.mapRange N.subtype (map_zero _)) x := by
  obtain ⟨u, hu, -⟩ := (H.sub hE hF).existsUnique_strings i (v := x) hx
  refine ⟨u, hu, fun n => hu.mem n, fun n => congrArg Subtype.val (hu.highest n), fun n hn => ?_,
      ?_⟩
  · rw [Finsupp.mapRange_apply] at hn ⊢
    rw [hu.zero n (Subtype.ext ((divPow_restrict _ (hF i) n _).trans hn))]; rfl
  · rw [← hu.sum]
    exact (sum_divPow_restrict _ (hF i) u id).symm

omit [AddCommGroup Λ] in
theorem eq_on_weights {M' : Type*} [AddCommGroup M'] [Module R M'] {W : Λ → Submodule R M'}
    (hW : DirectSum.IsInternal W) {f g : M' →ₗ[R] M} (hfg : ∀ μ, ∀ x ∈ W μ, f x = g x) : f = g :=
  LinearMap.ext fun x => by
    have hx : x ∈ ⨆ μ, W μ := hW.submodule_iSup_eq_top ▸ Submodule.mem_top
    induction hx using Submodule.iSup_induction' with
    | mem μ x hx => exact hfg μ x hx
    | zero => rw [map_zero, map_zero]
    | add _ _ _ _ h1 h2 => rw [map_add, map_add, h1, h2]

/-- The Kashiwara operator `f̃ i` of a stable submodule is the restriction of `f̃ i`. -/
theorem fT_sub (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V)
    (hE : ∀ i, ∀ x ∈ N, E i x ∈ N) (hF : ∀ i, ∀ x ∈ N, F i x ∈ N)
    (hW : DirectSum.IsInternal fun μ => (V μ).comap N.subtype) (i : I) (x : N) :
    ((H.sub hE hF).fT hW i x : M) = H.fT hV i x := by
  refine LinearMap.congr_fun (eq_on_weights hW (f := N.subtype ∘ₗ (H.sub hE hF).fT hW i)
    (g := H.fT hV i ∘ₗ N.subtype) fun μ x hx => ?_) x
  obtain ⟨u, hu, hu'⟩ := H.strings_sub hE hF i x hx
  rw [LinearMap.comp_apply, LinearMap.comp_apply, (H.sub hE hF).fT_strings hW hx hu]
  exact (sum_divPow_restrict _ (hF i) u (· + 1)).trans (H.fT_strings hV hx hu').symm

/-- The Kashiwara operator `ẽ i` of a stable submodule is the restriction of `ẽ i`. -/
theorem eT_sub (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V)
    (hE : ∀ i, ∀ x ∈ N, E i x ∈ N) (hF : ∀ i, ∀ x ∈ N, F i x ∈ N)
    (hW : DirectSum.IsInternal fun μ => (V μ).comap N.subtype) (i : I) (x : N) :
    ((H.sub hE hF).eT hW i x : M) = H.eT hV i x := by
  refine LinearMap.congr_fun (eq_on_weights hW (f := N.subtype ∘ₗ (H.sub hE hF).eT hW i)
    (g := H.eT hV i ∘ₗ N.subtype) fun μ x hx => ?_) x
  obtain ⟨u, hu, hu'⟩ := H.strings_sub hE hF i x hx
  rw [LinearMap.comp_apply, LinearMap.comp_apply, (H.sub hE hF).eT_strings hW hx hu, map_finsuppSum]
  refine Eq.trans ?_ (H.eT_strings hV hx hu').symm
  rw [Finsupp.sum_mapRange_index fun n => by split_ifs <;> simp]
  refine Finsupp.sum_congr fun n _ => ?_
  split_ifs
  · rfl
  · exact divPow_restrict _ (hF i) (n - 1) _

/-- `f̃ i` maps the weight vectors of a stable submodule into the submodule. -/
theorem fT_mem_sub (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V)
    (hE : ∀ i, ∀ x ∈ N, E i x ∈ N) (hF : ∀ i, ∀ x ∈ N, F i x ∈ N) (i : I) {μ : Λ} {x : M}
    (hx : x ∈ N) (hx' : x ∈ V μ) : H.fT hV i x ∈ N := by
  obtain ⟨u, -, hu⟩ := H.strings_sub hE hF i ⟨x, hx⟩ hx'
  rw [H.fT_strings hV hx' hu, ← sum_divPow_restrict _ (hF i) u (· + 1)]
  exact Subtype.prop _

/-- `ẽ i` maps the weight vectors of a stable submodule into the submodule. -/
theorem eT_mem_sub (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V)
    (hE : ∀ i, ∀ x ∈ N, E i x ∈ N) (hF : ∀ i, ∀ x ∈ N, F i x ∈ N) (i : I) {μ : Λ} {x : M}
    (hx : x ∈ N) (hx' : x ∈ V μ) : H.eT hV i x ∈ N := by
  obtain ⟨u, -, hu⟩ := H.strings_sub hE hF i ⟨x, hx⟩ hx'
  rw [H.eT_strings hV hx' hu, Finsupp.sum_mapRange_index fun n => by split_ifs <;> simp]
  refine Submodule.sum_mem _ fun n _ => ?_
  beta_reduce
  split_ifs
  · exact Submodule.zero_mem _
  · exact divPow_restrict (q ^ d i) (hF i) (n - 1) (u n) ▸ Subtype.prop _

end QuantumStrings.Integrable
