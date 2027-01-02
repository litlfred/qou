import QOU.Nuclear.AtomWordAdditiveReadout

/-!
# Additive readouts of the atom word: every item in one theorem

`atom_word_readout_every_item` states together the six items of the page: the value of an additive
readout on the atom trace, by single bonds and by kinds of bonds; the integer quadratic for
symmetric bond data; that a surface, a Coulomb or a shell term is not a difference of integer
quadratics; and the number of bonds of the cube.
-/

namespace QOU.Nuclear.AtomWordAdditiveReadout

open Finset

/-- **Additive readouts of the atom word.** -/
theorem atom_word_readout_every_item :
    (∀ {R M : Type*} [CommSemiring R] [AddCommMonoid M] (f : R → M), f 1 = 0 →
      (∀ a b, f (a * b) = f a + f b) → ∀ {ι : Type*} [DecidableEq ι] (K : Finset ι)
      (z Pp Pn : R) (Z N : ℕ),
      (∀ d : ι → R, f ((∏ k ∈ K, (z + d k)) * Pp ^ Z * Pn ^ N) =
        ∑ k ∈ K, f (z + d k) + Z • f Pp + N • f Pn) ∧
      ∀ (κ : ι → Kind) (D : Kind → R), f ((∏ k ∈ K, (z + D (κ k))) * Pp ^ Z * Pn ^ N) =
        #{k ∈ K | κ k = Kind.pp} • f (z + D Kind.pp) +
          #{k ∈ K | κ k = Kind.nn} • f (z + D Kind.nn) +
          #{k ∈ K | κ k = Kind.pn} • f (z + D Kind.pn) + Z • f Pp + N • f Pn) ∧
    (∀ {E : Type*} [CommRing E] (ℓp ℓn ℓpp ℓnn ℓpn : E) (npp nnn npn : ℕ → ℕ → ℕ),
      ((∀ Z N, npp Z N = 0) ∨ ∀ Z N, npp Z N = Z.choose 2) →
      ((∀ Z N, nnn Z N = 0) ∨ ∀ Z N, nnn Z N = N.choose 2) →
      ((∀ Z N, npn Z N = 0) ∨ ∀ Z N, npn Z N = Z * N) →
      IntQuadratic fun Z N => npp Z N • ℓpp + nnn Z N • ℓnn + npn Z N • ℓpn + Z • ℓp + N • ℓn) ∧
    (∀ {E : Type*} [CommRing E] {F G : ℕ → ℕ → E}, IntQuadratic F → IntQuadratic G →
      (∀ s : E, (∀ m : ℕ, F (4 * m ^ 3) (4 * m ^ 3) =
          G (4 * m ^ 3) (4 * m ^ 3) + s * (4 * (m : E) ^ 2)) →
        20640 * s = 0 ∧ (IsDomain E → CharZero E → s = 0)) ∧
      (∀ κ : E, (∀ m : ℕ, F (4 * m ^ 3) (4 * m ^ 3) = G (4 * m ^ 3) (4 * m ^ 3) +
          κ * (2 * (m : E) ^ 2 * (4 * (m : E) ^ 3 - 1))) → 650448 * κ = 0) ∧
      (∃ g : E, ∀ Z N : ℕ, F Z (N + 2) - 2 * F Z (N + 1) + F Z N = g) ∧
      ∀ (ω : E) (e : ℕ → E),
        (∀ N, ∑ i ∈ range (N + 2), ω * e i - 2 * ∑ i ∈ range (N + 1), ω * e i +
          ∑ i ∈ range N, ω * e i = ω * (e (N + 1) - e N)) ∧
        ((∀ Z N : ℕ, F Z N = G Z N + ∑ i ∈ range N, ω * e i) →
          ∀ N N' : ℕ, ω * (e (N + 1) - e N) = ω * (e (N' + 1) - e N'))) ∧
    (∀ n : ℕ, ((cubeBonds n).1.card + (cubeBonds n).2.1.card + (cubeBonds n).2.2.card : ℤ) =
      3 * (n : ℤ) ^ 3 - 3 * (n : ℤ) ^ 2) := by
  refine ⟨fun {R M} _ _ f h1 hm {ι} _ K z Pp Pn Z N => ⟨fun d => AdditiveReadout.atom ⟨h1, hm⟩ K z d Pp Pn Z N,
      fun κ D => AdditiveReadout.atom_of_kinds ⟨h1, hm⟩ K κ D z Pp Pn Z N⟩,
    fun ℓp ℓn ℓpp ℓnn ℓpn npp nnn npn h1 h2 h3 => ?_,
    fun {E} _ {F G} hF hG => ⟨fun s h => ⟨?_, fun _ _ => no_surface_eq_zero hF hG s h⟩, fun κ h => ?_,
      hF.second_difference, fun ω e => ⟨filled_second_difference ω e, no_shell hF hG ω e⟩⟩,
    fun n => ?_⟩
  · have key : ∃ a b c : ℕ, (∀ Z N, npp Z N = a * Z.choose 2) ∧ (∀ Z N, nnn Z N = b * N.choose 2) ∧
        ∀ Z N, npn Z N = c * (Z * N) := by
      obtain ⟨a, ha⟩ : ∃ a : ℕ, ∀ Z N, npp Z N = a * Z.choose 2 :=
        h1.elim (fun h => ⟨0, by simpa using h⟩) fun h => ⟨1, by simpa using h⟩
      obtain ⟨b, hb⟩ : ∃ a : ℕ, ∀ Z N, nnn Z N = a * N.choose 2 :=
        h2.elim (fun h => ⟨0, by simpa using h⟩) fun h => ⟨1, by simpa using h⟩
      obtain ⟨c, hc⟩ : ∃ a : ℕ, ∀ Z N, npn Z N = a * (Z * N) :=
        h3.elim (fun h => ⟨0, by simpa using h⟩) fun h => ⟨1, by simpa using h⟩
      exact ⟨a, b, c, ha, hb, hc⟩
    obtain ⟨a, b, c, ha, hb, hc⟩ := key
    simpa only [ha, hb, hc] using symmetric_atom_quadratic ℓp ℓn ℓpp ℓnn ℓpn a b c
  · linear_combination no_surface hF hG s h
  · linear_combination no_coulomb hF hG κ h
  · have := cube_bonds n
    zify at this
    linear_combination this

end QOU.Nuclear.AtomWordAdditiveReadout
