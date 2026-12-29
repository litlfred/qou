/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.JucysMurphyOV
import HeckeTemperleyLieb.SpechtCharFreeStandardBasis

/-!
# Division-Free Integral Okounkov–Vershik Seminormal Vectors (`8ed2`, `AGENTS.md §7c`)

De-abstracts the `[Field k] [CharZero k]` typeclass binders on the Okounkov–Vershik / Murphy–Young
seminormal-vector existence and linear-independence theorems (`BraidKnotOctonion.JucysMurphyOV`,
bean `8ed2`) down to **`[CommRing k]`** (`0` `[Field]` binders, `0 sorry`, `0` custom axioms):

1. **Characteristic-Free Base Eigen-Equation (`jm_eigen_colSuperstandard_commRing`, `[CommRing k]`):**
   Transfers `ColSuperstandardEigen.jm_eigen_colSuperstandard'` from `ℚ` to **every** commutative ring
   `k` (of arbitrary characteristic) via integer polytabloid coordinate functoriality
   (`SpechtBaseChange.polytabloid_apply_eq_intCast` + `Int.cast_injective`). Consequently,
   `seminormalVector_base_exists_commRing` holds over every `[CommRing k] [Nontrivial k]` using
   `SpechtCharFreeStandardBasis.polytabloid_ne_zero_charFree`.

2. **Denominator-Cleared Murphy–Young Transport (`seminormalVector_data_step_integral`):**
   Replaces the rational seminormal step `w = ρ(s) v − (c_b − c_a)⁻¹ • v` with the **division-free
   integral step** `w_int := (c_b − c_a) • ρ(s) v − v`.
   - Over **every** `[CommRing k]`: `w_int ∈ SpechtSubmodule (k := k) μ` and satisfies all swapped
     Jucys–Murphy eigenvalue equations `ρ(X_s) w_int = cellContent(T', s) • w_int` (`0` division).
   - Over **every** `ℤ`-torsion-free `[CommRing k] [NoZeroSMulDivisors ℤ k]`: `v ≠ 0` and `(c_b − c_a)² ≠ 1`
     imply `w_int ≠ 0` because `d • ρ(s) v = v` forces `(d² − 1) • v = 0` with `d² − 1 ≠ 0` in `ℤ`.

3. **Integral Seminormal Existence (`seminormalVector_data_exists_integral`, `jucysMurphy_eigenvalue_integral`):**
   For **every** `[CommRing k] [Nontrivial k] [NoZeroSMulDivisors ℤ k]` (including `k = ℤ` and
   `k = ℤ[q, q⁻¹]`) and **every** standard Young tableau `T` of shape `μ`, there exists an explicit
   `sv : QOU.BraidKnot.JucysMurphy.SeminormalVector (k := k) μ` with `sv.T = T`.

4. **Domain Linear Independence (`exists_indep_integral_seminormal_family`):**
   Generalizes `linearIndependent_of_joint_eigenvectors` from `[Field k]` to any integral domain
   `[CommRing k] [IsDomain k]`, establishing `k`-linear independence of the `#SYT(μ)` integral
   seminormal vectors over **every** `[CommRing k] [IsDomain k] [CharZero k]` (in particular over `ℤ`).

-- Ref: [vershik-kerov1977] A. M. Vershik, S. V. Kerov, Functional Anal. Appl. 11 (1977), 1–11.
-- Ref: [okounkov-vershik1996] A. Okounkov, A. Vershik, Selecta Math. (N.S.) 2 (1996), 581–605.
-- Ref: [murphy1995] G. E. Murphy, J. Algebra 173 (1995), 97–121.
-/

set_option autoImplicit false

open scoped BigOperators
open MonoidAlgebra

namespace QOU.BraidKnot.IntegralSeminormalJucysMurphy

open QOU.BraidKnot
open QOU.BraidKnot.JucysMurphy
open QOU.BraidKnot.ColSuperstandardTableau

