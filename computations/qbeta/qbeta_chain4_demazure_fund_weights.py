"""qbeta_chain4_demazure_fund_weights — Step 5 of Chain 4.

Probes Demazure character coefficients at fundamental weights ω_i of
sl_n as candidate residue-A prefactors. Distinct invariant family
from f^λ / cocharge / q-dim (probed in Steps 1, 2, 4).

KASHIWARA-CRYSTAL MODEL FOR FUNDAMENTAL WEIGHTS:

For sl_n at fundamental weight ω_j (= e_1+...+e_j of GL_n), the
irrep V(ω_j) = ∧^j ℂ^n has crystal basis indexed by j-element
subsets of {1, ..., n}:

  highest weight subset = {1, 2, ..., j}
  Kashiwara lowering f̃_i: subset S ↦
    (S \\ {i}) ∪ {i+1}  if i ∈ S, i+1 ∉ S
    undefined           otherwise

A Demazure submodule V_w(ω_j) for w ∈ S_n is generated from the
highest weight by repeated f̃_{i_k} applications along any reduced
word w = s_{i_1} ... s_{i_l}. By Demazure's theorem the resulting
submodule depends only on w (not the choice of reduced expression).

Q-SPECIALIZATION:

For a j-subset S = {a_1 < ... < a_j}, the q-monomial is
  x^S = q^{Σ (a_k − 1)}
The Demazure character is then χ_w(ω_j; q) = Σ_{S ∈ DemSub(w)} x^S.

At w = identity: χ = q^{0+1+...+(j-1)} = q^{j(j-1)/2}
At w = w_0 (longest):  χ = e_j(1, q, ..., q^{n-1})
                          = q^{j(j-1)/2} · [n choose j]_q

NEAR-1PCT FILTER: any partial-character q-evaluation matching the
target prefactor A / ℏ_q^15 ≈ 2.072 within 1% at proton anchor
flags for cross-anchor scrutiny (Step 6).

ANTI-PATTERN GUARDS (same as Step 4):
  - TIERED reporting.
  - NO ansatz at MISS or NEAR-FUZZY.
  - Cross-anchor BEFORE structural claim.
  - h_q computed from (q − 1)/q.
"""

from __future__ import annotations

from pathlib import Path

import mpmath as mp

import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from q0_stamp import pin_value_for_anchor  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
set_compute_dps(85)

RESIDUE_A = mp.mpf("1.804e-15")
Q_PROTON_50 = q_at(85)
# q0 comes from the pin table, never a literal. This held
# `1.1099785955541805`, the SUPERSEDED muon value -- it matches
# neither current pin, so nothing could compare it against
# anything. Owner ruling 2026-08-24, bean `qou/ftuv`.
# The NAME says muon, so the muon pin is taken explicitly rather
# than through the manifest, which would hand this stem proton.
Q_MUON_50 = mp.mpf(pin_value_for_anchor("muon"))


def h_q(q: mp.mpf) -> mp.mpf:
    """ℏ_q = (q − 1) / q (per predecessor honest correction)."""
    return (q - 1) / q


def q_integer(n: int, q: mp.mpf) -> mp.mpf:
    """[n]_q = (q^n − q^(−n)) / (q − q^(−1))."""
    if n == 0:
        return mp.mpf(0)
    return (q**n - q**(-n)) / (q - q**(-1))


def q_factorial(n: int, q: mp.mpf) -> mp.mpf:
    out = mp.mpf(1)
    for k in range(1, n + 1):
        out *= q_integer(k, q)
    return out


def q_binomial(n: int, k: int, q: mp.mpf) -> mp.mpf:
    """[n choose k]_q = [n]_q! / ([k]_q! [n−k]_q!)."""
    if k < 0 or k > n:
        return mp.mpf(0)
    return q_factorial(n, q) / (q_factorial(k, q) * q_factorial(n - k, q))


def kashiwara_f_i(S: frozenset, i: int) -> frozenset | None:
    """Apply f̃_i: if i ∈ S, i+1 ∉ S, return (S − {i}) ∪ {i+1}, else None."""
    if i in S and (i + 1) not in S:
        return frozenset((S - {i}) | {i + 1})
    return None


def demazure_subset(n: int, j: int, word: tuple[int, ...]) -> set[frozenset]:
    """Demazure crystal subset of V(ω_j) for sl_n at reduced word.

    Starts at the highest weight subset {1, ..., j} and applies the
    Demazure walk: at each step i in `word`, take the f̃_i-string
    closure of every currently-present subset.
    """
    highest = frozenset(range(1, j + 1))
    out: set[frozenset] = {highest}
    for i in word:
        new_terms: set[frozenset] = set()
        for S in out:
            T: frozenset | None = S
            while T is not None:
                new_terms.add(T)
                T = kashiwara_f_i(T, i)
        out = new_terms
    return out


