import HeckeTemperleyLieb.SpechtIrreducible
import HeckeTemperleyLieb.JucysMurphy
import QOU.MassTheory.ExteriorSquarePermIrreducible

set_option linter.unusedSectionVars false

/-!
# The hook Specht modules are `V_std` and `Λ²V_std`

Block `prop:exterior-square-borromean`. `ExteriorSquarePermIrreducible` splits
`Λ²(k^n) = V_std ⊕ Λ²V_std` into two irreducible pieces. Here the two pieces are identified
with the Specht modules of the hooks `(n-1,1)` and `(n-2,1,1)`, built from polytabloids in
`HeckeTemperleyLieb.Specht`, so the partition labels in the block are proved rather than
cited.

A Young diagram has a *leg of length `m`* (`HookLeg μ m`) when every cell below the first
row sits in the first column and the first column has exactly `m + 1` cells: the hooks
`(n-m, 1^m)`. In a tableau of such a shape the label in leg row `r` is `lab t r`; it depends
only on the tabloid (`tlab`), and the symmetric group moves it as it moves labels
(`tlab_smul`).

* `m = 1`. The map `Φ₁ {t} = δ_{label in row 1}` sends `M^(n-1,1)` bijectively onto `k^n`
  (`phi1_injective`), the polytabloid `e_t` to `δ_b − δ_a`, and the Specht module onto
  `V_std` (`hook1_specht_equiv`).
* `m = 2`. The map `Φ₂ {t} = δ_b ∧ δ_c` (labels `b`, `c` in rows 1 and 2) sends the
  polytabloid of a tableau with first column `a, b, c` to the triangle cycle `t_{abc}`, so
  `S^(n-2,1,1)` onto `Λ²V_std`; it is injective on `S^(n-2,1,1)` because the Specht module
  is simple (`specht_isSimple`, a hypothesis of `hook2_specht_equiv` discharged over `ℂ`) and
  `Φ₂ e_t ≠ 0`.

Both maps commute with the symmetric group (`phi1_rep`, `phi2_rep`). Ring-first: the general
statements hold over a commutative domain of characteristic `0`, the field steps being the
hypotheses that nonzero scalars are units and that Specht modules are simple, both true over `ℂ`. For `n = 10` this gives
`V_std ≅ S^(9,1)` and `Λ²V_std ≅ S^(8,1,1)` (`exterior_square_specht_S10`).

The vanishing sums use only that the column stabiliser contains a transposition fixing the
relevant label (`sum_sign_eq_zero`); the non-vanishing uses that a column-stabiliser element
fixing the leg labels is the identity (`colStab_rigid`).
-/

namespace QOU.MassTheory.ExteriorSquareSpecht

open QOU.BraidKnot.Specht
open QOU.MassTheory.ExteriorSquarePerm (act act1 delta e tri InStd InLam2Std IsSkew
  IsSubrep IsSubrep1 e_rowsum e_skew lam2Std_irreducible std_irreducible)

/-! ## Shapes with a leg -/

/-- `μ` has a leg of length `m`: the cells below row `0` are `(1,0), …, (m,0)`. -/
structure HookLeg (μ : YoungDiagram) (m : ℕ) : Prop where
  leg : ∀ c ∈ μ, 1 ≤ c.1 → c.2 = 0 ∧ c.1 ≤ m
  foot : (m, 0) ∈ μ

variable {μ : YoungDiagram} {m : ℕ}

theorem HookLeg.mem (hμ : HookLeg μ m) {r : ℕ} (hr : r ≤ m) : (r, 0) ∈ μ.cells :=
  (YoungDiagram.mem_cells _).2 (μ.up_left_mem hr le_rfl hμ.foot)

/-- The label sitting in cell `(r,0)` of the tableau `t`. -/
def lab (hμ : HookLeg μ m) (t : Tableau μ) (r : ℕ) (hr : r ≤ m) : Fin (nOf μ) :=
  t.symm ⟨(r, 0), hμ.mem hr⟩

theorem apply_lab (hμ : HookLeg μ m) (t : Tableau μ) {r : ℕ} (hr : r ≤ m) :
    (t (lab hμ t r hr) : ℕ × ℕ) = (r, 0) := by
  simp [lab]

theorem rowPattern_lab (hμ : HookLeg μ m) (t : Tableau μ) {r : ℕ} (hr : r ≤ m) :
    rowPattern t (lab hμ t r hr) = r := by
  simp [rowPattern, apply_lab]

theorem colPattern_lab (hμ : HookLeg μ m) (t : Tableau μ) {r : ℕ} (hr : r ≤ m) :
    colPattern t (lab hμ t r hr) = 0 := by
  simp [colPattern, apply_lab]

/-- A label below the first row is the leg label of its row. -/
theorem eq_lab_of_row (hμ : HookLeg μ m) (t : Tableau μ) (l : Fin (nOf μ))
    (h1 : 1 ≤ rowPattern t l) :
    ∃ hr : rowPattern t l ≤ m, l = lab hμ t (rowPattern t l) hr := by
  have hc := (YoungDiagram.mem_cells _).1 (t l).2
  obtain ⟨hcol, hrow⟩ := hμ.leg _ hc h1
  refine ⟨hrow, ?_⟩
  show l = t.symm _
  rw [Equiv.eq_symm_apply]
  apply Subtype.ext
  show (t l : ℕ × ℕ) = (rowPattern t l, 0)
  rw [← hcol]; rfl