/-! ## §1. `ℤ`-Torsion-Freeness on `M^μ` & Characteristic-Free Base Eigen-Equation -/

/-- If `k` has no `ℤ`-scalar zero divisors, neither does the tabloid permutation module
`Specht.Mtab (k := k) μ = (Tabloid μ →₀ k)`. -/
theorem mtab_eq_zero_of_zsmul_eq_zero {k : Type} [CommRing k] [NoZeroSMulDivisors ℤ k]
    {μ : YoungDiagram} {d : ℤ} (hd : d ≠ 0) {v : Specht.Mtab (k := k) μ}
    (hv : d • v = 0) : v = 0 := by
  ext x
  have hx : d • v x = 0 := by
    have happ := congrArg (fun f : Specht.Mtab (k := k) μ => f x) hv
    simpa [Finsupp.smul_apply] using happ
  exact (eq_zero_or_eq_zero_of_smul_eq_zero hx).resolve_left hd

/-- Tabloid coordinate evaluation of the Jucys–Murphy polytabloid action via integer cast. -/
theorem jm_polytabloid_apply_eq_intCast {R : Type} [CommRing R] (μ : YoungDiagram)
    (s : Fin (Specht.nOf μ)) (t : Specht.Tableau μ) (x : Specht.Tabloid μ) :
    ((Specht.Mtab.rep (k := R) μ).asAlgebraHom (jucysMurphy (k := R) (Specht.nOf μ) s)
        (Specht.polytabloid (k := R) t)) x
      = ((∑ j ∈ Finset.univ.filter (fun j : Fin (Specht.nOf μ) => j.val < s.val),
            (Specht.polytabloid (k := ℤ) ((Equiv.swap j s) • t)) x : ℤ) : R) := by
  rw [OVBaseSeminormalVector.jm_smul_polytabloid, Finsupp.finset_sum_apply, Int.cast_sum]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  exact SpechtBaseChange.polytabloid_apply_eq_intCast ((Equiv.swap j s) • t) x

