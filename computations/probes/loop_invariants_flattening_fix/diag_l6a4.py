import sys; sys.path.insert(0,'.')
import probe
r=probe.run(sys.argv[1], int(sys.argv[2]), want=3, drops_wanted=2)
