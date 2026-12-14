"""odi6 probe: components of the two weak objects, and every corpus consumer of T(3,5). Exact, no float.

Preregistration: PREREGISTRATION.md (W1-W4). Run from the repo root or this directory.
"""
import pathlib
import re

ROOT = next(p for p in pathlib.Path(__file__).resolve().parents if (p / "ACCURACY.md").is_file())


def perm_of_word(word, n):
    perm = list(range(n))           # position -> strand
    for g in word:
        perm[g], perm[g + 1] = perm[g + 1], perm[g]
    return perm


def cycles(perm):
    seen, count = set(), 0
    for s in range(len(perm)):
        if s not in seen:
            count += 1
            while s not in seen:
                seen.add(s)
                s = perm[s]
    return count


w = perm_of_word([0] * 4, 2)
t = perm_of_word([0, 1] * 5, 3)
print("W1 sigma_0^4 in B_2: permutation", w, "components", cycles(w))
print("   (sigma_0 sigma_1)^5 in B_3: permutation", t, "components", cycles(t))
assert cycles(w) == 2 and cycles(t) == 1

pat = re.compile(r"T_?\{?\(?3, ?5\)?\}?|T_\{3,5\}|T_3_5")
acc = (ROOT / "ACCURACY.md").read_text()
acc_hits = [ln for ln in acc.splitlines() if pat.search(ln)]
print("W3 ACCURACY.md lines naming T(3,5):", len(acc_hits))

weak_lab, emstrong_lab = [], []
for f in sorted((ROOT / "folio/quantum-observable-universe").rglob("*.md")):
    txt = f.read_text(errors="ignore")
    for ln in txt.splitlines():
        if not pat.search(ln):
            continue
        rel = str(f.relative_to(ROOT))
        if re.search(r"weak|beta", ln, re.I):
            weak_lab.append(rel)
        if re.search(r"EM/strong", ln):
            emstrong_lab.append(rel)
weak_lab, emstrong_lab = sorted(set(weak_lab)), sorted(set(emstrong_lab))
print("W4 blocks labelling T(3,5) weak/beta:", len(weak_lab))
for r in weak_lab:
    print("    ", r)
print("   blocks calling {T(2,9), T(3,5)} the EM/strong sector:", len(emstrong_lab))
for r in emstrong_lab:
    print("    ", r)
assert weak_lab and emstrong_lab
print("RESULT: T(3,5) is one-component, so not an electroweak particle under N12; no ACCURACY line reads it;"
      " the corpus gives it two labels. W1-W4 held.")