/-- **Characteristic-free OV eigen-equation on the column-superstandard polytabloid `e_{T₀}`:**
over **every** commutative ring `k` (`0` `[Field]`, `0` `[CharZero]`), each Jucys–Murphy element
`X_s` acts on `e_{T₀}` by the integer content `cellContent (colSuperstandard μ s)`. -/
theorem jm_eigen_colSuperstandard_commRing {k : Type} [CommRing k]
    (μ : YoungDiagram) (s : Fin (Specht.nOf μ)) :
    (Specht.Mtab.rep (k := k) μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) s)
        (Specht.polytabloid (k := k) (colSuperstandard μ))
      = (cellContent ((colSuperstandard μ s : ℕ × ℕ))) •
          Specht.polytabloid (k := k) (colSuperstandard μ) := by
  have hQ :
      (Specht.Mtab.rep (k := ℚ) μ).asAlgebraHom (jucysMurphy (k := ℚ) (Specht.nOf μ) s)
          (Specht.polytabloid (k := ℚ) (colSuperstandard μ))
        = (cellContent ((colSuperstandard μ s : ℕ × ℕ))) •
            Specht.polytabloid (k := ℚ) (colSuperstandard μ) := by
    rw [ColSuperstandardEigen.jm_eigen_colSuperstandard' (k := ℚ) μ s]
    rw [cellContent, sub_smul, natCast_zsmul, natCast_zsmul]
  ext x
  have hQx :
      ((∑ j ∈ Finset.univ.filter (fun j : Fin (Specht.nOf μ) => j.val < s.val),
            (Specht.polytabloid (k := ℤ) ((Equiv.swap j s) • colSuperstandard μ)) x : ℤ) : ℚ)
        = ((cellContent ((colSuperstandard μ s : ℕ × ℕ)) *
              (Specht.polytabloid (k := ℤ) (colSuperstandard μ)) x : ℤ) : ℚ) := by
    have h := congrArg (fun f : Specht.Mtab (k := ℚ) μ => f x) hQ
    (try dsimp only at h)
    rw [jm_polytabloid_apply_eq_intCast (R := ℚ) μ s (colSuperstandard μ) x,
        Finsupp.smul_apply,
        SpechtBaseChange.polytabloid_apply_eq_intCast (S := ℚ) (colSuperstandard μ) x,
        zsmul_eq_mul, ← Int.cast_mul] at h
    exact h
  have hZ :
      (∑ j ∈ Finset.univ.filter (fun j : Fin (Specht.nOf μ) => j.val < s.val),
          (Specht.polytabloid (k := ℤ) ((Equiv.swap j s) • colSuperstandard μ)) x)
        = cellContent ((colSuperstandard μ s : ℕ × ℕ)) *
            (Specht.polytabloid (k := ℤ) (colSuperstandard μ)) x :=
    Int.cast_injective hQx
  rw [jm_polytabloid_apply_eq_intCast (R := k) μ s (colSuperstandard μ) x, hZ,
      Finsupp.smul_apply,
      SpechtBaseChange.polytabloid_apply_eq_intCast (S := k) (colSuperstandard μ) x,
      zsmul_eq_mul, Int.cast_mul]

/-- **Characteristic-free base seminormal vector (`[CommRing k] [Nontrivial k]`):**
the column-superstandard polytabloid `e_{T₀}` is a nonzero simultaneous JM eigenvector in `S^μ`
over every nontrivial commutative ring `k`. -/
theorem seminormalVector_base_exists_commRing {k : Type} [CommRing k] [Nontrivial k]
    (μ : YoungDiagram) :
    ∃ T₀ : QOU.BraidKnot.StandardYoungTableau μ,
      ∃ v : Specht.Mtab (k := k) μ,
        v ∈ Specht.SpechtSubmodule (k := k) μ ∧ v ≠ 0 ∧
          ∀ s : Fin (Specht.nOf μ),
            (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) s) v
              = (cellContent ((tableauCellEquiv μ T₀ s : ℕ × ℕ))) • v := by
  have hbridge : tableauCellEquiv μ (colSuperstandardSYT μ) = colSuperstandard μ :=
    sytToTableau_colSuperstandardSYT μ
  refine ⟨colSuperstandardSYT μ, Specht.polytabloid (k := k) (colSuperstandard μ),
    Specht.polytabloid_mem_specht _,
    SpechtCharFreeStandardBasis.polytabloid_ne_zero_charFree (R := k) μ (colSuperstandard μ),
    ?_⟩
  intro s
  rw [hbridge]
  exact jm_eigen_colSuperstandard_commRing (k := k) μ s

/-! ## §2. Division-Free Integral 2×2 Murphy–Young Seminormal Block (`[CommRing k]`) -/

