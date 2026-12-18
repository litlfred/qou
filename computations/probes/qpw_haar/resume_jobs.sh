#!/bin/bash
# Relaunch the long Haar jobs; each resumes from its checkpoint (local, else /mnt/project-files/qpw_ckpt).
cd /home/user/qou/computations/probes/qpw_haar || exit 1
pgrep -f su3_w0s_N12.py >/dev/null || setsid nohup python3 -u su3_w0s_N12.py 2 12 >> su3_N12_run.txt 2>&1 < /dev/null &
pgrep -f sun_haar_ck.py >/dev/null || NG=4 BLOCK=adj setsid nohup python3 -u sun_haar_ck.py 2 8 >> su4_adj_out.txt 2>&1 < /dev/null &
