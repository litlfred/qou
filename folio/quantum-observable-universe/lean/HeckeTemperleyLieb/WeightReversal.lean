import HeckeTemperleyLieb.HeckeBraidedMonoidalCategory
import HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter
import Mathlib.LinearAlgebra.Trace

/-!
# Reversing the weights of the Jimbo representation

For `prop:chiral-holonomy-charge-symmetry`. The Hecke algebra `H_n(q)` acts on the tensor power `(R^d)^{⊗ n}`,
the functions on words `v : Fin n → Fin d`. Let `J` reverse a word and reverse the order of its letters,
and let `Δ` be the Garside half twist. Both send `σ_i` to `σ_{n-2-i}` (counting from `0`), so `J Δ` commutes with the action. It carries the
words of content `μ` to the words of the reversed content.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.WeightReversal

open HeckeTemperleyLieb.HeckeBraidedMonoidalCategory HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter

universe u

/-- Item 1 in any algebra `A` with a trace `t`: if `J² = 1`, `J P J = Q`, `D` commutes with `Q`, and
`J w J = D w D⁻¹`, then `t (P w) = t (Q w)`. -/
theorem trace_eq_of_reflected {A S : Type*} [Monoid A] (t : A → S) (ht : ∀ x y, t (x * y) = t (y * x))
    {J P Q w : A} {D : Aˣ} (hJ : J * J = 1) (hP : J * P * J = Q) (hD : (D : A) * Q = Q * D)
    (hw : J * w * J = D * w * ((D⁻¹ : Aˣ) : A)) : t (P * w) = t (Q * w) := by
  have h1 : P * w = J * (Q * (J * w)) := by
    rw [← hP]; simp only [mul_assoc]; rw [← mul_assoc J J, hJ, one_mul, ← mul_assoc J J, hJ, one_mul]
  have h2 : Q * (J * w) * J = Q * (D * w * ((D⁻¹ : Aˣ) : A)) := by rw [← hw]; simp only [mul_assoc]
  have h3 : ((D⁻¹ : Aˣ) : A) * (Q * (D * w)) = Q * w := by
    rw [← mul_assoc Q, ← hD, mul_assoc, ← mul_assoc, Units.inv_mul, one_mul]
  rw [h1, ht, h2, ← h3, ht ((D⁻¹ : Aˣ) : A)]
  simp only [mul_assoc]

/-- The elements `w` with `J w J = D w D⁻¹` form a submonoid that is closed under inverses. -/
theorem reflected_closed {A : Type*} [Monoid A] {J : A} {D : Aˣ} (hJ : J * J = 1) :
    J * 1 * J = (D : A) * 1 * ((D⁻¹ : Aˣ) : A) ∧
    (∀ a b : A, J * a * J = D * a * ((D⁻¹ : Aˣ) : A) → J * b * J = D * b * ((D⁻¹ : Aˣ) : A) →
      J * (a * b) * J = D * (a * b) * ((D⁻¹ : Aˣ) : A)) ∧
    ∀ w : Aˣ, J * w * J = (D : A) * w * ((D⁻¹ : Aˣ) : A) →
      J * ((w⁻¹ : Aˣ) : A) * J = (D : A) * ((w⁻¹ : Aˣ) : A) * ((D⁻¹ : Aˣ) : A) := by
  let j : Aˣ := ⟨J, J, hJ, hJ⟩
  refine ⟨by rw [mul_one, mul_one, hJ, Units.mul_inv], fun a b ha hb => ?_, fun w hw => ?_⟩
  · calc J * (a * b) * J = (J * a * J) * (J * b * J) := by
          simp only [mul_assoc]; rw [← mul_assoc J J, hJ, one_mul]
      _ = _ := by rw [ha, hb]; simp only [mul_assoc]; rw [← mul_assoc ((D⁻¹ : Aˣ) : A) D, Units.inv_mul, one_mul]
  · have h : j * w * j = D * w * D⁻¹ := Units.ext hw
    have h2 := congrArg (fun x : Aˣ => ((x⁻¹ : Aˣ) : A)) h
    have h3 : j⁻¹ = j := Units.ext rfl
    simpa [mul_inv_rev, h3, mul_assoc] using h2

