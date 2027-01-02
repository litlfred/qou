import CompactQuantumMetrics.OqSLShapeChannels
import CompactQuantumMetrics.OqSLStrandEndomorphisms

/-!
# The column rule

`V` is the strand of `O_q(SL_n)` over a commutative ring, with `n = N + 1`. The quantum determinant is one, so the volume tensor of `n` strands
is invariant. Adding a column of `n` cells to a shape should then change nothing: this file proves it for the channels of `OqSLTrace`.

* `IsChannel`: a channel of shape `ν`, and `isChannel_tau`: the channels of `OqSLTrace` are such.
* `IsChannel.column_iso`: over a local ring, for example a field, a channel of `V^{⊗m}` is isomorphic as a comodule to every channel of
  `V^{⊗(m+n)}` whose shape has one more column of `n` cells. All `q`-integers up to `m + n` are units.
* `exists_column_iso_unit`: the channel whose shape is a single column of `n` cells is isomorphic to the trivial comodule.
* `exists_add_column`: every shape with at most `n` rows has a shape with one more such column.
* `coeff_eq_zero_of_sum`: the Schur polynomials in `n` variables are linearly independent over every ring.

An isomorphism of the images of two idempotents `P` and `E` is a pair of homomorphisms `f`, `g` with `g ∘ f = P` and `f ∘ g = E` (`ImageIso`).

The idea: put the volume tensor beside the channel `P`. The result is a combination of crossings, and its weighted trace is the product of the
weights times the trace of `P`. That is the Schur polynomial of the shape with one more column, up to a unit. The Schur polynomials are
independent, so the result has trace one in the block of this shape. Over a local ring one of its diagonal coefficients is then a unit, and
the two maps through this coefficient are inverse to each other, up to that unit. Over a ring that is not local the argument only gives the
isomorphism after inverting one of finitely many elements that generate the unit ideal, and nothing is claimed.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open DualQuasiBialgebra (Coaction)
open Finset Function SchurWeyl Braiding.JimboCoproduct MathlibExt.SymmetricCasimir MathlibExt.HopfIntegral
open SchurWeyl.HeckeSpecialization SchurWeyl.HeckeInclusion SchurWeyl.CharTableRing SchurWeyl.HeckeTensorFrobenius LittlewoodRichardson
open QOU.Mathlib (StandardYoungTableau partitionShape)
open QOU.Mathlib.RSSYTSchur (bsum)
open SchurWeyl.HeckeFrobenius (map_bsum)

variable {n m M N : ℕ} {R : Type*} [CommRing R] {q : Rˣ}

/-! ### The Schur polynomials are independent -/

/-- The Schur polynomials in `n` variables, of the shapes with at most `n` rows, are linearly independent over every ring. -/
theorem coeff_eq_zero_of_sum {ι : Type*} (s : Finset ι) (f : ι → YoungDiagram) (hf : Injective f) (c : ι → R)
    (h : ∑ i ∈ s, MvPolynomial.C (c i) * bsum (f i) n (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) = 0) {i : ι} (hi : i ∈ s)
    (hr : (f i).rowLen n = 0) : c i = 0 := by
  have h1 : ∑ j ∈ s, MvPolynomial.C (c j) * QOU.Mathlib.AlternantDiagram.altOf (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) (f j) = 0 := by
    simp only [QOU.Mathlib.SchurCauchy.altOf_eq_bsum, mul_left_comm (MvPolynomial.C _), ← mul_sum, h, mul_zero]
  have h2 := congrArg (MvPolynomial.lcoeff R (Finsupp.equivFunOnFinite.symm (QOU.Mathlib.AlternantDiagram.expo n (f i)))) h1
  rw [map_zero, map_sum] at h2
  simp only [MvPolynomial.lcoeff_apply, MvPolynomial.coeff_C_mul, SchurWeyl.HeckeFrobenius.coeff_altOf n _ _ hr] at h2
  rwa [sum_eq_single i (fun j _ hj => by rw [ite_eq_right fun h => hj (hf h), mul_zero]) (fun h => absurd hi h), ite_eq_left rfl, mul_one] at h2

