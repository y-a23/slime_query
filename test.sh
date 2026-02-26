# 下载训练数据集 (dapo-math-17k)
hf download --repo-type dataset zhuzilin/dapo-math-17k \
  --local-dir ~/dapo-math-17k

# 下载评估数据集 (aime-2024)
hf download --repo-type dataset zhuzilin/aime-2024 \
  --local-dir ~/aime-2024

CUDA_VISIBLE_DEVICES=7 PYTHONPATH=~/Megatron-LM python tools/convert_hf_to_torch_dist.py \
    ${MODEL_ARGS[@]} \
    --hf-checkpoint /nfsdata3/yiao/yiao/model/Qwen3-0.6B \
    --save ~/qwen3-0.6B_torch_dist