variable (R : Type u) [CommRing R] (q : Rˣ) (d n : ℕ)

/-- Reverse the word and the order of the letters. For `d = 2` this reverses the strands and flips every isospin. -/
def flipRev : Module.End R (TensorSpace R d n) := LinearMap.funLeft R R fun v k => (v k.rev).rev

/-- Reverse the word only. -/
def wordRev : Module.End R (TensorSpace R d n) := LinearMap.funLeft R R fun v k => v k.rev

/-- The content of a word: how often each letter occurs. -/
def content {d n : ℕ} (v : Fin n → Fin d) (a : Fin d) : ℕ := (Finset.univ.filter fun k => v k = a).card

/-- The projector onto the words whose content satisfies `S`. -/
def contentProj (S : (Fin d → ℕ) → Prop) [DecidablePred S] : Module.End R (TensorSpace R d n) where
  toFun f v := if S (content v) then f v else 0
  map_add' f g := by funext v; dsimp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c f := by funext v; dsimp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

variable {R d n}

theorem flipRev_sq : flipRev R d n * flipRev R d n = 1 := by
  refine LinearMap.ext fun f => funext fun v => ?_
  show f _ = f v
  congr 1; funext k; simp

theorem wordRev_sq : wordRev R d n * wordRev R d n = 1 := by
  refine LinearMap.ext fun f => funext fun v => ?_
  show f _ = f v
  congr 1; funext k; simp

theorem content_flipRev (v : Fin n → Fin d) (a : Fin d) :
    content (fun k => (v k.rev).rev) a = content v a.rev := by
  unfold content
  refine Finset.card_bij (fun k _ => k.rev) (fun k hk => ?_) (fun _ _ _ _ h => Fin.rev_injective h) fun k hk => ?_
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk ⊢
    rw [← hk, Fin.rev_rev]
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
    exact ⟨k.rev, by simp [hk], Fin.rev_rev k⟩

theorem content_swap (v : Fin n → Fin d) (i j : Fin n) : content (swapCoord i j v) = content v := by
  funext a
  unfold content swapCoord
  refine Finset.card_bij (fun k _ => Equiv.swap i j k) (fun k hk => ?_)
    (fun _ _ _ _ h => (Equiv.swap i j).injective h) fun k hk => ?_
  · simpa using hk
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
    exact ⟨Equiv.swap i j k, by simp [hk], by simp⟩

theorem flipRev_contentProj (S : (Fin d → ℕ) → Prop) [DecidablePred S] :
    flipRev R d n * contentProj R d n S * flipRev R d n = contentProj R d n fun μ => S fun a => μ a.rev := by
  refine LinearMap.ext fun f => funext fun v => ?_
  have h : content (fun k => (v k.rev).rev) = fun a => content v a.rev := funext (content_flipRev v)
  show (if S (content fun k => (v k.rev).rev) then f _ else 0) = if S _ then f v else 0
  simp only [h]
  split_ifs
  · congr 1; funext k; simp
  · rfl

/-- The braiding preserves the content. -/
theorem contentProj_gen (S : (Fin d → ℕ) → Prop) [DecidablePred S] (i : Fin (n - 1)) :
    contentProj R d n S * jimboAdj R q d n i = jimboAdj R q d n i * contentProj R d n S := by
  refine LinearMap.ext fun f => funext fun v => ?_
  show (if S (content v) then jStep R q _ _ (f v) (f (swapCoord _ _ v)) else 0) =
    jStep R q _ _ (if S (content v) then f v else 0) (if S (content (swapCoord _ _ v)) then f (swapCoord _ _ v) else 0)
  rw [content_swap]
  split_ifs
  · rfl
  · simp [jStep]

