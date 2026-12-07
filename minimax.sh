#!/bin/bash

source /venv/main/bin/activate
COMFYUI_DIR=${WORKSPACE}/ComfyUI

# Packages are installed after nodes so we can fix them...

APT_PACKAGES=(
    #"package-1"
    #"package-2"
)

PIP_PACKAGES=(
    "sageattention-2.2.0+cu128torch2.10.0sm120-cp312-cp312-linux_x86_64.whl"
    #"sageattention"
)

NODES=(
    "https://github.com/ltdrdata/ComfyUI-Manager"
    "https://github.com/cubiq/ComfyUI_essentials"
    "https://github.com/kijai/ComfyUI-WanVideoWrapper"
    "https://github.com/crystian/comfyui-crystools"
    "https://github.com/kijai/ComfyUI-KJNodes"
    "https://github.com/Fannovel16/ComfyUI-Frame-Interpolation"
    "https://github.com/rgthree/rgthree-comfy"
    "https://github.com/yolain/ComfyUI-Easy-Use"
    "https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite"
    "https://github.com/chrisgoringe/cg-use-everywhere"
    "https://github.com/VAST-AI-Research/ComfyUI-Tripo"
    "https://github.com/Smirnov75/ComfyUI-mxToolkit"
    "https://github.com/jamesWalker55/comfyui-various"
    "https://github.com/orssorbit/ComfyUI-wanBlockswap"
    "https://github.com/aria1th/ComfyUI-LogicUtils"
    "https://github.com/chibiace/ComfyUI-Chibi-Nodes"
    "https://github.com/alt-key-project/comfyui-dream-video-batches"
    "https://github.com/stduhpf/ComfyUI-WanMoeKSampler"
    "https://github.com/plugcrypt/CRT-Nodes"
    "https://github.com/ShmuelRonen/ComfyUI-WanVideoKsampler"
    "https://github.com/willmiao/ComfyUI-Lora-Manager"
    "https://github.com/MoonGoblinDev/Civicomfy"
    "https://github.com/LAOGOU-666/Comfyui-Memory_Cleanup"
    "https://github.com/Comfy-Org/Nvidia_RTX_Nodes_ComfyUI"
    "https://github.com/xmarre/ComfyUI-Spectrum-MiniMax-H3"
    "https://github.com/LBH-123-AI/Comfyui_Minimax_h3_latent_Upscaler"
    "https://github.com/LordLocksley/ComfyUI-Lokken-VideoTools"
    "https://github.com/cicalooo/ComfyUI-H3-PowerLoraStack"
)

DIFFUSION_MODELS=(
    "https://huggingface.co/TenStrip/10Eros-Max/resolve/main/10Eros_Max_h3_TURBO-hybrid_beta5_int8.safetensors"
    #"https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/diffusion_models/minimax_h3_ref2va_int8_convrot.safetensors"
)

VAE_APPROX=(
    "https://huggingface.co/t8star/Taeh3-Comfy/resolve/main/models/vae_approx/taeh3_2d_kijai.safetensors"
)

TEXT_ENCODERS=(
    "https://huggingface.co/LokkenJP/TenEros_Max_optimized_learned/resolve/main/text_encoder/Latest_learned/qwen3vl_32b_minimax_h3_learned_compact_w4w6int8.safetensors"
    #"https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors"
)