theorem lab_irrel (hμ : HookLeg μ m) (t : Tableau μ) {r s : ℕ} (hr : r ≤ m) (hs : s ≤ m)
    (h : r = s) : lab hμ t r hr = lab hμ t s hs := by subst h; rfl

theorem lab_ne (hμ : HookLeg μ m) (t : Tableau μ) {r s : ℕ} (hr : r ≤ m) (hs : s ≤ m)
    (hrs : r ≠ s) : lab hμ t r hr ≠ lab hμ t s hs := by
  intro h
  have := congrArg (rowPattern t) h
  rw [rowPattern_lab, rowPattern_lab] at this
  exact hrs this

theorem lab_smul (hμ : HookLeg μ m) (σ : Equiv.Perm (Fin (nOf μ))) (t : Tableau μ)
    {r : ℕ} (hr : r ≤ m) : lab hμ (σ • t) r hr = σ (lab hμ t r hr) := rfl

/-- Leg labels are row-equivalence invariants. -/
theorem lab_congr (hμ : HookLeg μ m) {s t : Tableau μ} (h : rowPattern s = rowPattern t)
    {r : ℕ} (hr : r ≤ m) (h1 : 1 ≤ r) : lab hμ s r hr = lab hμ t r hr := by
  have hrow : rowPattern t (lab hμ s r hr) = r := by rw [← h, rowPattern_lab]
  obtain ⟨hr', heq⟩ := eq_lab_of_row hμ t (lab hμ s r hr) (by rw [hrow]; exact h1)
  exact heq.trans (lab_irrel hμ t _ _ hrow)

/-- The leg label of a tabloid (`1 ≤ r ≤ m`). -/
def tlab (hμ : HookLeg μ m) (r : ℕ) (hr : r ≤ m) (h1 : 1 ≤ r) : Tabloid μ → Fin (nOf μ) :=
  Quotient.lift (fun t => lab hμ t r hr) (fun _ _ h => lab_congr hμ h hr h1)

@[simp] theorem tlab_mk (hμ : HookLeg μ m) (t : Tableau μ) {r : ℕ} (hr : r ≤ m) (h1 : 1 ≤ r) :
    tlab hμ r hr h1 (Tabloid.mk t) = lab hμ t r hr := rfl

theorem tlab_smul (hμ : HookLeg μ m) (σ : Equiv.Perm (Fin (nOf μ))) (d : Tabloid μ)
    {r : ℕ} (hr : r ≤ m) (h1 : 1 ≤ r) :
    tlab hμ r hr h1 (σ • d) = σ (tlab hμ r hr h1 d) := by
  induction d using Quotient.ind with
  | _ t => exact lab_smul hμ σ t hr

/-! ## Column stabilisers of hook tableaux -/

theorem colPattern_perm {t : Tableau μ} {π : Equiv.Perm (Fin (nOf μ))} (hπ : π ∈ colStab t)
    (l : Fin (nOf μ)) : colPattern t (π l) = colPattern t l := by
  have h := congrFun (mem_colStab.1 hπ) (π l)
  rw [arrow_smul_apply, Equiv.symm_apply_apply] at h
  exact h.symm

theorem swap_mem_colStab {t : Tableau μ} {a b : Fin (nOf μ)}
    (h : colPattern t a = colPattern t b) : Equiv.swap a b ∈ colStab t := by
  rw [mem_colStab]; funext l
  rw [arrow_smul_apply, Equiv.symm_swap, Equiv.swap_apply_def]
  split_ifs with ha hb
  · rw [ha, h]
  · rw [hb, h]
  · rfl

/-- **Rigidity.** A column-stabiliser element fixing every leg label is the identity. -/
theorem colStab_rigid (hμ : HookLeg μ m) (t : Tableau μ) {π : Equiv.Perm (Fin (nOf μ))}
    (hπ : π ∈ colStab t)
    (hfix : ∀ r (hr : r ≤ m), 1 ≤ r → π (lab hμ t r hr) = lab hμ t r hr) : π = 1 := by
  ext l
  show (π l : ℕ) = l
  congr 1
  by_cases hl : 1 ≤ rowPattern t l
  · obtain ⟨hr, heq⟩ := eq_lab_of_row hμ t l hl
    have := hfix _ hr hl
    rw [← heq] at this
    exact this
  · have hl0 : rowPattern t l = 0 := by omega
    have hπl : rowPattern t (π l) = 0 := by
      by_contra hne
      obtain ⟨hr, heq⟩ := eq_lab_of_row hμ t (π l) (by omega)
      rw [← hfix _ hr (by omega)] at heq
      have := congrArg (rowPattern t) (π.injective heq)
      rw [rowPattern_lab] at this; omega
    have hcol := colPattern_perm hπ l
    apply t.injective
    apply Subtype.ext
    show ((t (π l) : ℕ × ℕ).1, (t (π l) : ℕ × ℕ).2) = ((t l : ℕ × ℕ).1, (t l : ℕ × ℕ).2)
    exact Prod.ext (hπl.trans hl0.symm) hcol