theorem contentProj_rep (S : (Fin d → ℕ) → Prop) [DecidablePred S] (x : StrandHecke R q n) :
    contentProj R d n S * jimboRepAlgHom R q d n x = jimboRepAlgHom R q d n x * contentProj R d n S := by
  have hx : x ∈ Algebra.adjoin R (Set.range (gen R q n)) := by rw [adjoin_gen_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; rw [jimboRepAlgHom_gen]; exact contentProj_gen q S i
  | algebraMap r => rw [AlgHom.commutes]; exact (Algebra.commutes r _).symm
  | add x y _ _ hx hy => rw [map_add, mul_add, add_mul, hx, hy]
  | mul x y _ _ hx hy => rw [map_mul, ← mul_assoc, hx, mul_assoc, hy, mul_assoc]

/-- Mirror index: `σ_i ↦ σ_{n-2-i}`. -/
theorem flipRev_gen (i j : Fin (n - 1)) (hij : (i : ℕ) + j = n - 2) :
    flipRev R d n * jimboAdj R q d n i = jimboAdj R q d n j * flipRev R d n := by
  refine LinearMap.ext fun f => funext fun v => ?_
  have hi := i.2
  have hj := j.2
  have e0 : Fin.rev (⟨i, by omega⟩ : Fin n) = ⟨j + 1, by omega⟩ := Fin.ext (by simp [Fin.val_rev]; omega)
  have e1 : Fin.rev (⟨i + 1, by omega⟩ : Fin n) = ⟨j, by omega⟩ := Fin.ext (by simp [Fin.val_rev]; omega)
  show jStep R q ((v (Fin.rev ⟨i, _⟩)).rev : Fin d) ((v (Fin.rev ⟨i + 1, _⟩)).rev : Fin d) (f _) (f _) =
    jStep R q (v ⟨j, _⟩) (v ⟨j + 1, _⟩) (f _) (f _)
  rw [e0, e1]
  have h1 : ∀ x y : R, jStep R q ((v ⟨j + 1, by omega⟩).rev : Fin d) ((v ⟨j, by omega⟩).rev : Fin d) x y =
      jStep R q (v ⟨j, by omega⟩) (v ⟨j + 1, by omega⟩) x y := by
    intro x y
    have a := (v ⟨j, by omega⟩).2
    have b := (v ⟨j + 1, by omega⟩).2
    unfold jStep
    simp only [Fin.val_rev]
    split_ifs <;> first | rfl | (exfalso; omega)
  rw [h1]
  congr 2
  funext k
  show (v (Fin.rev (Equiv.swap (⟨i, _⟩ : Fin n) ⟨i + 1, _⟩ k))).rev = (v (Equiv.swap (⟨j, _⟩ : Fin n) ⟨j + 1, _⟩ k.rev)).rev
  congr 2
  rw [← e0, ← e1, Equiv.swap_comm]
  exact (Fin.rev_injective.swap_apply _ _ k).symm

section Garside

theorem gen_artin : IsArtinBraidFamily (gen R q n) where
  braid i hi := gen_braid R q n i hi
  far_comm i j h := gen_commute R q n i j h

theorem isUnit_garside {M : Type*} [Monoid M] {m : ℕ} (g : Fin m → M) (hg : ∀ i, IsUnit (g i)) (k : ℕ) :
    IsUnit (monoidGarside g k) := by
  have h1 : ∀ i, IsUnit (genAt g i) := fun i => by unfold genAt; split_ifs; exacts [hg _, isUnit_one]
  have h2 : ∀ k, IsUnit (descSweep g k) := fun k => by
    induction k with
    | zero => exact isUnit_one
    | succ k ih => exact (h1 k).mul ih
  induction k with
  | zero => exact isUnit_one
  | succ k ih => exact ih.mul (h2 _)

/-- `J Δ`, the module isomorphism between opposite weight spaces. -/
def turn : Module.End R (TensorSpace R d n) :=
  flipRev R d n * jimboRepAlgHom R q d n (monoidGarside (gen R q n) (n - 1))

theorem isUnit_turn : IsUnit (turn (R := R) (d := d) (n := n) q) :=
  (show IsUnit (flipRev R d n) from ⟨⟨_, _, flipRev_sq, flipRev_sq⟩, rfl⟩).mul
    ((isUnit_garside _ (fun i => ⟨⟨_, _, gen_mul_genInv R q n i, genInv_mul_gen R q n i⟩, rfl⟩) _).map
      (jimboRepAlgHom R q d n))

/-- `J Δ` commutes with the action of the Hecke algebra. -/
theorem turn_comm (x : StrandHecke R q n) :
    turn (d := d) q * jimboRepAlgHom R q d n x = jimboRepAlgHom R q d n x * turn q := by
  have hx : x ∈ Algebra.adjoin R (Set.range (gen R q n)) := by rw [adjoin_gen_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    have hi := i.2
    let j : Fin (n - 1) := ⟨n - 1 - 1 - i, by omega⟩
    have h1 := monoidGarside_intertwine (gen_artin (R := R) (n := n) q) le_rfl j.2
    have hj : n - 1 - 1 - (j : ℕ) = i := by show n - 1 - 1 - (n - 1 - 1 - (i : ℕ)) = i; omega
    rw [hj, genAt_of_lt _ j.2, genAt_of_lt _ i.2] at h1
    unfold turn
    rw [mul_assoc, ← map_mul, ← h1, map_mul, ← mul_assoc, jimboRepAlgHom_gen, jimboRepAlgHom_gen,
      flipRev_gen q j i (by show n - 1 - 1 - (i : ℕ) + i = n - 2; omega), mul_assoc]
  | algebraMap r => rw [AlgHom.commutes]; exact (Algebra.commutes r _).symm
  | add x y _ _ hx hy => rw [map_add, mul_add, add_mul, hx, hy]
  | mul x y _ _ hx hy => rw [map_mul, ← mul_assoc, hx, mul_assoc, hy, mul_assoc]

/-- `J Δ` exchanges the opposite weight spaces. -/
theorem turn_contentProj (S : (Fin d → ℕ) → Prop) [DecidablePred S] :
    turn (R := R) (n := n) q * contentProj R d n S = contentProj R d n (fun μ => S fun a => μ a.rev) * turn q := by
  unfold turn
  rw [mul_assoc, ← contentProj_rep, ← mul_assoc, ← mul_assoc, ← flipRev_contentProj, mul_assoc _ (flipRev R d n) (flipRev R d n),
    flipRev_sq, mul_one]

/-- **The traces of a braid on opposite weight spaces agree.** -/
theorem trace_contentProj_rev (S : (Fin d → ℕ) → Prop) [DecidablePred S] (x : StrandHecke R q n) :
    LinearMap.trace R _ (contentProj R d n S * jimboRepAlgHom R q d n x) =
      LinearMap.trace R _ (contentProj R d n (fun μ => S fun a => μ a.rev) * jimboRepAlgHom R q d n x) := by
  obtain ⟨u, hu⟩ := isUnit_turn (R := R) (d := d) (n := n) q
  have h1 : contentProj R d n S * jimboRepAlgHom R q d n x =
      ((u⁻¹ : (Module.End R (TensorSpace R d n))ˣ) : Module.End R (TensorSpace R d n)) *
        (contentProj R d n (fun μ => S fun a => μ a.rev) * jimboRepAlgHom R q d n x * u) := by
    rw [mul_assoc, hu, ← turn_comm, ← mul_assoc _ (turn q), ← turn_contentProj, ← hu, ← mul_assoc, ← mul_assoc,
      Units.inv_mul, one_mul]
  rw [h1, LinearMap.trace_mul_comm, mul_assoc, Units.mul_inv, mul_one]

end Garside

/-- **The mirror.** Replacing `q` by `q⁻¹` turns `σ_i` into the reversal of the word, `σ_{n-2-i}⁻¹`, and the reversal again. -/
theorem jimboAdj_mirror (i j : Fin (n - 1)) (hij : (i : ℕ) + j = n - 2) :
    jimboAdj R q⁻¹ d n j =
      wordRev R d n * (jimboAdj R q d n i - ((q : R) - ((q⁻¹ : Rˣ) : R)) • 1) * wordRev R d n := by
  refine LinearMap.ext fun f => funext fun v => ?_
  have hi := i.2
  have hj := j.2
  have e0 : Fin.rev (⟨i, by omega⟩ : Fin n) = ⟨j + 1, by omega⟩ := Fin.ext (by simp [Fin.val_rev]; omega)
  have e1 : Fin.rev (⟨i + 1, by omega⟩ : Fin n) = ⟨j, by omega⟩ := Fin.ext (by simp [Fin.val_rev]; omega)
  show jStep R q⁻¹ (v ⟨j, _⟩) (v ⟨j + 1, _⟩) (f v) (f (swapCoord _ _ v)) =
    jStep R q (v (Fin.rev ⟨i, _⟩)) (v (Fin.rev ⟨i + 1, _⟩)) (f _) (f _) - ((q : R) - ((q⁻¹ : Rˣ) : R)) * f _
  rw [e0, e1]
  have h1 : (fun k => v (Fin.rev (Fin.rev k))) = v := funext fun k => by rw [Fin.rev_rev]
  have h2 : (fun k => swapCoord (⟨i, by omega⟩ : Fin n) ⟨i + 1, by omega⟩ (fun k => v k.rev) k.rev) =
      swapCoord (⟨j, by omega⟩ : Fin n) ⟨j + 1, by omega⟩ v := by
    funext k
    show v (Fin.rev (Equiv.swap (⟨i, _⟩ : Fin n) ⟨i + 1, _⟩ k.rev)) = v (Equiv.swap (⟨j, _⟩ : Fin n) ⟨j + 1, _⟩ k)
    congr 1
    rw [← e0, ← e1, Equiv.swap_comm]
    have h3 := (Fin.rev_injective (n := n)).swap_apply (⟨i + 1, by omega⟩ : Fin n) ⟨i, by omega⟩ k.rev
    rw [Fin.rev_rev k] at h3
    exact h3.symm
  beta_reduce
  rw [h1, h2]
  unfold jStep heckeParam
  rcases lt_trichotomy (v ⟨j, by omega⟩ : ℕ) (v ⟨j + 1, by omega⟩) with h | h | h
  · simp [h.ne, h.ne', h, h.not_gt]
  · simp [h]; ring
  · simp [h.ne, h.ne', h, h.not_gt]; ring

/-- The Cartan weight `k ⊗ ⋯ ⊗ k`, for `k = diag (k_0, k_1, …)`. -/
def cartan (k : Fin d → R) : Module.End R (TensorSpace R d n) where
  toFun f v := (∏ i, k (v i)) * f v
  map_add' f g := by funext v; exact mul_add _ _ _
  map_smul' c f := by funext v; exact mul_left_comm _ _ _

theorem prod_content (k : Fin d → R) (v : Fin n → Fin d) : ∏ i, k (v i) = ∏ a, k a ^ content v a := by
  unfold content
  rw [← Finset.prod_fiberwise_of_maps_to (g := v) (t := Finset.univ) fun _ _ => Finset.mem_univ _]
  refine Finset.prod_congr rfl fun a _ => ?_
  rw [Finset.prod_congr rfl fun i hi => by rw [(Finset.mem_filter.1 hi).2], Finset.prod_const]

/-- The isospin weight space `T_z = m/2` on `n` strands: the words with `n₊ - n₋ = m`. -/
def isoProj (R : Type u) [CommRing R] (n : ℕ) (m : ℤ) : Module.End R (TensorSpace R 2 n) :=
  contentProj R 2 n fun μ => (μ 0 : ℤ) - μ 1 = m

theorem contentProj_congr {S T : (Fin d → ℕ) → Prop} [DecidablePred S] [DecidablePred T] (h : ∀ μ, S μ ↔ T μ) :
    contentProj R d n S = contentProj R d n T := by
  refine LinearMap.ext fun f => funext fun v => ?_
  show (if S _ then _ else _) = if T _ then _ else _
  simp only [h]

theorem isoProj_rev (m : ℤ) :
    contentProj R 2 n (fun μ => ((fun a => μ (Fin.rev a) : Fin 2 → ℕ) 0 : ℤ) - (fun a => μ (Fin.rev a) : Fin 2 → ℕ) 1 = m) =
      isoProj R n (-m) :=
  contentProj_congr fun μ => by
    show (μ 1 : ℤ) - μ 0 = m ↔ (μ 0 : ℤ) - μ 1 = -m
    omega

/-- On the weight space `m` the Cartan weight of `K = diag (q, q⁻¹)` is the scalar `q^m`. -/
theorem cartan_isoProj (m : ℤ) :
    cartan (n := n) ![(q : R), ((q⁻¹ : Rˣ) : R)] * isoProj R n m = ((q ^ m : Rˣ) : R) • isoProj R n m := by
  refine LinearMap.ext fun f => funext fun v => ?_
  show (∏ i, _) * (if _ then f v else 0) = ((q ^ m : Rˣ) : R) * (if (content v 0 : ℤ) - content v 1 = m then f v else 0)
  rw [prod_content, Fin.prod_univ_two]
  by_cases h : (content v 0 : ℤ) - content v 1 = m
  · rw [if_pos h]
    congr 1
    rw [← h, zpow_sub, zpow_natCast, zpow_natCast]
    simp
  · rw [if_neg h, mul_zero, mul_zero]

/-- **`prop:chiral-holonomy-charge-symmetry`, every item**, on every number `n` of strands. Here `σ_i` acts by the Jimbo
braiding, `J` = `flipRev` reverses the strands and flips every isospin, and `P_m` = `isoProj` projects onto the words
with `n₊ - n₋ = m`, that is `T_z = m/2`.
(1) In a monoid with a trace `t`: the elements with `J w J = D w D⁻¹` are closed under products and inverses, and
`t (P w) = t (Q w)` for them, if `J P J = Q` and `D Q = Q D`.
(2) On two strands: `σ² = (q - q⁻¹) σ + 1`, `J σ J = σ`, and `q ↦ q⁻¹` sends `σ` to its inverse conjugated by the strand swap.
(3) On `n` strands: `J σ_i J = σ_{n-2-i}`, `Δ σ_i = σ_{n-2-i} Δ`, `J P_m J = P_{-m}`, `Δ` commutes with `P_m`, `J Δ` is
invertible, commutes with the Hecke algebra and carries `P_m` to `P_{-m}`; and `tr (P_m x) = tr (P_{-m} x)` for every
`x` in the Hecke algebra.
(4) With `K = diag (q, q⁻¹)`: `tr (K^{⊗ n} P_m x) = q^m tr (P_m x)`.
(5) The same trace identity for `d` colours, with the reversed content. -/
theorem charge_symmetry_every_item :
    (∀ {A : Type u} {S : Type u} [Monoid A] (J : A) (D : Aˣ), J * J = 1 →
      (∀ (t : A → S) (P Q w : A), (∀ x y, t (x * y) = t (y * x)) → J * P * J = Q → (D : A) * Q = Q * D →
        J * w * J = D * w * ((D⁻¹ : Aˣ) : A) → t (P * w) = t (Q * w)) ∧
      J * 1 * J = (D : A) * 1 * ((D⁻¹ : Aˣ) : A) ∧
      (∀ a b : A, J * a * J = D * a * ((D⁻¹ : Aˣ) : A) → J * b * J = D * b * ((D⁻¹ : Aˣ) : A) →
        J * (a * b) * J = D * (a * b) * ((D⁻¹ : Aˣ) : A)) ∧
      ∀ w : Aˣ, J * w * J = (D : A) * w * ((D⁻¹ : Aˣ) : A) →
        J * ((w⁻¹ : Aˣ) : A) * J = (D : A) * ((w⁻¹ : Aˣ) : A) * ((D⁻¹ : Aˣ) : A)) ∧
    ∀ {R : Type u} [CommRing R] (q : Rˣ),
      (let h := (q : R) - ((q⁻¹ : Rˣ) : R)
       let σ := jimboAdj R q 2 2 0
       σ * σ = h • σ + 1 ∧ σ * (σ - h • 1) = 1 ∧ (σ - h • 1) * σ = 1 ∧ flipRev R 2 2 * σ * flipRev R 2 2 = σ ∧
         jimboAdj R q⁻¹ 2 2 0 = wordRev R 2 2 * (σ - h • 1) * wordRev R 2 2) ∧
      (∀ n : ℕ, let Δ := jimboRepAlgHom R q 2 n (monoidGarside (gen R q n) (n - 1))
        (∀ i j : Fin (n - 1), (i : ℕ) + j = n - 2 →
          flipRev R 2 n * jimboAdj R q 2 n i * flipRev R 2 n = jimboAdj R q 2 n j ∧
          Δ * jimboAdj R q 2 n i = jimboAdj R q 2 n j * Δ) ∧
        IsUnit (flipRev R 2 n * Δ) ∧
        (∀ x, flipRev R 2 n * Δ * jimboRepAlgHom R q 2 n x = jimboRepAlgHom R q 2 n x * (flipRev R 2 n * Δ)) ∧
        ∀ m : ℤ, flipRev R 2 n * isoProj R n m * flipRev R 2 n = isoProj R n (-m) ∧
          Δ * isoProj R n m = isoProj R n m * Δ ∧
          flipRev R 2 n * Δ * isoProj R n m = isoProj R n (-m) * (flipRev R 2 n * Δ) ∧
          ∀ x : StrandHecke R q n,
            LinearMap.trace R _ (isoProj R n m * jimboRepAlgHom R q 2 n x) =
              LinearMap.trace R _ (isoProj R n (-m) * jimboRepAlgHom R q 2 n x) ∧
            LinearMap.trace R _ (cartan ![(q : R), ((q⁻¹ : Rˣ) : R)] * isoProj R n m * jimboRepAlgHom R q 2 n x) =
              ((q ^ m : Rˣ) : R) * LinearMap.trace R _ (isoProj R n m * jimboRepAlgHom R q 2 n x)) ∧
      ∀ (d n : ℕ) (μ : Fin d → ℕ) (x : StrandHecke R q n),
        LinearMap.trace R _ (contentProj R d n (· = μ) * jimboRepAlgHom R q d n x) =
          LinearMap.trace R _ (contentProj R d n (· = fun a => μ a.rev) * jimboRepAlgHom R q d n x) := by
  refine ⟨fun J D hJ => ⟨fun t P Q w ht hP hD hw => trace_eq_of_reflected t ht hJ hP hD hw, reflected_closed hJ⟩,
    fun {R} _ q => ⟨?_, fun n => ⟨fun i j hij => ⟨?_, ?_⟩, isUnit_turn q, turn_comm q, fun m => ⟨?_, ?_, ?_, fun x => ⟨?_, ?_⟩⟩⟩,
      fun d n μ x => ?_⟩⟩
  · have h1 := jimboAdj_quadratic R q 2 2 0
    refine ⟨h1, ?_, ?_, ?_, jimboAdj_mirror q 0 0 rfl⟩
    · rw [mul_sub, h1, mul_smul_comm, mul_one]; exact add_sub_cancel_left _ _
    · rw [sub_mul, h1, smul_mul_assoc, one_mul]; exact add_sub_cancel_left _ _
    · rw [flipRev_gen q 0 0 rfl, mul_assoc, flipRev_sq, mul_one]
  · rw [flipRev_gen q i j hij, mul_assoc, flipRev_sq, mul_one]
  · have hi := i.2
    have h1 := monoidGarside_intertwine (gen_artin (R := R) (n := n) q) le_rfl j.2
    have hj : n - 1 - 1 - (j : ℕ) = i := by omega
    rw [hj, genAt_of_lt _ j.2, genAt_of_lt _ i.2] at h1
    have h2 := congrArg (jimboRepAlgHom R q 2 n) h1
    rw [map_mul, map_mul, jimboRepAlgHom_gen, jimboRepAlgHom_gen] at h2
    exact h2.symm
  · rw [← isoProj_rev]; exact flipRev_contentProj _
  · exact (contentProj_rep q _ _).symm
  · rw [← isoProj_rev]; exact turn_contentProj q _
  · rw [← isoProj_rev]; exact trace_contentProj_rev q _ x
  · rw [cartan_isoProj, smul_mul_assoc, map_smul, smul_eq_mul]
  · rw [trace_contentProj_rev q _ x]
    congr 2
    refine contentProj_congr fun ν => ⟨fun h => ?_, fun h => ?_⟩
    · funext a; rw [← h]; exact congrArg ν (Fin.rev_rev a).symm
    · funext a; rw [h]; exact congrArg μ (Fin.rev_rev a)

end HeckeTemperleyLieb.WeightReversal
