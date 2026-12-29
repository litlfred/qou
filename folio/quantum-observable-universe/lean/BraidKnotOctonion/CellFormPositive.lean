import BraidKnotOctonion.MurphyCellularGramRef
import BraidKnotOctonion.MurphyCellularSandwich
import HeckeTemperleyLieb.TauStructureConstants
import MathlibExt.OrderedOrthogonalPart

/-!
# The invariant form on a cell module is positive definite for `q > 0`

Let `H = H_{n+1}(q)` be the Iwahori–Hecke algebra over a linearly ordered commutative ring, with
`q > 0` a unit, and let `S^λ` be the cell module of a partition `λ` with its Gram form
(`MurphyGram.gram`). The form is positive definite (`gram_pos`).

**Proof.** The form `⟨x, y⟩ = τ(x* y)`, with `τ` the symmetrising trace, is positive definite:
`⟨x, x⟩ = Σ_w q^{ℓ(w)} x_w²` (`tauForm_self`). Let `I = H^{>λ}`, a two-sided ideal with `I* = I`.
Write `d x_λ = e' + e` with `d > 0`, `e' ∈ I` and `e ⊥ I`
(`LinearMap.exists_smul_sub_orthogonal`). For `v = a x_λ` in `S^λ` with `κ = gram v v`, the
sandwich rule gives `e* a* a e ≡ d κ e` modulo `I`. Both sides are orthogonal to `I`, because the
complement of `I` is stable under left multiplication, so they are equal. Taking `τ` gives
`⟨a e, a e⟩ = d κ τ(e)`, and the case `a = 1` shows `τ(e) > 0`. Hence `κ ≥ 0`, and `κ = 0` forces
`a e = 0`, so `d v = 0` and `v = 0`.

The value `q = 1` is allowed: it is the positivity of the Specht form of the symmetric group.

-- Ref: [mathas1999] Mathas (1999), §2.1 and Prop. 2.9, for the form
-/

