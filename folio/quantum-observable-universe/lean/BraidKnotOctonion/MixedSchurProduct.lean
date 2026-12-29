/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.SymmetricFunctions.Cut
import MathlibExt.MixedJacobiTrudiSpan
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

set_option autoImplicit false

/-!
# Products of mixed Jacobi–Trudi determinants have non-negative coefficients

Let `h`, `hs` be sequences in a commutative ring with value `1` at `0` and `0` at negative integers. The
product of two of the determinants for pairs of partitions is a combination of such determinants with
coefficients in `ℕ`, which do not depend on the ring or the sequences (`mixed_product`).

It is enough to prove this for independent variables `h_n`, `h*_n`. The homomorphism `phi N` with
`h_n ↦ h_n`, `h*_n ↦ h_{N - n}` to the symmetric functions with `h_N = 1` and `h_n = 0` for `n > N` takes
the determinant for `lam`, `mu` to the Schur function of the partition with the parts `N - mu_j` and `lam_i`
(`phi_pairDet`). For large `N` it is injective on the combinations of a finite set of determinants, and in
its target the coefficients are sums of Littlewood–Richardson coefficients.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus,
Theorem 3.5
-/

namespace MathlibExt.MeridianDeterminant

open Finset QOU.SymmetricFunctions QOU.Mathlib.JacobiTrudi

section Map

variable {B C : Type*} [CommRing B] [CommRing C]

/-- the sequence with value `1` at `0` and `f n` at `n + 1` -/
def ser (f : ℕ → C) (n : ℤ) : C := if 0 < n then f (n.toNat - 1) else if n = 0 then 1 else 0

theorem ser_eq {h : ℤ → C} (h0 : h 0 = 1) (hn : ∀ n < 0, h n = 0) : ser (fun n : ℕ => h (n + 1)) = h := by
  funext n
  unfold ser
  split_ifs with h1 h2
  · exact congrArg h (by omega)
  · rw [h2, h0]
  · rw [hn n (by omega)]

theorem map_ser (φ : B →+* C) (f : ℕ → B) (n : ℤ) : φ (ser f n) = ser (fun n => φ (f n)) n := by
  unfold ser; split_ifs <;> simp

theorem pairDet_eq (h hs : ℤ → C) (p : YoungDiagram × YoungDiagram) : pairDet h hs p =
    ∑ σ : Equiv.Perm (Fin (p.2.colLen 0 + p.1.colLen 0)), (Equiv.Perm.sign σ : ℤ) •
      ∏ i, entry h hs (stars _ _) (index p.1 p.2 _ _) (σ i : ℕ) i :=
  StandardMonomial.dt_apply _

theorem map_pairDet (φ : B →+* C) (h hs : ℤ → B) (p : YoungDiagram × YoungDiagram) :
    φ (pairDet h hs p) = pairDet (fun n => φ (h n)) (fun n => φ (hs n)) p := by
  rw [pairDet_eq, pairDet_eq, map_sum]
  refine sum_congr rfl fun σ _ => ?_
  rw [map_zsmul, map_prod]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  unfold entry; split_ifs <;> rfl

end Map

/-- the parts `N - mu_j` in reverse order, then the parts `lam_i` -/
def joint (N : ℕ) (p : YoungDiagram × YoungDiagram) (i : ℕ) : ℕ :=
  if i < p.2.colLen 0 then N - p.2.rowLen (p.2.colLen 0 - 1 - i) else p.1.rowLen (i - p.2.colLen 0)

theorem rowLen_pos {mu : YoungDiagram} {i : ℕ} (h : i < mu.colLen 0) : 0 < mu.rowLen i :=
  YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 h)

theorem rowLen_colLen (mu : YoungDiagram) {i : ℕ} (h : mu.colLen 0 ≤ i) : mu.rowLen i = 0 := by
  by_contra h1
  exact absurd (YoungDiagram.mem_iff_lt_colLen.1 (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h1)))
    (not_lt.2 h)