/-- A signed sum over the column stabiliser vanishes when a transposition in it leaves the
summand unchanged. -/
theorem sum_sign_eq_zero {k : Type} [CommRing k] [IsDomain k] [CharZero k] {W : Type*}
    [AddCommGroup W] [Module k W] [NoZeroSMulDivisors k W] (t : Tableau μ) {a b : Fin (nOf μ)} (hab : a ≠ b)
    (hmem : Equiv.swap a b ∈ colStab t) (f : Equiv.Perm (Fin (nOf μ)) → W)
    (hf : ∀ π, f (π * Equiv.swap a b) = f π) :
    ∑ π : colStab t, (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ) • f π = 0 := by
  have hS : (∑ π : colStab t, (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ) • f π)
      = -∑ π : colStab t, (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ) • f π := by
    conv_lhs => rw [← Equiv.sum_comp (Equiv.mulRight (⟨_, hmem⟩ : colStab t))]
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl (fun π _ => ?_)
    simp only [Equiv.coe_mulRight, Subgroup.coe_mul, map_mul, Equiv.Perm.sign_swap hab, hf]
    push_cast; rw [mul_neg_one, neg_smul]
  have h2 : (2 : k) • (∑ π : colStab t,
      (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ) • f π) = 0 := by
    rw [two_smul]; nth_rewrite 1 [hS]; exact neg_add_cancel _
  exact (smul_eq_zero.1 h2).resolve_left two_ne_zero

/-! ## Maps out of the permutation module -/

variable {k : Type} [CommRing k] [IsDomain k] [CharZero k]

/-- The linear map `M^μ → W` sending the tabloid `d` to `g d`. -/
noncomputable def ext {W : Type*} [AddCommGroup W] [Module k W] (g : Tabloid μ → W) :
    Mtab (k := k) μ →ₗ[k] W :=
  ∑ d, (Finsupp.lapply d).smulRight (g d)

theorem ext_apply {W : Type*} [AddCommGroup W] [Module k W] (g : Tabloid μ → W)
    (x : Mtab (k := k) μ) : ext g x = ∑ d, x d • g d := by
  simp [ext]

theorem ext_of {W : Type*} [AddCommGroup W] [Module k W] (g : Tabloid μ → W)
    (t : Tableau μ) : ext g (Mtab.of (k := k) t) = g (Tabloid.mk t) := by
  rw [ext_apply, Finset.sum_eq_single (Tabloid.mk t)]
  · simp [Mtab.of]
  · intro d _ hd; simp [Mtab.of, Ne.symm hd]
  · simp

theorem ext_polytabloid {W : Type*} [AddCommGroup W] [Module k W] (g : Tabloid μ → W)
    (t : Tableau μ) :
    ext g (polytabloid (k := k) t)
      = ∑ π : colStab t, (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ)
          • g (Tabloid.mk ((π : Equiv.Perm (Fin (nOf μ))) • t)) := by
  simp only [polytabloid, map_sum, map_zsmul, ext_of]

theorem rep_apply (σ : Equiv.Perm (Fin (nOf μ))) (x : Mtab (k := k) μ) (d : Tabloid μ) :
    Mtab.rep μ σ x d = x (σ⁻¹ • d) := by
  have hinj : Function.Injective (fun d : Tabloid μ => σ • d) := MulAction.injective σ
  have := Finsupp.mapDomain_apply_of_injective hinj x (σ⁻¹ • d)
  simp only [smul_inv_smul] at this
  simpa [Mtab.rep, Finsupp.lmapDomain_apply] using this

theorem ext_rep {W : Type*} [AddCommGroup W] [Module k W] (g : Tabloid μ → W)
    (σ : Equiv.Perm (Fin (nOf μ))) (x : Mtab (k := k) μ) :
    ext g (Mtab.rep μ σ x) = ∑ d, x d • g (σ • d) := by
  rw [ext_apply]
  simp only [rep_apply]
  exact (Fintype.sum_equiv (MulAction.toPerm σ) (fun d => x d • g (σ • d)) _
    (fun d => by simp [MulAction.toPerm])).symm

/-! ## The hook `(n-1,1)`: `V_std` -/

theorem act1_delta (σ : Equiv.Perm (Fin (nOf μ))) (x : Fin (nOf μ)) :
    act1 σ (delta (k := k) x) = delta (σ x) := by
  funext i; simp [act1, delta, Equiv.symm_apply_eq]

theorem act1_sum {ι : Type*} (s : Finset ι) (σ : Equiv.Perm (Fin (nOf μ)))
    (v : ι → Fin (nOf μ) → k) : act1 σ (∑ i ∈ s, v i) = ∑ i ∈ s, act1 σ (v i) := by
  funext j; simp [act1, Finset.sum_apply]

/-- `Φ₁ {t} = δ_{label in row 1}`. -/
noncomputable def phi1 (hμ : HookLeg μ 1) : Mtab (k := k) μ →ₗ[k] (Fin (nOf μ) → k) :=
  ext fun d => delta (tlab hμ 1 le_rfl le_rfl d)

