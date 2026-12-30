/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.AnnulusRowBaseChange
import BraidKnotOctonion.OS.AnnulusUniversalRing
import BraidKnotOctonion.OS.HadjiMortonProduct

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Hadji–Morton, Theorem 3.4, over every commutative ring

Let `R` be a commutative ring with units `s`, `v` and an element `δ` with `(s - s⁻¹) δ = v⁻¹ - v`, in which the quantum
integers are invertible. Then the elements `Q_{λ,μ}` are a basis of the Homfly skein of the annulus over `R`. The
ring may have zero divisors or positive characteristic, and `s = 1` is allowed.

The quantum integers are needed: they are the denominators of the row idempotents, so of the elements `h_n`.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus,
Theorem 3.4
-/

namespace QOU.OrientedSkein.OS

open Polynomial CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr _root_.MathlibExt.MurphySeries
  _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

universe p r

section Change

variable {P : Type p} {R : Type r} [CommRing P] [CommRing R] (ψ : P →+* R)

section Rows

variable {q qi t ti δ : P} (hg : Good q qi t ti δ)

theorem unit_flip {A : Type*} [CommRing A] {a b : A} (hab : a * b = 1) {n : ℕ} (h : IsUnit (cc b (n + 1))) :
    IsUnit (cc a (n + 1)) :=
  isUnit_of_mul_isUnit_right (x := b ^ n) (by
    rw [← cc_flip hab n]
    exact (IsUnit.pow n ⟨⟨a, b, hab, by rw [mul_comm, hab]⟩, rfl⟩).mul h)