def subset_q_monomial(S: frozenset, q: mp.mpf) -> mp.mpf:
    """q-monomial x^S = q^{Σ (a − 1) for a in S} (principal specialisation)."""
    exp = sum(a - 1 for a in S)
    return q ** exp


def demazure_char_at_word(
    n: int, j: int, word: tuple[int, ...], q: mp.mpf
) -> mp.mpf:
    """Numerical Demazure character χ_w(ω_j; q) at principal spec."""
    return sum(subset_q_monomial(S, q) for S in demazure_subset(n, j, word))


def gaussian_binomial(n: int, j: int, q: mp.mpf) -> mp.mpf:
    """[n choose j]_q = Π_{i=1..j} (1 − q^{n−i+1}) / (1 − q^i).

    Written as the product formula rather than as a subset sum, so it gives
    an independent route to the w_0 Demazure character — whose crystal is
    the full set of j-subsets. Used by the cross-checks in main().
    """
    num = mp.mpf(1)
    den = mp.mpf(1)
    for i in range(1, j + 1):
        num *= 1 - q ** (n - i + 1)
        den *= 1 - q ** i
    return num / den


def is_reduced(word: tuple[int, ...], n: int) -> bool:
    """A word is reduced iff its length equals the length of the
    resulting permutation in S_n (Bruhat length = #inversions)."""
    perm = list(range(1, n + 1))
    for i in word:
        perm[i - 1], perm[i] = perm[i], perm[i - 1]
    inversions = sum(
        1 for a in range(n) for b in range(a + 1, n) if perm[a] > perm[b]
    )
    return inversions == len(word)


def sample_reduced_words(n: int, max_length: int | None = None
                         ) -> list[tuple[int, ...]]:
    """Enumerate reduced words of S_n by walking permutations.

    For each permutation w ∈ S_n, picks ONE canonical reduced
    expression (lex-min). Sufficient because Demazure characters
    depend only on the permutation (not the choice of reduced word).
    """
    longest = n * (n - 1) // 2
    if max_length is None:
        max_length = longest

    words: list[tuple[int, ...]] = [()]  # identity
    seen_perms: set[tuple[int, ...]] = {tuple(range(1, n + 1))}

    # BFS over permutations by Bruhat length
    frontier = [((), tuple(range(1, n + 1)))]
    while frontier:
        new_frontier = []
        for word, perm in frontier:
            if len(word) >= max_length:
                continue
            for i in range(1, n):
                if perm[i - 1] < perm[i]:  # this s_i extends reduced length
                    new_perm = list(perm)
                    new_perm[i - 1], new_perm[i] = new_perm[i], new_perm[i - 1]
                    new_perm_t = tuple(new_perm)
                    if new_perm_t not in seen_perms:
                        seen_perms.add(new_perm_t)
                        new_word = word + (i,)
                        words.append(new_word)
                        new_frontier.append((new_word, new_perm_t))
        frontier = new_frontier
    return words


def build_candidates(q: mp.mpf) -> dict[str, mp.mpf]:
    """Demazure characters χ_w(ω_j) for w ∈ S_n, j = 1..n−1, n ∈ {3,4,5}.

    Indexed by (n, j, reduced-word-as-tuple). Drops degenerate
    cases (j = 0 or j = n give scalar characters).
    """
    out: dict[str, mp.mpf] = {}
    for n in (3, 4, 5):
        words = sample_reduced_words(n)
        for j in range(1, n):  # ω_j for j = 1, ..., n-1
            for w in words:
                wstr = "·".join(f"s{k}" for k in w) if w else "e"
                name = f"D_{wstr}(ω_{j})_sl{n}"
                out[name] = demazure_char_at_word(n, j, w, q)
    return out


def report_proximity(
    cands: dict[str, mp.mpf], target: mp.mpf
) -> dict[str, dict]:
    """TIERED proximity report (matches Step 4 thresholds + units)."""
    out = {}
    for name, val in cands.items():
        if val == 0:
            out[name] = {
                "value": "0",
                "value_num": mp.mpf(0),
                "ratio": "0",
                "ratio_num": mp.mpf(0),
                "tier": "ZERO",
            }
            continue
        ratio = val / target
        rel_err = abs(ratio - 1)
        if rel_err < mp.mpf("1e-6"):
            tier = "NEAR-1PPM"
        elif rel_err < mp.mpf("1e-3"):
            tier = "NEAR-0.1PCT"
        elif rel_err < mp.mpf("0.01"):
            tier = "NEAR-1PCT"
        elif rel_err < mp.mpf("0.1"):
            tier = "NEAR-FUZZY"
        elif rel_err < mp.mpf("0.5"):
            tier = "NEAR-CLOSE"
        else:
            tier = "MISS"
        out[name] = {
            "value": mp.nstr(val, 6),
            "value_num": val,
            "ratio": mp.nstr(ratio, 6),
            "ratio_num": ratio,
            "tier": tier,
        }
    return out