theorem phi1_rep (hμ : HookLeg μ 1) (σ : Equiv.Perm (Fin (nOf μ))) (x : Mtab (k := k) μ) :
    phi1 hμ (Mtab.rep μ σ x) = act1 σ (phi1 hμ x) := by
  rw [phi1, ext_rep, ext_apply, act1_sum]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [tlab_smul, ExteriorSquarePerm.act1_smul, act1_delta]

theorem phi1_polytabloid (hμ : HookLeg μ 1) (t : Tableau μ) :
    phi1 (k := k) hμ (polytabloid t)
      = ∑ π : colStab t, (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ)
          • delta (k := k) ((π : Equiv.Perm (Fin (nOf μ))) (lab hμ t 1 le_rfl)) := by
  rw [phi1, ext_polytabloid]; rfl

theorem phi1_polytabloid_std (hμ : HookLeg μ 1) (t : Tableau μ) :
    InStd (phi1 (k := k) hμ (polytabloid t)) := by
  have hne := lab_ne hμ t (zero_le_one) le_rfl zero_ne_one
  have hmem := swap_mem_colStab (t := t)
    ((colPattern_lab hμ t zero_le_one).trans (colPattern_lab hμ t le_rfl).symm)
  rw [InStd, phi1_polytabloid]
  simp only [Finset.sum_apply, Pi.smul_apply]
  rw [Finset.sum_comm]
  simp only [← Finset.smul_sum]
  have h1 : ∀ x : Fin (nOf μ), ∑ i, delta (k := k) x i = 1 := fun x => by simp [delta]
  simp only [h1]
  exact sum_sign_eq_zero (k := k) t hne hmem (fun _ => (1 : k)) (fun _ => rfl)

theorem phi1_polytabloid_self (hμ : HookLeg μ 1) (t : Tableau μ) :
    phi1 (k := k) hμ (polytabloid t) (lab hμ t 1 le_rfl) = 1 := by
  rw [phi1_polytabloid, Finset.sum_apply, Finset.sum_eq_single (⟨1, one_mem _⟩ : colStab t)]
  · simp [delta]
  · intro π _ hπ
    have : (π : Equiv.Perm (Fin (nOf μ))) (lab hμ t 1 le_rfl) ≠ lab hμ t 1 le_rfl := by
      intro hfix
      apply hπ; apply Subtype.ext
      exact colStab_rigid hμ t π.2 (fun r hr h1 => by
        obtain rfl : r = 1 := le_antisymm hr h1; exact hfix)
    simp [delta, Ne.symm this]
  · simp

theorem tlab1_injective (hμ : HookLeg μ 1) : Function.Injective (tlab hμ 1 le_rfl le_rfl) := by
  intro d d'
  induction d using Quotient.ind with | _ s =>
  induction d' using Quotient.ind with | _ t =>
  intro h
  apply Quotient.sound
  show rowPattern s = rowPattern t
  funext l
  have hrow : ∀ u : Tableau μ, rowPattern u l = if l = lab hμ u 1 le_rfl then 1 else 0 := by
    intro u
    split_ifs with hl
    · rw [hl, rowPattern_lab]
    · by_contra hne
      have h1 : 1 ≤ rowPattern u l := by omega
      obtain ⟨hr, heq⟩ := eq_lab_of_row hμ u l h1
      have : rowPattern u l = 1 := le_antisymm hr h1
      exact hl (heq.trans (by congr 1))
  rw [hrow s, hrow t]
  have : lab hμ s 1 le_rfl = lab hμ t 1 le_rfl := h
  rw [this]