namespace QOU.BraidKnot.CellFormPositive

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.HeckeStarRing
open QOU.BraidKnot.MurphySpanning (idealAbove idealAbove_mul_mem hstar_mem_idealAbove
  hstar_xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram
open QOU.BraidKnot.MurphySandwich

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-! ### The trace form -/

/-- `⟨x, y⟩ = τ(x* y)`. -/
noncomputable def tauForm :
    QOU.Hecke.IwahoriHecke K q n →ₗ[K] QOU.Hecke.IwahoriHecke K q n →ₗ[K] K :=
  LinearMap.mk₂ K (fun x y => tau K q n (hstar K q n x * y))
    (fun x x' y => by simp only [hstar_add, add_mul, map_add])
    (fun c x y => by simp only [hstar_smul, smul_mul_assoc, map_smul])
    (fun x y y' => by simp only [mul_add, map_add])
    (fun c x y => by simp only [mul_smul_comm, map_smul])

theorem tauForm_apply (x y : QOU.Hecke.IwahoriHecke K q n) :
    tauForm K q x y = tau K q n (hstar K q n x * y) := rfl

/-- `⟨T_v, T_w⟩ = q^{ℓ(v)}` if `v = w`, and `0` otherwise. -/
theorem tauForm_Tw (v w : Perm (Fin (n + 1))) :
    tauForm K q (Tw K q n v) (Tw K q n w)
      = if w = v then q ^ (permCoxeterSystem n).length v else 0 := by
  rw [tauForm_apply, hstar_Tw, tau_Tw_mul_Tw, inv_inv, (permCoxeterSystem n).length_inv]

/-- `⟨x, x⟩ = Σ_w q^{ℓ(w)} x_w²`. -/
theorem tauForm_self (x : QOU.Hecke.IwahoriHecke K q n) :
    tauForm K q x x = ∑ w, q ^ (permCoxeterSystem n).length w
      * ((basisTwOfField K q n).repr x w * (basisTwOfField K q n).repr x w) := by
  conv_lhs => rw [← (basisTwOfField K q n).sum_repr x]
  rw [map_sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [map_sum, LinearMap.sum_apply, Finset.sum_eq_single v]
  · rw [map_smul, map_smul, LinearMap.smul_apply, coe_basisTwOfField, tauForm_Tw, if_pos rfl,
      smul_eq_mul, smul_eq_mul]
    ring
  · intro w _ hw
    rw [map_smul, map_smul, LinearMap.smul_apply, coe_basisTwOfField, tauForm_Tw,
      if_neg (Ne.symm hw),
      smul_zero, smul_zero]
  · exact fun h => absurd (Finset.mem_univ _) h

theorem tauForm_symm (x y : QOU.Hecke.IwahoriHecke K q n) :
    tauForm K q x y = tauForm K q y x := by
  have h : tauForm K q = (tauForm K q (n := n)).flip := by
    refine LinearMap.ext_basis (basisTwOfField K q n) (basisTwOfField K q n) fun v w => ?_
    rw [LinearMap.flip_apply, coe_basisTwOfField, tauForm_Tw, tauForm_Tw]
    by_cases hvw : w = v
    · rw [if_pos hvw, if_pos hvw.symm, hvw]
    · rw [if_neg hvw, if_neg (Ne.symm hvw)]
  exact LinearMap.congr_fun₂ h x y

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **The trace form is positive definite** for `q > 0`. -/
theorem tauForm_pos (hq : 0 < q) (x : QOU.Hecke.IwahoriHecke K q n) (hx : x ≠ 0) :
    0 < tauForm K q x x := by
  rw [tauForm_self]
  have hne : ∃ w, (basisTwOfField K q n).repr x w ≠ 0 := by
    by_contra h
    push_neg at h
    exact hx ((basisTwOfField K q n).ext_elem fun w => by rw [h w, map_zero, Finsupp.zero_apply])
  obtain ⟨w, hw⟩ := hne
  exact Finset.sum_pos' (fun v _ => mul_nonneg (pow_pos hq _).le (mul_self_nonneg _))
    ⟨w, Finset.mem_univ _, mul_pos (pow_pos hq _) (mul_self_pos.2 hw)⟩

theorem tauForm_nonneg (hq : 0 < q) (x : QOU.Hecke.IwahoriHecke K q n) :
    0 ≤ tauForm K q x x := by
  rcases eq_or_ne x 0 with rfl | hx
  · rw [map_zero]
  · exact (tauForm_pos K q hq x hx).le

/-! ### The Gram form -/

variable [Invertible q]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `H^{>λ}` is spanned by finitely many vectors. -/
theorem exists_list_span (p : Nat.Partition (n + 1)) :
    ∃ l : List (QOU.Hecke.IwahoriHecke K q n),
      Submodule.span K {m | m ∈ l} = idealAbove K q (shape p) := by
  haveI : Finite (QOU.BraidKnot.HeckeMurphyYoung.MurphyIndex (n + 1)) :=
    Finite.of_equiv _ (QOU.BraidKnot.HeckeMurphyYoung.murphyIndexEquivPerm (n + 1)).symm
  rw [idealAbove_eq_span_image]
  have hf := Set.toFinite (QOU.BraidKnot.MurphyBasis.murphyBasis (n := n) K q ''
    {x | QOU.BraidKnot.PartitionLexWellFounded.lexGtOn (n + 1) (shapeOf x) (shape p)})
  refine ⟨hf.toFinset.toList, congrArg _ (Set.ext fun m => ?_)⟩
  rw [Set.mem_setOf_eq, Finset.mem_toList, Set.Finite.mem_toFinset]

omit [LinearOrder K] [IsStrictOrderedRing K] [Invertible q] in
/-- The orthogonal complement of `H^{>λ}` is stable under left multiplication. -/
theorem mul_orthogonal (p : Nat.Partition (n + 1)) {e : QOU.Hecke.IwahoriHecke K q n}
    (he : ∀ z ∈ idealAbove K q (shape p), tauForm K q e z = 0)
    (a : QOU.Hecke.IwahoriHecke K q n) :
    ∀ z ∈ idealAbove K q (shape p), tauForm K q (a * e) z = 0 := by
  intro z hz
  have h := he (hstar K q n a * z)
    (by simpa using idealAbove_mul_mem K q (shape p) (hstar K q n a) 1 hz)
  rwa [tauForm_apply, ← mul_assoc, ← hstar_mul] at h

/-- **The sandwich identity in the complement of `H^{>λ}`.** There is `e ⊥ H^{>λ}` with
`d x_λ − e ∈ H^{>λ}`, `d > 0`, and `(a e)* (a e) = d κ(( a x_λ)* (a x_λ)) e` for every `a`. -/
theorem exists_orthogonal_generator (hq : 0 < q) (p : Nat.Partition (n + 1)) :
    ∃ (d : K) (e : QOU.Hecke.IwahoriHecke K q n), 0 < d ∧
      d • xl K q p - e ∈ idealAbove K q (shape p) ∧
      ∀ a : QOU.Hecke.IwahoriHecke K q n,
        hstar K q n (a * e) * (a * e)
          = (d * kappa K q p (hstar K q n (a * xl K q p) * (a * xl K q p))) • e := by
  obtain ⟨l, hl⟩ := exists_list_span K q p
  obtain ⟨d, hd, y, hy, ho⟩ := LinearMap.exists_smul_sub_orthogonal (tauForm K q)
    (tauForm_symm K q) (tauForm_pos K q hq) l (xl K q p)
  rw [hl] at hy ho
  set I := idealAbove K q (shape p) with hI
  have mulL : ∀ (c : QOU.Hecke.IwahoriHecke K q n) {z}, z ∈ I → c * z ∈ I := fun c z hz => by
    simpa using idealAbove_mul_mem K q (shape p) c 1 hz
  have mulR : ∀ (c : QOU.Hecke.IwahoriHecke K q n) {z}, z ∈ I → z * c ∈ I := fun c z hz => by
    simpa using idealAbove_mul_mem K q (shape p) 1 c hz
  refine ⟨d, d • xl K q p - y, hd, by simpa using hy, fun a => ?_⟩
  set x := xl K q p with hx
  set e := d • x - y with he
  set k := kappa K q p (hstar K q n (a * x) * (a * x)) with hk
  have hsx : hstar K q n x = x := hstar_xComp K q _
  -- the difference lies in `I`
  have h1 : x * (hstar K q n a * a) * x - k • x ∈ I := by
    have h := sandwich K q p (hstar K q n a * a)
    have e1 : hstar K q n (a * x) * (a * x) = x * (hstar K q n a * a) * x := by
      rw [hstar_mul, hsx]; noncomm_ring
    rw [hk, e1]
    exact h
  have hsy : hstar K q n y ∈ I := hstar_mem_idealAbove K q (shape p) hy
  have h2 : hstar K q n (a * e) * (a * e) - (d * k) • e ∈ I := by
    have e2 : hstar K q n (a * e) * (a * e) - (d * k) • e
        = (d * d) • (x * (hstar K q n a * a) * x - k • x)
          - d • (x * (hstar K q n a * a) * y)
          - hstar K q n y * (hstar K q n a * a * e) + (d * k) • y := by
      rw [hstar_mul, he, hstar_sub, hstar_smul, hsx]
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_sub, smul_smul, mul_assoc]
      rw [mul_left_comm d d k, mul_comm d k]
      abel
    rw [e2]
    exact add_mem (sub_mem (sub_mem (Submodule.smul_mem _ _ h1)
      (Submodule.smul_mem _ _ (mulL _ hy))) (mulR _ hsy)) (Submodule.smul_mem _ _ hy)
  -- and is orthogonal to `I`
  have h3 : ∀ z ∈ I, tauForm K q (hstar K q n (a * e) * (a * e) - (d * k) • e) z = 0 := by
    intro z hz
    rw [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, ho z hz, smul_zero,
      sub_zero, ← mul_assoc]
    exact mul_orthogonal K q p ho _ z hz
  by_contra hne
  exact (tauForm_pos K q hq _ (sub_ne_zero.2 hne)).ne' (h3 _ h2)

/-- `x_λ` has positive length: `κ(x_λ x_λ) = P_λ(q) > 0`. -/
theorem gram_ref_pos (hq : 0 < q) (p : Nat.Partition (n + 1)) :
    0 < kappa K q p (hstar K q n (1 * xl K q p) * (1 * xl K q p)) := by
  rw [one_mul, hstar_xComp, MurphyGramRef.xComp_mul_xComp, map_smul, MurphyGramRef.kappa_xComp,
    smul_eq_mul, mul_one]
  exact Finset.sum_pos (fun w _ => pow_pos hq _) ⟨1, by simp⟩

/-- **The Gram form of every cell module is positive definite** for `q > 0`, over any linearly
ordered commutative ring in which `q` is a unit. -/
theorem gram_pos (hq : 0 < q) (p : Nat.Partition (n + 1)) (v : cellModule K q p) (hv : v ≠ 0) :
    0 < gram K q p v v := by
  obtain ⟨d, e, hd, hde, hs⟩ := exists_orthogonal_generator K q hq p
  obtain ⟨a, ha⟩ := exists_mul_xl K q p v
  have key : ∀ b, tauForm K q (b * e) (b * e)
      = d * kappa K q p (hstar K q n (b * xl K q p) * (b * xl K q p)) * tau K q n e := by
    intro b
    rw [tauForm_apply, hs b, map_smul, smul_eq_mul]
  have he0 : e ≠ 0 := by
    rintro rfl
    rw [sub_zero] at hde
    have h := kappa_eq_zero_of_mem K q p hde
    rw [map_smul, MurphyGramRef.kappa_xComp, smul_eq_mul, mul_one] at h
    exact hd.ne' h
  have hte : 0 < tau K q n e := by
    have h1 := key 1
    have h2 := tauForm_pos K q hq (1 * e) (by rwa [one_mul])
    rw [h1] at h2
    exact (mul_pos_iff_of_pos_left (mul_pos hd (gram_ref_pos K q hq p))).1 h2
  have hae : a * e ≠ 0 := by
    intro h0
    apply hv
    have hmem : d • (a * xl K q p) ∈ idealAbove K q (shape p) := by
      have h := idealAbove_mul_mem K q (shape p) a 1 hde
      rwa [mul_one, mul_sub, h0, sub_zero, mul_smul_comm] at h
    have hz : d • v = 0 := by
      apply Subtype.ext
      rw [Submodule.coe_smul_of_tower, ha, ← Submodule.Quotient.mk_smul]
      exact (Submodule.Quotient.mk_eq_zero _).2 hmem
    refine (cellBasis K q p).ext_elem fun S => ?_
    have h : d * (cellBasis K q p).repr v S = 0 := by
      rw [← smul_eq_mul, ← Finsupp.smul_apply, ← LinearEquiv.map_smul, hz, LinearEquiv.map_zero,
        Finsupp.zero_apply]
    rw [LinearEquiv.map_zero, Finsupp.zero_apply]
    exact (mul_eq_zero.1 h).resolve_left hd.ne'
  have h3 := tauForm_pos K q hq _ hae
  rw [key a] at h3
  rw [gram_apply K q p v v ha ha]
  exact (mul_pos_iff_of_pos_left hd).1 ((mul_pos_iff_of_pos_right hte).1 h3)

theorem gram_nonneg (hq : 0 < q) (p : Nat.Partition (n + 1)) (v : cellModule K q p) :
    0 ≤ gram K q p v v := by
  rcases eq_or_ne v 0 with rfl | hv
  · rw [map_zero]
  · exact (gram_pos K q hq p v hv).le

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The form is linear in the first argument. -/
theorem gram_scalar_left (p : Nat.Partition (n + 1)) (c : K) (v w : cellModule K q p) :
    gram K q p (c • v) w = c * gram K q p v w := by
  rw [map_smul, LinearMap.smul_apply, smul_eq_mul]

end QOU.BraidKnot.CellFormPositive