LORA_MODELS=(
    #"https://huggingface.co/Kutches/minmax/resolve/main/minimax_h3_fl2v_turbo_8step_v1.0_comfyui_bf16.safetensors"
    "https://huggingface.co/TechScribe42/h3-pub/resolve/main/riding_pose_H3_i2v_v1.0.safetensors"
    "https://huggingface.co/cobrasnake141/h2-mysticxxxv5/resolve/main/MysticXXX_MMH3-V5.safetensors"
    "https://huggingface.co/Soulvarius/WAN2.2_Likeness_Soulvarius_1000steps/resolve/main/PenisV2_minimax-h3_epoch60.safetensors"
    "https://huggingface.co/fiojanea/Esan_testi/resolve/main/MiniMax%20H3%20-%20ThumbInButt.safetensors"
    #"https://huggingface.co/JackyCoo/I2V_good_models_to_use/resolve/main/Minimax%20H3/Furry%20enhancer%20Video%20H3%20V2.54.safetensors"
    "https://huggingface.co/JackyCoo/I2V_good_models_to_use/resolve/main/Minimax%20H3/IcySlap_v1.safetensors"
    "https://huggingface.co/JackyCoo/I2V_good_models_to_use/resolve/main/Minimax%20H3/H3_Slop_Twerk_LoRa_V0.2_epoch_6.safetensors"
    "https://huggingface.co/JackyCoo/I2V_good_models_to_use/resolve/main/Minimax%20H3/MM-H3%20-%20Blowjob%20v3.safetensors"
    "https://huggingface.co/GoSilla/DR34ML4Y_H3/resolve/main/H3_DR34ML4Y_P1.safetensors"
    "https://huggingface.co/penumbralt/test-debug/resolve/main/testdebug.safetensors"
    "https://huggingface.co/zhuzhipeng2025/h3Huang/resolve/main/2925727/3478361/M3_Unlocked_V3.1_B.safetensors"
    "https://huggingface.co/JackyCoo/I2V_good_models_to_use/resolve/main/Minimax%20H3/H3_VBVR_Pro-V2.safetensors"
    "https://huggingface.co/cdkkkk/setup/resolve/main/h3/HMCumshot_V2.safetensors"
)

LATENT_UPSCALE_MODELS=(
    "https://huggingface.co/LBH-123-AI/Minimax_h3_latent_Upscaler/resolve/main/minimax_h3_latent_upscaler_2d_conv_v1/minimax_h3_latent_upscaler_2d_conv_v1_fp16.safetensors"
)

VAE_MODELS=(
    #"https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_video_vae_int8_convrot.safetensors"
    "https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_audio_vae_fp32.safetensors"
    "https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_video_vae_fp16.safetensors"
)

ESRGAN_MODELS=(
    "https://huggingface.co/ai-forever/Real-ESRGAN/resolve/main/RealESRGAN_x4.pth"
    "https://huggingface.co/ai-forever/Real-ESRGAN/resolve/main/RealESRGAN_x2.pth"
    "https://huggingface.co/Phips/4xNomos8kDAT/resolve/main/4xNomos8kDAT.safetensors"
)

### DO NOT EDIT BELOW HERE UNLESS YOU KNOW WHAT YOU ARE DOING ###

function provisioning_start() {
    provisioning_print_header
    provisioning_get_aria2
    provisioning_get_apt_packages
    provisioning_get_nodes
    provisioning_get_pip_packages
    provisioning_get_files \
        "${COMFYUI_DIR}/models/diffusion_models" \
        "${DIFFUSION_MODELS[@]}"
    provisioning_get_files \
        "${COMFYUI_DIR}/models/text_encoders" \
        "${TEXT_ENCODERS[@]}"
    provisioning_get_files \
        "${COMFYUI_DIR}/models/loras" \
        "${LORA_MODELS[@]}"
    provisioning_get_files \
        "${COMFYUI_DIR}/models/vae_approx" \
        "${VAE_APPROX[@]}"
    provisioning_get_files \
        "${COMFYUI_DIR}/models/vae" \
        "${VAE_MODELS[@]}"
    provisioning_get_files \
        "${COMFYUI_DIR}/models/upscale_models" \
        "${ESRGAN_MODELS[@]}"
    provisioning_get_files \
        "${COMFYUI_DIR}/models/latent_upscale_models" \
        "${LATENT_UPSCALE_MODELS[@]}"
    provisioning_print_end
}

function provisioning_get_aria2() {
    if ! command -v aria2c &> /dev/null; then
        printf "Installing aria2 package...\n"
        sudo apt-get update && sudo apt-get install -y aria2
    fi
}

function provisioning_get_apt_packages() {
    if [[ -n $APT_PACKAGES ]]; then
            sudo $APT_INSTALL ${APT_PACKAGES[@]}
    fi
}

function provisioning_get_pip_packages() {
    if [[ -n $PIP_PACKAGES ]]; then
            wget --content-disposition -P /workspace/ "https://huggingface.co/yo9otatara/prebuilt_wheels/resolve/main/sageattention-2.2.0%2Bcu128torch2.10.0sm120-cp312-cp312-linux_x86_64.whl"
            pip install --no-cache-dir ${PIP_PACKAGES[@]}
    fi
}

