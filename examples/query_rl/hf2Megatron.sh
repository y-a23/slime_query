source ~/slime/scripts/models/qwen3-4B.sh
PYTHONPATH=~/Megatron-LM python ~/slime/tools/convert_hf_to_torch_dist.py \
    ${MODEL_ARGS[@]} \
    --hf-checkpoint /nfsdata3/yiao/yiao/model/Qwen3-4B \
    --save /nfsdata3/yiao/yiao/model/Qwen3-4B_torch_dist