theorem phi1_injective (hμ : HookLeg μ 1) : Function.Injective (phi1 (k := k) hμ) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  ext d
  have := congrFun hx (tlab hμ 1 le_rfl le_rfl d)
  rw [phi1, ext_apply, Finset.sum_apply, Finset.sum_eq_single d] at this
  · simpa [delta] using this
  · intro d' _ hd'
    simp only [Pi.smul_apply, delta, smul_eq_mul, mul_ite, mul_one, mul_zero]
    rw [if_neg (fun h => hd' (tlab1_injective hμ h).symm)]
  · simp

/-- **`S^(n-1,1) ≅ V_std`.** `Φ₁` commutes with the symmetric group, is injective, and maps
the Specht module of the hook `(n-1,1)` onto `V_std = {v : Σ vᵢ = 0}`. -/
theorem hook1_specht_equiv (hunit : ∀ c : k, c ≠ 0 → IsUnit c) (hμ : HookLeg μ 1)
    (t₀ : Tableau μ) :
    (∀ σ x, phi1 (k := k) hμ (Mtab.rep μ σ x) = act1 σ (phi1 hμ x)) ∧
    Function.Injective (phi1 (k := k) hμ) ∧
    (∀ x ∈ SpechtSubmodule (k := k) μ, InStd (phi1 hμ x)) ∧
    (∀ v, InStd v → ∃ x ∈ SpechtSubmodule (k := k) μ, phi1 hμ x = v) := by
  have hinto : ∀ x ∈ SpechtSubmodule (k := k) μ, InStd (phi1 hμ x) := by
    intro x hx
    refine Submodule.span_induction (p := fun x _ => InStd (phi1 (k := k) hμ x)) ?_ ?_ ?_ ?_ hx
    · rintro _ ⟨t, rfl⟩; exact phi1_polytabloid_std hμ t
    · simp [InStd]
    · intro x y _ _ hx hy
      simp only [InStd, map_add, Pi.add_apply, Finset.sum_add_distrib] at hx hy ⊢
      rw [hx, hy, add_zero]
    · intro c x _ hx
      simp only [InStd, map_smul, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum] at hx ⊢
      rw [hx, mul_zero]
  refine ⟨phi1_rep hμ, phi1_injective hμ, hinto, ?_⟩
  have hW : IsSubrep1 (fun v => ∃ x ∈ SpechtSubmodule (k := k) μ, phi1 hμ x = v) :=
    { zero := ⟨0, zero_mem _, map_zero _⟩
      add := fun _ _ ⟨x, hx, hxv⟩ ⟨y, hy, hyw⟩ => ⟨x + y, add_mem hx hy, by rw [map_add, hxv, hyw]⟩
      smul := fun c _ ⟨x, hx, hxv⟩ => ⟨c • x, Submodule.smul_mem _ c hx, by rw [map_smul, hxv]⟩
      act := fun σ _ ⟨x, hx, hxv⟩ =>
        ⟨Mtab.rep μ σ x, QOU.BraidKnot.JucysMurphy.rep_mem_spechtSubmodule σ hx,
          by rw [phi1_rep, hxv]⟩ }
  refine std_irreducible hunit hW
    (fun v ⟨x, hx, hxv⟩ => hxv ▸ hinto x hx) ⟨_, ⟨_, polytabloid_mem_specht t₀, rfl⟩, ?_⟩
  intro h0
  have := phi1_polytabloid_self (k := k) hμ t₀
  rw [h0] at this; exact zero_ne_one this

/-! ## The hook `(n-2,1,1)`: `Λ²V_std` -/

theorem act_e (σ : Equiv.Perm (Fin (nOf μ))) (x y : Fin (nOf μ)) :
    act σ (e (k := k) x y) = e (σ x) (σ y) := by
  funext i j; simp only [act, e, Equiv.symm_apply_eq]

theorem act_sum {ι : Type*} (s : Finset ι) (σ : Equiv.Perm (Fin (nOf μ)))
    (v : ι → Fin (nOf μ) → Fin (nOf μ) → k) : act σ (∑ i ∈ s, v i) = ∑ i ∈ s, act σ (v i) := by
  funext i j; simp [act, Finset.sum_apply]

/-- `Φ₂ {t} = δ_b ∧ δ_c`, with `b`, `c` the labels in rows 1 and 2. -/
noncomputable def phi2 (hμ : HookLeg μ 2) :
    Mtab (k := k) μ →ₗ[k] (Fin (nOf μ) → Fin (nOf μ) → k) :=
  ext fun d => e (tlab hμ 1 (by norm_num) le_rfl d) (tlab hμ 2 le_rfl (by norm_num) d)

theorem phi2_rep (hμ : HookLeg μ 2) (σ : Equiv.Perm (Fin (nOf μ))) (x : Mtab (k := k) μ) :
    phi2 hμ (Mtab.rep μ σ x) = act σ (phi2 hμ x) := by
  rw [phi2, ext_rep, ext_apply, act_sum]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [tlab_smul, tlab_smul, ExteriorSquarePerm.act_smul, act_e]

theorem phi2_polytabloid (hμ : HookLeg μ 2) (t : Tableau μ) :
    phi2 (k := k) hμ (polytabloid t)
      = ∑ π : colStab t, (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ)
          • e (k := k) ((π : Equiv.Perm (Fin (nOf μ))) (lab hμ t 1 (by norm_num)))
              ((π : Equiv.Perm (Fin (nOf μ))) (lab hμ t 2 le_rfl)) := by
  rw [phi2, ext_polytabloid]; rfl

theorem phi2_polytabloid_mem (hμ : HookLeg μ 2) (t : Tableau μ) :
    InLam2Std (phi2 (k := k) hμ (polytabloid t)) := by
  set a := lab hμ t 0 (by norm_num)
  set b := lab hμ t 1 (by norm_num)
  set c := lab hμ t 2 le_rfl
  have hab : a ≠ b := lab_ne hμ t _ _ (by norm_num)
  have hac : a ≠ c := lab_ne hμ t _ _ (by norm_num)
  have hbc : b ≠ c := lab_ne hμ t _ _ (by norm_num)
  have ha := colPattern_lab hμ t (r := 0) (by norm_num)
  have hb := colPattern_lab hμ t (r := 1) (by norm_num)
  have hc := colPattern_lab hμ t (r := 2) le_rfl
  rw [phi2_polytabloid]
  refine ⟨fun i j => ?_, fun i => ?_⟩
  · simp only [Finset.sum_apply, Pi.smul_apply, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun π _ => ?_
    rw [e_skew, smul_neg]
  · simp only [Finset.sum_apply, Pi.smul_apply]
    rw [Finset.sum_comm]
    simp only [← Finset.smul_sum, e_rowsum, smul_sub, Finset.sum_sub_distrib]
    rw [sum_sign_eq_zero (k := k) t hac (swap_mem_colStab (ha.trans hc.symm))
        (fun π => if i = π b then (1 : k) else 0) (fun π => by
          simp [Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne hab.symm hbc]),
      sum_sign_eq_zero (k := k) t hab (swap_mem_colStab (ha.trans hb.symm))
        (fun π => if i = π c then (1 : k) else 0) (fun π => by
          simp [Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm]),
      sub_zero]

theorem phi2_polytabloid_ne (hμ : HookLeg μ 2) (t : Tableau μ) :
    phi2 (k := k) hμ (polytabloid t) ≠ 0 := by
  generalize hbdef : lab hμ t 1 (by norm_num) = b
  generalize hcdef : lab hμ t 2 le_rfl = c
  have hbc : b ≠ c := hbdef ▸ hcdef ▸ lab_ne hμ t _ _ (by norm_num)
  have hsw : Equiv.swap b c ∈ colStab t := swap_mem_colStab (by
    rw [← hbdef, ← hcdef, colPattern_lab, colPattern_lab])
  -- a column-stabiliser element fixing `b` and `c` is the identity
  have hrig : ∀ π : colStab t, (π : Equiv.Perm (Fin (nOf μ))) b = b →
      (π : Equiv.Perm (Fin (nOf μ))) c = c → π = 1 := by
    intro π h1 h2
    apply Subtype.ext
    refine colStab_rigid hμ t π.2 (fun r hr hr1 => ?_)
    rcases (show r = 1 ∨ r = 2 by omega) with rfl | rfl
    · rw [hbdef]; exact h1
    · rw [hcdef]; exact h2
  have hA : (∑ π : colStab t, (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ) •
      (if b = (π : Equiv.Perm (Fin (nOf μ))) b ∧ c = (π : Equiv.Perm (Fin (nOf μ))) c
        then (1 : k) else 0)) = 1 := by
    rw [Finset.sum_eq_single (1 : colStab t)]
    · simp
    · intro π _ hπ
      rw [if_neg (fun h => hπ (hrig π h.1.symm h.2.symm)), smul_zero]
    · simp
  have hB : (∑ π : colStab t, (Equiv.Perm.sign (π : Equiv.Perm (Fin (nOf μ))) : ℤ) •
      (if b = (π : Equiv.Perm (Fin (nOf μ))) c ∧ c = (π : Equiv.Perm (Fin (nOf μ))) b
        then (1 : k) else 0)) = -1 := by
    rw [Finset.sum_eq_single (⟨_, hsw⟩ : colStab t)]
    · simp [Equiv.Perm.sign_swap hbc, Equiv.swap_apply_left, Equiv.swap_apply_right]
    · intro π _ hπ
      have hn : ¬(b = (π : Equiv.Perm (Fin (nOf μ))) c ∧ c = (π : Equiv.Perm (Fin (nOf μ))) b) := by
        rintro ⟨h1, h2⟩
        apply hπ
        have h := hrig (π * ⟨_, hsw⟩)
          (by rw [Subgroup.coe_mul, Equiv.Perm.mul_apply, Equiv.swap_apply_left]; exact h1.symm)
          (by rw [Subgroup.coe_mul, Equiv.Perm.mul_apply, Equiv.swap_apply_right]; exact h2.symm)
        rw [mul_eq_one_iff_eq_inv] at h
        rw [h]; apply Subtype.ext; simp [Equiv.swap_inv]
      rw [if_neg hn, smul_zero]
    · simp
  intro h0
  have hval := congrFun (congrFun h0 b) c
  rw [phi2_polytabloid, hbdef, hcdef] at hval
  simp only [Finset.sum_apply, Pi.smul_apply, Pi.zero_apply, e, smul_sub,
    Finset.sum_sub_distrib, hA, hB] at hval
  norm_num at hval

/-- **`S^(n-2,1,1) ≅ Λ²V_std`.** `Φ₂` commutes with the symmetric group, is injective on the
Specht module of the hook `(n-2,1,1)`, and maps it onto `Λ²V_std`. -/
theorem hook2_specht_equiv (hunit : ∀ c : k, c ≠ 0 → IsUnit c)
    (hsimple : ∀ N : Submodule k (Mtab (k := k) μ), N ≤ SpechtSubmodule (k := k) μ →
      (∀ σ : Equiv.Perm (Fin (nOf μ)), ∀ x ∈ N, Mtab.rep μ σ x ∈ N) →
      N = ⊥ ∨ N = SpechtSubmodule (k := k) μ)
    (hμ : HookLeg μ 2) (t₀ : Tableau μ) :
    (∀ σ x, phi2 (k := k) hμ (Mtab.rep μ σ x) = act σ (phi2 hμ x)) ∧
    (∀ x ∈ SpechtSubmodule (k := k) μ, ∀ y ∈ SpechtSubmodule (k := k) μ,
      phi2 hμ x = phi2 hμ y → x = y) ∧
    (∀ x ∈ SpechtSubmodule (k := k) μ, InLam2Std (phi2 hμ x)) ∧
    (∀ f, InLam2Std f → ∃ x ∈ SpechtSubmodule (k := k) μ, phi2 hμ x = f) := by
  have hinto : ∀ x ∈ SpechtSubmodule (k := k) μ, InLam2Std (phi2 hμ x) := by
    intro x hx
    refine Submodule.span_induction (p := fun x _ => InLam2Std (phi2 (k := k) hμ x))
      ?_ ?_ ?_ ?_ hx
    · rintro _ ⟨t, rfl⟩; exact phi2_polytabloid_mem hμ t
    · exact ⟨fun i j => by simp, fun i => by simp⟩
    · rintro x y _ _ ⟨hx1, hx2⟩ ⟨hy1, hy2⟩
      refine ⟨fun i j => ?_, fun i => ?_⟩
      · simp only [map_add, Pi.add_apply]; rw [hx1, hy1]; ring
      · simp only [map_add, Pi.add_apply, Finset.sum_add_distrib]; rw [hx2, hy2, add_zero]
    · rintro c x _ ⟨hx1, hx2⟩
      refine ⟨fun i j => ?_, fun i => ?_⟩
      · simp only [map_smul, Pi.smul_apply, smul_eq_mul]; rw [hx1]; ring
      · simp only [map_smul, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]; rw [hx2, mul_zero]
  refine ⟨phi2_rep hμ, ?_, hinto, ?_⟩
  · -- the kernel inside `S^μ` is a subrepresentation; `S^μ` is simple and `Φ₂ e_{t₀} ≠ 0`
    let N : Submodule k (Mtab (k := k) μ) := SpechtSubmodule (k := k) μ ⊓ LinearMap.ker (phi2 hμ)
    have hstab : ∀ σ : Equiv.Perm (Fin (nOf μ)), ∀ x ∈ N, Mtab.rep μ σ x ∈ N := by
      rintro σ x ⟨hxS, hxK⟩
      refine ⟨QOU.BraidKnot.JucysMurphy.rep_mem_spechtSubmodule σ hxS, ?_⟩
      show phi2 hμ (Mtab.rep μ σ x) = 0
      rw [phi2_rep]
      have : phi2 (k := k) hμ x = 0 := hxK
      rw [this]; funext i j; rfl
    rcases hsimple N inf_le_left hstab with hN | hN
    · intro x hx y hy hxy
      have : x - y ∈ N := ⟨sub_mem hx hy, by
        show phi2 hμ (x - y) = 0; rw [map_sub, hxy, sub_self]⟩
      rw [hN, Submodule.mem_bot, sub_eq_zero] at this
      exact this
    · exfalso
      have : polytabloid (k := k) t₀ ∈ N := hN ▸ polytabloid_mem_specht t₀
      exact phi2_polytabloid_ne hμ t₀ this.2
  · have hW : IsSubrep (fun f => ∃ x ∈ SpechtSubmodule (k := k) μ, phi2 hμ x = f) :=
      { zero := ⟨0, zero_mem _, map_zero _⟩
        add := fun _ _ ⟨x, hx, hxv⟩ ⟨y, hy, hyw⟩ =>
          ⟨x + y, add_mem hx hy, by rw [map_add, hxv, hyw]⟩
        smul := fun c _ ⟨x, hx, hxv⟩ => ⟨c • x, Submodule.smul_mem _ c hx, by rw [map_smul, hxv]⟩
        act := fun σ _ ⟨x, hx, hxv⟩ =>
          ⟨Mtab.rep μ σ x, QOU.BraidKnot.JucysMurphy.rep_mem_spechtSubmodule σ hx,
            by rw [phi2_rep, hxv]⟩ }
    exact lam2Std_irreducible hunit hW
      (fun f ⟨x, hx, hxf⟩ => hxf ▸ hinto x hx)
      ⟨_, ⟨_, polytabloid_mem_specht t₀, rfl⟩, phi2_polytabloid_ne hμ t₀⟩

/-! ## `n = 10`: `S^(9,1)` and `S^(8,1,1)` -/

/-- The Young diagram of the partition `(9,1)`. -/
def mu91 : YoungDiagram := YoungDiagram.ofRowLens [9, 1] (by decide)

/-- The Young diagram of the partition `(8,1,1)`. -/
def mu811 : YoungDiagram := YoungDiagram.ofRowLens [8, 1, 1] (by decide)

theorem hookLeg_mu91 : HookLeg mu91 1 := by
  refine ⟨fun ⟨i, j⟩ h hi => ?_, ?_⟩
  · rw [mu91, YoungDiagram.mem_ofRowLens] at h
    obtain ⟨hl, hj⟩ := h
    simp only [List.length_cons, List.length_nil] at hl
    simp only at hi hl ⊢
    interval_cases i
    · simp at hj; omega
  · rw [mu91, YoungDiagram.mem_ofRowLens]; exact ⟨by simp, by simp⟩

theorem hookLeg_mu811 : HookLeg mu811 2 := by
  refine ⟨fun ⟨i, j⟩ h hi => ?_, ?_⟩
  · rw [mu811, YoungDiagram.mem_ofRowLens] at h
    obtain ⟨hl, hj⟩ := h
    simp only [List.length_cons, List.length_nil] at hl
    simp only at hi hl ⊢
    interval_cases i
    · simp at hj; omega
    · simp at hj; omega
  · rw [mu811, YoungDiagram.mem_ofRowLens]; exact ⟨by simp, by simp⟩

theorem nOf_mu91 : nOf mu91 = 10 := by decide
theorem nOf_mu811 : nOf mu811 = 10 := by decide

/-- A tableau of any shape: the cells, listed in some order. -/
noncomputable def someTableau (μ : YoungDiagram) : Tableau μ :=
  (Fintype.equivFinOfCardEq (by simp [nOf])).symm

/-- **The block's partition labels, proved.** Over `ℂ`, for the
symmetric group on the `10` labels of the hooks `(9,1)` and `(8,1,1)`: `V_std ≅ S^(9,1)` and
`Λ²V_std ≅ S^(8,1,1)`, by equivariant maps out of the Specht modules. -/
theorem exterior_square_specht_S10 :
    nOf mu91 = 10 ∧ nOf mu811 = 10 ∧
    (∀ (σ : Equiv.Perm (Fin (nOf mu91))) x,
        phi1 (k := ℂ) hookLeg_mu91 (Mtab.rep mu91 σ x) = act1 σ (phi1 hookLeg_mu91 x)) ∧
    Function.Injective (phi1 (k := ℂ) hookLeg_mu91) ∧
    (∀ x ∈ SpechtSubmodule (k := ℂ) mu91, InStd (phi1 hookLeg_mu91 x)) ∧
    (∀ v, InStd v → ∃ x ∈ SpechtSubmodule (k := ℂ) mu91, phi1 hookLeg_mu91 x = v) ∧
    (∀ (σ : Equiv.Perm (Fin (nOf mu811))) x,
        phi2 (k := ℂ) hookLeg_mu811 (Mtab.rep mu811 σ x) = act σ (phi2 hookLeg_mu811 x)) ∧
    (∀ x ∈ SpechtSubmodule (k := ℂ) mu811, ∀ y ∈ SpechtSubmodule (k := ℂ) mu811,
      phi2 hookLeg_mu811 x = phi2 hookLeg_mu811 y → x = y) ∧
    (∀ x ∈ SpechtSubmodule (k := ℂ) mu811, InLam2Std (phi2 hookLeg_mu811 x)) ∧
    (∀ f, InLam2Std f → ∃ x ∈ SpechtSubmodule (k := ℂ) mu811, phi2 hookLeg_mu811 x = f) :=
  by
  have hunit : ∀ c : ℂ, c ≠ 0 → IsUnit c := fun c hc => isUnit_iff_ne_zero.2 hc
  obtain ⟨a1, a2, a3, a4⟩ := hook1_specht_equiv hunit hookLeg_mu91 (someTableau _)
  obtain ⟨b1, b2, b3, b4⟩ := hook2_specht_equiv hunit
    (QOU.BraidKnot.SpechtIrreducible.specht_isSimple (k := ℂ) mu811) hookLeg_mu811
    (someTableau _)
  exact ⟨nOf_mu91, nOf_mu811, a1, a2, a3, a4, b1, b2, b3, b4⟩

/-- **Block `prop:exterior-square-borromean`, all of it.** Over `ℂ`: the decomposition
`Λ²(ℂ¹⁰) = grad(V_std) ⊕ Λ²V_std` into irreducibles of dimensions `9` and `36`
(`exterior_square_nat_decomposition_S10`), and the identification of the summands with the
Specht modules `S^(9,1)` and `S^(8,1,1)` (`exterior_square_specht_S10`). -/
theorem exterior_square_borromean_S10 :
    ((∀ f : Fin 10 → Fin 10 → ℂ, IsSkew f → ∃ h g, InStd h ∧ InLam2Std g ∧
        f = ExteriorSquarePerm.grad h + g) ∧
      (∀ (h h' : Fin 10 → ℂ) (g g' : Fin 10 → Fin 10 → ℂ), InStd h → InStd h' →
        InLam2Std g → InLam2Std g' →
        ExteriorSquarePerm.grad h + g = ExteriorSquarePerm.grad h' + g' → h = h' ∧ g = g')) ∧
    (∀ x ∈ SpechtSubmodule (k := ℂ) mu91, ∀ y ∈ SpechtSubmodule (k := ℂ) mu91,
      phi1 hookLeg_mu91 x = phi1 hookLeg_mu91 y → x = y) ∧
    (∀ v, InStd v ↔ ∃ x ∈ SpechtSubmodule (k := ℂ) mu91, phi1 hookLeg_mu91 x = v) ∧
    (∀ x ∈ SpechtSubmodule (k := ℂ) mu811, ∀ y ∈ SpechtSubmodule (k := ℂ) mu811,
      phi2 hookLeg_mu811 x = phi2 hookLeg_mu811 y → x = y) ∧
    (∀ f, InLam2Std f ↔ ∃ x ∈ SpechtSubmodule (k := ℂ) mu811, phi2 hookLeg_mu811 x = f) := by
  obtain ⟨d1, d2, -⟩ := ExteriorSquarePerm.exterior_square_nat_decomposition_S10
  obtain ⟨-, -, -, a2, a3, a4, -, b2, b3, b4⟩ := exterior_square_specht_S10
  refine ⟨⟨d1, d2⟩, fun x _ y _ h => a2 h, fun v => ⟨a4 v, ?_⟩, b2,
    fun f => ⟨b4 f, ?_⟩⟩
  · rintro ⟨x, hx, rfl⟩; exact a3 x hx
  · rintro ⟨x, hx, rfl⟩; exact b3 x hx

end QOU.MassTheory.ExteriorSquareSpecht