variable {H : ∀ n, Hecke P q qi n} (hH : RowIdempotents P q qi hg.hq H)
  {H' : ∀ n, Hecke R (ψ q) (ψ qi) n} (hH' : RowIdempotents R (ψ q) (ψ qi) (hg.map ψ).hq H')
  (hc : ∀ n, IsUnit (cc (ψ qi) (n + 1)))

include hH hH' hc

theorem bcS_hh_E (n : ℕ) :
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    bcS ψ (𝟙_ _) (𝟙_ _) (hh P (rowM (skein_E hg) H) n) = hh R (rowM (skein_E (hg.map ψ)) H') n := by
  letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
  obtain ⟨T⟩ := Tower.ofPos (skein_E hg) hH
  obtain ⟨T'⟩ := Tower.ofPos (skein_E (hg.map ψ)) hH'
  exact (Tower.im (bc_beta_E ψ hg) T T' (fun n => unit_flip (hg.map ψ).hq (hc n)) rfl rfl n).clos

theorem bcS_hh_F (n : ℕ) :
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    bcS ψ (𝟙_ _) (𝟙_ _) (hh P (rowM (skein_F hg) H) n) = hh R (rowM (skein_F (hg.map ψ)) H') n := by
  letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
  obtain ⟨T⟩ := Tower.ofPos (skein_F hg) hH
  obtain ⟨T'⟩ := Tower.ofPos (skein_F (hg.map ψ)) hH'
  exact (Tower.im (bc_beta_F ψ hg) T T' (fun n => unit_flip (hg.map ψ).hq (hc n)) rfl rfl n).clos

end Rows

variable {s v : Pˣ} {δ : P} (hδ : ((s : P) - ((s⁻¹ : Pˣ) : P)) * δ = ((v⁻¹ : Pˣ) : P) - v)

/-- the unit over the new ring -/
abbrev mapU (s : Pˣ) : Rˣ := Units.map ψ.toMonoidHom s

include hδ in
theorem map_rel : ((mapU ψ s : R) - (((mapU ψ s)⁻¹ : Rˣ) : R)) * ψ δ = (((mapU ψ v)⁻¹ : Rˣ) : R) - mapU ψ v := by
  have := congrArg ψ hδ
  rw [map_mul, map_sub, map_sub] at this
  exact this

/-- **Change of rings for the Homfly skein of the annulus**, a homomorphism of rings -/
def bcA : Annulus hδ →+* Annulus (map_rel ψ hδ) :=
  letI := Letters.braided (good hδ); letI := Letters.braided (good (map_rel ψ hδ))
  { toFun := fun x => CategoryTheory.End.of (bcS ψ (𝟙_ _) (𝟙_ _) x.asHom)
    map_one' := CategoryTheory.End.ext (bcS_id ψ)
    map_mul' := fun x y => CategoryTheory.End.ext (bcS_comp ψ y.asHom x.asHom)
    map_zero' := CategoryTheory.End.ext (map_zero _)
    map_add' := fun x y => CategoryTheory.End.ext (map_add _ x.asHom y.asHom) }

theorem bcA_smul (c : P) (x : Annulus hδ) : bcA ψ hδ (c • x) = ψ c • bcA ψ hδ x :=
  CategoryTheory.End.ext (map_smulₛₗ (bcS ψ (𝟙_ _) (𝟙_ _)) c x.asHom)

/-- a semilinear map out of the skein factors through the change of rings -/
theorem bcA_descend {M : Type*} [AddCommGroup M] [Module R M] (l : Annulus hδ →+ M)
    (hl : ∀ (c : P) x, l (c • x) = ψ c • l x) :
    ∃ L : Annulus (map_rel ψ hδ) →ₗ[R] M, ∀ x, L (bcA ψ hδ x) = l x := by
  letI := Letters.braided (good hδ); letI := Letters.braided (good (map_rel ψ hδ))
  let l₀ : HTr.Skein P (𝟙_ (OSCat (s : P) ((s⁻¹ : Pˣ) : P) ((v⁻¹ : Pˣ) : P) δ))
      (𝟙_ (OSCat (s : P) ((s⁻¹ : Pˣ) : P) ((v⁻¹ : Pˣ) : P) δ)) →+ M :=
    { toFun := fun x => l (CategoryTheory.End.of x)
      map_zero' := map_zero l
      map_add' := fun x y => map_add l (CategoryTheory.End.of x : Annulus hδ) (CategoryTheory.End.of y : Annulus hδ) }
  have h₀ : ∀ (c : P) x, l₀ (c • x) = ψ c • l₀ x := fun c x => hl c (CategoryTheory.End.of x)
  exact ⟨(facS (ψ := ψ) l₀ h₀).comp (CategoryTheory.End.linearEquiv (R := R)).toLinearMap,
    fun x => facS_bcS (ψ := ψ) l₀ h₀ x.asHom⟩

variable {H : ∀ n, Hecke P (s : P) ((s⁻¹ : Pˣ) : P) n} (hH : RowIdempotents P (s : P) ((s⁻¹ : Pˣ) : P) s.mul_inv H)
  {H' : ∀ n, Hecke R (mapU ψ s : R) (((mapU ψ s)⁻¹ : Rˣ) : R) n}
  (hH' : RowIdempotents R (mapU ψ s : R) (((mapU ψ s)⁻¹ : Rˣ) : R) (mapU ψ s).mul_inv H')
  (hc : ∀ n, IsUnit (cc (((mapU ψ s)⁻¹ : Rˣ) : R) (n + 1)))

theorem map_ext0 {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) {f : ℕ → A} {g : ℕ → B} (h : ∀ n, φ (f n) = g n)
    (n : ℤ) : φ (ext0 f n) = ext0 g n := by
  unfold ext0; split_ifs
  · exact h _
  · exact map_zero φ

include hH hH' hc

theorem bcA_h (n : ℤ) : bcA ψ hδ (h hδ H n) = h (map_rel ψ hδ) H' n := by
  unfold h hZ
  exact map_ext0 (bcA ψ hδ) (fun n => CategoryTheory.End.ext (bcS_hh_E ψ (good hδ) hH hH' hc n)) n

theorem bcA_h' (n : ℤ) : bcA ψ hδ (h' hδ H n) = h' (map_rel ψ hδ) H' n := by
  unfold h' hZ
  exact map_ext0 (bcA ψ hδ) (fun n => CategoryTheory.End.ext (bcS_hh_F ψ (good hδ) hH hH' hc n)) n

/-- **The change of rings maps `Q_{λ,μ}` to `Q_{λ,μ}`.** -/
theorem bcA_Q (lam mu : YoungDiagram) : bcA ψ hδ (Q hδ H lam mu) = Q (map_rel ψ hδ) H' lam mu := by
  letI := Letters.braided (good hδ); letI := Letters.braided (good (map_rel ψ hδ))
  refine (map_D (bcA ψ hδ) _).trans (D_congr fun j _ => funext fun i => ?_)
  simp only [entry]
  split_ifs
  · exact bcA_h' ψ hδ hH hH' hc _
  · exact bcA_h ψ hδ hH hH' hc _

/-- a basis stays linearly independent after a change of rings -/
theorem Q_independent_map (b : Module.Basis (YoungDiagram × YoungDiagram) P (Annulus hδ))
    (hb : ∀ q, b q = Q hδ H q.1 q.2) :
    LinearIndependent R fun q : YoungDiagram × YoungDiagram => Q (map_rel ψ hδ) H' q.1 q.2 := by
  obtain ⟨l, hl, hlb⟩ : ∃ l : Annulus hδ →+ ((YoungDiagram × YoungDiagram) →₀ R),
      (∀ (c : P) x, l (c • x) = ψ c • l x) ∧ ∀ q, l (b q) = Finsupp.single q 1 := by
    refine ⟨(Finsupp.mapRange.addMonoidHom (ψ : P →+ R)).comp (b.repr : Annulus hδ →+ _), fun c x => ?_,
      fun q => ?_⟩
    · ext i
      simp
    · ext i
      change ψ (b.repr (b q) i) = _
      rw [b.repr_self, Finsupp.single_apply, Finsupp.single_apply, apply_ite ψ, map_one, map_zero]
  obtain ⟨L, hL⟩ := bcA_descend ψ hδ l hl
  have h1 : ∀ q : YoungDiagram × YoungDiagram, L (Q (map_rel ψ hδ) H' q.1 q.2) = Finsupp.single q 1 := fun q => by
    rw [← bcA_Q ψ hδ hH hH' hc, hL, ← hb, hlb]
  refine LinearIndependent.of_comp L ?_
  have : (L ∘ fun q : YoungDiagram × YoungDiagram => Q (map_rel ψ hδ) H' q.1 q.2) = fun q => Finsupp.single q 1 := funext h1
  rw [this]
  exact Finsupp.linearIndependent_single_one R _

end Change

/-! ### Every commutative ring -/

/-- `s` and the quantum integers -/
def ccD : Submonoid ℤ[X] := Submonoid.closure ({X} ∪ Set.range fun n : ℕ => cc (X : ℤ[X]) (n + 1))

theorem cc_X (n : ℕ) : cc (X : ℤ[X]) n * (X ^ 2 - 1) = X ^ (2 * n) - 1 := by
  induction n with
  | zero => simp [cc]
  | succ n ih => rw [cc, mul_add 2, pow_add]; linear_combination X ^ 2 * ih

theorem ccD_dens : Dens ccD where
  X_mem := Submonoid.subset_closure (.inl rfl)
  dvd d hd := by
    induction hd using Submonoid.closure_induction with
    | mem d hd =>
      rcases hd with rfl | ⟨n, rfl⟩
      · exact ⟨1, by rw [mul_one]; exact Submonoid.subset_closure (.inl (.inl rfl))⟩
      · exact ⟨X ^ 2 - 1, by beta_reduce; rw [cc_X]; exact Submonoid.subset_closure (.inr ⟨n, rfl⟩)⟩
    | one => exact ⟨1, by rw [mul_one, C_1]; exact one_mem _⟩
    | mul a b _ _ ha hb =>
      obtain ⟨e, he⟩ := ha
      obtain ⟨e', he'⟩ := hb
      exact ⟨e * e', by rw [mul_mul_mul_comm, C_mul]; exact mul_mem he he'⟩

/-- the quantum integers in the universal ring -/
theorem cc_unit_UR (n : ℕ) : IsUnit (cc (((UR.s ccD_dens)⁻¹ : (UR ccD_dens)ˣ) : UR ccD_dens) (n + 1)) := by
  refine unit_flip (UR.s ccD_dens).inv_mul ?_
  have h4 := UB.unit_of_mem (D := ccD) (d := cc X (n + 1)) (Submonoid.subset_closure (.inr ⟨n, rfl⟩))
  have h5 := h4.map (AdjoinRoot.of (vpoly ccD_dens))
  have h6 := map_cc ((AdjoinRoot.of (vpoly ccD_dens)).comp ((algebraMap ℤ[X][X] (UB ccD)).comp C)) X (n + 1)
  exact (congrArg IsUnit h6).mp h5

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)
  {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H)

include hH in
/-- **Hadji–Morton, Theorem 3.4, independence, over every commutative ring** in which the quantum integers are
invertible. -/
theorem Q_independent (hc : ∀ n, IsUnit (cc ((s⁻¹ : Rˣ) : R) (n + 1))) :
    LinearIndependent R fun q : YoungDiagram × YoungDiagram => Q hδ H q.1 q.2 := by
  have hD := ccD_dens
  obtain ⟨ψ, h1, h2, h3⟩ := UR.lift hD hδ (fun d hd => by
    induction hd using Submonoid.closure_induction with
    | mem d hd =>
      rcases hd with rfl | ⟨n, rfl⟩
      · rw [eval₂_X]; exact s.isUnit
      · have := map_cc (eval₂RingHom (Int.castRingHom R) (s : R)) X (n + 1)
        rw [coe_eval₂RingHom, eval₂_X] at this
        exact (congrArg IsUnit this).mpr (unit_flip s.mul_inv (hc n))
    | one => rw [eval₂_one]; exact isUnit_one
    | mul a b _ _ ha hb => rw [eval₂_mul]; exact ha.mul hb)
  have hs : mapU ψ (UR.s hD) = s := Units.ext h1
  have hv : mapU ψ (UR.v hD) = v := Units.ext h2
  subst hs hv h3
  obtain ⟨K, hK⟩ := RowIdempotents.exists (UR.s hD).mul_inv cc_unit_UR
  let b := Module.Basis.mk (Q_linearIndependent (UR.rel hD) ℤ hK (UR.separate hD)) (span_Q (UR.rel hD) hK).ge
  exact Q_independent_map ψ (UR.rel hD) hK hH hc b (fun q => Module.Basis.mk_apply _ _ q)

/-- **Hadji–Morton, Theorem 3.4, over every commutative ring** in which the quantum integers are invertible: the
elements `Q_{λ,μ}` are a basis of the Homfly skein of the annulus, and they are eigenvectors of both meridian maps.

Cited result: arxiv-math-0408078v2#theorem:3.4 -/
theorem hadji_morton_basis_every_ring (hc : ∀ n, IsUnit (cc ((s⁻¹ : Rˣ) : R) (n + 1))) :
    ∃ H, RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H ∧
      ∃ b : Module.Basis (YoungDiagram × YoungDiagram) R (Annulus hδ), ∀ lam mu, b (lam, mu) = Q hδ H lam mu ∧
        merF hδ (b (lam, mu)) = contentValue s v δ lam mu • b (lam, mu) ∧
        merE hδ (b (lam, mu)) = contentValue s v δ mu lam • b (lam, mu) := by
  obtain ⟨H, hH⟩ := RowIdempotents.exists s.mul_inv hc
  refine ⟨H, hH, Module.Basis.mk (Q_independent hδ hH hc) (span_Q hδ hH).ge, fun lam mu => ?_⟩
  rw [Module.Basis.mk_apply]
  exact ⟨rfl, merF_Q hδ hH lam mu, merE_Q hδ hH lam mu⟩

end

end QOU.OrientedSkein.OS