function provisioning_get_nodes() {
    for repo in "${NODES[@]}"; do
        dir="${repo##*/}"
        path="${COMFYUI_DIR}/custom_nodes/${dir}"
        requirements="${path}/requirements.txt"
        if [[ -d $path ]]; then
            if [[ ${AUTO_UPDATE,,} != "false" ]]; then
                printf "Updating node: %s...\n" "${repo}"
                ( cd "$path" && git pull )
                if [[ -e $requirements ]]; then
                   pip install --no-cache-dir -r "$requirements"
                fi
            fi
        else
            printf "Downloading node: %s...\n" "${repo}"
            git clone "${repo}" "${path}" --recursive
            if [[ -e $requirements ]]; then
                pip install --no-cache-dir -r "${requirements}"
            fi
        fi
    done
}

function provisioning_get_files() {
    if [[ -z $2 ]]; then return 1; fi
    
    dir="$1"
    mkdir -p "$dir"
    shift
    arr=("$@")
    printf "Downloading %s model(s) to %s...\n" "${#arr[@]}" "$dir"
    for url in "${arr[@]}"; do
        printf "Downloading: %s\n" "${url}"
        provisioning_download "${url}" "${dir}"
        printf "\n"
    done
}

function provisioning_print_header() {
    printf "\n##############################################\n#                                            #\n#          Provisioning container            #\n#                                            #\n#         This will take some time           #\n#                                            #\n# Your container will be ready on completion #\n#                                            #\n##############################################\n\n"
}

function provisioning_print_end() {
    printf "\nProvisioning complete:  Application will start now\n\n"
}

function provisioning_has_valid_hf_token() {
    [[ -n "$HF_TOKEN" ]] || return 1
    url="https://huggingface.co/api/whoami-v2"

    response=$(curl -o /dev/null -s -w "%{http_code}" -X GET "$url" \
        -H "Authorization: Bearer $HF_TOKEN" \
        -H "Content-Type: application/json")

    # Check if the token is valid
    if [ "$response" -eq 200 ]; then
        return 0
    else
        return 1
    fi
}

function provisioning_has_valid_civitai_token() {
    [[ -n "$CIVITAI_TOKEN" ]] || return 1
    url="https://civitai.com/api/v1/models?hidden=1&limit=1"

    response=$(curl -o /dev/null -s -w "%{http_code}" -X GET "$url" \
        -H "Authorization: Bearer $CIVITAI_TOKEN" \
        -H "Content-Type: application/json")

    # Check if the token is valid
    if [ "$response" -eq 200 ]; then
        return 0
    else
        return 1
    fi
}

# Download from $1 URL to $2 file path
function provisioning_download() {
    local url="$1"
    local out_dir="$2"
    local filename=$(basename "$url")
    local auth_header=""

    local size_mb=0
    local size_bytes

    size_bytes=$(curl -sI -L ${auth_header/--header=/ -H } "$url" | grep -i 'content-length' | awk '{print $2}' | tr -d '\r' | tail -n1)

    if [[ -n "$size_bytes" && "$size_bytes" -gt 0 ]]; then
        size_mb=$(( size_bytes / 1024 / 1024 ))
    fi

    local connections=4
    local splits=8
    local chunk_size="16M"

    if [[ $size_mb -eq 0 || $size_mb -lt 900 ]]; then
        echo "Detected small file (${size_mb}MB). Using lightweight download profile..."
        connections=2
        splits=2
        chunk_size="1M"
    else
        echo "Detected large file (${size_mb}MB). Using heavy multi-threaded profile..."
    fi

    aria2c \
        --continue=true \
        --disk-cache=64M \
        --max-connection-per-server="$connections" \
        --split="$splits" \
        --min-split-size="$chunk_size" \
        --max-tries=15 \
        --retry-wait=5 \
        --no-netrc=true \
        --timeout=20 \
        --summary-interval=10 \
        --dir="$out_dir" \
        --out="$filename" \
        "$url"
}

# Allow user to disable provisioning if they started with a script they didn't want
if [[ ! -f /.noprovisioning ]]; then
    provisioning_start

fi
