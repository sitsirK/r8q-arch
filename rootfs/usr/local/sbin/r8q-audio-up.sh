#!/bin/bash
set -e
modprobe qcom_pd_mapper
modprobe snd_soc_cs35l41_i2c
for m in qcom_common qcom_glink_smem qcom_sysmon apr qcom_q6v5_pas; do
    modprobe "$m"
done
for i in $(seq 1 40); do
    if grep -qx "running" /sys/class/remoteproc/remoteproc*/state 2>/dev/null; then
        break
    fi
    sleep 0.25
done
for m in q6core q6afe q6afe-clocks q6afe-dai q6asm q6asm-dai q6adm q6routing snd_soc_lpass_va_macro snd_soc_sm8250; do
    modprobe "$m"
done
