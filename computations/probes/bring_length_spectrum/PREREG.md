# Preregistration: Bring's length spectrum from the quaternion order (exact)

Written 2026-12-07, before any enumeration was run. Beans `qou-u81q` (Maass
spectrum by S5 type), `qou-sscx`; owner questions 2026-12-07 07:35–07:37Z
("closed forms of Bring's spectrum with QOU machinery, at least formally";
"can we use spectral duality to say something?").

## Literature first

- Takeuchi, *Commensurability classes of arithmetic triangle groups*,
  J. Fac. Sci. Univ. Tokyo 24 (1977): Δ(2,4,5) is arithmetic.
- Clark–Voight, *Algebraic curves uniformized by congruence subgroups of
  triangle groups*, Trans. AMS 371 (2019), arXiv:1506.01371.
- Bring's curve as the congruence curve: arXiv:2503.23780 §3, citing
  Clark–Voight: Δ(2,4,5)/{±1} is the norm-one group of a maximal order in
  A = (−1, φ / ℚ(√5)) (φ = (1+√5)/2), and Bring's group is the kernel of
  reduction modulo (√5), with quotient S5.
- Wikipedia "Bring's curve" (citing Weber 2005, Riera–Rodríguez 1992): the
  systole has multiplicity 20 and is a loop of twelve altitudes of the
  (2,4,5) triangles; its numerical value is not stated there.
- Cook, arXiv:2108.11825: numerical Laplace eigenvalues. Guide only; never
  in a proof or in a prediction below.

Reading the literature against itself: the norm-one group O¹ has traces in
ℚ(√5), while the order-4 rotation of Δ(2,4,5) has trace ±√2. So O¹/{±1} is
the index-2 subgroup Δ⁽²⁾, the full Δ(2,4,5) sits in the normaliser
(an element of reduced norm 2 − φ... up to scalars), and Γ_Bring = O¹(√5) =
{γ ∈ O¹ : γ ≡ ±1 mod √5·O}. Check: [Δ⁽²⁾ : Γ] = |PSL₂(𝔽₅)| = 60, so
[Δ : Γ] = 120 and the area is 120 · π/10 = 12π, genus 4.

## Predictions (each exact; derived on paper before the run)

P1 (Takeuchi's criterion). λ = cos²(π/2)+cos²(π/4)+cos²(π/5)
+ 2cos(π/2)cos(π/4)cos(π/5) − 1 = (√5 − 1)/8 > 0, and its Galois conjugate
(−√5 − 1)/8 < 0. So Δ(2,4,5) is arithmetic with invariant trace field ℚ(√5).

P2 (traces). Every hyperbolic γ ∈ Γ_Bring has trace t with
  (a) t ∈ ℤ[φ];
  (b) |σ(t)| < 2 for the nontrivial embedding σ (A is definite there);
  (c) t ≡ ±2 (mod 5) — not only mod √5: from γ = ±1 + √5μ and nrd γ = 1,
      trd μ = ∓√5·nrd μ, so t = ±2 ∓ 5·nrd μ.
So every closed geodesic on Bring has length ℓ = 2 arccosh(|t|/2) with t in
the explicit set T = {t ∈ ℤ[φ] : t ≡ ±2 mod 5, |σ t| < 2, |t| > 2}.

P3 (systole bound and value). The least |t| in T is 2 + 5φ = (9 + 5√5)/2
(≈ 10.09), so sys(Bring) ≥ 2 arccosh((9 + 5√5)/4) (≈ 4.60). Prediction: this
is attained, i.e. sys(Bring) = 2 arccosh((9+5√5)/4) = 4 arccosh(?) with the
half-trace in closed form, and the number of primitive closed geodesics of
that length (unoriented) is 20 (Wikipedia's multiplicity).

P4 (which of T occur). Not predicted: the run reports which elements of T up
to |t| ≤ 60 occur as traces of Γ_Bring and which do not. A gap would be a
further congruence (e.g. at 𝔭₂, where A ramifies).

## Method

Exact arithmetic in ℚ(√5) (pairs of `Fraction`s). Build a maximal order O
of A containing ℤ[φ]⟨i, j⟩, check its reduced discriminant is (2). Enumerate
O¹ elements of bounded height in both real embeddings, keep those ≡ ±1 mod
√5·O, record traces. Conjugacy classes and multiplicities by the action on
the upper half-plane (numeric, 50 digits) only after the exact trace is
fixed. Kill criteria: if P2(c) fails for any element found, the identification
Γ_Bring = O¹(√5) is wrong as stated and the write-up says so.

## What this does not give

No eigenvalue in closed form. Spectral duality (Selberg trace formula;
Huber: the length spectrum with multiplicities determines the Laplace
spectrum and conversely) turns P2–P4 into exact statements about the
spectrum, not into numbers.
