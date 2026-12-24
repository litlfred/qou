import Mathlib.Algebra.Lie.BaseChange
import MathlibExt.Electrical.SerreRoots

/-!
# The positive roots span the electrical Lie algebra (Lam–Pylyavskyy, Lemma 5.1)

Let `a` be a Cartan matrix of finite type and `R` a commutative ring in which the positive integers are
invertible. Let `e i` be generators of a Lie algebra `L` over `R` such that `ad(e i)^(1 - a i j) (e j)`
is a combination of brackets of at most `1 - a i j` generators. This includes the Serre relations and
the electrical Serre relations. Then `L` is spanned by one iterated bracket for every positive root
(`exists_span_eq_top_of_finite`), so its rank is at most the number of positive roots
(`finrank_electricalLieCartan_le_of_finite`).

Proof. In `R[t] ⊗ L` the elements `t ⊗ e i` satisfy the Serre relations up to the elements
`t^(k+1) ⊗ x` with `x` a combination of brackets of length at most `k`. A relation between brackets of
length `n` in the Lie algebra of the Serre relations over `R[t]` gives, by the coefficient of `t^n`, the
same relation in `L` up to shorter brackets (`mem_filt_of_serre`). So the bound for the Serre relations
(`SerreLie.eq_bot_or_isPosRoot`) gives the bound for `L`.

The source uses the theorem of Serre here; the part that is needed is proved in `SerreRoots`. For
the simply laced types only `2` has to be invertible (`SimplyLaced.finrank_electricalLieCartan_le`).

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Lemma 5.1. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

open SimplyLaced SerreLie TensorProduct Polynomial

noncomputable section

namespace Rees

-- the bracket is that of the Lie ring
attribute [-instance] LieAlgebra.ExtendScalars.instBracketTensorProduct

variable {R L ι : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] {e : ι → L}

theorem tmul_lie (p q : R[X]) (x y : L) : ⁅p ⊗ₜ[R] x, q ⊗ₜ[R] y⁆ = (p * q) ⊗ₜ[R] ⁅x, y⁆ := rfl

variable (R) in
/-- The combinations of `(p t^(m+s)) ⊗ x`, with `x` a combination of brackets of length at most
`m`. -/
def rees (e : ι → L) (s : ℕ) : Submodule R[X] (R[X] ⊗[R] L) where
  carrier := Submodule.span R {z | ∃ m, ∃ x ∈ filt R e m, ∃ p : R[X], (p * X ^ (m + s)) ⊗ₜ[R] x = z}
  zero_mem' := zero_mem _
  add_mem' := add_mem
  smul_mem' c z hz := by
    induction hz using Submodule.span_induction with
    | mem z h =>
      obtain ⟨m, x, hx, p, rfl⟩ := h
      exact Submodule.subset_span ⟨m, x, hx, c * p, by rw [mul_assoc]; rfl⟩
    | zero => rw [smul_zero]; exact zero_mem _
    | add x y _ _ h1 h2 => rw [smul_add]; exact add_mem h1 h2
    | smul r x _ h => rw [smul_comm]; exact Submodule.smul_mem _ _ h

theorem tmul_mem (s m : ℕ) {x : L} (hx : x ∈ filt R e m) :
    ((X : R[X]) ^ (m + s)) ⊗ₜ[R] x ∈ rees R e s :=
  Submodule.subset_span ⟨m, x, hx, 1, by rw [one_mul]⟩

theorem lie_mem {s : ℕ} {x y : R[X] ⊗[R] L} (hx : x ∈ rees R e 0) (hy : y ∈ rees R e s) :
    ⁅x, y⁆ ∈ rees R e s := by
  have hsm : ∀ (r : R) (z : R[X] ⊗[R] L), r • z = (C r : R[X]) • z := fun r z =>
    (algebraMap_smul R[X] r z).symm
  change x ∈ Submodule.span R _ at hx
  change y ∈ Submodule.span R _ at hy
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨m, x, hx, p, rfl⟩ := h
    induction hy using Submodule.span_induction with
    | mem y h =>
      obtain ⟨n, y, hy, q, rfl⟩ := h
      exact Submodule.subset_span ⟨m + n, ⁅x, y⁆, SimplyLaced.lie_mem hx hy, p * q, by
        rw [tmul_lie]; congr 1; ring⟩
    | zero => rw [lie_zero]; exact zero_mem _
    | add x y _ _ h1 h2 => rw [lie_add]; exact add_mem h1 h2
    | smul r y _ h =>
      rw [hsm]
      exact (LieAlgebra.lie_smul (C r) _ y).symm ▸ (rees R e s).smul_mem (C r) h
  | zero => rw [zero_lie]; exact zero_mem _
  | add x y _ _ h1 h2 => rw [add_lie]; exact add_mem h1 h2
  | smul r x _ h =>
    rw [hsm]
    exact (smul_lie (C r) x y).symm ▸ (rees R e s).smul_mem (C r) h