/-- **Integral 2×2 seminormal eigenvalue swap (`0` `[Field]`, `0` division):**
if `S² = 1`, `S·A·S = B − S`, `A v = ca • v`, and `B v = cb • v` (`ca, cb : ℤ`), then the
denominator-cleared vector `w := (cb − ca) • S v − v` satisfies `A w = cb • w` and `B w = ca • w`
over **any** commutative ring `k` and `k`-module `V`. -/
theorem end_conj_shift_eigenvector_pair_integral {k : Type} [CommRing k]
    {V : Type*} [AddCommGroup V] [Module k V]
    (S A B : Module.End k V) (hS2 : S * S = 1) (hconj : S * A * S = B - S)
    {v : V} {ca cb : ℤ} (hA : A v = ca • v) (hB : B v = cb • v) :
    A ((cb - ca) • S v - v) = cb • ((cb - ca) • S v - v) ∧
      B ((cb - ca) • S v - v) = ca • ((cb - ca) • S v - v) := by
  have hAS : A * S = S * B - 1 := by
    calc A * S = (S * S) * (A * S) := by rw [hS2, one_mul]
      _ = S * (S * A * S) := by noncomm_ring
      _ = S * (B - S) := by rw [hconj]
      _ = S * B - 1 := by rw [mul_sub, hS2]
  have hBS : B * S = S * A + 1 := by
    have hB' : B = S * A * S + S := by rw [hconj, sub_add_cancel]
    calc B * S = (S * A * S + S) * S := by rw [← hB']
      _ = (S * A) * (S * S) + S * S := by noncomm_ring
      _ = S * A + 1 := by rw [hS2, mul_one]
  have hASv : A (S v) = cb • S v - v := by
    have h := congrArg (fun f : Module.End k V => f v) hAS
    simp only [Module.End.mul_apply, LinearMap.sub_apply, Module.End.one_apply] at h
    rw [h, hB, map_zsmul]
  have hBSv : B (S v) = ca • S v + v := by
    have h := congrArg (fun f : Module.End k V => f v) hBS
    simp only [Module.End.mul_apply, LinearMap.add_apply, Module.End.one_apply] at h
    rw [h, hA, map_zsmul]
  constructor
  · rw [map_sub, map_zsmul, hASv, hA, zsmul_sub, zsmul_sub, smul_smul, smul_smul,
        mul_comm (cb - ca) cb]
    have hv_eq : -((cb - ca) • v) - ca • v = -(cb • v) := by
      rw [sub_zsmul]; abel
    calc (cb * (cb - ca)) • S v - (cb - ca) • v - ca • v
        = (cb * (cb - ca)) • S v + (-((cb - ca) • v) - ca • v) := by abel
      _ = (cb * (cb - ca)) • S v + -(cb • v) := by rw [hv_eq]
      _ = (cb * (cb - ca)) • S v - cb • v := by abel
  · rw [map_sub, map_zsmul, hBSv, hB, zsmul_add, zsmul_sub, smul_smul, smul_smul,
        mul_comm (cb - ca) ca]
    have hv_eq : (cb - ca) • v - cb • v = -(ca • v) := by
      rw [sub_zsmul]; abel
    calc (ca * (cb - ca)) • S v + (cb - ca) • v - cb • v
        = (ca * (cb - ca)) • S v + ((cb - ca) • v - cb • v) := by abel
      _ = (ca * (cb - ca)) • S v + -(ca • v) := by rw [hv_eq]
      _ = (ca * (cb - ca)) • S v - ca • v := by abel

/-- Operators fixed by conjugation `S·C·S = C` preserve eigenvalues under `w = d • S v − v`. -/
theorem end_conj_fix_eigenvector_integral {k : Type} [CommRing k]
    {V : Type*} [AddCommGroup V] [Module k V]
    (S C : Module.End k V) (hS2 : S * S = 1) (hfix : S * C * S = C)
    {v : V} {cc : ℤ} (hC : C v = cc • v) (d : ℤ) :
    C (d • S v - v) = cc • (d • S v - v) := by
  have hCS : C * S = S * C := by
    calc C * S = (S * C * S) * S := by rw [hfix]
      _ = S * C * (S * S) := by noncomm_ring
      _ = S * C := by rw [hS2, mul_one]
  have hCSv : C (S v) = cc • S v := by
    have h := congrArg (fun f : Module.End k V => f v) hCS
    simp only [Module.End.mul_apply] at h
    rw [h, hC, map_zsmul]
  rw [map_sub, map_zsmul, hCSv, hC, zsmul_sub, smul_smul, smul_smul, mul_comm]

/-- Nonvanishing of `d • S v − v` whenever `S² = 1` and `(d² − 1) • v ≠ 0`. -/
theorem end_involution_eigenvector_ne_integral {k : Type} [CommRing k]
    {V : Type*} [AddCommGroup V] [Module k V]
    (S : Module.End k V) (hS2 : S * S = 1) {v : V} {d : ℤ}
    (hdv : (d ^ 2 - 1) • v ≠ 0) :
    d • S v - v ≠ 0 := by
  intro h0
  have hdSv : d • S v = v := sub_eq_zero.mp h0
  have hSSv : S (S v) = v := by
    have h := congrArg (fun f : Module.End k V => f v) hS2
    simpa [Module.End.mul_apply] using h
  have hd2 : (d ^ 2) • v = v := by
    calc (d ^ 2) • v
        = (d * d) • S (S v) := by rw [sq, hSSv]
      _ = d • (d • S (S v)) := mul_smul d d (S (S v))
      _ = d • S (d • S v) := by rw [map_zsmul]
      _ = v := by rw [hdSv, hdSv]
  apply hdv
  rw [sub_zsmul, one_zsmul, hd2]
  abel

/-- **Denominator-cleared seminormal induction step (`[CommRing k] [NoZeroSMulDivisors ℤ k]`):**
transports a simultaneous JM eigenvector along `AdjacentSwapStep μ T T'` without division. -/
theorem seminormalVector_data_step_integral {k : Type} [CommRing k] [NoZeroSMulDivisors ℤ k]
    (μ : YoungDiagram) {T T' : QOU.BraidKnot.StandardYoungTableau μ}
    (hstep : AdjacentSwapStep μ T T')
    (h : ∃ v : Specht.Mtab (k := k) μ,
        v ∈ Specht.SpechtSubmodule (k := k) μ ∧ v ≠ 0 ∧
          ∀ s : Fin (Specht.nOf μ),
            (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) s) v
              = (cellContent ((tableauCellEquiv μ T s : ℕ × ℕ))) • v) :
    ∃ v : Specht.Mtab (k := k) μ,
      v ∈ Specht.SpechtSubmodule (k := k) μ ∧ v ≠ 0 ∧
        ∀ s : Fin (Specht.nOf μ),
          (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) s) v
            = (cellContent ((tableauCellEquiv μ T' s : ℕ × ℕ))) • v := by
  obtain ⟨a, b, hab, hca', hcb', hother, _hne, hsq⟩ := hstep
  obtain ⟨v, hmem, hnz, heig⟩ := h
  set S : Module.End k (Specht.Mtab (k := k) μ) :=
    (Specht.Mtab.rep (k := k) μ).asAlgebraHom (single (Equiv.swap a b) (1 : k))
  set ca : ℤ := cellContent ((tableauCellEquiv μ T a : ℕ × ℕ))
  set cb : ℤ := cellContent ((tableauCellEquiv μ T b : ℕ × ℕ))
  set d : ℤ := cb - ca
  have hS2 : S * S = 1 := by
    dsimp [S]
    rw [← map_mul, single_mul_single, one_mul, Equiv.swap_mul_self, ← MonoidAlgebra.one_def,
        map_one]
  have hconjE :
      S * (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) a) * S
        = (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) b) - S := by
    dsimp [S]
    rw [← map_mul, ← map_mul, conj_jucysMurphy_self a b hab, map_sub]
  have hfixE : ∀ s : Fin (Specht.nOf μ), s ≠ a → s ≠ b →
      S * (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) s) * S
        = (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) s) := by
    intro s hsa hsb
    dsimp [S]
    rw [← map_mul, ← map_mul, conj_jucysMurphy_other a b s hab hsa hsb]
  have hd2_ne : d ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr hsq
  have hdv_ne : (d ^ 2 - 1) • v ≠ 0 := fun h0 =>
    hnz (mtab_eq_zero_of_zsmul_eq_zero hd2_ne h0)
  refine ⟨d • S v - v, ?_, end_involution_eigenvector_ne_integral S hS2 hdv_ne, ?_⟩
  · refine sub_mem ?_ hmem
    have hSv_mem : S v ∈ Specht.SpechtSubmodule (k := k) μ := by
      have hSv_eq : S v = Specht.Mtab.rep (k := k) μ (Equiv.swap a b) v := by
        dsimp [S]
        rw [Representation.asAlgebraHom_single, one_smul]
      rw [hSv_eq]
      exact rep_mem_spechtSubmodule _ hmem
    exact zsmul_mem hSv_mem d
  · intro s
    have hpair := end_conj_shift_eigenvector_pair_integral S _ _ hS2 hconjE (heig a) (heig b)
    rcases eq_or_ne s a with rfl | hsa
    · rw [hca']; exact hpair.1
    · rcases eq_or_ne s b with rfl | hsb
      · rw [hcb']; exact hpair.2
      · rw [hother s hsa hsb]
        exact end_conj_fix_eigenvector_integral S _ hS2 (hfixE s hsa hsb) (heig s) d

/-! ## §3. Discharging Bean `8ed2`: Division-Free `seminormalVector_data_exists` & Domain Independence -/

/-- **Division-Free Okounkov–Vershik Existence Theorem (Discharges `8ed2` over `[CommRing k]`):**
over **every** nontrivial `ℤ`-torsion-free commutative ring `k` (`0` `[Field]` binders — holds in
particular at `k = ℤ` and `k = ℤ[q, q⁻¹]`), every standard Young tableau `T` of shape `μ` admits
a nonzero simultaneous Jucys–Murphy eigenvector in `S^μ_k` with eigenvalue tuple `cellContent`. -/
theorem seminormalVector_data_exists_integral
    {k : Type} [CommRing k] [Nontrivial k] [NoZeroSMulDivisors ℤ k]
    (μ : YoungDiagram) (T : QOU.BraidKnot.StandardYoungTableau μ) :
    ∃ v : Specht.Mtab (k := k) μ,
      v ∈ Specht.SpechtSubmodule (k := k) μ ∧ v ≠ 0 ∧
        ∀ s : Fin (Specht.nOf μ),
          (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) s) v
            = (cellContent ((tableauCellEquiv μ T s : ℕ × ℕ))) • v := by
  obtain ⟨T₀, hbase⟩ := seminormalVector_base_exists_commRing (k := k) μ
  have hchain : Relation.ReflTransGen (AdjacentSwapStep μ) T₀ T :=
    syt_adjacentSwap_connected μ T₀ T
  induction hchain with
  | refl => exact hbase
  | tail _ hstep ih => exact seminormalVector_data_step_integral μ hstep ih

/-- **Integral `SeminormalVector` bundle existence (`[CommRing k] [Nontrivial k] [NoZeroSMulDivisors ℤ k]`):**
directly inhabits `QOU.BraidKnot.JucysMurphy.SeminormalVector (k := k) μ` at every `T` without `[Field k]`. -/
theorem jucysMurphy_eigenvalue_integral
    {k : Type} [CommRing k] [Nontrivial k] [NoZeroSMulDivisors ℤ k]
    (μ : YoungDiagram) (T : QOU.BraidKnot.StandardYoungTableau μ) :
    ∃ sv : SeminormalVector (k := k) μ, sv.T = T := by
  obtain ⟨v, hmem, hnz, hisEig⟩ := seminormalVector_data_exists_integral (k := k) μ T
  exact ⟨{ T := T
           v := v
           mem := hmem
           nz := hnz
           cellOf := tableauCellEquiv μ T
           isEig := hisEig }, rfl⟩

/-- **Specialization to `k = ℤ`:** exact integral Murphy–Young simultaneous JM eigenvectors in `S^μ_ℤ`. -/
theorem jucysMurphy_eigenvalue_int
    (μ : YoungDiagram) (T : QOU.BraidKnot.StandardYoungTableau μ) :
    ∃ sv : SeminormalVector (k := ℤ) μ, sv.T = T :=
  jucysMurphy_eigenvalue_integral (k := ℤ) μ T

/-- **Joint-eigenvector linear independence over any `[CommRing k] [IsDomain k]` (`0` `[Field]`):**
eliminates the unnecessary `[Field k]` binder from `linearIndependent_of_joint_eigenvectors`. -/
theorem linearIndependent_of_joint_eigenvectors_domain
    {k : Type} [CommRing k] [IsDomain k]
    {V : Type*} [AddCommGroup V] [Module k V] [NoZeroSMulDivisors k V]
    {ι S : Type*} [DecidableEq ι]
    (A : S → V →ₗ[k] V) (v : ι → V) (c : ι → S → k)
    (hnz : ∀ i, v i ≠ 0)
    (heig : ∀ i s, A s (v i) = c i s • v i)
    (hinj : Function.Injective c) :
    LinearIndependent k v := by
  rw [linearIndependent_iff']
  intro t
  induction t using Finset.strongInduction with
  | _ t IH =>
    intro g hrel j hj
    by_cases hcard : t.card ≤ 1
    · have ht : t = {j} := Finset.eq_singleton_iff_unique_mem.mpr
        ⟨hj, fun x hx => Finset.card_le_one.mp hcard x hx j hj⟩
      rw [ht, Finset.sum_singleton] at hrel
      exact (eq_zero_or_eq_zero_of_smul_eq_zero hrel).resolve_right (hnz j)
    · push_neg at hcard
      obtain ⟨i₀, hi₀t, hi₀j⟩ : ∃ i₀ ∈ t, i₀ ≠ j := by
        obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.mp hcard
        rcases eq_or_ne a j with rfl | haj
        · exact ⟨b, hb, fun h => hab h.symm⟩
        · exact ⟨a, ha, haj⟩
      obtain ⟨s₀, hs₀⟩ := Function.ne_iff.mp (fun h : c i₀ = c j => hi₀j (hinj h))
      have h1 : ∑ i ∈ t, (g i * c i s₀) • v i = 0 := by
        have h := congrArg (A s₀) hrel
        rw [map_sum, map_zero] at h
        calc ∑ i ∈ t, (g i * c i s₀) • v i
            = ∑ i ∈ t, A s₀ (g i • v i) := by
              refine Finset.sum_congr rfl fun i _ => ?_
              rw [map_smul, heig, smul_smul]
          _ = 0 := h
      have h2 : ∑ i ∈ t, (g i * c i₀ s₀) • v i = 0 := by
        calc ∑ i ∈ t, (g i * c i₀ s₀) • v i
            = c i₀ s₀ • ∑ i ∈ t, g i • v i := by
              rw [Finset.smul_sum]
              refine Finset.sum_congr rfl fun i _ => ?_
              rw [smul_smul, mul_comm]
          _ = 0 := by rw [hrel, smul_zero]
      have hrel2 : ∑ i ∈ t, (g i * (c i s₀ - c i₀ s₀)) • v i = 0 := by
        calc ∑ i ∈ t, (g i * (c i s₀ - c i₀ s₀)) • v i
            = ∑ i ∈ t, ((g i * c i s₀) • v i - (g i * c i₀ s₀) • v i) := by
              refine Finset.sum_congr rfl fun i _ => ?_
              rw [mul_sub, sub_smul]
          _ = (∑ i ∈ t, (g i * c i s₀) • v i) - ∑ i ∈ t, (g i * c i₀ s₀) • v i :=
              Finset.sum_sub_distrib _ _
          _ = 0 := by rw [h1, h2, sub_zero]
      have hrel3 : ∑ i ∈ t.erase i₀, (g i * (c i s₀ - c i₀ s₀)) • v i = 0 := by
        have h := Finset.add_sum_erase t (fun i => (g i * (c i s₀ - c i₀ s₀)) • v i) hi₀t
        rw [hrel2] at h
        simpa [sub_self] using h
      have hIH := IH (t.erase i₀) (Finset.erase_ssubset hi₀t)
        (fun i => g i * (c i s₀ - c i₀ s₀)) hrel3 j
        (Finset.mem_erase.mpr ⟨Ne.symm hi₀j, hj⟩)
      rcases mul_eq_zero.mp hIH with h | h
      · exact h
      · exact absurd (sub_eq_zero.mp h).symm hs₀

/-- `Tabloid μ →₀ k` is `k`-torsion-free whenever `k` is an integral domain. -/
instance instNoZeroSMulDivisorsMtab {k : Type} [CommRing k] [IsDomain k] (μ : YoungDiagram) :
    NoZeroSMulDivisors k (Specht.Mtab (k := k) μ) := by
  refine ⟨fun {c x} hcx => ?_⟩
  by_cases hc : c = 0
  · exact Or.inl hc
  · refine Or.inr ?_
    ext d
    have hd : c * x d = 0 := by
      have happ := congrArg (fun f : Specht.Mtab (k := k) μ => f d) hcx
      simpa [Finsupp.smul_apply] using happ
    exact (mul_eq_zero.mp hd).resolve_left hc

/-- **Linear Independence of Integral Seminormal Family over Any Char-0 Domain (`0` `[Field]`):**
over every characteristic-zero integral domain `k` (including `k = ℤ` and `k = ℤ[q, q⁻¹]`),
there exists a `#SYT(μ)`-indexed family of integral seminormal vectors in `S^μ_k` that is
`k`-linearly independent. -/
theorem exists_indep_integral_seminormal_family
    {k : Type} [CommRing k] [IsDomain k] [CharZero k] (μ : YoungDiagram) :
    ∃ b : QOU.BraidKnot.StandardYoungTableau μ → SeminormalVector (k := k) μ,
      LinearIndependent k (fun T => (b T).v) := by
  haveI : NoZeroSMulDivisors ℤ k := by
    refine ⟨fun {n x} hnx => ?_⟩
    rw [zsmul_eq_mul] at hnx
    rcases mul_eq_zero.mp hnx with hn | hx
    · exact Or.inl (Int.cast_eq_zero.mp hn)
    · exact Or.inr hx
  choose v hmem hnz hisEig using
    fun T : QOU.BraidKnot.StandardYoungTableau μ => seminormalVector_data_exists_integral (k := k) μ T
  haveI : DecidableEq (QOU.BraidKnot.StandardYoungTableau μ) :=
    QOU.BraidKnot.StandardYoungTableau.encode_injective.decidableEq
  refine ⟨fun T => { T := T, v := v T, mem := hmem T, nz := hnz T,
                     cellOf := tableauCellEquiv μ T, isEig := hisEig T }, ?_⟩
  refine linearIndependent_of_joint_eigenvectors_domain
    (fun s : Fin (Specht.nOf μ) =>
      (Specht.Mtab.rep μ).asAlgebraHom (jucysMurphy (k := k) (Specht.nOf μ) s))
    (fun T => v T)
    (fun T s => ((cellContent ((tableauCellEquiv μ T s : ℕ × ℕ)) : ℤ) : k))
    hnz ?_ ?_
  · intro T s
    rw [hisEig T s]
    exact (Int.cast_smul_eq_zsmul k _ _).symm
  · intro T T' hTT'
    apply syt_content_tuple_injective μ T T'
    intro s
    have hs : ((cellContent ((tableauCellEquiv μ T s : ℕ × ℕ)) : ℤ) : k)
        = ((cellContent ((tableauCellEquiv μ T' s : ℕ × ℕ)) : ℤ) : k) := congrFun hTT' s
    exact_mod_cast hs

/-- **Specialization to `k = ℤ`:** `#SYT(μ)` `ℤ`-linearly independent simultaneous JM eigenvectors
in `SpechtSubmodule (k := ℤ) μ`. -/
theorem exists_indep_seminormal_family_int (μ : YoungDiagram) :
    ∃ b : QOU.BraidKnot.StandardYoungTableau μ → SeminormalVector (k := ℤ) μ,
      LinearIndependent ℤ (fun T => (b T).v) :=
  exists_indep_integral_seminormal_family (k := ℤ) μ

end QOU.BraidKnot.IntegralSeminormalJucysMurphy
