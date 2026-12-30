import MathlibContrib.Algebra.Information.BoundaryPairing

/-!
# `QOU.Information.BoundaryPairing` (import shim)

This module moved to `MathlibContrib.Algebra.Information.BoundaryPairing` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.Information.BoundaryPairing` lines keep working.
-/

namespace QOU.Information.BoundaryPairing
open Finset
namespace Pairing
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (β : Pairing R A)
end Pairing
variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {V : Type*} [Fintype V] [DecidableEq V]
section Response
variable {E : Type*} [Ring E]
end Response
section NonAbelian
variable {B : Type*} [Ring B]
end NonAbelian
section Order
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {A : Type*} [Ring A] [Algebra R A]
variable {V : Type*} [Fintype V] [DecidableEq V]
end Order
section Square
variable {E : Type*} [Ring E] [StarRing E]
end Square
/-! ### The Dirichlet-to-Neumann map of the network itself -/

section Network

theorem smul_sum {ι : Type*} (r : R) (s : Finset ι) (f : ι → A) :
    r • ∑ i ∈ s, f i = ∑ i ∈ s, r • f i := by
  simp only [Algebra.smul_def, mul_sum]

theorem sum_smul {ι : Type*} (s : Finset ι) (f : ι → R) (a : A) :
    (∑ i ∈ s, f i) • a = ∑ i ∈ s, f i • a := by
  simp only [Algebra.smul_def, map_sum, sum_mul]

/-- The entries of `L = −Δ + m²`. -/
def entry (κ : V → V → R) (m2 : R) (x y : V) : R :=
  (if x = y then m2 + ∑ z, κ x z else 0) - κ x y

theorem screenedOp_eq_entry (κ : V → V → R) (m2 : R) (K : V → A) (x : V) :
    screenedOp κ m2 K x = ∑ y, entry κ m2 x y • K y := by
  simp only [entry, sub_smul, ite_smul, zero_smul, sum_sub_distrib, screenedOp, smul_sub]
  rw [sum_ite_eq]
  simp only [mem_univ, if_true, add_smul, sum_smul]
  abel

/-- The Kron reduction of `L` onto `S`, with `M` in the place of the inverse of the interior
block. -/
def kron (κ : V → V → R) (m2 : R) (S : Finset V) (M : V → V → R) (s t : V) : R :=
  entry κ m2 s t - ∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, entry κ m2 s i * M i j * entry κ m2 j t

/-- **Terminal response of a network**: `(L K)_S = Λ K_S + L_SI M (L K)_I`, for every `K`, when `M`
is a left inverse of the interior block. -/
theorem network_response (κ : V → V → R) (m2 : R) (S : Finset V) (M : V → V → R)
    (hM : ∀ i ∈ Sᶜ, ∀ k ∈ Sᶜ, ∑ j ∈ Sᶜ, M i j * entry κ m2 j k = if i = k then 1 else 0)
    (K : V → A) (s : V) :
    screenedOp κ m2 K s = ∑ t ∈ S, kron κ m2 S M s t • K t +
      ∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, (entry κ m2 s i * M i j) • screenedOp κ m2 K j := by
  have hI : ∀ i ∈ Sᶜ, ∑ j ∈ Sᶜ, M i j • screenedOp κ m2 K j =
      ∑ t ∈ S, (∑ j ∈ Sᶜ, M i j * entry κ m2 j t) • K t + K i := by
    intro i hi
    simp only [screenedOp_eq_entry, smul_sum, smul_smul]
    rw [sum_comm, ← sum_add_sum_compl S]
    simp only [← sum_smul]
    congr 1
    rw [sum_congr rfl fun k hk => by rw [hM i hi k hk]]
    simp only [ite_smul, one_smul, zero_smul]
    rw [sum_ite_eq, if_pos hi]
  have h2 : ∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, (entry κ m2 s i * M i j) • screenedOp κ m2 K j =
      ∑ i ∈ Sᶜ, entry κ m2 s i • (∑ t ∈ S, (∑ j ∈ Sᶜ, M i j * entry κ m2 j t) • K t + K i) :=
    sum_congr rfl fun i hi => by rw [← hI i hi, smul_sum]; simp only [smul_smul]
  have h3 : ∑ i ∈ Sᶜ, entry κ m2 s i • ∑ t ∈ S, (∑ j ∈ Sᶜ, M i j * entry κ m2 j t) • K t =
      ∑ t ∈ S, (∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, entry κ m2 s i * M i j * entry κ m2 j t) • K t := by
    simp only [smul_sum, smul_smul, sum_smul]
    rw [sum_comm]
    exact sum_congr rfl fun t _ => sum_congr rfl fun i _ => by
      simp only [mul_assoc]
  rw [h2]
  simp only [smul_add, sum_add_distrib, h3, kron, sub_smul, sum_sub_distrib]
  rw [screenedOp_eq_entry, ← sum_add_sum_compl S]
  abel

/-- **The doubled energy of a harmonic extension** is twice the Dirichlet-to-Neumann form. -/
theorem energy_eq_dtn (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x) (β : Pairing R A) (m2 : R)
    (S : Finset V) (M : V → V → R)
    (hM : ∀ i ∈ Sᶜ, ∀ k ∈ Sᶜ, ∑ j ∈ Sᶜ, M i j * entry κ m2 j k = if i = k then 1 else 0)
    (K : V → A) (hharm : ∀ x ∉ S, screenedOp κ m2 K x = 0) :
    2 * m2 * ∑ x, β (K x) (K x) + interiorEnergy κ β univ K =
      2 * ∑ s ∈ S, β (K s) (∑ t ∈ S, kron κ m2 S M s t • K t) := by
  rw [energy_eq_terminal_flux κ hκ β m2 S K hharm]
  congr 1
  refine sum_congr rfl fun s _ => ?_
  rw [network_response κ m2 S M hM K s, sum_eq_zero (s := Sᶜ), add_zero]
  exact fun i _ => sum_eq_zero fun j hj => by rw [hharm j (mem_compl.mp hj), smul_zero]

omit [Fintype V] [DecidableEq V] in
/-- The reweighted conductances are symmetric when the vertical edges are. -/
theorem κq_symm (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x) (qinv : R)
    (vert : V → V → Prop) [DecidableRel vert] (hv : ∀ x y, vert x y ↔ vert y x) (x y : V) :
    κq κ qinv vert x y = κq κ qinv vert y x := by
  simp only [κq, wq, hv x y, hκ x y]

end Network

/-- **Items (a) to (h) of the page.** -/
theorem boundary_pairing_every_item {V : Type*} [Fintype V] [DecidableEq V] :
    -- (a), and the symmetry that lets (b)-(e) be read for `κ^q`
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (κ : V → V → R) (β : Pairing R A)
      (qinv : R) (vert : V → V → Prop) [DecidableRel vert],
      (∀ (K : V → A) x y, dq qinv vert K x y = (if vert x y then 1 else qinv) • (K y - K x)) ∧
      (∀ (U : Finset V) (K K' : V → A), boundaryPairing κ β qinv vert U K K' =
        ∑ x ∈ U, ∑ y ∈ Uᶜ, κq κ qinv vert x y * β (K y - K x) (K' y - K' x)) ∧
      (∀ (U : Finset V) (K K' : V → A), boundaryPairing κ β 1 vert U K K' =
        ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (K y - K x) (K' y - K' x)) ∧
      ((∀ x y, κ x y = κ y x) → (∀ x y, vert x y ↔ vert y x) →
        ∀ x y, κq κ qinv vert x y = κq κ qinv vert y x)) ∧
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (κ : V → V → R) (β : Pairing R A),
      (∀ x y, κ x y = κ y x) → ∀ K : V → A,
      -- (b)
      (∀ U : Finset V, ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (K y - K x) (K y - K x) =
        flux κ β U K + flux κ β Uᶜ K) ∧
      -- (c)
      (∀ (m2 : R) (U : Finset V), 2 * ∑ x ∈ U, β (K x) (screenedOp κ m2 K x) =
        2 * m2 * ∑ x ∈ U, β (K x) (K x) + interiorEnergy κ β U K + 2 * flux κ β U K) ∧
      -- (d) for the network
      ∀ (m2 : R) (S : Finset V) (M : V → V → R),
        (∀ i ∈ Sᶜ, ∀ k ∈ Sᶜ, ∑ j ∈ Sᶜ, M i j * entry κ m2 j k = if i = k then 1 else 0) →
        (∀ (J : V → A), (∀ x ∉ S, screenedOp κ m2 K x = J x) → ∀ s, screenedOp κ m2 K s =
          ∑ t ∈ S, kron κ m2 S M s t • K t +
            ∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, (entry κ m2 s i * M i j) • J j) ∧
        ((∀ x ∉ S, screenedOp κ m2 K x = 0) →
          2 * m2 * ∑ x, β (K x) (K x) + interiorEnergy κ β univ K =
            2 * ∑ s ∈ S, β (K s) (∑ t ∈ S, kron κ m2 S M s t • K t))) ∧
    -- (d) in any ring
    (∀ {E : Type*} [Ring E] (L_SS L_SI L_IS L_II M K_S K_I J_I : E), M * L_II = 1 →
      L_II * K_I + L_IS * K_S = J_I →
        L_SS * K_S + L_SI * K_I = (L_SS - L_SI * M * L_IS) * K_S + L_SI * M * J_I) ∧
    -- (e)
    (∀ {R : Type*} [CommRing R] (κ : V → V → R), (∀ x y, κ x y = κ y x) →
      ∀ (S : Finset V) (K Q : V → R), (∀ x ∉ S, screenedOp κ 0 K x = 0) →
        (∀ s ∈ S, K s * Q s = screenedOp κ 0 K s) →
        interiorEnergy κ (Pairing.mul R) univ K = 2 * ∑ s ∈ S, K s ^ 2 * Q s) ∧
    -- (f)
    (∀ {A : Type*} [Ring A], (∀ (K : V → A) (x y : V),
        covCobound (fun _ _ => (1 : A)) K x y = K y - K x) ∧
      ∀ h h' : A, h * h' = 1 → 2 - h - h' = (h - 1) * (h' - 1) ∧
        ∀ {R : Type*} [CommRing R] (τ : A →+ R), τ (2 - h - h') = τ ((h - 1) * (h' - 1))) ∧
    -- (g)
    (∀ {E : Type*} [Ring E] [StarRing E] (L_SS L_IS L_II M f φ : E), star L_II = L_II →
      L_II * M = 1 →
      star f * L_SS * f + star f * star L_IS * φ + star φ * L_IS * f + star φ * L_II * φ =
        star (φ - -(M * L_IS * f)) * L_II * (φ - -(M * L_IS * f)) +
          star f * (L_SS - star L_IS * M * L_IS) * f) ∧
    -- (h)
    ∀ {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] [Algebra R A]
      (κ : V → V → R) (β : Pairing R A), (∀ x y, 0 ≤ κ x y) → (∀ v, 0 ≤ β v v) →
      ∀ (qinv : R) (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K : V → A),
        0 ≤ boundaryPairing κ β qinv vert U K K ∧
        (qinv ^ 2 ≤ 1 →
          boundaryPairing κ β qinv vert U K K ≤ boundaryPairing κ β 1 vert U K K) :=
  ⟨fun κ β qinv vert _ => ⟨dq_eq_smul qinv vert, boundaryPairing_eq_reweighted κ β qinv vert,
      boundaryPairing_classical κ β vert, fun hκ hv => κq_symm κ hκ qinv vert hv⟩,
    fun κ β hκ K => ⟨fun U => crossing_eq_flux_add_flux κ hκ β U K,
      fun m2 U => green_doubled κ hκ β m2 U K, fun m2 S M hM => ⟨fun J hJ s => by
        rw [network_response κ m2 S M hM K s]
        congr 1
        exact sum_congr rfl fun i _ => sum_congr rfl fun j hj => by rw [hJ j (mem_compl.mp hj)],
        energy_eq_dtn κ hκ β m2 S M hM K⟩⟩,
    fun L_SS L_SI L_IS L_II M K_S K_I J_I hM h =>
      terminal_response L_SS L_SI L_IS L_II M K_S K_I J_I hM h,
    fun κ hκ S K Q h1 h2 => energy_eq_madelung κ hκ S K Q h1 h2,
    ⟨covCobound_one, fun h h' hh => ⟨wilson_eq_curvature_product h h' hh,
      fun τ => trace_wilson τ h h' hh⟩⟩,
    fun L_SS L_IS L_II M f φ hII hM => by
      rw [sub_neg_eq_add, mul_assoc M]
      exact action_eq_interior_add_dtn L_SS L_IS L_II M f φ hII hM,
    fun κ β hκ hβ qinv vert _ U K => ⟨boundaryPairing_nonneg κ hκ β hβ qinv vert U K,
      fun hq => boundaryPairing_le_classical κ hκ β hβ qinv hq vert U K⟩⟩

end QOU.Information.BoundaryPairing