variable (R L) in
/-- The coefficient of `t^n`. -/
def coef (n : ℕ) : R[X] ⊗[R] L →ₗ[R] L :=
  (TensorProduct.lid R L).toLinearMap ∘ₗ (Polynomial.lcoeff R n).rTensor L

@[simp] theorem coef_tmul (n : ℕ) (p : R[X]) (x : L) : coef R L n (p ⊗ₜ x) = p.coeff n • x := rfl

theorem coef_mem {n : ℕ} {z : R[X] ⊗[R] L} (hz : z ∈ rees R e 1) :
    coef R L n z ∈ filt R e (n - 1) := by
  change z ∈ Submodule.span R _ at hz
  induction hz using Submodule.span_induction with
  | mem z h =>
    obtain ⟨m, x, hx, p, rfl⟩ := h
    rw [coef_tmul, Polynomial.coeff_mul_X_pow']
    split_ifs with h
    · exact Submodule.smul_mem _ _ (filt_mono (by omega) hx)
    · rw [zero_smul]; exact zero_mem _
  | zero => rw [map_zero]; exact zero_mem _
  | add x y _ _ h1 h2 => rw [map_add]; exact add_mem h1 h2
  | smul r x _ h => rw [map_smul]; exact Submodule.smul_mem _ _ h

theorem map_br {L' : Type*} [LieRing L'] [LieAlgebra R L'] (f : L →ₗ⁅R⁆ L') (w : List ι) :
    f (br e w) = br (fun i => f (e i)) w := by
  induction w with
  | nil => exact LieHom.map_zero f
  | cons i w ih =>
    by_cases h : w = []
    · subst h; rfl
    · rw [br_cons _ _ h, br_cons _ _ h, LieHom.map_lie, ih]

/-- The generators `t ⊗ e i`. -/
def scaled (e : ι → L) (i : ι) : R[X] ⊗[R] L := X ⊗ₜ e i

theorem br_scaled (w : List ι) :
    br (scaled (R := R) e) w = ((X : R[X]) ^ w.length) ⊗ₜ br e w := by
  induction w with
  | nil => rw [br, br, tmul_zero]
  | cons i w ih =>
    by_cases h : w = []
    · subst h; simp [br, scaled]
    · rw [br_cons _ _ h, br_cons _ _ h, ih, scaled, tmul_lie,
        List.length_cons, pow_succ']

variable (e) in
/-- The homomorphism from the free Lie algebra over `R[t]`. -/
def toRees : FreeLieAlgebra R[X] ι →ₗ⁅R[X]⁆ R[X] ⊗[R] L := FreeLieAlgebra.lift R[X] (scaled e)

theorem toRees_mem (z : FreeLieAlgebra R[X] ι) : toRees e z ∈ rees R e 0 := by
  let S : LieSubalgebra R[X] (R[X] ⊗[R] L) :=
    { toSubmodule := rees R e 0
      lie_mem' := fun hx hy => lie_mem hx hy }
  let g : ι → S := fun i => ⟨scaled e i, by
    have := tmul_mem (R := R) (e := e) 0 1 (br_mem (w := [i]) le_rfl)
    rwa [add_zero, pow_one] at this⟩
  have h1 : S.incl.comp (FreeLieAlgebra.lift R[X] g) = toRees e := FreeLieAlgebra.hom_ext fun i => by
    rw [LieHom.comp_apply, FreeLieAlgebra.lift_of_apply, toRees, FreeLieAlgebra.lift_of_apply]; rfl
  rw [← h1]
  exact (FreeLieAlgebra.lift R[X] g z).2

end Rees

open Rees

attribute [-instance] LieAlgebra.ExtendScalars.instBracketTensorProduct

variable {R L ι : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] {e : ι → L} {a : ι → ι → ℤ}

variable (R) in
/-- The Serre relations up to shorter brackets. -/
def IsFilteredSerre (a : ι → ι → ℤ) (e : ι → L) : Prop :=
  ∀ i j, i ≠ j → (fun z => ⁅e i, z⁆)^[(1 - a i j).toNat] (e j) ∈ filt R e (1 - a i j).toNat

/-- **Transfer of relations**: a relation between brackets of length `n` that follows from the Serre
relations over `R[t]` holds in `L` up to shorter brackets. -/
theorem mem_filt_of_serre (he : IsFilteredSerre R a e) {w v : List ι} (hl : w.length = v.length)
    {r : R[X]} (h : br (gen R[X] a) w = r • br (gen R[X] a) v) :
    br e w - r.coeff 0 • br e v ∈ filt R e (v.length - 1) := by
  let I : LieSubmodule R[X] (FreeLieAlgebra R[X] ι) (FreeLieAlgebra R[X] ι) :=
    { toSubmodule := (rees R e 1).comap (toRees (R := R) e).toLinearMap
      lie_mem := fun {x z} hz => by
        change toRees (R := R) e ⁅x, z⁆ ∈ rees R e 1
        rw [LieHom.map_lie]
        exact Rees.lie_mem (toRees_mem x) hz }
  have hI : LieSubmodule.lieSpan R[X] (FreeLieAlgebra R[X] ι) (serreRelators R[X] a) ≤ I := by
    refine LieSubmodule.lieSpan_le.mpr ?_
    rintro _ ⟨i, j, hij, rfl⟩
    change toRees (R := R) e _ ∈ rees R e 1
    have h1 : ∀ n, (fun z => ⁅scaled (R := R) e i, z⁆)^[n] (scaled e j)
        = ((X : R[X]) ^ (n + 1)) ⊗ₜ (fun z => ⁅e i, z⁆)^[n] (e j) := by
      intro n
      induction n with
      | zero => rw [zero_add, pow_one]; rfl
      | succ n ih =>
        rw [Function.iterate_succ_apply', ih, scaled, tmul_lie,
          Function.iterate_succ_apply', ← pow_succ']
    rw [lieHom_iterate, toRees, FreeLieAlgebra.lift_of_apply, FreeLieAlgebra.lift_of_apply, h1]
    exact tmul_mem 1 _ (he i j hij)
  have h2 : ∀ w, br (gen R[X] a) w = PresentedLie.mk R[X] _ (br (FreeLieAlgebra.of R[X]) w) :=
    fun w => (map_br _ w).symm
  rw [h2, h2, ← LieHom.map_smul, ← sub_eq_zero, ← LieHom.map_sub] at h
  have h3 := hI ((Submodule.Quotient.mk_eq_zero _).mp h)
  change toRees (R := R) e _ ∈ rees R e 1 at h3
  have h4 : ∀ w, toRees e (br (FreeLieAlgebra.of R[X]) w) = ((X : R[X]) ^ w.length) ⊗ₜ br e w := by
    intro w
    rw [map_br, ← br_scaled]
    congr 1
    funext i
    exact FreeLieAlgebra.lift_of_apply _ _
  rw [LieHom.map_sub, LieHom.map_smul, h4, h4, hl] at h3
  have h5 := coef_mem (n := v.length) h3
  rwa [map_sub, TensorProduct.smul_tmul', smul_eq_mul, coef_tmul, coef_tmul, coeff_X_pow_self,
    one_smul, show (r * (X : R[X]) ^ v.length).coeff v.length = r.coeff 0 by
      rw [coeff_mul_X_pow', if_pos le_rfl, Nat.sub_self]] at h5

variable [Fintype ι] [DecidableEq ι]

/-- **Lemma 5.1 of Lam–Pylyavskyy**, for every finite type: a Lie algebra generated by elements that
satisfy the Serre relations up to shorter brackets is spanned by one iterated bracket for every positive
root. -/
theorem exists_span_eq_top_of_finite (hu : ∀ n : ℕ, 0 < n → IsUnit (n : R)) (ha : IsFiniteCartan a)
    (he : IsFilteredSerre R a e) (hgen : LieSubalgebra.lieSpan R L (Set.range e) = ⊤) :
    ∃ v : {β : ι → ℕ // IsPosRoot a β} → List ι, (∀ β, wt (v β) = β.1) ∧
      Submodule.span R (Set.range fun β => br e (v β)) = ⊤ := by
  refine exists_span_of_isGen (fun β hβ => ?_) hgen
  have hu' : ∀ n : ℕ, 0 < n → IsUnit (n : R[X]) := fun n hn => by
    have := (hu n hn).map (C : R →+* R[X])
    rwa [map_natCast] at this
  have hmem : ∀ w, wt w = β → br (gen R[X] a) w ∈ wsp R[X] a (fun k => (β k : ℤ)) := fun w hw => by
    subst hw; exact br_mem_wsp w
  rcases eq_bot_or_isPosRoot hu' ha _ β rfl hβ with h | ⟨hr, v, hv, h⟩
  · refine Or.inl fun w hw => ?_
    have h1 := hmem w hw
    rw [h, Submodule.mem_bot] at h1
    have := mem_filt_of_serre he (w := w) (v := w) (r := 0) rfl (by rw [h1, zero_smul])
    rwa [coeff_zero, zero_smul, sub_zero] at this
  · refine Or.inr ⟨hr, v, hv, fun w hw => ?_⟩
    obtain ⟨r, h1⟩ := h _ (hmem w (hw.trans hv))
    exact ⟨r.coeff 0, mem_filt_of_serre he (length_eq_of_wt hw) h1⟩

omit [Fintype ι] [DecidableEq ι] in
/-- The electrical Serre relations are Serre relations up to shorter brackets. -/
theorem isFilteredSerre_of_isElectricalCartan (h : IsElectricalCartan a e) : IsFilteredSerre R a e := by
  intro i j hij
  by_cases h1 : a i j = -1
  · rw [h1]
    change ⁅e i, ⁅e i, e j⁆⁆ ∈ _
    rw [(h i j hij).2 h1]
    exact zsmul_mem (br_mem (w := [i]) (by simp)) _
  · rw [(h i j hij).1 h1]; exact zero_mem _

/-- There are finitely many positive roots. -/
theorem SerreLie.IsFiniteCartan.finite_isPosRoot (ha : IsFiniteCartan a) :
    Finite {β : ι → ℕ // IsPosRoot a β} := by
  obtain ⟨d, hd, hs, hp⟩ := ha.form
  let q : (ι → ℤ) → ℤ := fun v => ∑ i, v i * (d i * pairing a v i)
  have hq : ∀ v, InOrbit a v → ∃ i, q v = 2 * d i := by
    have hroot : ∀ (w : ι → ℤ) (i : ι), ∑ k, root i k * (d k * pairing a w k) = d i * pairing a w i := by
      intro w i
      rw [Finset.sum_eq_single i (fun k _ hk => by rw [root, Pi.single_eq_of_ne hk, zero_mul])
        fun h => absurd (Finset.mem_univ _) h, root, Pi.single_eq_same, one_mul]
    intro v hv
    induction hv with
    | simple i =>
      refine ⟨i, ?_⟩
      change ∑ k, root i k * (d k * pairing a (root i) k) = _
      rw [hroot, pairing_root, ha.diag]; ring
    | @reflect i v _ ih =>
      obtain ⟨j, hj⟩ := ih
      refine ⟨j, ?_⟩
      rw [← hj]
      have h1 : ∀ k, pairing a (v - pairing a v i • root i) k
          = pairing a v k - pairing a v i * a k i := fun k => by
        rw [sub_eq_add_neg, ← neg_smul, pairing_add, pairing_smul, pairing_root]; ring
      have h2 : ∑ k, v k * (d k * a k i) = d i * pairing a v i := by
        rw [pairing, Finset.mul_sum]
        exact Finset.sum_congr rfl fun k _ => by rw [hs k i]; ring
      calc q (v - pairing a v i • root i)
          = ∑ k, v k * (d k * pairing a v k) - pairing a v i * ∑ k, v k * (d k * a k i)
            - pairing a v i * ∑ k, root i k * (d k * pairing a (v - pairing a v i • root i) k) := by
              rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
              refine Finset.sum_congr rfl fun k _ => ?_
              rw [h1, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
        _ = q v := by
              rw [hroot, h1, h2, ha.diag]; ring
  have hb : PositiveForm.IsPositive fun i j => (d i * a i j : ℤ) :=
    ⟨hs, fun i j hij => mul_nonpos_of_nonneg_of_nonpos (Int.natCast_nonneg _) (ha.off i j hij), hp⟩
  refine (hb.finite_le (∑ i, 2 * d i)).subset fun β hβ => ?_
  obtain ⟨i, hi⟩ := hq _ hβ
  have h1 : ∑ i, ∑ j, (β i : ℤ) * β j * (d i * a i j) = q fun k => (β k : ℤ) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [pairing, Finset.mul_sum, Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
  change ∑ i, ∑ j, (β i : ℤ) * β j * (d i * a i j) ≤ _
  rw [h1, hi]
  exact_mod_cast Finset.single_le_sum (f := fun i => 2 * d i) (fun _ _ => Nat.zero_le _)
    (Finset.mem_univ i)

/-- **Lemma 5.1 of Lam–Pylyavskyy**: the rank of the electrical Lie algebra of a finite type is at most
the number of positive roots.
Ref: [lam-pylyavskyy2015] Lemma 5.1. Cited result: arxiv-1103.3475v3#lemma:5.1 -/
theorem finrank_electricalLieCartan_le_of_finite [Nontrivial R] (hu : ∀ n : ℕ, 0 < n → IsUnit (n : R))
    (ha : IsFiniteCartan a) : Module.Finite R (ElectricalLieCartan R a) ∧
      Module.finrank R (ElectricalLieCartan R a) ≤ Nat.card {β : ι → ℕ // IsPosRoot a β} := by
  obtain ⟨v, -, hv⟩ := exists_span_eq_top_of_finite hu ha
    (isFilteredSerre_of_isElectricalCartan (ElectricalLieCartan.isElectricalCartan R a))
    (ElectricalLieCartan.lieSpan_gen R a)
  haveI := ha.finite_isPosRoot
  haveI := Fintype.ofFinite {β : ι → ℕ // IsPosRoot a β}
  refine ⟨⟨⟨(Set.finite_range fun β => br (ElectricalLieCartan.gen R a) (v β)).toFinset, by
    rw [Set.Finite.coe_toFinset, hv]⟩⟩, ?_⟩
  have h := finrank_range_le_card (R := R) fun β => br (ElectricalLieCartan.gen R a) (v β)
  rwa [Set.finrank, hv, finrank_top, ← Nat.card_eq_fintype_card] at h

/-- The Cartan matrix of type `F₄`. -/
def cartanF4 : Fin 4 → Fin 4 → ℤ := ![![2, -1, 0, 0], ![-1, 2, -2, 0], ![0, -1, 2, -1], ![0, 0, -1, 2]]

/-- The matrix of type `F₄` satisfies the condition. -/
theorem isFiniteCartan_cartanF4 : IsFiniteCartan cartanF4 where
  diag := by decide
  off := by decide
  form := by
    refine ⟨![1, 1, 2, 2], by decide, by decide, fun β hβ => ?_⟩
    simp [Fin.sum_univ_four, cartanF4]
    by_contra hn
    push_neg at hn
    set x := (β 0 : ℤ) with hx
    set y := (β 1 : ℤ) with hy
    set z := (β 2 : ℤ) with hz
    set t := (β 3 : ℤ) with ht
    have h : 3 * (2 * x - y) ^ 2 + (3 * y - 4 * z) ^ 2 + 2 * (2 * z - 3 * t) ^ 2 + 6 * t ^ 2 ≤ 0 := by
      nlinarith
    have h1 : t = 0 := by
      nlinarith [sq_nonneg (2 * x - y), sq_nonneg (3 * y - 4 * z), sq_nonneg (2 * z - 3 * t),
        sq_nonneg t]
    have h2 : z = 0 := by
      rw [h1] at h; nlinarith [sq_nonneg (2 * x - y), sq_nonneg (3 * y - 4 * z), sq_nonneg z]
    have h3 : y = 0 := by
      rw [h1, h2] at h; nlinarith [sq_nonneg (2 * x - y), sq_nonneg y]
    have h4 : x = 0 := by
      rw [h1, h2, h3] at h; nlinarith [sq_nonneg x]
    refine hβ (funext fun i => ?_)
    fin_cases i
    · exact Int.ofNat_inj.mp h4
    · exact Int.ofNat_inj.mp h3
    · exact Int.ofNat_inj.mp h2
    · exact Int.ofNat_inj.mp h1

end

end MathlibExt.Electrical