def witness_safe(r: dict) -> dict:
    """Strip mp.mpf-valued `_num` keys; keep display strings for JSON."""
    return {k: v for k, v in r.items() if not k.endswith("_num")}


def main() -> None:
    import sys

    here = Path(__file__).resolve().parent
    sys.path.insert(0, str(here.parent))
    import _path_bridge as _pb  # noqa: F401

    sys.path.insert(0, str(Path(__file__).resolve().parents[3]
                           / "tools" / "qou-substrate" / "python"))
    from qou_substrate.witness import WitnessBuilder

    print("=" * 78)
    print("Q_β Chain 4 Step 5 — Demazure characters at fundamental weights")
    print("Real D_i wiring via Kashiwara-crystal subset model (sl_3, sl_4, sl_5)")
    print("=" * 78)
    print()

    h_q_val = h_q(Q_PROTON_50)
    prefactor_target = RESIDUE_A / (h_q_val ** 15)
    print(f"ℏ_q (computed) = {mp.nstr(h_q_val, 8)}")
    print(f"Target prefactor: A / ℏ_q^15 = {mp.nstr(prefactor_target, 8)}")
    print()

    cands = build_candidates(Q_PROTON_50)
    print(f"Demazure characters enumerated: {len(cands)} candidates")
    print(f"  sl_3: {len(sample_reduced_words(3))} permutations × 2 weights = "
          f"{2 * len(sample_reduced_words(3))} chars")
    print(f"  sl_4: {len(sample_reduced_words(4))} permutations × 3 weights = "
          f"{3 * len(sample_reduced_words(4))} chars")
    print(f"  sl_5: {len(sample_reduced_words(5))} permutations × 4 weights = "
          f"{4 * len(sample_reduced_words(5))} chars")
    print()
    results = report_proximity(cands, prefactor_target)

    tier_order = {
        "NEAR-1PPM": 0, "NEAR-0.1PCT": 1, "NEAR-1PCT": 2,
        "NEAR-FUZZY": 3, "NEAR-CLOSE": 4, "MISS": 5, "ZERO": 6,
    }
    sorted_items = sorted(
        results.items(),
        key=lambda kv: (
            tier_order.get(kv[1]["tier"], 99),
            abs(kv[1]["ratio_num"] - 1)
            if kv[1]["tier"] != "ZERO"
            else mp.mpf("999"),
        ),
    )

    print(f"Step 5 proximity results ({len(cands)} candidates):")
    print(f"  {'Candidate':40s} {'value':12s} {'ratio':12s} {'tier'}")
    for name, r in sorted_items[:20]:
        print(f"  {name:40s} {r['value']:12s} {r['ratio']:12s} {r['tier']}")
    print()

    best_tier = sorted_items[0][1]["tier"]
    best_name = sorted_items[0][0]
    best_ratio = sorted_items[0][1]["ratio"]

    print(f"BEST: {best_name} → {best_tier} (ratio {best_ratio})")
    print()

    near_matches = [
        (name, r) for name, r in results.items()
        if r["tier"] in (
            "NEAR-1PPM", "NEAR-1PPB-but-not-1ppm", "NEAR-1PCT", "NEAR-FUZZY"
        )
    ]
    if near_matches:
        print(f"NEAR-MATCHES found ({len(near_matches)}):")
        for name, r in near_matches:
            print(f"  {name} → {r['tier']} (ratio {r['ratio']})")
        print()
        print("⚠ Single-anchor result. Cross-anchor REQUIRED before claim.")
    else:
        print("VERDICT: NO Demazure near-matches at fundamental-weight probe.")

    print()
    print("Real D_i wiring: Kashiwara-crystal subset model. Each Demazure")
    print("character χ_w(ω_j; q) computed by f̃_i-string-closure walks from")
    print("the highest-weight subset {1,...,j}, principal-q-spec evaluation.")

    # Secondary cross-anchor target — emitted for Step 6 use
    h_q_muon = h_q(Q_MUON_50)
    prefactor_target_muon = RESIDUE_A / (h_q_muon ** 15)

    # Emit witness
    wb = WitnessBuilder(
        name="qbeta-chain4-demazure-fund-weights",
        engine="mpmath",
        output_dir=here,
    )
    wb.set_description(
        f"Step 5 of Chain 4 — Demazure characters at fundamental weights "
        f"ω_j of sl_n for n ∈ {{3, 4, 5}}, j = 1..n−1. REAL D_i wiring via "
        f"Kashiwara-crystal subset model: starting from the highest-weight "
        f"subset {{1,...,j}}, applies f̃_i-string closure along reduced "
        f"Weyl-group words (one per permutation, since Demazure characters "
        f"depend only on the permutation by Demazure's theorem). Evaluation "
        f"at proton-pinned q_0 via principal q-specialisation. "
        f"{len(cands)} candidates total. "
        f"Best: {best_name} → {best_tier} (ratio {best_ratio}). "
        f"Anti-pattern guards respected: TIERED; cross-anchor in witness; "
        f"NO ansatz."
    )
    # The source string names two cross-checks, and `computed=True,
    # expected=True` ran neither — so the assertion said "real D_i wiring"
    # of any run at all, including one where kashiwara_f_i had been stubbed
    # back out and every candidate in the scan was wrong. Both endpoints are
    # cheap to actually evaluate, so evaluate them (bean qou-26f2):
    #   identity word:  χ_e(ω_j; q)    = q^{j(j-1)/2}
    #   longest word:   χ_{w_0}(ω_j;q) = q^{j(j-1)/2} · [n choose j]_q
    # The second is checked against the Gaussian-binomial product formula,
    # not against another subset sum, so it exercises the crystal walk
    # rather than restating it. 1e-40 is a relative floor at 50 dps; the
    # observed residuals are ~1e-71.
    demazure_endpoint_pairs = 0
    identity_word_ok = 0
    longest_word_ok = 0
    for n_sl in (3, 4, 5):
        w0 = max(sample_reduced_words(n_sl), key=len)
        for j in range(1, n_sl):
            demazure_endpoint_pairs += 1
            q_pow = Q_PROTON_50 ** (j * (j - 1) // 2)
            chi_e = demazure_char_at_word(n_sl, j, (), Q_PROTON_50)
            chi_w0 = demazure_char_at_word(n_sl, j, w0, Q_PROTON_50)
            want_w0 = q_pow * gaussian_binomial(n_sl, j, Q_PROTON_50)
            identity_word_ok += int(
                abs(chi_e / q_pow - 1) < mp.mpf("1e-40"))
            longest_word_ok += int(
                abs(chi_w0 / want_w0 - 1) < mp.mpf("1e-40"))
    wb.add_assertion(
        name="demazure_identity_word_gives_q_pow_j_choose_2",
        computed=identity_word_ok,
        expected=demazure_endpoint_pairs,
        tolerance=0,
        source=(
            "Demazure subsets computed via Kashiwara f̃_i action on j-subsets, "
            "replacing the q-binomial stub. Identity word at ω_j must give "
            "q^{j(j-1)/2}; checked for every (n, j) with n ∈ {3,4,5}."
        ),
    )
    wb.add_assertion(
        name="demazure_longest_word_gives_e_j_gaussian_binomial",
        computed=longest_word_ok,
        expected=demazure_endpoint_pairs,
        tolerance=0,
        source=(
            "Longest word w_0 at ω_j must give e_j(1,q,...,q^{n-1}) = "
            "q^{j(j-1)/2}·[n choose j]_q, compared against the Gaussian-"
            "binomial product formula rather than a second subset sum; "
            "checked for every (n, j) with n ∈ {3,4,5}."
        ),
    )
    wb.add_data("residue_target_A", str(RESIDUE_A))
    wb.add_data("prefactor_target_proton", str(prefactor_target))
    wb.add_data("prefactor_target_muon", str(prefactor_target_muon))
    wb.add_data("h_q_substrate_proton", str(h_q_val))
    wb.add_data("h_q_substrate_muon", str(h_q_muon))
    wb.add_data("q_proton", str(Q_PROTON_50))
    wb.add_data("q_muon", str(Q_MUON_50))
    wb.add_data(
        "step5_results_top10",
        {name: witness_safe(r) for name, r in sorted_items[:10]},
    )
    wb.add_data("best_match", {
        "candidate": best_name,
        "tier": best_tier,
        "ratio": best_ratio,
    })
    wb.add_data("near_match_count", len(near_matches))
    wb.add_data(
        "demazure_enumeration_summary",
        {
            "sl_3_perms": len(sample_reduced_words(3)),
            "sl_4_perms": len(sample_reduced_words(4)),
            "sl_5_perms": len(sample_reduced_words(5)),
            "candidate_count": len(cands),
        },
    )
    wb.add_data(
        "next_step",
        "Step 6 cross-anchor if any NEAR-1PCT survives at proton anchor",
    )
    out_path = wb.save()
    print(f"  Witness: {out_path.name}")


if __name__ == "__main__":
    main()