/-! ### The volume of `n` strands beside a word -/

/-- `w ↦ vol ⊗ w`. -/
def insₗ (q : Rˣ) (n m : ℕ) : (W n m → R) →ₗ[R] (W n (m + n) → R) where
  toFun := ins q
  map_add' _ _ := funext fun _ => smul_add _ _ _
  map_smul' r w := funext fun c => smul_comm (vol q (hd n c)) r (w (tl n c))

/-- The pairing of the first `n` letters with the volume tensor. -/
def pairₗ (q : Rˣ) (n m : ℕ) : (W n (m + n) → R) →ₗ[R] (W n m → R) where
  toFun w J := ∑ σ, vol q σ * w (app n σ J)
  map_add' _ _ := funext fun _ => by simp [mul_add, sum_add_distrib]
  map_smul' _ _ := funext fun _ => by simp [mul_sum, mul_left_comm]

theorem pair_comp_ins (X : Op R n (m + n)) : pairₗ q n m ∘ₗ X ∘ₗ insₗ q n m = cut q X := by
  refine LinearMap.ext fun w => funext fun J => ?_
  change ∑ σ, vol q σ * X (ins q w) (app n σ J) = cut q X w J
  rw [apply_eq (cut q X)]
  simp only [apply_eq X, sum_app, ins_app, smul_eq_mul, cut, ker_ofKer, sum_mul, mul_sum]
  refine Eq.trans ?_ sum_comm
  refine sum_congr rfl fun σ _ => ?_
  refine sum_comm.trans (sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring)

theorem ins_comp_pair (P : Op R n m) : insₗ q n m ∘ₗ P ∘ₗ pairₗ q n m = volProj q * upk n P := by
  refine LinearMap.ext fun w => funext (forall_app.2 fun σ J => ?_)
  change ins q (P (pairₗ q n m w)) (app n σ J) = volProj q (upk n P w) (app n σ J)
  rw [ins_app, apply_eq (volProj q), sum_app]
  simp only [volProj_app, ite_mul, zero_mul, sum_ite_eq, mem_univ, ite_true]
  have h1 : ∀ τ, upk n P w (app n τ J) = ∑ K, ker P J K * w (app n τ K) := fun τ => by
    rw [apply_eq, sum_app]
    simp only [upk_app, ite_mul, zero_mul]
    rw [sum_eq_single τ (fun x _ hx => sum_eq_zero fun _ _ => by rw [ite_eq_right fun h => hx h.symm]) (by simp)]
    exact sum_congr rfl fun _ _ => by rw [ite_eq_left rfl]
  simp only [h1, apply_eq P, smul_eq_mul, mul_sum]
  change ∑ K, vol q σ * (ker P J K * ∑ τ, vol q τ * w (app n τ K)) = _
  simp only [mul_sum]
  exact sum_comm.trans (sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring)