theorem exists_joint {N : ℕ} (p : YoungDiagram × YoungDiagram) (hN : 2 * (p.1.rowLen 0 + p.2.rowLen 0) < N) :
    ∃ nu : {nu : YoungDiagram // nu.rowLen 0 < N}, ∀ i, nu.1.rowLen i = joint N p i := by
  obtain ⟨nu, hnu⟩ := exists_rows (joint N p) (fun i j hij => by
    have a := p.1.rowLen_anti _ _ (Nat.zero_le (j - p.2.colLen 0))
    unfold joint
    split_ifs with h1 h2 h2
    · have := p.2.rowLen_anti _ _ (show p.2.colLen 0 - 1 - j ≤ p.2.colLen 0 - 1 - i by omega); omega
    · omega
    · have := p.2.rowLen_anti _ _ (Nat.zero_le (p.2.colLen 0 - 1 - i)); omega
    · exact p.1.rowLen_anti _ _ (by omega)) (k := p.2.colLen 0 + p.1.colLen 0) (by
      rw [joint, if_neg (by omega)]; exact rowLen_colLen _ (by omega))
  refine ⟨⟨nu, ?_⟩, hnu⟩
  rw [hnu, joint]
  split_ifs with h
  · have := rowLen_pos (mu := p.2) (i := p.2.colLen 0 - 1 - 0) (by omega); omega
  · have := p.1.rowLen_anti _ _ (Nat.zero_le (0 - p.2.colLen 0)); omega

/-- the pair of partitions can be recovered -/
theorem joint_injective {N : ℕ} {p q : YoungDiagram × YoungDiagram}
    (hp : 2 * (p.1.rowLen 0 + p.2.rowLen 0) < N) (hq : 2 * (q.1.rowLen 0 + q.2.rowLen 0) < N)
    (h : ∀ i, joint N p i = joint N q i) : p = q := by
  have key : ∀ r : YoungDiagram × YoungDiagram, 2 * (r.1.rowLen 0 + r.2.rowLen 0) < N → ∀ i,
      i < r.2.colLen 0 ↔ N < 2 * joint N r i := by
    intro r hr i
    unfold joint
    split_ifs with h
    · have := r.2.rowLen_anti _ _ (Nat.zero_le (r.2.colLen 0 - 1 - i)); omega
    · have := r.1.rowLen_anti _ _ (Nat.zero_le (i - r.2.colLen 0)); omega
  have hc : p.2.colLen 0 = q.2.colLen 0 := eq_of_forall_lt_iff fun i => by rw [key p hp, key q hq, h]
  refine Prod.ext (ext_rowLen fun i => ?_) (ext_rowLen fun i => ?_)
  · have := h (p.2.colLen 0 + i)
    rw [joint, joint, if_neg (by omega), if_neg (by omega), ← hc, Nat.add_sub_cancel_left] at this
    exact this
  · rcases lt_or_ge i (p.2.colLen 0) with hi | hi
    · have := h (p.2.colLen 0 - 1 - i)
      rw [joint, joint, if_pos (by omega), if_pos (by omega), ← hc,
        show p.2.colLen 0 - 1 - (p.2.colLen 0 - 1 - i) = i by omega] at this
      have a := p.2.rowLen_anti _ _ (Nat.zero_le i)
      have b := q.2.rowLen_anti _ _ (Nat.zero_le i)
      omega
    · rw [rowLen_colLen _ hi, rowLen_colLen _ (hc ▸ hi)]

/-- independent variables `h_n`, `h*_n` -/
abbrev Two (R : Type*) [CommRing R] := MvPolynomial (ℕ ⊕ ℕ) R

/-- the variables `h_n` -/
noncomputable def uh (R : Type*) [CommRing R] : ℤ → Two R := ser fun n => MvPolynomial.X (Sum.inl n)

/-- the variables `h*_n` -/
noncomputable def us (R : Type*) [CommRing R] : ℤ → Two R := ser fun n => MvPolynomial.X (Sum.inr n)

/-- `h_n ↦ h_n`, `h*_n ↦ h_{N - n}`, with `h_N = 1` and `h_n = 0` for `n > N` -/
noncomputable def phi (N : ℕ) : Two ℤ →+* Sym ℤ :=
  (MvPolynomial.aeval (Sum.elim (fun n : ℕ => cut ℤ N (Hz ℤ (n + 1)))
    fun n : ℕ => cut ℤ N (Hz ℤ (N - (n + 1)))) : Two ℤ →ₐ[ℤ] Sym ℤ).toRingHom

theorem phi_uh {N : ℕ} (n : ℤ) : phi N (uh ℤ n) = cut ℤ N (Hz ℤ n) := by
  rw [uh, map_ser]
  have : (fun n : ℕ => phi N (MvPolynomial.X (Sum.inl n))) = fun n : ℕ => cut ℤ N (Hz ℤ (n + 1)) :=
    funext fun n => MvPolynomial.aeval_X _ _
  rw [this]
  refine congrFun (ser_eq (h := fun n => cut ℤ N (Hz ℤ n)) ?_ fun n hn => ?_) n
  · simp [Hz, H]
  · simp only [Hz, if_neg (not_le.2 hn), map_zero]

theorem phi_us {N : ℕ} (hN : 0 < N) (n : ℤ) : phi N (us ℤ n) = cut ℤ N (Hz ℤ (N - n)) := by
  rw [us, map_ser]
  have : (fun n : ℕ => phi N (MvPolynomial.X (Sum.inr n))) = fun n : ℕ => cut ℤ N (Hz ℤ (N - (n + 1))) :=
    funext fun n => MvPolynomial.aeval_X _ _
  rw [this]
  refine congrFun (ser_eq (h := fun n => cut ℤ N (Hz ℤ (N - n))) ?_ fun n hn => ?_) n
  · simp only [sub_zero]; rw [cut_Hz hN, if_neg (lt_irrefl _), if_pos rfl]
  · (try simp only); rw [cut_Hz hN, if_neg (by omega), if_neg (by omega)]

/-- **The image of a determinant is the image of one Schur function.** -/
theorem phi_pairDet {N : ℕ} (p : YoungDiagram × YoungDiagram) (hN : 2 * (p.1.rowLen 0 + p.2.rowLen 0) < N)
    (nu : YoungDiagram) (hnu : ∀ i, nu.rowLen i = joint N p i) :
    phi N (pairDet (uh ℤ) (us ℤ) p) = cut ℤ N (schur ℤ nu) := by
  have h0 : 0 < N := by omega
  rw [map_pairDet, pairDet_eq, cut_schur N (p.2.colLen 0 + p.1.colLen 0) nu (by
    rw [hnu, joint, if_neg (by omega)]; exact rowLen_colLen _ (by omega)), vol]
  refine sum_congr rfl fun σ _ => ?_
  rw [zsmul_eq_mul]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  simp only [entry, stars, index, decide_eq_true_eq, phi_uh, phi_us h0, hnu, joint]
  split_ifs with hi
  · have := p.2.rowLen_anti _ _ (Nat.zero_le (p.2.colLen 0 - 1 - (i : ℕ)))
    congr 2
    push_cast [Nat.cast_sub (show p.2.rowLen (p.2.colLen 0 - 1 - (i : ℕ)) ≤ N by omega)]
    ring
  · rfl

/-- an element of the cone over a family has non-negative coordinates -/
theorem exists_nonneg {ι M : Type*} [AddCommGroup M] {v : ι → M} {x : M}
    (hx : x ∈ AddSubmonoid.closure (Set.range v)) :
    ∃ e : ι →₀ ℤ, (∀ i, 0 ≤ e i) ∧ Finsupp.linearCombination ℤ v e = x := by
  induction hx using AddSubmonoid.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    refine ⟨Finsupp.single i 1, fun j => ?_, by simp⟩
    exact Finsupp.single_nonneg.2 zero_le_one j
  | zero => exact ⟨0, fun _ => le_rfl, map_zero _⟩
  | add x y _ _ hx hy =>
    obtain ⟨e, h1, rfl⟩ := hx
    obtain ⟨f, h2, rfl⟩ := hy
    exact ⟨e + f, fun i => add_nonneg (h1 i) (h2 i), map_add _ _ _⟩

theorem span_two (R : Type*) [CommRing R] : Submodule.span R (Set.range (pairDet (uh R) (us R))) = ⊤ := by
  have h := span_pairDet (R := R) (h := uh R) (hs := us R) rfl rfl
    (fun n hn => by rw [uh, ser, if_neg (by omega), if_neg (by omega)])
    (fun n hn => by rw [us, ser, if_neg (by omega), if_neg (by omega)])
  rw [show Algebra.adjoin R (Set.range (uh R) ∪ Set.range (us R)) = ⊤ from ?_, Algebra.top_toSubmodule] at h
  · exact top_le_iff.1 h
  · refine top_le_iff.1 (MvPolynomial.adjoin_range_X.ge.trans (Algebra.adjoin_mono ?_))
    rintro _ ⟨n | n, rfl⟩
    · exact Or.inl ⟨(n + 1 : ℕ), by rw [uh, ser, if_pos (by omega)]; congr⟩
    · exact Or.inr ⟨(n + 1 : ℕ), by rw [us, ser, if_pos (by omega)]; congr⟩

/-- the product of two determinants, for independent variables -/
theorem two_product (p q : YoungDiagram × YoungDiagram) : ∃ d : (YoungDiagram × YoungDiagram) →₀ ℕ,
    pairDet (uh ℤ) (us ℤ) p * pairDet (uh ℤ) (us ℤ) q = d.sum fun r n => n • pairDet (uh ℤ) (us ℤ) r := by
  obtain ⟨c, hc⟩ := (Finsupp.mem_span_range_iff_exists_finsupp (R := ℤ)).1
    (show pairDet (uh ℤ) (us ℤ) p * pairDet (uh ℤ) (us ℤ) q ∈ Submodule.span ℤ (Set.range (pairDet (uh ℤ) (us ℤ))) by
      rw [span_two ℤ]; trivial)
  let w : YoungDiagram × YoungDiagram → ℕ := fun r => 2 * (r.1.rowLen 0 + r.2.rowLen 0)
  let N := w p + w q + c.support.sup w + 1
  have hN : 0 < N := Nat.succ_pos _
  have hcN : ∀ r ∈ c.support, w r < N := fun r hr => by
    have := le_sup (f := w) hr; omega
  have hex : ∀ r, ∃ nu : {nu : YoungDiagram // nu.rowLen 0 < N}, w r < N →
      ∀ i, nu.1.rowLen i = joint N r i := fun r => by
    by_cases h : w r < N
    · obtain ⟨nu, hnu⟩ := exists_joint r h; exact ⟨nu, fun _ => hnu⟩
    · obtain ⟨nu, -⟩ := exists_joint p (show w p < N by omega); exact ⟨nu, fun h' => absurd h' h⟩
  choose nu hnu using hex
  let v : {nu : YoungDiagram // nu.rowLen 0 < N} → Sym ℤ := fun nu => cut ℤ N (schur ℤ nu.1)
  have hv : ∀ r, w r < N → phi N (pairDet (uh ℤ) (us ℤ) r) = v (nu r) := fun r h => phi_pairDet r h _ (hnu r h)
  have hinj : Set.InjOn nu c.support := fun r hr r' hr' h =>
    joint_injective (hcN r hr) (hcN r' hr') fun i => by
      rw [← hnu r (hcN r hr), ← hnu r' (hcN r' hr'), h]
  have hmem : phi N (pairDet (uh ℤ) (us ℤ) p * pairDet (uh ℤ) (us ℤ) q) ∈ AddSubmonoid.closure (Set.range v) := by
    rw [map_mul, hv p (by omega), hv q (by omega), ← map_mul, schur_mul_schur, map_sum]
    refine sum_mem fun lam _ => ?_
    rw [map_nsmul]
    refine nsmul_mem ?_ _
    rcases cut_schur_mem (R := ℤ) hN lam.1.card lam.1 (rowLen_card _) with h | ⟨mu, h1, h⟩
    · rw [h]; exact zero_mem _
    · rw [h]; exact AddSubmonoid.subset_closure ⟨⟨mu, h1⟩, rfl⟩
  obtain ⟨e, he, h1⟩ := exists_nonneg hmem
  have h2 : Finsupp.linearCombination ℤ v (Finsupp.mapDomain nu c) = Finsupp.linearCombination ℤ v e := by
    rw [h1, ← hc, Finsupp.linearCombination_mapDomain, Finsupp.linearCombination_apply, Finsupp.sum,
      Finsupp.sum, map_sum]
    refine sum_congr rfl fun r hr => ?_
    rw [map_zsmul, hv r (hcN r hr)]; rfl
  have h3 := linearIndependent_cut (R := ℤ) hN h2
  have hpos : ∀ r, 0 ≤ c r := fun r => by
    by_cases hr : r ∈ c.support
    · rw [← Finsupp.mapDomain_apply' _ c le_rfl hinj hr, h3]; exact he _
    · rw [Finsupp.notMem_support_iff.1 hr]
  refine ⟨c.mapRange Int.toNat rfl, ?_⟩
  rw [← hc, Finsupp.sum_mapRange_index (h := fun r (n : ℕ) => n • pairDet (uh ℤ) (us ℤ) r) fun _ => zero_smul ℕ _]
  refine sum_congr rfl fun r _ => ?_
  beta_reduce
  rw [← natCast_zsmul, Int.toNat_of_nonneg (hpos r)]

/-- **The product of two mixed Jacobi–Trudi determinants is a combination of such determinants with
coefficients in `ℕ`.** The coefficients `d p q` depend only on the pairs of partitions. -/
theorem mixed_product : ∃ d : YoungDiagram × YoungDiagram → YoungDiagram × YoungDiagram →
      (YoungDiagram × YoungDiagram) →₀ ℕ,
    ∀ {C : Type*} [CommRing C] (h hs : ℤ → C), h 0 = 1 → hs 0 = 1 → (∀ n < 0, h n = 0) →
      (∀ n < 0, hs n = 0) → ∀ p q, pairDet h hs p * pairDet h hs q =
        (d p q).sum fun r n => n • pairDet h hs r := by
  choose d hd using two_product
  refine ⟨d, fun {C} _ h hs h0 hs0 hn hsn p q => ?_⟩
  let φ : Two ℤ →+* C := (MvPolynomial.aeval (Sum.elim (fun n : ℕ => h (n + 1)) fun n : ℕ => hs (n + 1)) :
    Two ℤ →ₐ[ℤ] C).toRingHom
  have e1 : (fun n => φ (uh ℤ n)) = h := by
    refine (funext fun n => ?_).trans (ser_eq h0 hn)
    rw [uh, map_ser]
    exact congrArg (fun f => ser f n) (funext fun n => MvPolynomial.aeval_X _ _)
  have e2 : (fun n => φ (us ℤ n)) = hs := by
    refine (funext fun n => ?_).trans (ser_eq hs0 hsn)
    rw [us, map_ser]
    exact congrArg (fun f => ser f n) (funext fun n => MvPolynomial.aeval_X _ _)
  have key : ∀ r, φ (pairDet (uh ℤ) (us ℤ) r) = pairDet h hs r := fun r => by rw [map_pairDet, e1, e2]
  rw [← key, ← key, ← map_mul, hd, Finsupp.sum, map_sum]
  exact sum_congr rfl fun r _ => by rw [map_nsmul, key]

end MathlibExt.MeridianDeterminant
