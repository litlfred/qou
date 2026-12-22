"""T3: apply the preregistered observability rule to the Molien counts (pure integers)."""
import re
txt = open('molien_nod.out.txt').read()
m = re.search(r'2d=12 total=(\d+).*?B-violating\(3B!=0\): (\d+)', txt, re.S)
total, bviol = int(m.group(1)), int(m.group(2))
weak_dropped = 0          # SU(2) invariants of doublets have <=2 rows: nonzero D-weight
flavour_dropped = 0       # one generation
colour_dropped = bviol    # three-quark singlet sits in (1^3): D-weight 0
print('no-derivative d=6:', total, 'kept', total - weak_dropped - flavour_dropped - colour_dropped)
print('full d=6 (Warsaw 84):', 84, 'kept', 84 - colour_dropped, '(assumes all 8 B-violating sit in psi^4, as in T2)')
