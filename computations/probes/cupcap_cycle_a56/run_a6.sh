#!/bin/bash
# resumable: re-run after any restart; finished words are read from cache/
cd /home/user/qou
python3 -u computations/probes/cupcap_cycle_a56/sparse_driver.py k33 pppnnn over S1 4 >> /tmp/a56b/k33_over_S1.log 2>&1