theorem isHom_ins (h : QUnits q N) (m : ℕ) :
    IsHom (strandPow q (N + 1) m).coaction (strandPow q (N + 1) (m + (N + 1))).coaction (insₗ q (N + 1) m) := by
  refine (Corep.isHom_iff _ _ _).2 (forall_app.2 fun σ J => fun K => ?_)
  have e1 : ∀ L (τ : W (N + 1) (N + 1)) J', insₗ q (N + 1) m (Pi.single L 1) (app (N + 1) τ J') = if J' = L then vol (R := R) q τ else 0 :=
    fun L τ J' => by
      change ins q _ _ = _
      rw [ins_app, Pi.single_apply]; split_ifs <;> simp
  rw [sum_app]
  simp only [e1, ite_smul, zero_smul, sum_ite_eq, sum_ite_eq', mem_univ, ite_true]
  change vol q σ • strands (slx R q (N + 1)) J K = ∑ τ, vol q τ • strands (slx R q (N + 1)) (app (N + 1) σ J) (app (N + 1) τ K)
  simp only [strands_app, ← smul_mul_assoc]
  rw [← sum_mul]
  have h1 := coa_vol (isFRT_slx (R := R) (q := q)) h det_slx σ
  rw [coa] at h1
  rw [h1, smul_mul_assoc, one_mul]

theorem isHom_pair (h : QUnits q N) (m : ℕ) :
    IsHom (strandPow q (N + 1) (m + (N + 1))).coaction (strandPow q (N + 1) m).coaction (pairₗ q (N + 1) m) := by
  refine (Corep.isHom_iff _ _ _).2 fun J => forall_app.2 fun τ K => ?_
  have e1 : ∀ J' (ρ : W (N + 1) (N + 1)) L, pairₗ q (N + 1) m (Pi.single (app (N + 1) ρ L) 1) J' = if J' = L then vol (R := R) q ρ else 0 :=
    fun J' ρ L => by
      change ∑ σ, _ * _ = _
      simp only [Pi.single_apply, app_inj, mul_ite, mul_one, mul_zero]
      rw [sum_eq_single ρ (fun x _ hx => ite_eq_right fun h => hx h.1) (by simp)]
      simp
  rw [sum_app]
  simp only [e1, ite_smul, zero_smul, sum_ite_eq, sum_ite_eq', mem_univ, ite_true]
  have h1 := (Corep.isHom_iff _ _ _).1 (isHom_of_mem_BB (volProj_mem (m := m) h)) (app (N + 1) id J) (app (N + 1) τ K)
  replace h1 := (sum_app (m := m) (N + 1) _).symm.trans (h1.trans (sum_app (m := m) (N + 1) _))
  change ∑ σ, ∑ L, ker (volProj (n := N + 1) q) (app (N + 1) id J) (app (N + 1) σ L) • _ =
    ∑ σ, ∑ L, ker (volProj (n := N + 1) q) (app (N + 1) σ L) (app (N + 1) τ K) • _ at h1
  simp only [volProj_app, vol_id, one_mul, ite_smul, zero_smul, sum_ite_eq, sum_ite_eq', mem_univ, ite_true] at h1
  refine h1.trans ?_
  change ∑ ρ, (vol q ρ * vol q τ) • strands (slx R q (N + 1)) (app (N + 1) id J) (app (N + 1) ρ K) = vol q τ • strands (slx R q (N + 1)) J K
  have h2 := coa_vol (isFRT_slx (R := R) (q := q)) h det_slx id
  rw [coa, vol_id, one_smul] at h2
  simp only [strands_app, mul_comm _ (vol q τ), mul_smul, ← smul_mul_assoc]
  rw [← sum_mul, ← smul_sum, h2, smul_mul_assoc, one_mul]

/-! ### The weighted trace -/

variable {S : Type*} [CommRing S]

theorem prod_app (x : Fin n → S) : ∀ (k : ℕ) (σ : W n k) (J : W n m), ∏ i, x (app k σ J i) = (∏ i, x (σ i)) * ∏ i, x (J i)
  | 0, _, _ => by simp; rfl
  | k + 1, σ, J => by
    rw [Fin.prod_univ_succ (fun i => x (σ i)), mul_assoc]
    refine (Fin.prod_univ_succ (n := m + k) _).trans ?_
    exact congrArg (x (σ 0) * ·) (prod_app x k (Fin.tail σ) J)

/-- The volume is weighted by the product of the weights. -/
theorem wtr_bc_volProj (φ : R →+* S) (x : Fin n → S) (P : Op R n m) :
    wtr x (bc φ (volProj q * upk n P)) = φ (∑ τ : W n n, vol q τ * vol q τ) * ((∏ i, x i) * wtr x (bc φ P)) := by
  have hv : ∀ σ : W n n, (∏ k, x (σ k)) * φ (vol q σ) = (∏ i, x i) * φ (vol q σ) := fun σ => by
    rw [vol]
    split_ifs with hσ
    · rw [(Equiv.ofBijective σ (Finite.injective_iff_bijective.1 hσ)).prod_comp x |>.symm]; rfl
    · simp
  have h1 : ∀ σ J, ker (volProj q * upk n P) (app n σ J) (app n σ J) = vol q σ * vol q σ * ker P J J := fun σ J => by
    have h2 : ∀ τ L, ker (volProj q) (app n σ J) (app n τ L) * ker (upk n P) (app n τ L) (app n σ J) =
        if τ = σ then if J = L then vol q σ * vol q τ * ker P L J else 0 else 0 := fun τ L => by
      rw [volProj_app, upk_app]; split_ifs <;> simp
    refine (ker_mul _ _ _ _).trans ((sum_app n _).trans ?_)
    simp only [h2]
    rw [sum_eq_single σ (fun τ _ hτ => by simp [hτ]) (by simp)]
    simp
  simp only [wtr, ker_bc]
  rw [sum_app]
  simp only [h1, prod_app, map_mul, map_sum, sum_mul, mul_sum]
  refine Eq.trans (sum_congr rfl fun σ _ => sum_congr rfl fun J _ => ?_) sum_comm
  linear_combination ((∏ k, x (J k)) * φ (vol q σ) * φ (ker P J J)) * hv σ

theorem wtr_bc_tau (φ : R →+* S) (h : QUnits q M) {e : Spl q M} (he : ByContents e) (x : Fin n → S) (a : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M) :
    wtr x (bc φ (tau n q M a)) = ∑ l, φ (blockChar e l a) * bsum (partitionShape l) n x := by
  have h1 : QUnits (Units.map φ.toMonoidHom q) M := h.map φ
  obtain ⟨e', he'⟩ := h1.exists_spl
  rw [tau_map]
  refine (wtr_tau h1 he' x (heckeMap φ ((q⁻¹ : Rˣ) : R) (q : R) M a)).trans ?_
  exact sum_congr rfl fun l _ => congrArg (· * _) (blockChar_heckeMap φ q.inv_mul h.inv.pow he he' l a)

/-! ### The column rule -/

/-- A channel over a ring is not killed by a scalar. -/
theorem smul_tau_eq_zero (h : QUnits q M) {e : Spl q M} (he : ByContents e) {l : Nat.Partition (M + 1)} (hl : (partitionShape l).rowLen n = 0)
    (s : StandardYoungTableau (partitionShape l)) {r : R} (h0 : r • tau n q M (unit e l s s) = 0) : r = 0 := by
  refine coeff_eq_zero_of_sum (n := n) {l} partitionShape QOU.Mathlib.partitionShape_injective (fun _ => r) ?_ (mem_singleton_self l) hl
  have h1 := congrArg (fun X => wtr (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) (bc MvPolynomial.C X)) h0
  have h2 : wtr (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) (bc MvPolynomial.C (0 : Op R n (M + 1))) = 0 := by
    rw [map_zero]; exact map_zero (wtrₗ _)
  rw [← map_smul (tau n q M)] at h1
  replace h1 := (wtr_bc_tau _ h he _ _).symm.trans (h1.trans h2)
  simp only [map_smul, blockChar_unit, smul_eq_mul] at h1
  rw [sum_singleton]
  rw [sum_eq_single l (fun m _ hm => by rw [ite_eq_right fun h => hm h.1, mul_zero, map_zero, zero_mul]) (by simp),
    ite_eq_left ⟨rfl, trivial⟩, mul_one] at h1
  exact h1

/-- The images of `P` and `Q` are isomorphic comodules: there are homomorphisms `f`, `g` with `g ∘ f = P` and `f ∘ g = Q`. -/
def ImageIso {K H V V' : Type*} [CommRing K] [AddCommGroup H] [Module K H] [Coalgebra K H] [AddCommGroup V] [Module K V] [AddCommGroup V']
    [Module K V'] (A : Coaction K H V) (B : Coaction K H V') (P : V →ₗ[K] V) (Q : V' →ₗ[K] V') : Prop :=
  ∃ (f : V →ₗ[K] V') (g : V' →ₗ[K] V), IsHom A B f ∧ IsHom B A g ∧ g ∘ₗ f = P ∧ f ∘ₗ g = Q

/-- `P` is a channel of shape `ν` in `V^{⊗m}`: a diagram with `m` cells and at most `n` rows, and an idempotent combination of crossings whose
only endomorphisms are the scalars and whose weighted trace is the Schur polynomial of `ν`. -/
structure IsChannel (q : Rˣ) (ν : YoungDiagram) (P : Op R n m) : Prop where
  card : ν.card = m
  rows : ν.rowLen n = 0
  mem : P ∈ BB n q m
  idem : P * P = P
  scalar : ∀ Y ∈ BB n q m, ∃ c : R, P * Y * P = c • P
  trace : wtr (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) (bc MvPolynomial.C P) = bsum ν n MvPolynomial.X

theorem isChannel_tau (h : QUnits q M) {e : Spl q M} (he : ByContents e) {k : Nat.Partition (M + 1)} (hk : (partitionShape k).rowLen n = 0)
    (t : StandardYoungTableau (partitionShape k)) : IsChannel q (partitionShape k) (tau n q M (unit e k t t)) where
  card := QOU.Mathlib.partitionShape_card k
  rows := hk
  mem := range_tau (n := n) q ▸ ⟨_, rfl⟩
  idem := by rw [← map_mul, unit_mul_unit]
  scalar Y hY := by
    rw [← range_tau] at hY
    obtain ⟨b, rfl⟩ := hY
    refine ⟨e b k (Pi.single t 1) t, ?_⟩
    change tau n q M _ * tau n q M b * tau n q M _ = _
    rw [← map_mul, ← map_mul, unit_mul_mul, map_smul]
  trace := by
    rw [wtr_bc_tau _ h he, sum_eq_single k (fun j _ hj => by rw [blockChar_unit, ite_eq_right fun h => hj h.1, map_zero, zero_mul]) (by simp),
      blockChar_unit, ite_eq_left ⟨rfl, rfl⟩, map_one, one_mul]

/-- The tensor power of no strands is a channel of the empty shape. -/
theorem isChannel_one (q : Rˣ) (n : ℕ) : IsChannel q ⊥ (1 : Op R n 0) where
  card := rfl
  rows := by
    by_contra h
    exact YoungDiagram.notMem_bot _ (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h))
  mem := one_mem _
  idem := one_mul _
  scalar Y _ := ⟨ker Y Fin.elim0 Fin.elim0, ker_ext fun c d => by
    rw [one_mul, mul_one, ker_smul, ker_one, ite_eq_left (Subsingleton.elim _ _), mul_one, Subsingleton.elim c Fin.elim0, Subsingleton.elim d Fin.elim0]⟩
  trace := by
    have h1 : IsEmpty (MajStandardization.Cell (⊥ : YoungDiagram)) := ⟨fun c => YoungDiagram.notMem_bot _ ((YoungDiagram.mem_cells _).1 c.2)⟩
    have h2 : bsum ⊥ n (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) = 1 := by
      rw [bsum, filter_true_of_mem fun T _ => ⟨fun c => h1.elim c, fun c => h1.elim c⟩]
      simp
    rw [h2, map_one, wtr]
    simp [ker_one]

/-- **The column rule.** Over a local ring, for example a field, every channel is isomorphic, as a comodule of `O_q(SL_{N+1})`, to every channel
whose shape has one more column of `N + 1` cells. -/
theorem IsChannel.column_iso [IsLocalRing R] (h : QUnits q (m + N)) {P : Op R (N + 1) m} {μ : YoungDiagram} (hC : IsChannel q μ P)
    {l : Nat.Partition (m + N + 1)} (hl0 : (partitionShape l).rowLen (N + 1) = 0)
    (hl : ∀ i < N + 1, (partitionShape l).rowLen i = μ.rowLen i + 1) {e : Spl q (m + N)} (he : ByContents e)
    (s : StandardYoungTableau (partitionShape l)) :
    ImageIso (strandPow q (N + 1) m).coaction (strandPow q (N + 1) (m + N + 1)).coaction P (tau (N + 1) q (m + N) (unit e l s s)) := by
  obtain ⟨-, hμ, hP, hPP, hc, hw⟩ := hC
  have hN : QUnits q N := fun k h1 h2 => h k h1 (by omega)
  let E := fun s t => tau (N + 1) q (m + N) (unit e l s t)
  have hE : ∀ s t, E s t ∈ BB (N + 1) q (m + N + 1) := fun s t => range_tau (n := N + 1) q ▸ ⟨_, rfl⟩
  have hEE : ∀ s t r, E s t * E t r = E s r := fun s t r => by simp only [E]; rw [← map_mul, unit_mul_unit]
  have hZ : volProj q * upk (N + 1) P ∈ BB (N + 1) q (m + N + 1) := mul_mem (volProj_mem hN) (upk_mem q hP (N + 1))
  obtain ⟨a, ha⟩ : ∃ a, tau (N + 1) q (m + N) a = volProj q * upk (N + 1) P := by
    rw [← range_tau] at hZ; exact hZ
  set κ : R := ∑ τ : W (N + 1) (N + 1), vol q τ * vol q τ with hκ
  have hχ : blockChar e l a = κ := by
    have h1 := wtr_bc_tau (MvPolynomial.C : R →+* MvPolynomial (Fin (N + 1)) R) h he MvPolynomial.X a
    rw [ha] at h1
    have h2 := (wtr_bc_volProj (MvPolynomial.C : R →+* MvPolynomial (Fin (N + 1)) R) (q := q) MvPolynomial.X P).symm.trans h1
    rw [hw, ← bsum_column hl0 hμ hl, ← hκ] at h2
    have h3 := coeff_eq_zero_of_sum (n := N + 1) univ partitionShape QOU.Mathlib.partitionShape_injective
      (fun k => blockChar e k a - if k = l then κ else 0) (by
        simp only [map_sub, sub_mul, sum_sub_distrib, ← h2, apply_ite MvPolynomial.C, map_zero, ite_mul, zero_mul, sum_ite_eq', mem_univ,
          ite_true, sub_self]) (mem_univ l) hl0
    rwa [ite_eq_left rfl, sub_eq_zero] at h3
  have hsum : ∑ t, e a l (Pi.single t 1) t = κ := by
    rw [← hχ, blockChar_apply, LinearMap.trace_eq_matrix_trace R (Pi.basisFun R _)]
    exact sum_congr rfl fun t _ => by
      change _ = LinearMap.toMatrix _ _ _ t t
      rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]
  obtain ⟨t, -, ht⟩ : ∃ t ∈ univ, IsUnit (e a l (Pi.single t 1) t) := by
    by_contra hn
    push Not at hn
    exact sum_induction _ (fun x : R => ¬IsUnit x) (fun _ _ h1 h2 h3 => (IsLocalRing.isUnit_or_isUnit_of_isUnit_add h3).elim h1 h2)
      not_isUnit_zero hn (hsum ▸ isUnit_sum_vol_sq hN)
  set u := e a l (Pi.single t 1) t with hu
  let f0 : (W (N + 1) m → R) →ₗ[R] (W (N + 1) (m + N + 1) → R) := E t t ∘ₗ insₗ q (N + 1) m ∘ₗ P
  let g0 : (W (N + 1) (m + N + 1) → R) →ₗ[R] (W (N + 1) m → R) := P ∘ₗ pairₗ q (N + 1) m ∘ₗ E t t
  have hf0 : IsHom (strandPow q (N + 1) m).coaction (strandPow q (N + 1) (m + N + 1)).coaction f0 :=
    (isHom_of_mem_BB (hE t t)).comp ((isHom_ins hN m).comp (isHom_of_mem_BB hP))
  have hg0 : IsHom (strandPow q (N + 1) (m + N + 1)).coaction (strandPow q (N + 1) m).coaction g0 :=
    (isHom_of_mem_BB hP).comp ((isHom_pair hN m).comp (isHom_of_mem_BB (hE t t)))
  obtain ⟨c, hc⟩ := hc _ (cut_mem hN (hE t t))
  have hgf : g0 ∘ₗ f0 = c • P := by
    rw [← hc, ← pair_comp_ins]
    conv_rhs => rw [← hEE t t t]
    rfl
  have hfg : f0 ∘ₗ g0 = u • E t t := by
    have h1 : f0 ∘ₗ g0 = E t t * (insₗ q (N + 1) m ∘ₗ (P * P) ∘ₗ pairₗ q (N + 1) m) * E t t := rfl
    rw [h1, hPP, ins_comp_pair, ← ha]
    simp only [E]
    rw [← map_mul, ← map_mul, unit_mul_mul, map_smul]
  have hcu : c = u := by
    have h1 : f0 ∘ₗ (g0 ∘ₗ f0) ∘ₗ g0 = (u * u) • E t t := by
      change (f0 ∘ₗ g0) * (f0 ∘ₗ g0) = _
      rw [hfg, smul_mul_smul_comm, hEE]
    have h2 : f0 ∘ₗ (g0 ∘ₗ f0) ∘ₗ g0 = (c * u) • E t t := by
      have h3 : f0 ∘ₗ P = f0 := by
        change E t t ∘ₗ insₗ q (N + 1) m ∘ₗ (P * P) = _
        rw [hPP]
      rw [hgf, LinearMap.smul_comp, LinearMap.comp_smul, ← LinearMap.comp_assoc, h3, hfg, smul_smul]
    have h3 : ((c - u) * u) • E t t = 0 := by
      rw [sub_mul]; exact (sub_smul (c * u) (u * u) (E t t)).trans (by rw [← h1, ← h2, sub_self])
    exact sub_eq_zero.1 ((ht.mul_left_eq_zero).1 (smul_tau_eq_zero h he hl0 t h3))
  have hv := ht.val_inv_mul
  refine ⟨(((ht.unit⁻¹ : Rˣ) : R) • E s t) ∘ₗ f0, g0 ∘ₗ E t s, ((isHom_of_mem_BB (hE s t)).smul _).comp hf0,
    hg0.comp (isHom_of_mem_BB (hE t s)), ?_, ?_⟩
  · have h1 : (g0 ∘ₗ E t s) ∘ₗ (((ht.unit⁻¹ : Rˣ) : R) • E s t) ∘ₗ f0 =
        ((ht.unit⁻¹ : Rˣ) : R) • (P ∘ₗ pairₗ q (N + 1) m ∘ₗ ((E t t * E t s) * (E s t * E t t)) ∘ₗ insₗ q (N + 1) m ∘ₗ P) := by
      refine LinearMap.ext fun w => ?_
      simp only [g0, f0, LinearMap.comp_apply, LinearMap.smul_apply, map_smul, Module.End.mul_apply]
    have h2 : g0 ∘ₗ f0 = P ∘ₗ pairₗ q (N + 1) m ∘ₗ (E t t * E t t) ∘ₗ insₗ q (N + 1) m ∘ₗ P := rfl
    rw [h1, hEE, hEE, hEE]
    rw [hEE, hgf, hcu] at h2
    rw [← h2, smul_smul, hv, one_smul]
  · have h1 : ((((ht.unit⁻¹ : Rˣ) : R) • E s t) ∘ₗ f0) ∘ₗ g0 ∘ₗ E t s = ((ht.unit⁻¹ : Rˣ) : R) • (E s t * (f0 ∘ₗ g0) * E t s) := rfl
    rw [h1, hfg, mul_smul_comm, smul_mul_assoc, smul_smul, hv, one_smul, hEE, hEE]

/-- **A single full column is the unit.** Over a local ring the channel of `N + 1` strands whose shape is one column is isomorphic to the
trivial comodule, the tensor power of no strands. -/
theorem exists_column_iso_unit [IsLocalRing R] (h : QUnits q (0 + N)) {e : Spl q (0 + N)} (he : ByContents e) {l : Nat.Partition (0 + N + 1)}
    (hl : ∀ i < N + 1, (partitionShape l).rowLen i = 1) (s : StandardYoungTableau (partitionShape l)) :
    ImageIso (strandPow q (N + 1) 0).coaction (strandPow q (N + 1) (0 + N + 1)).coaction .id (tau (N + 1) q (0 + N) (unit e l s s)) := by
  have hr : ∀ i, (⊥ : YoungDiagram).rowLen i = 0 := fun i => by
    by_contra h
    exact YoungDiagram.notMem_bot _ (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h))
  refine (isChannel_one q (N + 1)).column_iso h (QOU.Mathlib.SchurProduct.rowLen_eq_zero_of_card_le _ ?_) (fun i hi => by rw [hl i hi, hr]) he s
  have := QOU.Mathlib.partitionShape_card l
  change (partitionShape l).cells.card ≤ N + 1
  omega

/-- One more full column has `n` more cells. -/
theorem card_of_rows {μ ν : YoungDiagram} (hν : ν.rowLen n = 0) (hμ : μ.rowLen n = 0) (hr : ∀ i < n, ν.rowLen i = μ.rowLen i + 1) :
    ν.card = μ.card + n := by
  have h1 := SchurWeyl.HeckeFrobenius.sum_expo n ν hν
  have h2 := SchurWeyl.HeckeFrobenius.sum_expo n μ hμ
  have h3 : ∑ j, QOU.Mathlib.AlternantDiagram.expo n ν j = ∑ j, QOU.Mathlib.AlternantDiagram.expo n μ j + n := by
    have h4 : ∀ j : Fin n, QOU.Mathlib.AlternantDiagram.expo n ν j = QOU.Mathlib.AlternantDiagram.expo n μ j + 1 := fun j => by
      rw [QOU.Mathlib.AlternantDiagram.expo_apply, QOU.Mathlib.AlternantDiagram.expo_apply, hr _ (by have := j.2; omega)]; omega
    simp [h4, sum_add_distrib]
  change ν.cells.card = μ.cells.card + n
  omega

/-- The shape with one more full column. -/
theorem exists_add_column (μ : YoungDiagram) (hμ : μ.rowLen n = 0) : ∃ l : Nat.Partition (μ.card + n),
    (partitionShape l).rowLen n = 0 ∧ ∀ i < n, (partitionShape l).rowLen i = μ.rowLen i + 1 := by
  let ν : YoungDiagram := ⟨{c ∈ range n ×ˢ range (μ.rowLen 0 + 1) | c.2 ≤ μ.rowLen c.1}, fun c d hdc hc => by
    simp only [coe_filter, mem_product, mem_range, Set.mem_ofPred_eq] at hc ⊢
    have h1 : d.1 ≤ c.1 := hdc.1
    have h2 : d.2 ≤ c.2 := hdc.2
    have h3 := μ.rowLen_anti _ _ h1
    omega⟩
  have hm : ∀ i j, (i, j) ∈ ν ↔ i < n ∧ j ≤ μ.rowLen i := fun i j => by
    change (i, j) ∈ filter _ _ ↔ _
    simp only [mem_filter, mem_product, mem_range]
    have := μ.rowLen_anti _ _ (Nat.zero_le i)
    omega
  have hr : ∀ i < n, ν.rowLen i = μ.rowLen i + 1 := fun i hi => eq_of_forall_lt_iff fun j => by
    rw [← YoungDiagram.mem_iff_lt_rowLen, hm]; omega
  have h0 : ν.rowLen n = 0 := by
    by_contra h
    exact lt_irrefl _ ((hm n 0).1 (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h))).1
  have hc : ν.cells.card = μ.card + n := card_of_rows h0 hμ hr
  obtain ⟨l, hl⟩ := QOU.Mathlib.exists_partitionShape_eq ν hc
  exact ⟨l, hl ▸ h0, fun i hi => hl ▸ hr i hi⟩

end QOU.AlgebraicSubstrate.OqMat.WordTower
